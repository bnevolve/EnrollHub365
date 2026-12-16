#!/usr/bin/env ruby
# frozen_string_literal: true

require 'jekyll'
require 'optparse'
require 'pathname'
require 'yaml'

options = { baseurl: '' }
OptionParser.new do |parser|
  parser.banner = 'Usage: bundle exec ruby scripts/build-api-review.rb --page FILE --destination DIR [--baseurl PATH]'
  parser.on('--page FILE', 'Generated local review page') { |value| options[:page] = value }
  parser.on('--destination DIR', 'New local review directory outside this repository') { |value| options[:destination] = value }
  parser.on('--baseurl PATH', 'Jekyll base URL for this review') { |value| options[:baseurl] = value }
end.parse!
abort 'Both --page and --destination are required.' unless options[:page] && options[:destination]

repository = File.realpath(File.expand_path('..', __dir__))
destination = File.expand_path(options[:destination])
destination_parent = Pathname.new(File.realpath(File.dirname(destination)))
repository_path = Pathname.new(repository)
if destination_parent == repository_path || destination_parent.ascend.any? { |path| path == repository_path }
  abort 'Destination must be outside the website repository.'
end
abort 'Destination must not already exist.' if File.exist?(destination) || File.symlink?(destination)

raw = File.binread(File.realpath(options[:page])).force_encoding(Encoding::UTF_8)
abort 'Review page must be valid UTF-8.' unless raw.valid_encoding?
front_matter = /\A---\r?\n(.*?)\r?\n---\r?\n/m.match(raw)
abort 'Review page is missing front matter.' unless front_matter
data = YAML.safe_load(front_matter[1])
abort 'Review page has an unexpected permalink.' unless data.is_a?(Hash) && data['permalink'] == '/developers/api/'
content = raw[front_matter.end(0)..]

Jekyll::Hooks.register :site, :post_read do |site|
  page = Jekyll::PageWithoutAFile.new(site, site.source, 'developers/api', 'index.md')
  page.data.merge!(data)
  page.data['sitemap'] = false
  page.content = content
  site.pages << page

  developers = site.collections.fetch('tabs').docs.find { |doc| doc.data['permalink'] == '/developers/' }
  raise 'Developers tab missing' unless developers

  developers.content += "\n\n[Open local API review]({{ '/developers/api/' | relative_url }})\n"
end

config = Jekyll.configuration(
  'source' => repository,
  'destination' => destination,
  'baseurl' => options[:baseurl],
  'disable_disk_cache' => true,
  'quiet' => true
)
Jekyll::Site.new(config).process
puts 'Local review site generated. Do not publish or expose it without approval.'
