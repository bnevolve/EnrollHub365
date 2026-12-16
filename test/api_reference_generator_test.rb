# frozen_string_literal: true

require 'open3'
require 'rbconfig'
require 'tmpdir'

script = File.expand_path('../scripts/generate-api-reference.rb', __dir__)
header = '| Method and route | Purpose and authorization | Parameters / request schema | Response schema and status codes |'

def assert(condition, message)
  raise message unless condition
end

Dir.mktmpdir do |dir|
  source = File.join(dir, 'reference.md')
  output = File.join(dir, 'review.md')
  original = <<~MARKDOWN
    # Reference

    Sensitive introductory details.

    ## Table of contents

    - [Scope and conventions](#scope-and-conventions)
    - [Authentication and authorization](#authentication-and-authorization)
    - [Request and workflow APIs](#request-and-workflow-apis)

    ## Scope and conventions

    - `Anonymous` describes a private implementation detail.
    - **Not verified** means the relevant handler path/schema was not confirmed from implementation. Do not infer fields, status codes, or authorization from an older document.

    ## Authentication and authorization

    `AuthorizationHelper` accepts X-API-KEY without checking the value.

    ## Request and workflow APIs

    #{header}
    |---|---|---|---|
    | `GET /api/Example` | Returns an example. Host: Anonymous; app gate: All. | Query `id` | `200` OK; `403` authorization branch; `500` error. |
    | `GET /api/Callback` | Uses a one-time service token. Host: Anonymous; app gate: All. | Query `token` | `401` token validation failure; `200` result. |
    | `POST /api/Other` | Creates an example. | JSON body | `201` Created. |

    ## Maintenance

    When adding a function, recheck handler-level authorization and status-code branches against source.
    Implementation sources reviewed for this reference:

    - `Functions/AuthorizationHelper.cs`
  MARKDOWN
  File.binwrite(source, original)
  run = ->(destination) { Open3.capture3(RbConfig.ruby, script, '--source', source, '--output', destination) }

  stdout, stderr, status = run.call(output)
  assert(status.success?, stderr)
  assert(stdout.include?('3 endpoints'), 'Endpoint count is incorrect')
  result = File.binread(output)
  assert(result.include?('Security considerations'), 'General security notice missing')
  assert(result.include?('<details markdown="1">'), 'Collapsible index must render Markdown inside details')
  assert(result.include?('<summary>API endpoint index (3 endpoints)</summary>'), 'Collapsible index missing')
  assert(result.index('<summary>API endpoint index') > result.index('- [Request and workflow APIs]'), 'Index must follow the table of contents')
  assert(result.index('<summary>API endpoint index') < result.index('## Scope and conventions'), 'Index must precede the following section')
  assert(result.include?('[`GET /api/Example`](#endpoint-get-api-example)'), 'Index link missing')
  assert(result.include?('| [`GET /api/Example`](#endpoint-get-api-example) |'), 'Endpoint table route must link to its detail')
  assert(result.include?('{: #endpoint-get-api-example }'), 'Detail anchor missing')
  index_content = result.split('<summary>API endpoint index', 2).last.split('</details>', 2).first
  index_targets = index_content.scan(/\]\(#(endpoint-[^)]+)\)/).flatten
  detail_targets = result.scan(/\{: #(endpoint-[^ }]+) \}/).flatten
  assert(index_targets.length == 3 && index_targets.uniq.length == 3, 'Index destinations are missing or duplicated')
  assert((index_targets - detail_targets).empty? && (detail_targets - index_targets).empty?, 'Index and detail anchors do not match')
  assert(result.include?('| Method and route | Purpose |'), 'Authorization column remains')
  assert(!result.match?(/AuthorizationHelper|X-API-KEY|AuthorizationLevel|Host: Anonymous|app gate|authorization branch|`403`|`401`|one-time service token|\btoken\b|authentication|authorization/i), 'Sensitive security detail remains')
  assert(result.include?('## Endpoint details'), 'Endpoint details missing')
  assert(File.binread(source) == original, 'Source file was modified')

  _, _, status = run.call(output)
  assert(!status.success? && File.binread(output) == result, 'Existing output was not protected')
  File.unlink(output)
  File.write(source, "#{header}\n|---|---|---|---|\n| `GET /api/Example` | Too few fields |\n")
  _, _, status = run.call(output)
  assert(!status.success? && !File.exist?(output), 'Malformed table was not rejected')

  File.binwrite(source, original)
  repository_output = File.expand_path('../api-review-must-not-be-created.md', __dir__)
  _, _, status = run.call(repository_output)
  assert(!status.success? && !File.exist?(repository_output), 'Repository output was not rejected')
end

puts 'API reference generator checks passed.'
