# Docs

These docs live in the [compas-docs](https://github.com/com-pas/compas-docs) repository.
Like any other change, a change to the docs goes through a [pull request](pull-requests.md).

## Edit a page

For a small change, such as a typo or a sentence that is not clear:

1. Click **Edit on GitHub** on the right of the page.
1. GitHub opens the page's Markdown file. If you have no write access, it creates a fork for you.
1. Make your change and click **Commit changes…**.
   Add a [`Signed-off-by` line](index.md#license-and-developer-certificate-of-origin) to the commit message.
1. Open the pull request.

:::{note}
GitHub's preview does not show Sphinx features such as cards, notes and diagrams.
They look broken there but work on the site.
:::

## Build the docs locally

For bigger changes, such as a new page or images, build the site on your computer.
You need Python 3.13 or newer and Make.

```sh
git clone https://github.com/com-pas/compas-docs.git
cd compas-docs
make install   # install the requirements into .venv
make start     # preview that reloads when you save
```

Before you open the pull request, run `make html`. It fails on any warning.

The [README](https://github.com/com-pas/compas-docs/blob/main/README.md) explains the structure of the site and how to add a page.

## Writing guidelines

Follow the [writing guidelines](https://github.com/com-pas/compas-docs/blob/main/WRITING.md).
In short:

* Short pages, plain language, one topic per page.
* Short sentences, active voice, talk to the reader as "you".
* One sentence per line in the Markdown file.
* End each page with a few **See also** links.

## Other documentation

* **Architecture:** the [CoMPAS architecture site](https://com-pas.github.io/compas-architecture/).
* **Roadmap and meeting notes:** the [LF Energy wiki](https://lf-energy.atlassian.net/wiki/spaces/SHP/pages/32538737/CoMPAS+Roadmap).
* **Each repository:** its own `README.md` and `DEVELOPMENT.md`.

## See also

* [Pull requests](pull-requests.md)
* [Styleguide](style-guide.md)
