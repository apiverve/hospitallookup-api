# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_hospitallookup"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Hospital Lookup API - Ruby Client"
  spec.description   = "Hospital Lookup is a US hospital directory API covering every Medicare-registered hospital. Search by name, CMS Certification Number, city, state or ZIP code and get the address, phone, hospital type, ownership, emergency services, county and time zone, while paid plans add radius search around a point, the CMS star rating, bed counts and certification dates."
  spec.homepage      = "https://apiverve.com/marketplace/hospitallookup?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/hospitallookup-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/hospitallookup"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
