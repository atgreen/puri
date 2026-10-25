# EGCL support

URI parsing, component access and relative URI merging use the portable implementation.

With dependencies discoverable by ASDF, run:

```sh
egcl --no-init --load tests/egcl-smoke.lisp
```

The smoke test selects this checkout before inherited ASDF configuration.
