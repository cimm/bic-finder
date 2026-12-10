require_relative 'lib/version'

Gem::Specification.new do |gem|
  gem.name          = 'bic-finder'
  gem.version       = BicFinder::VERSION
  gem.authors       = ['Simon Schoeters']
  gem.email         = 'cimm@github'
  gem.summary       = 'Finds the BIC for a European IBAN.'
  gem.description   = 'Can calculate the Business Identifier Code (BIC) for the bank and branch of a limited set of International Bank Account Numbers (IBAN). Only banks active in Belgium are supported at the moment but other countries can easily be added.'
  gem.homepage      = 'https://github.com/cimm/bic-finder'
  gem.license       = 'MIT'
  gem.files         = `git ls-files`.split($/)
  gem.require_paths = ['lib']
  gem.test_files    = gem.files.grep(%r{^(test)/})

  gem.add_development_dependency 'minitest'
  gem.add_development_dependency 'minitest-mock'
  gem.add_development_dependency 'rake'
  gem.add_development_dependency 'vcr'
  gem.add_development_dependency 'webmock'

  gem.add_runtime_dependency     'base64'
  gem.add_runtime_dependency     'csv'
  gem.add_runtime_dependency     'iso-iban'
  gem.add_runtime_dependency     'ostruct'
  gem.add_runtime_dependency     'roo'
  gem.add_runtime_dependency     'rubyzip'
end
