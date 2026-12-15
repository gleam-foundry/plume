# Plume

Build HTML in Gleam so the code reads like the page it makes.

```gleam
import plume.{text}
import plume/attribute.{class, href}
import plume/html.{a, li, ul}

pub fn chapter_list(chapters: List(Chapter)) {
  ul([class("chapters")], [
    plume.each(chapters, fn(chapter) {
      li([], [a([href("/chapters/" <> chapter.slug)], [text(chapter.title)])])
    }),
  ])
}

plume.render(chapter_list(chapters))
```

- Text and attribute values are escaped for you. Use `plume.raw` only for
  HTML your program wrote itself.
- `plume.when`, `plume.each` and `plume.join` replace hand-made `case` and
  `string.join` code.
- Flag attributes such as `attribute.checked(is_done)` are left out when false.
- `plume.element` and `plume.attribute` cover any tag or attribute that has
  no helper.

Plume depends only on `gleam_stdlib` and is tested on Erlang and JavaScript:

```sh
gleam test --target erlang
gleam test --target javascript
```

The toolchain versions are in `.tool-versions` (asdf).

## License

MIT License - Copyright (c) 2026 Antonio Ognio

Made with ❤ from 🇵🇪. El Perú es clave 🔑.
