# HTML Tags

A Radius tag for each HTML element, for
[Radiant CMS](https://github.com/radiant/radiant). This is
[radiant-html_tags-extension](https://github.com/jomz/radiant-html_tags-extension)
1.0.0 for Radiant on Rails 8, as the gem `radiant_html_tags`. The old code is in
`legacy/`.

    gem "radiant_html_tags", github: "dsatch/radiant-html_tags-extension", branch: "rails8"

## Usage

The tags can be chained with others, so

    <h1><r:title /></h1>
    <ul>
      <r:children:each><li><r:link /></li></r:children:each>
    </ul>

can be written as

    <r:h1:title />
    <r:ul:children:each:li:link />

In a chain, attributes go to the last tag. The elements are listed in
`app/models/radiant_html_tags/element_tags.rb`.

## Changes from the old extension

* `r:tbody` works. The old one was misspelt `r:tbdoy`, which still works too.
* The tags are described in the page editor's list.

As before, every element has an end tag, so `<r:br />` is `<br></br>`, which
browsers show as two line breaks. Write `<br>` for one.

As before, with the layouts extension `r:body` is this extension's, and with the
navigation tags extension `r:nav` is its menu.

## Tests

    bundle install
    bundle exec rake

## Acknowledgements

Benny Degezelle wrote the original. Rails 8 version by Dean Satchell.
