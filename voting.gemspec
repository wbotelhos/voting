# frozen_string_literal: true

require_relative 'lib/voting/version'

Gem::Specification.new do |spec|
  spec.author = 'Washington Botelho'
  spec.description = 'A Binomial proportion confidence interval voting system with scope and cache enabled.'
  spec.email = 'wbotelhos@gmail.com'
  spec.extra_rdoc_files = Dir['CHANGELOG.md', 'LICENSE', 'README.md']
  spec.files = Dir['lib/**/*']
  spec.homepage = 'https://github.com/wbotelhos/voting'
  spec.license = 'MIT'
  spec.metadata = {
    'changelog_uri' => 'https://github.com/wbotelhos/voting/blob/main/CHANGELOG.md',
    'rubygems_mfa_required' => 'true',
    'source_code_uri' => 'https://github.com/wbotelhos/voting',
  }
  spec.name = 'voting'
  spec.required_ruby_version = '>= 3.3'
  spec.summary = 'A Binomial proportion confidence interval voting system with scope and cache enabled.'
  spec.version = Voting::VERSION

  spec.add_dependency('activerecord')
end
