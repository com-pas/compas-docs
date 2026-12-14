# CoMPAS Documentation

[![CII Best Practices](https://bestpractices.coreinfrastructure.org/projects/5925/badge)](https://bestpractices.coreinfrastructure.org/projects/5925)

Documentation for CoMPAS OpenSCD: for engineers who configure IEC 61850 systems, developers who build plugins, and everyone who contributes to CoMPAS.
It is built with [Sphinx](https://www.sphinx-doc.org/) and the [PyData Sphinx Theme](https://pydata-sphinx-theme.readthedocs.io/).
Pages are written in Markdown ([MyST](https://myst-parser.readthedocs.io/)).

## Prerequisites

- Python >=3.13
- Make

## Getting started

```sh
make install   # create .venv if needed and install requirements
make start     # live-reloading preview; opens in your browser
```

`make install` uses `python3.13` by default. To use another compatible interpreter, set `PYTHON` to python interpreter path, e.g.:

```sh
PYTHON=python3.13 make install
```

Run `make install` again after changing `requirements.txt`. To recreate the virtual environment from scratch, remove `.venv` and run `make install`.

Other targets:

```sh
make html     # one-off build into _build/html. Fails on any warnings
make clean    # remove the build output
```

## Structure

The site has four sections, one for each audience:

| Section        | Folder                 | For whom                           | What they do there                                  |
| -------------- | ---------------------- | ---------------------------------- | --------------------------------------------------- |
| Home           | `docs/index.md`        | Everyone                           | Learn what CoMPAS is and choose a path.             |
| User Guide     | `docs/user-guide/`     | Engineers at utilities and vendors | Configure IEC 61850 systems.                        |
| Developer Docs | `docs/developer-docs/` | Plugin developers and integrators  | Build plugins, use the backend APIs and run CoMPAS. |
| Contribute     | `docs/contribute/`     | Contributors and maintainers       | Change CoMPAS itself: core, plugins, backend, docs. |

Other files:

- `docs/conf.py`: Sphinx configuration
- `docs/_static/`: images

## Writing docs

1. Add a Markdown file in the folder of its section.
1. Add it to the `toctree` in the `index.md` of that folder, so it shows up in the navigation.
1. Check it with `make start`, then run `make html` before you open a pull request.

Follow the [writing guidelines](WRITING.md).

Reference:

- [MyST Markdown syntax](https://myst-parser.readthedocs.io/en/latest/syntax/typography.html):
  headings, links, cross-references, admonitions, tables
- [sphinx-design](https://sphinx-design.readthedocs.io/): grids, cards, tabs, buttons
- [Mermaid](https://mermaid.js.org/intro/): diagrams in ` ```{mermaid} ` blocks
- [PyData Sphinx Theme](https://pydata-sphinx-theme.readthedocs.io/en/stable/user_guide/index.html):
  layout and theme options
- [Sphinx](https://www.sphinx-doc.org/en/master/usage/index.html): toctrees and configuration
