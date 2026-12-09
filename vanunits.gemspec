require_relative 'lib/van/units/version'

Gem::Specification.new do |s|
  s.name        = 'vanunits'
  s.version     = Van::Units::VERSION
  s.summary     = "Vanbroekhoven's Units System"
  s.description = 'VanUnits is a units system with SI, US and UK units, ' \
                  'bits and bytes, currencies and physical constants, ' \
                  'used through ordinary method calls: 1.mile.to(km).'

  s.authors  = ['Peter Vanbroekhoven', 'Thomas Sawyer']
  s.email    = ['transfire@gmail.com']
  s.homepage = 'https://github.com/rubyworks/vanunits'
  s.license  = 'MIT'

  s.metadata = {
    'source_code_uri'   => 'https://github.com/rubyworks/vanunits',
    'bug_tracker_uri'   => 'https://github.com/rubyworks/vanunits/issues',
    'changelog_uri'     => 'https://github.com/rubyworks/vanunits/blob/master/HISTORY.md',
    'documentation_uri' => 'https://rubydoc.info/gems/vanunits'
  }

  s.required_ruby_version = '>= 3.1'

  s.files         = Dir['lib/**/*.rb', 'README.md', 'HISTORY.md', 'HOWITWORKS.md', 'LICENSE.txt']
  s.require_paths = ['lib']

  s.add_development_dependency 'rake', '>= 13'
  s.add_development_dependency 'rubytest', '>= 0.11.1'
  s.add_development_dependency 'spectrum', '>= 0.2'
  s.add_development_dependency 'ae', '>= 1.9'
  s.add_development_dependency 'qed', '>= 3.0'
end
