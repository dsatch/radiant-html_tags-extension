require "test_helper"

class ElementTagsTest < ActiveSupport::TestCase
  include TestPages

  setup do
    @home = page("Home & away")
    @kauri = page("Kauri", parent: @home)
    page("Totara", parent: @home)
  end

  def shows(html, tags, on: @home) = assert_equal(html, render_tags(on, tags))

  test "an element, with its content and attributes" do
    shows "<p>Hi</p>", "<r:p>Hi</r:p>"
    shows "<h1>Home & away</h1>", "<r:h1><r:title /></r:h1>"
    shows %(<div class="a" data-x="1 &amp; 2 &lt; 3" id="b"><b>x</b></div>), %(<r:div id="b" class="a" data-x="1 &amp; 2 < 3"><b>x</b></r:div>)
    shows %(<img src="/a.png"></img>), %(<r:img src="/a.png" />)
  end

  test "chained with other tags" do
    shows "<h1>Kauri</h1>", "<r:h1:title />", on: @kauri
    shows %(<ul><li><a href="/kauri/">Kauri</a></li><li><a href="/totara/">Totara</a></li></ul>),
          "<r:ul><r:children:each by='title'><r:li:link /></r:children:each></r:ul>"
    shows %(<ul><li><a href="/kauri/">Kauri</a></li><li><a href="/totara/">Totara</a></li></ul>), "<r:ul:children:each:li:link />"
  end

  test "every element of the old extension" do
    old = File.read(File.expand_path("../legacy/lib/tags.rb", __dir__)).scan(/%w\(([^)]*)\)/).flatten.flat_map(&:split)
    assert_equal 93, old.size
    old.each { |name| shows "<#{name.sub("tbdoy", "tbody")}>x</#{name.sub("tbdoy", "tbody")}>", "<r:#{name}>x</r:#{name}>" }
    shows "<tbody>x</tbody>", "<r:tbody>x</r:tbody>"
  end

  test "its r:body is used, and another extension's r:nav" do
    others = Module.new do
      include Radiant::Taggable
      tag("body") { "another body" }
      tag("nav") { |_| "a menu" }
    end
    # Another extension, loaded after this one or before it.
    after = Class.new(Page) { include others }
    before = Class.new { include Radiant::Taggable; include others; include RadiantHtmlTags::ElementTags }
    binding = Struct.new(:attr, :expand).new({}, "x")
    assert_equal "a menu", after.new.send("tag:nav", binding)
    assert_equal "a menu", before.new.send("tag:nav", binding)
    assert_equal "<nav>x</nav>", Page.new.send("tag:nav", binding)
    assert_equal RadiantHtmlTags::ElementTags.instance_method("tag:body").source_location, Page.instance_method("tag:body").source_location
    assert_includes Page.instance_methods(false).map(&:to_s), "tag:body"
  end

  test "each is described in the list of tags" do
    assert_match(/HTML element @h1@/, Page.tag_descriptions["h1"])
  end
end
