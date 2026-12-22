module RadiantHtmlTags
  # In ::Page: a tag for each HTML element, such as r:h1.
  module ElementTags
    include Radiant::Taggable

    ELEMENTS = %w[
      span a rt rp dfn abbr q cite em time var samp i b sub sup small strong mark ruby ins del bdi bdo s kbd wbr code
      br hr figcaption figure p ol ul li div pre blockquote dl dt dd
      fieldset meter legend label textarea form select optgroup option output button datalist keygen progress
      body aside address h1 h2 h3 h4 h5 h6 section header nav article footer hgroup
      table colgroup caption tr td th tbody thead tfoot
      map object iframe canvas audio video
      img area embed param source col input
    ].freeze
    # The old extension's spelling of tbody, in case a page uses it.
    MISSPELT = { "tbdoy" => "tbody" }.freeze

    ELEMENTS.each do |name|
      desc %{
        Renders the HTML element @#{name}@, with the tag's attributes. It can be chained with other tags.

        *Usage:*

        <pre><code><r:#{name} class="intro">...</r:#{name}>
        <r:#{name}:title /></code></pre>
      }
      tag(name) do |tag|
        # The navigation tags extension's r:nav is a menu.
        next super(tag) if name == "nav" && defined?(super)

        ElementTags.element(name, tag)
      end
    end

    MISSPELT.each { |old, name| tag(old) { |tag| ElementTags.element(name, tag) } }

    # As Rails 2 wrote it: attributes by name, what's escaped already left so.
    def self.element(name, tag)
      attributes = tag.attr.sort.map { |key, value| %( #{key}="#{ERB::Util.html_escape_once(value)}") }.join
      "<#{name}#{attributes}>#{tag.expand}</#{name}>"
    end
  end
end
