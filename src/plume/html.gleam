//// A function for each common HTML element.
////
//// Each takes a list of attributes and a list of children, so a page reads
//// like the HTML it makes. Elements with no children, such as `br` and
//// `img`, take only attributes.
//// `script` and `style` render their children as given, so give them
//// `plume.raw` with code your program wrote.

import plume.{type Attribute, type Node}

pub fn html(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("html", attributes, children)
}

pub fn head(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("head", attributes, children)
}

pub fn body(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("body", attributes, children)
}

pub fn title(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("title", attributes, children)
}

pub fn main(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("main", attributes, children)
}

pub fn header(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("header", attributes, children)
}

pub fn footer(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("footer", attributes, children)
}

pub fn nav(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("nav", attributes, children)
}

pub fn section(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("section", attributes, children)
}

pub fn article(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("article", attributes, children)
}

pub fn aside(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("aside", attributes, children)
}

pub fn h1(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("h1", attributes, children)
}

pub fn h2(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("h2", attributes, children)
}

pub fn h3(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("h3", attributes, children)
}

pub fn h4(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("h4", attributes, children)
}

pub fn h5(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("h5", attributes, children)
}

pub fn h6(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("h6", attributes, children)
}

pub fn p(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("p", attributes, children)
}

pub fn div(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("div", attributes, children)
}

pub fn span(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("span", attributes, children)
}

pub fn a(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("a", attributes, children)
}

pub fn ul(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("ul", attributes, children)
}

pub fn ol(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("ol", attributes, children)
}

pub fn li(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("li", attributes, children)
}

pub fn dl(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("dl", attributes, children)
}

pub fn dt(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("dt", attributes, children)
}

pub fn dd(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("dd", attributes, children)
}

pub fn em(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("em", attributes, children)
}

pub fn strong(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("strong", attributes, children)
}

pub fn small(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("small", attributes, children)
}

pub fn code(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("code", attributes, children)
}

pub fn pre(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("pre", attributes, children)
}

pub fn kbd(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("kbd", attributes, children)
}

pub fn blockquote(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("blockquote", attributes, children)
}

pub fn q(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("q", attributes, children)
}

pub fn cite(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("cite", attributes, children)
}

pub fn time(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("time", attributes, children)
}

pub fn mark(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("mark", attributes, children)
}

pub fn abbr(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("abbr", attributes, children)
}

pub fn sub(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("sub", attributes, children)
}

pub fn sup(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("sup", attributes, children)
}

pub fn table(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("table", attributes, children)
}

pub fn thead(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("thead", attributes, children)
}

pub fn tbody(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("tbody", attributes, children)
}

pub fn tfoot(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("tfoot", attributes, children)
}

pub fn tr(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("tr", attributes, children)
}

pub fn th(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("th", attributes, children)
}

pub fn td(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("td", attributes, children)
}

pub fn caption(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("caption", attributes, children)
}

pub fn form(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("form", attributes, children)
}

pub fn label(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("label", attributes, children)
}

pub fn button(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("button", attributes, children)
}

pub fn select(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("select", attributes, children)
}

pub fn option(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("option", attributes, children)
}

pub fn textarea(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("textarea", attributes, children)
}

pub fn fieldset(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("fieldset", attributes, children)
}

pub fn legend(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("legend", attributes, children)
}

pub fn figure(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("figure", attributes, children)
}

pub fn figcaption(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("figcaption", attributes, children)
}

pub fn details(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("details", attributes, children)
}

pub fn summary(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("summary", attributes, children)
}

pub fn script(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("script", attributes, children)
}

pub fn style(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("style", attributes, children)
}

pub fn noscript(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("noscript", attributes, children)
}

pub fn template(attributes: List(Attribute), children: List(Node)) -> Node {
  plume.element("template", attributes, children)
}

pub fn meta(attributes: List(Attribute)) -> Node {
  plume.void("meta", attributes)
}

pub fn link(attributes: List(Attribute)) -> Node {
  plume.void("link", attributes)
}

pub fn br(attributes: List(Attribute)) -> Node {
  plume.void("br", attributes)
}

pub fn hr(attributes: List(Attribute)) -> Node {
  plume.void("hr", attributes)
}

pub fn img(attributes: List(Attribute)) -> Node {
  plume.void("img", attributes)
}

pub fn input(attributes: List(Attribute)) -> Node {
  plume.void("input", attributes)
}
