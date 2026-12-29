# Contributing

1. Install Blood `0.0.25` and Clang 16+.
2. Keep `pkg/pdf` strictly pure (`caps: []`). Filesystem access stays in `pkg/store`, and networking/MCP stdio stay in `pkg/server`.
3. Never commit compiled binaries (`*.exe`) or temporary test PDFs.
4. Verify before submitting a pull request:

```sh
blood check
blood lint
blood test
blood build bloodpdf.main -o bloodpdf.exe
```

`blood lint` must report `0 lint findings`.
