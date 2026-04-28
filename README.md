# my_docs

Documentation for my projects.

## Makefile

A Makefile has been added to simplify running apps using the `uv` command. By default it runs the `zensical` app. Usage examples:

- make run              # runs the default app (APP defaults to zensical)
- make run APP=foo      # run the app named "foo"
- make run APP=zensical UV=uv  # override the uv executable
- make dev              # run in dev mode (adds --reload)
- make install          # installs requirements.txt if present

The Makefile is at ./Makefile.
