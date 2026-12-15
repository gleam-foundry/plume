//// Functions for common attributes. Values are escaped when rendered.

import gleam/int
import gleam/list
import gleam/string
import plume.{type Attribute}

pub fn id(value: String) -> Attribute {
  plume.attribute("id", value)
}

pub fn class(value: String) -> Attribute {
  plume.attribute("class", value)
}

/// The classes whose flag is true, in order; left out when none is.
///
/// ```gleam
/// classes([#("item", True), #("active", is_current)])
/// ```
pub fn classes(pairs: List(#(String, Bool))) -> Attribute {
  case
    list.filter_map(pairs, fn(pair) {
      case pair.1 {
        True -> Ok(pair.0)
        False -> Error(Nil)
      }
    })
  {
    [] -> plume.no_attribute()
    names -> class(string.join(names, " "))
  }
}

/// A link target. Plume escapes it but does not check it: build links from
/// your own paths, and check any link a person typed before you use it.
pub fn href(value: String) -> Attribute {
  plume.attribute("href", value)
}

pub fn src(value: String) -> Attribute {
  plume.attribute("src", value)
}

pub fn alt(value: String) -> Attribute {
  plume.attribute("alt", value)
}

pub fn title(value: String) -> Attribute {
  plume.attribute("title", value)
}

pub fn lang(value: String) -> Attribute {
  plume.attribute("lang", value)
}

pub fn rel(value: String) -> Attribute {
  plume.attribute("rel", value)
}

pub fn charset(value: String) -> Attribute {
  plume.attribute("charset", value)
}

pub fn content(value: String) -> Attribute {
  plume.attribute("content", value)
}

pub fn name(value: String) -> Attribute {
  plume.attribute("name", value)
}

pub fn value(value: String) -> Attribute {
  plume.attribute("value", value)
}

/// The `type` attribute; `type` is a reserved word in Gleam.
pub fn type_(value: String) -> Attribute {
  plume.attribute("type", value)
}

pub fn for(value: String) -> Attribute {
  plume.attribute("for", value)
}

pub fn placeholder(value: String) -> Attribute {
  plume.attribute("placeholder", value)
}

pub fn action(value: String) -> Attribute {
  plume.attribute("action", value)
}

pub fn method(value: String) -> Attribute {
  plume.attribute("method", value)
}

pub fn datetime(value: String) -> Attribute {
  plume.attribute("datetime", value)
}

pub fn rows(count: Int) -> Attribute {
  plume.attribute("rows", int.to_string(count))
}

pub fn colspan(count: Int) -> Attribute {
  plume.attribute("colspan", int.to_string(count))
}

/// `data-NAME="VALUE"`.
pub fn data(name: String, value: String) -> Attribute {
  plume.attribute("data-" <> name, value)
}

/// `aria-NAME="VALUE"`.
pub fn aria(name: String, value: String) -> Attribute {
  plume.attribute("aria-" <> name, value)
}

/// `checked` when `on` is true, else left out.
pub fn checked(on: Bool) -> Attribute {
  flag_when("checked", on)
}

/// `selected` when `on` is true, else left out.
pub fn selected(on: Bool) -> Attribute {
  flag_when("selected", on)
}

/// `disabled` when `on` is true, else left out.
pub fn disabled(on: Bool) -> Attribute {
  flag_when("disabled", on)
}

/// `required` when `on` is true, else left out.
pub fn required(on: Bool) -> Attribute {
  flag_when("required", on)
}

fn flag_when(name: String, on: Bool) -> Attribute {
  case on {
    True -> plume.flag(name)
    False -> plume.no_attribute()
  }
}
