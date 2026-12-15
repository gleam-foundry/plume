//// Plume builds HTML as plain Gleam values and renders it to a string.
////
//// Text is escaped when it is rendered, so author text can never turn into
//// markup by accident. Markup you trust goes in through `raw`, which says
//// so where it is used.
////
//// ```gleam
//// import plume.{text}
//// import plume/attribute.{class, href}
//// import plume/html.{a, li, ul}
////
//// ul([class("projects")], [
////   li([], [a([href("/projects/1")], [text("Sea & Sky")])]),
//// ])
//// |> plume.render
//// // <ul class="projects"><li><a href="/projects/1">Sea &amp; Sky</a></li></ul>
//// ```

import gleam/list
import gleam/string
import gleam/string_tree.{type StringTree}

/// A piece of HTML: an element, some text, trusted markup, or a run of
/// pieces with no wrapper.
pub opaque type Node {
  Element(tag: String, attributes: List(Attribute), children: List(Node))
  Void(tag: String, attributes: List(Attribute))
  Text(String)
  Raw(String)
  Fragment(List(Node))
}

/// One attribute of an element. Build them with `plume/attribute`.
pub opaque type Attribute {
  Pair(name: String, value: String)
  Flag(name: String)
  Skip
}

// Nodes ---------------------------------------------------------------------

/// Text, escaped when rendered: `<`, `>`, `&`, `"` and `'` become entities.
pub fn text(content: String) -> Node {
  Text(content)
}

/// Markup that is rendered as it is, with no escaping. Use it only for
/// markup your own code made, never for text a person typed.
pub fn raw(markup: String) -> Node {
  Raw(markup)
}

/// Nothing. Handy in a `case` that has nothing to show.
pub fn none() -> Node {
  Fragment([])
}

/// Several nodes side by side, with no element around them.
pub fn fragment(nodes: List(Node)) -> Node {
  Fragment(nodes)
}

/// An element with any tag. `plume/html` has a function for each common
/// tag; reach for this one for the rest. The tag is written as given, so
/// pass a fixed name, never text from outside.
pub fn element(
  tag: String,
  attributes: List(Attribute),
  children: List(Node),
) -> Node {
  Element(tag, attributes, children)
}

/// An element with no children and no closing tag, such as `br` or `img`.
pub fn void(tag: String, attributes: List(Attribute)) -> Node {
  Void(tag, attributes)
}

/// The node when `condition` holds, else nothing.
///
/// ```gleam
/// plume.when(filtered, p([], [text("Some artifacts are hidden.")]))
/// ```
pub fn when(condition: Bool, node: Node) -> Node {
  case condition {
    True -> node
    False -> none()
  }
}

/// A node for each item, side by side.
///
/// ```gleam
/// ul([], [plume.each(names, fn(name) { li([], [text(name)]) })])
/// ```
pub fn each(items: List(a), to_node: fn(a) -> Node) -> Node {
  Fragment(list.map(items, to_node))
}

/// The nodes with `separator` between each pair, such as `text(" · ")`.
pub fn join(nodes: List(Node), separator: Node) -> Node {
  Fragment(list.intersperse(nodes, separator))
}

// Attributes ----------------------------------------------------------------

/// An attribute with a value. The value is escaped when rendered. The name
/// is written as given, so pass a fixed name. `plume/attribute` has the
/// common ones.
pub fn attribute(name: String, value: String) -> Attribute {
  Pair(name, value)
}

/// An attribute with no value, such as `checked` or `disabled`.
pub fn flag(name: String) -> Attribute {
  Flag(name)
}

/// An attribute that is left out. Handy in a `case`.
pub fn no_attribute() -> Attribute {
  Skip
}

// Rendering -----------------------------------------------------------------

/// The HTML for a node, as one string.
pub fn render(node: Node) -> String {
  node
  |> to_tree(string_tree.new())
  |> string_tree.to_string
}

/// A whole page: `<!doctype html>` and then the node, usually an `html`
/// element.
pub fn render_document(node: Node) -> String {
  "<!doctype html>" <> render(node)
}

/// The HTML for a node, added to a string tree, for callers that build a
/// larger response out of several parts.
pub fn to_tree(node: Node, tree: StringTree) -> StringTree {
  case node {
    Text(content) -> string_tree.append(tree, escape(content))
    Raw(markup) -> string_tree.append(tree, markup)
    Fragment(nodes) ->
      list.fold(nodes, tree, fn(acc, child) { to_tree(child, acc) })
    Void(tag, attributes) -> open_tag(tree, tag, attributes)
    Element(tag, attributes, children) ->
      open_tag(tree, tag, attributes)
      |> fn(acc) {
        list.fold(children, acc, fn(acc, child) { to_tree(child, acc) })
      }
      |> string_tree.append("</" <> tag <> ">")
  }
}

fn open_tag(
  tree: StringTree,
  tag: String,
  attributes: List(Attribute),
) -> StringTree {
  tree
  |> string_tree.append("<" <> tag)
  |> fn(acc) { list.fold(attributes, acc, render_attribute) }
  |> string_tree.append(">")
}

fn render_attribute(tree: StringTree, attribute: Attribute) -> StringTree {
  case attribute {
    Pair(name, value) ->
      string_tree.append(tree, " " <> name <> "=\"" <> escape(value) <> "\"")
    Flag(name) -> string_tree.append(tree, " " <> name)
    Skip -> tree
  }
}

/// Text made safe for HTML text and for quoted attribute values.
pub fn escape(content: String) -> String {
  content
  |> string.replace("&", "&amp;")
  |> string.replace("<", "&lt;")
  |> string.replace(">", "&gt;")
  |> string.replace("\"", "&quot;")
  |> string.replace("'", "&#39;")
}
