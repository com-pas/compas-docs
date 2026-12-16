# Publishing your plugin

Your plugin works locally. Now make it available to users.
This page shows how CoMPAS loads a plugin, and then how to **bundle**, **host** and **version** yours.

## How OpenSCD loads a plugin

A plugin is a **web component**, exported as the **default export** of a JavaScript module.
CoMPAS knows the plugin only by its **URL**. To load it, CoMPAS:

1. imports the module from the URL,
1. takes its default export, and
1. registers it as a custom element.

```js
// what OpenSCD does, simplified
const module = await import('https://example.com/my-plugin/1.0.0/index.js');
customElements.define(tag, module.default);
```

So publishing a plugin means: **make one file available at one URL.**
Everyone who knows the URL can add the plugin to CoMPAS.

## 1. Bundle it into one file

The browser loads the file as it is. It cannot resolve `import { LitElement } from 'lit'` or find your other source files.
So bundle the plugin and **all its dependencies** into **one ES module**.

The file name is up to you: `index.js` is common, but `my-plugin.js` works too.

With Vite, use library mode (see [Technology choices](../technology-choices.md)):

```{code-block} ts
:caption: vite.config.ts

export default defineConfig({
  build: {
    lib: { entry: 'src/my-plugin.ts', formats: ['es'], fileName: 'index' },
  },
});
```

```bash
npm run build   # creates dist/index.js
```

Check the result:

* **One file.** It does not import other `.js` files.
* **No bare imports.** It contains no `import ... from 'lit'` or similar. Everything is inside.
* **A default export.** The plugin class is the default export, and the file does not call `customElements.define` for it.

:::{admonition} Images and other assets
:class: tip
Inline small assets, such as icons, into the bundle.
If you need separate files, load them relative to the plugin with `new URL('./logo.svg', import.meta.url)`.
:::

## 2. Host it

Any web server works if it serves the file:

* over **HTTPS** (CoMPAS runs on HTTPS, and browsers block HTTP files there; only `localhost` is allowed), and
* with **CORS** enabled (`Access-Control-Allow-Origin`), because CoMPAS loads the file from another domain.

### GitHub Pages

Most OpenSCD plugins use [GitHub Pages](https://pages.github.com/). It is free, uses HTTPS and sends CORS headers.

Your plugin URL then looks like this:

```
https://<owner>.github.io/<repo>/index.js
```

## 3. Version it

OpenSCD does not require a URL scheme. You can choose any path.

A common approach is to publish **each version under its own path**:

```
https://<owner>.github.io/my-plugin/
├── 1.0.0/index.js
├── 1.1.0/index.js
└── 2.0.0/index.js
```

A distribution then uses one version, for example `.../my-plugin/1.1.0/index.js`.
It keeps working when you release a new version, and the distribution decides when to update.

Use [semantic versioning](https://semver.org/): a new major version means a breaking change.

### Publish with GitHub Actions

This workflow builds the plugin on each GitHub release and adds it to the `gh-pages` branch, in a folder named after the version:

```{code-block} yaml
:caption: .github/workflows/publish.yml

name: Publish
on:
  release:
    types: [published]

permissions:
  contents: write

jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: lts/*
      - run: npm ci
      - run: npm run build

      - name: Publish version
        uses: peaceiris/actions-gh-pages@v4
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./dist
          destination_dir: ${{ github.event.release.tag_name }}
          keep_files: true
```

In the repository settings, set **Pages → Source** to the `gh-pages` branch.

`keep_files: true` keeps the older versions.
If your tags start with `v` (for example `v1.0.0`), the folder is called `v1.0.0`.

## Alternative: Git submodule

A distribution can also include your plugin repository as a **Git submodule** and build it together with the distribution.
CoMPAS OpenSCD does this for some external plugins, such as the Publisher.

* The distribution chooses which commit of your plugin it uses.
* You do not need to host the file.
* The distribution must know how to build your plugin.

This is a decision of the distribution. See [Integrating your plugin](./integration.md).

## See also

* [Technology choices](../technology-choices.md)
* [Quick start](../../getting-started/quick-start.md): serve a plugin locally
