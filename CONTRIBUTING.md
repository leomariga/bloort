# Contributing

Bug reports and ideas are welcome in the issues. For anything larger than a
small fix, open an issue first so we can agree on the approach.

## Working on the code

Only Docker is needed:

```sh
make build
make check test lint
make demo
```

`make lint` must report no findings, and new behavior needs a test.

The library stays pure Blood: no FFI, no `unsafe`, no dependencies, and no
capabilities beyond `.Stdio` and `.Tty`. Everything in the repository is written
in English.
