# -*- encoding: utf-8 -*-
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'atlas-api/version'

Gem::Specification.new do |gem|
  gem.name          = "atlas-api"
  gem.version       = Atlas::Api::VERSION
  gem.authors       = ["O'Reilly Media Tools Team"]
  gem.email         = ["toolsreq@oreilly.com"]
  gem.description   = "Gem to interact with the O'Reilly Media Atlas API"
  gem.summary       = "Gem to interact with the O'Reilly Media Atlas API"
  gem.homepage      = ""

  gem.files         = `git ls-files`.split($/)
  gem.executables   = gem.files.grep(%r{^bin/}).map{ |f| File.basename(f) }
  gem.test_files    = gem.files.grep(%r{^(test|spec|features)/})
  gem.require_paths = ["lib"]

  gem.add_dependency "faraday", "~> 2.14.3"
  gem.add_dependency "hashie", "~> 3.6.0"
  gem.add_dependency "json", ">= 2.19.9"
  gem.add_development_dependency "rspec"
  gem.add_development_dependency "webmock", "~> 3.20"
end
