# my_docs

Documentation for my projects.

## Makefile

A Makefile has been added to simplify running apps using the `uv` command. By default it runs the
`zensical` app. Usage examples:

- make run # runs the default app (APP defaults to zensical)
- make run APP=foo # run the app named "foo"
- make run APP=zensical UV=uv # override the uv executable
- make dev # run in dev mode (adds --reload)
- make install # installs requirements.txt if present

The Makefile is at ./Makefile.

## Pre-Commit Hooks

This project uses pre-commit hooks to ensure that all code or documentation is formatted correctly.

Especially for markdown documents, we use mdformat to format the code.

note: to force linting of all md files, run: `uv run pre-commit run mdformat --all-files`

## Contributing

Contributions are welcome! Please read the [CONTRIBUTING.md](CONTRIBUTING.md) for details on how to
contribute to this project.
