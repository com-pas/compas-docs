# Quick start: Hello plugin

Build the smallest plugin that shows something in CoMPAS OpenSCD.
It shows the name of the open `SCD` file and counts its `IEDs`.

This takes about 15 minutes. You need no build tool and no framework.

**Before you start:** [Set up your environment](./setup.md).

## 1. Create the plugin

Create a new folder:

```bash
mkdir hello-plugin
cd hello-plugin
```

Create a file `hello-plugin.js`. Choose plain JavaScript or [Lit 3](https://lit.dev/):

::::{tab-set}
:sync-group: framework

:::{tab-item} JavaScript
:sync: js

```{code-block} js
:caption: hello-plugin.js

export default class HelloPlugin extends HTMLElement {
  #doc;
  #docVersion;

  // OpenSCD sets this to the open SCL document.
  set doc(value) {
    this.#doc = value;
    this.render();
  }
  get doc() {
    return this.#doc;
  }

  // OpenSCD changes this value each time the document changes.
  set docVersion(value) {
    this.#docVersion = value;
    this.render();
  }
  get docVersion() {
    return this.#docVersion;
  }

  // CoMPAS OpenSCD calls the same counter editCount.
  set editCount(value) {
    this.docVersion = value;
  }

  // OpenSCD sets this to the name of the open file.
  docName = '';

  connectedCallback() {
    this.render();
  }

  render() {
    if (!this.#doc) {
      this.innerHTML = '<p>Hello! Open an SCL file to start.</p>';
      return;
    }
    const ieds = this.#doc.querySelectorAll(':root > IED').length;
    this.innerHTML = `
      <h2>Hello, ${this.docName}!</h2>
      <p>This file has <strong>${ieds}</strong> IEDs.</p>
    `;
  }
}
```

:::

:::{tab-item} Lit 3
:sync: lit

```{code-block} js
:caption: hello-plugin.js

import { LitElement, html } from 'https://cdn.jsdelivr.net/gh/lit/dist@3/core/lit-core.min.js';

export default class HelloPlugin extends LitElement {
  static properties = {
    // OpenSCD sets this to the open SCL document.
    doc: { attribute: false },
    // OpenSCD sets this to the name of the open file.
    docName: { type: String },
    // OpenSCD changes this value each time the document changes.
    docVersion: { attribute: false },
  };

  constructor() {
    super();
    // Set defaults here, not as class fields: class fields would hide
    // the reactive properties that Lit creates.
    this.docName = '';
  }

  // CoMPAS OpenSCD calls the same counter editCount.
  set editCount(value) {
    this.docVersion = value;
  }

  render() {
    if (!this.doc) {
      return html`<p>Hello! Open an SCL file to start.</p>`;
    }
    const ieds = this.doc.querySelectorAll(':root > IED').length;
    return html`
      <h2>Hello, ${this.docName}!</h2>
      <p>This file has <strong>${ieds}</strong> IEDs.</p>
    `;
  }
}
```

Lit renders again by itself when a property in `static properties` changes.
The file imports Lit from a CDN, so you still need no build tool.

:::

::::

This is all a plugin needs:

* **A custom element.** The class extends `HTMLElement` (`LitElement` extends it too).
* **A default export.** OpenSCD imports the file and registers the class as a custom element for you.
* **Properties.** OpenSCD sets `doc`, `docName` and `docVersion`. The plugin renders again when they change.

:::{note}
Production plugins use a library such as [Lit](https://lit.dev/) and TypeScript.
The [Tutorial](../tutorial/index.md) shows how. Here we keep it plain.
:::

## 2. Serve the plugin

CoMPAS OpenSCD loads the plugin from a URL.
Start a local web server in the plugin folder:

```bash
npx http-server --cors -p 8080
```

`--cors` lets OpenSCD load the file from another origin.

Check that it works: open [http://localhost:8080/hello-plugin.js](http://localhost:8080/hello-plugin.js). You see your code.

### What the file must look like

`http-server` sends the file to the browser as it is. Nothing compiles or bundles it.
OpenSCD loads it with `import()`, so the browser must be able to run the file directly:

* **An ES module.** Use `export default`, not `module.exports` or `require()`.
* **Plain JavaScript.** No TypeScript, no JSX. The browser runs only JavaScript.
* **Imports by URL or relative path only.** The browser does not know where your
  npm packages are, so a bare import such as `import { LitElement } from 'lit'` fails.
  Use a full URL, as the Lit example does, or a relative path such as `./utils.js`.
  Write the file extension: `./utils.js`, not `./utils`.
* **A `.js` file extension.** The server then sends it with a JavaScript MIME type.
  The browser refuses to run a module with another type.

Do you want TypeScript or npm packages? Then build the plugin into one JavaScript file
first, and serve that file. The [Tutorial](../tutorial/index.md) shows how.

## 3. Add the plugin to CoMPAS OpenSCD

1. Open OpenSCD, for example the [demo](https://demo.compas.energy/).
1. Open the menu (the three lines at the top left).
1. Scroll down and select **Extensions**.
1. Add a custom extension from a URL:
   * **Name:** `Hello`
   * **Kind:** Editor
   * **URL:** `http://localhost:8080/hello-plugin.js`
1. Enable the extension and close the dialog.

{/* TODO: check the exact labels in the "add extension" dialog and add a screenshot. */}

## 4. See it run

1. Open an SCL file from the menu.
1. Select the **Hello** tab.

You see the file name and the number of IEDs. 🎉

Change the file in another editor, for example add an IED.
Go back to the **Hello** tab: the count is updated.
This works because OpenSCD changes `docVersion` after every edit.
CoMPAS OpenSCD calls this property `editCount`, so the plugin listens to both.

{/* TODO: align on one name (docVersion from oscd-api) once CoMPAS OpenSCD supports it. */}


## 5. Change the code

Edit `hello-plugin.js`, for example change the heading.
Reload the CoMPAS OpenSCD page to load the new version.

:::{tip}
If you do not see your change, the browser cached the old file.
Start the server with `-c-1` to turn off caching: `npx http-server --cors -c-1 -p 8080`.
:::

## Troubleshooting

| Problem | Solution |
| ------- | -------- |
| The tab does not show up. | Check that the extension is enabled and that its kind is *Editor*. |
| The tab is empty or shows an error. | Open the browser console (F12). Check that the URL is correct and the server is running. |
| CORS error in the console. | Start the server with `--cors`. |
| `Failed to resolve module specifier` in the console. | The file has a bare import such as `'lit'`. Import from a full URL or a relative path (see [What the file must look like](#what-the-file-must-look-like)). |
| `Unexpected token` or `Cannot use import statement` in the console. | The file is TypeScript or not an ES module. Serve plain JavaScript with `export default`. |
| The plugin shows old code. | Turn off caching (see the tip above) and reload. |

## What you learned

* A plugin is a web component with a default export.
* OpenSCD loads it from a URL and sets `doc`, `docName` and `docVersion`.
* The plugin renders again when `docVersion` changes.

Your plugin only reads the document.
In the Tutorial you build a plugin that changes it, with undo and redo.

## See also

* [How plugins work](../core-concepts/index.md) {/* TODO: link to page once written */}
* [Plugin kinds](../plugins/plugin-kinds/index.md) {/* TODO: link to page once written */}
* [Plugin API](https://github.com/openscd/oscd-api/blob/main/docs/plugin-api.md) (current source, moves to Reference)
