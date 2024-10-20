# frozen_string_literal: true

require_relative 'lib/rbox_api/version'

Gem::Specification.new do |spec|
  spec.name                  = 'rbox_api'
  spec.version               = RboxAPI::VERSION
  spec.authors               = ['rizky121']
  spec.email                 = ['rizky.budi121@gmail.com']
  spec.summary               = 'RBOX API'
  spec.description           = 'RBOX API'
  spec.homepage              = 'https://github.com/rizky121/RBOX-API'
  spec.license               = 'MIT'
  spec.required_ruby_version = '>= 3.0.0'

  spec.metadata = {
    'homepage_uri'    => spec.homepage,
    'source_code_uri' => spec.homepage,
    'changelog_uri'   => spec.homepage
  }

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  gemspec    = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile])
    end
  end
  spec.files        += Dir['{app,config,lib}/**/*', 'CHANGELOG.md', 'MIT-LICENSE', 'README.md']
  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency('grape', '>= 2.1.3')
  spec.add_dependency('grape_on_rails_routes', '>= 0.3.2')
  spec.add_dependency('grape-route-helpers', '>= 2.1.0')
  spec.add_dependency('grape-swagger', '>= 2.1.0')
  spec.add_dependency('grape-swagger-entity', '>= 0.5.4')
  spec.add_dependency('rails', '>= 7.0.2')
  spec.add_dependency('ransack', '>= 4.2.1')
end
