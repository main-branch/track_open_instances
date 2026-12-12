# frozen_string_literal: true

# Read the version from the file's text. Requiring the file here would load it
# before SimpleCov starts, leaving it out of the coverage report.
gem_name = File.basename(__FILE__, '.gemspec')
version_file = File.expand_path("lib/#{gem_name.tr('-', '/')}/version.rb", __dir__)
version = File.read(version_file)[/^\s*VERSION\s*=\s*['"]([^'"]+)['"]/, 1]
raise "Could not determine the gem version from #{version_file}" if version.nil?

Gem::Specification.new do |spec|
  spec.name = gem_name
  spec.version = version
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
    # YARD requires irb/notifier. irb stopped being a default gem in Ruby 4.0, where
    # Ruby warns when a gem in the bundle requires it without declaring it.
    spec.add_development_dependency 'irb', '~> 1.16'

    # On Windows, irb loads reline's Windows console support, which requires fiddle.
    # fiddle also stopped being a default gem in Ruby 4.0.
    spec.add_development_dependency 'fiddle', '~> 1.1' if Gem.win_platform?

    spec.add_development_dependency 'redcarpet', '~> 3.6'
    spec.add_development_dependency 'yard', '~> 0.9', '>= 0.9.28'
    spec.add_development_dependency 'yardstick', '~> 0.9'
  end
end
