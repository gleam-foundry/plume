import gleeunit
import plume.{text}
import plume/attribute.{class, classes, href, id, type_}
import plume/html.{a, br, div, input, li, p, ul}

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn text_is_escaped_test() {
  assert plume.render(p([], [text("Tom & Jerry <3 \"quotes\" 'too'")]))
    == "<p>Tom &amp; Jerry &lt;3 &quot;quotes&quot; &#39;too&#39;</p>"
}

pub fn raw_is_not_escaped_test() {
  assert plume.render(div([], [plume.raw("<b>bold</b>")]))
    == "<div><b>bold</b></div>"
}

pub fn attribute_values_are_escaped_test() {
  assert plume.render(a([href("/search?q=a&b=\"c\"")], [text("go")]))
    == "<a href=\"/search?q=a&amp;b=&quot;c&quot;\">go</a>"
}

pub fn attributes_keep_their_order_test() {
  assert plume.render(div([id("main"), class("box")], []))
    == "<div id=\"main\" class=\"box\"></div>"
}

pub fn classes_keeps_only_true_flags_test() {
  assert plume.render(
      li([classes([#("item", True), #("active", False), #("new", True)])], []),
    )
    == "<li class=\"item new\"></li>"
}

pub fn classes_with_none_true_is_left_out_test() {
  assert plume.render(li([classes([#("active", False)])], [])) == "<li></li>"
}

pub fn flags_render_bare_or_not_at_all_test() {
  assert plume.render(
      input([
        type_("checkbox"),
        attribute.checked(True),
        attribute.disabled(False),
      ]),
    )
    == "<input type=\"checkbox\" checked>"
}

pub fn void_elements_have_no_closing_tag_test() {
  assert plume.render(p([], [text("a"), br([]), text("b")])) == "<p>a<br>b</p>"
}

pub fn when_true_and_false_test() {
  assert plume.render(
      div([], [plume.when(True, text("yes")), plume.when(False, text("no"))]),
    )
    == "<div>yes</div>"
}

pub fn each_maps_a_list_test() {
  assert plume.render(
      ul([], [plume.each(["a", "b"], fn(name) { li([], [text(name)]) })]),
    )
    == "<ul><li>a</li><li>b</li></ul>"
}

pub fn each_of_an_empty_list_renders_nothing_test() {
  assert plume.render(
      ul([], [plume.each([], fn(name) { li([], [text(name)]) })]),
    )
    == "<ul></ul>"
}

pub fn join_puts_a_separator_between_test() {
  assert plume.render(
      p([], [plume.join([text("a"), text("b"), text("c")], text(", "))]),
    )
    == "<p>a, b, c</p>"
}

pub fn none_and_fragment_test() {
  assert plume.render(plume.fragment([plume.none(), text("x"), plume.none()]))
    == "x"
}

pub fn custom_element_and_attribute_test() {
  assert plume.render(
      plume.element(
        "my-card",
        [plume.attribute("hx-get", "/x"), plume.flag("hidden")],
        [],
      ),
    )
    == "<my-card hx-get=\"/x\" hidden></my-card>"
}

pub fn data_and_aria_test() {
  assert plume.render(
      div([attribute.data("id", "7"), attribute.aria("label", "Close")], []),
    )
    == "<div data-id=\"7\" aria-label=\"Close\"></div>"
}

pub fn document_has_a_doctype_test() {
  assert plume.render_document(
      html.html([attribute.lang("en")], [html.body([], [])]),
    )
    == "<!doctype html><html lang=\"en\"><body></body></html>"
}

pub fn escape_test() {
  assert plume.escape("a<b>&c") == "a&lt;b&gt;&amp;c"
}
