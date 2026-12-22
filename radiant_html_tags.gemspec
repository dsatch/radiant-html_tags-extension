require_relative "lib/radiant_html_tags/version"

Gem::Specification.new do |spec|
  spec.name        = "radiant_html_tags"
  spec.version     = RadiantHtmlTags::VERSION
  spec.authors     = [ "Benny Degezelle", "Dean Satchell" ]
  spec.homepage    = "https://github.com/dsatch/radiant-html_tags-extension"
  spec.summary     = "HTML elements as Radius tags"
  spec.description = "Radiant CMS extension with a Radius tag for each HTML element, to be chained with other tags."

  spec.required_ruby_version = ">= 3.3"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.add_dependency "radiant"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db}/**/*", "lib/**/*", "README.md"]
  end
end
