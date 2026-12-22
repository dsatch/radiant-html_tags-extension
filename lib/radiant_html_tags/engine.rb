require "radiant/extension"

module RadiantHtmlTags
  class Engine < Rails::Engine
    include Radiant::Extension

    extension_name "HTML Tags"
    description    "HTML elements as Radius tags, to be chained with others."
    version        RadiantHtmlTags::VERSION
    url            "https://github.com/dsatch/radiant-html_tags-extension"

    config.to_prepare do
      ::Page.include(ElementTags) unless ::Page < ElementTags
      # The layouts extension has an r:body too. Radiant 1 loaded that one
      # first, so this is the one its sites have. In Page itself, it's used
      # whichever is loaded first here.
      ::Page.define_method("tag:body", ElementTags.instance_method("tag:body"))
    end
  end
end
