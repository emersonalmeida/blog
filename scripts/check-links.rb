#!/usr/bin/env ruby
require 'nokogiri'
require 'uri'
require 'yaml'

root = File.expand_path('_site')
base = YAML.load_file('_config.yml').fetch('baseurl', '').sub(%r{/$}, '')
errors = []
Dir.glob(File.join(root, '**/*.html')).each do |page|
  Nokogiri::HTML(File.read(page)).css('[href], [src]').each do |node|
    value = node['href'] || node['src']
    next if value.nil? || value.empty? || value.start_with?('#', '//')
    begin
      uri = URI.parse(value)
      next if uri.scheme || uri.host
      path = URI::DEFAULT_PARSER.unescape(uri.path.to_s)
      next if path.empty?
      if path.start_with?('/')
        # Links fora do baseurl pertencem ao site pai.
        next unless base.empty? || path == base || path.start_with?(base + '/')
        path = path.delete_prefix(base).delete_prefix('/')
        target = File.expand_path(path, root)
      else
        target = File.expand_path(path, File.dirname(page))
      end
      target = File.join(target, 'index.html') if File.directory?(target)
      errors << "#{page.delete_prefix(root + '/')}: #{value}" unless File.file?(target)
    rescue URI::InvalidURIError
      errors << "#{page.delete_prefix(root + '/')}: URI inválida #{value}"
    end
  end
end
abort errors.join("\n") unless errors.empty?
puts 'ok   links e imagens locais (sem checar fragmentos nem rede)'
