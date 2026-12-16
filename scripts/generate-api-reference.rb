#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'
require 'pathname'
require 'fileutils'

options = {}
OptionParser.new do |parser|
  parser.banner = 'Usage: bundle exec ruby scripts/generate-api-reference.rb --source FILE (--output FILE | --install)'
  parser.on('--source FILE', 'Reviewed API Markdown source') { |value| options[:source] = value }
  parser.on('--output FILE', 'Write a new sanitized local review file outside this repository') { |value| options[:output] = value }
  parser.on('--install', 'Install sanitized output at developers/api.md (requires approval)') { options[:install] = true }
end.parse!
abort 'Specify --source and exactly one of --output or --install.' unless options[:source] && (!!options[:output] ^ !!options[:install])

repository = File.realpath(File.expand_path('..', __dir__))
repository_path = Pathname.new(repository)
source_path = File.realpath(options[:source])
source = File.binread(source_path).force_encoding(Encoding::UTF_8)
abort 'Source must be valid UTF-8.' unless source.valid_encoding?
source.gsub!(/\r\n?/, "\n")
abort 'Source contains Liquid delimiters; review its format before generating.' if source.include?('{%') || source.include?('{{')

original_header = '| Method and route | Purpose and authorization | Parameters / request schema | Response schema and status codes |'
public_header = '| Method and route | Purpose | Parameters / request schema | Response schema and status codes |'

def sanitize_endpoint_fields(fields)
  purpose = fields[1].split(/\s+Host:/i, 2).first.strip
  purpose = 'Handles an approval callback.' if purpose.match?(/\btoken\b/i)
  purpose = 'Endpoint operation.' if purpose.match?(/authori[sz]|authenticat|identity helper|role gate/i)

  parameters = fields[2]
  parameters = 'Request schema: Not verified.' if parameters.match?(/\btoken\b|api[- ]?key|authorization header/i)

  response = fields[3]
  response = 'Not verified; review the target service contract.' if response.match?(/\b(?:401|403)\b|authori[sz]|role gate|authenticated|identity requirement|identity helper|token|not expected for `All`/i)
  [fields[0], purpose, parameters, response]
end

rows = []
in_endpoint_table = false
source.each_line do |line|
  stripped = line.strip
  if stripped == original_header
    in_endpoint_table = true
    next
  end
  next unless in_endpoint_table
  unless stripped.start_with?('|')
    in_endpoint_table = false
    next
  end
  next if stripped.match?(/\A\|[\s:|-]+\|\z/)

  fields = stripped.split(/(?<!\\)\|/, -1)
  abort 'Unsupported endpoint table row; review the source format.' unless fields.length == 6
  fields = fields[1..4].map(&:strip)
  abort 'Endpoint row has an empty field or unsupported route format.' if fields.any?(&:empty?) || !fields[0].start_with?('`')

  rows << sanitize_endpoint_fields(fields)
end
abort 'No endpoint rows found; check the reference format.' if rows.empty?

seen_ids = {}
entries = rows.map do |fields|
  slug = fields[0].downcase.gsub(/[^a-z0-9]+/, '-').gsub(/\A-+|-+\z/, '')
  abort 'An endpoint row has no usable identifier.' if slug.empty?
  identifier = "endpoint-#{slug}"
  abort "Duplicate endpoint identifier: #{identifier}" if seen_ids[identifier]

  seen_ids[identifier] = true
  [identifier, fields]
end
route_ids = entries.to_h { |identifier, fields| [fields[0], identifier] }

