# bloort

A small Blood library for interactive command-line questions.

## Layout

- `src/keys.blood`: terminal bytes to key presses (pure).
- `src/terminal.blood`: writing, reading keys, fitting text, terminal size.
- `src/confirm.blood`, `src/select.blood`: the public prompts.
- `src/*_tests.blood`: tests. `support_tests.blood` has the fake terminals.
- `examples/demo`: the program behind `make demo`.

## Conventions

- Everything in the repository is written in English.
- Run `make check`, `make test` and `make lint` before committing.
- Keep the library pure Blood: no FFI, no `unsafe`, no dependencies, and no
  capabilities beyond `.Stdio` and `.Tty`.
- Raw mode does not translate newlines: write `\r\n`.
- The terminal must be restored on every exit path (`defer`).
- The Blood version is pinned in `workspace.blood`, `Dockerfile` and
  `.github/workflows/ci.yml`. Update the three together, with the installer's
  commit and checksum.
