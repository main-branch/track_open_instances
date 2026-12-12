# frozen_string_literal: true

Kernel.load('lib/track_open_instances/version.rb')

Gem::Specification.new do |spec|
  spec.name = 'track_open_instances'
  spec.version = TrackOpenInstances::VERSION
  spec.authors = ['James Couball']
  spec.email = ['jcouball@yahoo.com']

  spec.summary = 'A mixin to ensure that all instances of a class are closed'
  spec.description = <<~DESCRIPTION
    A mixin to track instances of Ruby classes that require explicit cleanup,
    helping to identify potential resource leaks. It maintains a list of
    created instances and allows checking for any that remain unclosed.
  DESCRIPTION

  spec.license = 'MIT'

  spec.required_ruby_version = '>= 3.1.0'
  spec.requirements = [
    'Platform: Mac, Linux, or Windows',
    'Ruby: MRI 3.1 or later, TruffleRuby 24 or later, or JRuby 9.4 or later'
  ]

  spec.metadata['allowed_push_host'] = 'https://rubygems.org'

  # Project links
  spec.homepage = "https://github.com/main-branch/#{spec.name}"
  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['documentation_uri'] = "https://rubydoc.info/gems/#{spec.name}/#{spec.version}"
  spec.metadata['changelog_uri'] = "https://rubydoc.info/gems/#{spec.name}/#{spec.version}/file/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  #
  # This is an allowlist: the tracked files under lib/, the README, and what
  # rubydoc.info needs to build the published docs from the gem. That is .yardopts
  # and the extra files it names, which are its arguments after a "-".
  #
  # The documents are listed directly, not through `git ls-files`, so `gem build`
  # fails when one is missing. `git ls-files` skips a path that matches nothing.
  yard_extra_files = File.read(File.join(__dir__, '.yardopts')).split.drop_while { |arg| arg != '-' }.grep_v('-')

  spec.files = Dir.chdir(__dir__) { `git ls-files -z lib`.split("\x0") } +
               ['.yardopts', 'README.md', *yard_extra_files]
  spec.bindir = 'exe'
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.add_development_dependency 'bundler-audit', '~> 0.9'
  spec.add_development_dependency 'create_github_release', '~> 2.1'
  spec.add_development_dependency 'main_branch_shared_rubocop_config', '~> 0.1', '>= 0.1.4'
  spec.add_development_dependency 'rake', '~> 13.2'
  spec.add_development_dependency 'rspec', '~> 3.13'
  spec.add_development_dependency 'rubocop', '~> 1.75'
  spec.add_development_dependency 'simplecov', '~> 0.22'
  spec.add_development_dependency 'simplecov-json', '~> 0.2'
  spec.add_development_dependency 'simplecov-rspec', '~> 0.4'

  unless RUBY_PLATFORM == 'java'
    spec.add_development_dependency 'redcarpet', '~> 3.6'
    spec.add_development_dependency 'yard', '~> 0.9', '>= 0.9.28'
    spec.add_development_dependency 'yardstick', '~> 0.9'
  end
end