index = entries.map { |id, fields| "- [#{fields[0]}](##{id})" }.join("\n")
details = entries.map do |id, fields|
  <<~MARKDOWN
    ### #{fields[0]}
    {: ##{id} }

    **Purpose:** #{fields[1]}

    **Parameters / request schema:** #{fields[2]}

    **Response schema and status codes:** #{fields[3]}
  MARKDOWN
end.join("\n")

body = source.sub(/\A.*?(?=## Table of contents)/m, '')
abort 'Source is missing its table of contents.' if body == source
body.gsub!(original_header, public_header)
body.gsub!(/^- \[Authentication and authorization\]\(#authentication-and-authorization\)$/,
           '- [Security considerations](#security-considerations)')
body.gsub!(/^- \[Older documented routes not present in the implementation\]\(#older-documented-routes-not-present-in-the-implementation\)$/,
           '- [Legacy and test routes](#legacy-and-test-routes)')
body.gsub!(/^- \*\*Not verified\*\* means the relevant handler path\/schema was not confirmed from implementation\. Do not infer fields, status codes, or authorization from an older document\.$/,
           '- **Not verified** means the available documentation does not establish a complete contract. Do not infer fields or status codes from an older document.')
body.gsub!(/^- `Anonymous` below describes.*$/,
           '- The route and method descriptions are a documentation snapshot; confirm they match the deployed service before use.')
body.gsub!(/^- Default route: .*$/,
           '- Default route: `/api/{FunctionName}`; confirm actual routes in the target service.')
body.sub!(/## Authentication and authorization.*?(?=## Request and workflow APIs)/m, <<~NOTICE)
  ## Security considerations

  [Return to table of contents](#table-of-contents)

  > This API reference is not a security assessment and does not guarantee identity validation, access controls, or tenant configuration. Have the responsible security and service owners verify these separately before use.

NOTICE
body.sub!(/## Older documented routes not present in the implementation.*?(?=## Maintenance)/m, <<~LEGACY)
  ## Legacy and test routes

  [Return to table of contents](#table-of-contents)

  This reference covers only the reviewed endpoint set. Legacy, diagnostic, test-data, and seed routes are intentionally omitted. Their omission does not establish whether a route is present in any particular deployment.

LEGACY
body.sub!(/## Maintenance.*\z/m, <<~MAINTENANCE)
  ## Maintenance

  [Return to table of contents](#table-of-contents)

  When changing an API endpoint, update this reference alongside the approved source. Verify method, route, request and response details against that source. Keep examples synthetic; do not include tenant IDs, personal data, credentials, or secrets.
MAINTENANCE

in_endpoint_table = false
body = body.lines.map do |line|
  if line.include?(public_header)
    in_endpoint_table = true
    next line
  end

  unless in_endpoint_table
    next line
  end

  unless line.start_with?('|')
    in_endpoint_table = false
    next line
  end

  cells = line.strip.split(/(?<!\\)\|/, -1)
  next line unless cells.length == 6 && cells[1].strip.start_with?('`')

  fields = sanitize_endpoint_fields(cells[1..4].map(&:strip))
  fields[0] = "[#{fields[0]}](##{route_ids.fetch(fields[0])})"
  "| #{fields.join(' | ')} |\n"
end.join

toc_end = body.index("\n## Scope and conventions")
abort 'Unable to locate the end of the table of contents.' unless toc_end
body.insert(toc_end, <<~TOC)

  <details markdown="1">
  <summary>API endpoint index (#{entries.length} endpoints)</summary>

  #{index}

  </details>
TOC
body = "#{body.rstrip}\n\n## Endpoint details\n\n[Return to table of contents](#table-of-contents)\n\n#{details}"

generated = <<~FRONT_MATTER + body
  ---
  layout: page
  title: Deploy365 API reference
  permalink: /developers/api/
  description: Reviewed Deploy365 HTTP API reference.
  ---

  # Deploy365 HTTP API Reference

  This is a consolidated reference for documented Deploy365 HTTP endpoints. API contracts can change; confirm request and response details against the approved source revision before use.

FRONT_MATTER

sensitive_patterns = [
  /AuthorizationLevel/i,
  /AuthorizationHelper/i,
  /X-API-KEY/i,
  /unvalidated token/i,
  /token signature/i,
  /role simulation/i,
  /one-time service token/i,
  /identity helper does not validate/i,
  /no role authorization call/i,
  /identity requirement in helper/i,
  /app gate:/i,
  /Host: Anonymous/i,
  /authorization branch/i,
  /\b(?:401|403)\b/i,
  /\btoken\b/i,
  /\bauthentication\b/i,
  /\bauthorization\b/i
]
matched_sensitive_patterns = sensitive_patterns.each_index.select { |index| generated.match?(sensitive_patterns[index]) }
abort "Sanitization check failed for rules: #{matched_sensitive_patterns.join(', ')}; output was not written." unless matched_sensitive_patterns.empty?

if options[:install]
  output_path = File.join(repository, 'developers', 'api.md')
else
  output_path = File.expand_path(options[:output])
  output_directory = File.realpath(File.dirname(output_path))
  output_directory_path = Pathname.new(output_directory)
  if output_directory_path == repository_path || output_directory_path.ascend.any? { |path| path == repository_path }
    abort 'Review output must be outside the website repository. Use --install only after approval.'
  end
end
abort 'Output must not overwrite an existing file.' if File.exist?(output_path) || File.symlink?(output_path)
FileUtils.mkdir_p(File.dirname(output_path)) if options[:install]
File.open(output_path, File::WRONLY | File::CREAT | File::EXCL, 0o600) do |file|
  file.binmode
  file.write(generated)
end
puts "Generated #{entries.length} endpoints at #{options[:install] ? 'developers/api.md' : 'local review output'}."
