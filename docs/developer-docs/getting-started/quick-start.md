# Quick start: Hello plugin

In this quick start you build your first CoMPAS OpenSCD plugin and see it run.
It takes about 15 minutes.

## What you build

The plugin shows the name of the open SCL file and counts its IEDs.
It is an **editor plugin**, so it gets its own tab in CoMPAS OpenSCD.
For the other kinds, see [Plugin kinds](../plugins/plugin-kinds/index.md).

A plugin is a [web component](https://developer.mozilla.org/en-US/docs/Web/API/Web_components): a custom HTML element that you define in a JavaScript class.
CoMPAS OpenSCD adds your element to the page and gives it the open document.
You write it in plain JavaScript, with no build tool and no framework.

**Before you start:** [Set up your environment](./setup.md).

## 1. Create the plugin

Create a new folder:

```bash
mkdir hello-plugin
cd hello-plugin
```

Create a file `hello-plugin.js`:

```{code-block} js
:caption: hello-plugin.js

export default class HelloPlugin extends HTMLElement {
  #doc;
  #docVersion;

  // CoMPAS sets this to the open SCL document.
  set doc(value) {
    this.#doc = value;
    this.render();
  }

  // CoMPAS changes this value each time the document changes.
  set docVersion(value) {
    this.#docVersion = value;
    this.render();
  }

  // CoMPAS sets this to the name of the open file.
  docName = '';

  // Renders component when mounted to DOM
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

This is all a plugin needs:

* **A custom element.** The class extends `HTMLElement`.
* **A default export.** CoMPAS imports the file and registers the class as a custom element for you.
* **Properties.** CoMPAS sets these properties on your element:
  * `doc`: the open SCL document, as an `XMLDocument`.
  * `docName`: the name of the open file.
  * `docVersion`: a value that changes after every edit. Render again when it changes.

The [Plugin API](../reference/plugin-api.md) lists all properties a plugin can get.

:::{note}
Usually, production plugins use a library such as [Lit](https://lit.dev/).
The [Tutorial](../tutorial/index.md) shows how. Here we keep it simple for the quick start.
:::

## 2. Serve the plugin

CoMPAS OpenSCD loads the plugin from a URL.
Start a local web server in the plugin folder:

```bash
npx http-server -p 8888
```

Check that it works: open [http://localhost:8888/hello-plugin.js](http://localhost:8888/hello-plugin.js). You see your code.

CoMPAS OpenSCD loads the file as it is, so it must be one plain JavaScript module.

## 3. Add the plugin to CoMPAS OpenSCD

1. Open the CoMPAS OpenSCD that you started in [Set up your environment](./setup.md), for example [http://localhost:8080](http://localhost:8080).
1. Open the menu (the three lines at the top left).
1. Scroll down and select **Plug-ins**.
   The dialog lists all plugins. You can turn each one on or off.
1. Select **Add custom plug-in** at the bottom of the dialog.
1. Fill in the form:
   * **Name:** `Hello Plugin`
   * **Kind:** `Editor tab`
   * **URL:** `http://localhost:8888/hello-plugin.js`

   ![The "Add custom plug-in" dialog](./images/add-custom-plugin.png)
1. Select **ADD**.

:::{note}
Here you add the plugin manually by URL, which is the quick way to try it out.
Plugins can also be shipped with a CoMPAS OpenSCD distribution, so they are available for all users without this step.
See [Integrating your plugin](../plugins/integration.md).
:::

% TODO: check the link path once the Integration page is written.

## 4. See it run

1. Open an SCL file from the menu.
1. Select the **Hello** tab.

You see the file name and the number of IEDs. 🎉

## 5. Change the code

Edit `hello-plugin.js`, for example change the heading.
Reload the CoMPAS OpenSCD page to load the new version.

:::{tip}
If you do not see your change, the browser cached the old file.
Start the server with `-c-1` to turn off caching: `npx http-server --cors -c-1 -p 8888`.
:::

## Troubleshooting

| Problem | Solution |
| ------- | -------- |
| The tab does not show up or is empty. | Check that the plugin is enabled and its kind is *Editor tab*. Open the browser console (F12) and check that the URL is correct and the server is running. |
| CORS error in the console. | Start the server with `--cors`. |
| The plugin does not load in the online demo. | Use your local CoMPAS OpenSCD from [Set up your environment](./setup.md). The browser blocks a public website from loading a plugin from `localhost`. |
| The plugin shows old code. | Turn off caching (see the tip above) and reload. |

## What you learned

* A plugin is a web component with a default export.
* CoMPAS OpenSCD loads it from a URL and sets `doc`, `docName` and `docVersion`.
* The plugin renders again when `docVersion` changes.

Your plugin only reads the document.
In the Tutorial you build a plugin that changes it, with undo and redo.

## See also

* [Tutorial](../tutorial/index.md): build a plugin that changes the document.
* [How plugins work](../core-concepts/index.md)
* [Plugin kinds](../plugins/plugin-kinds/index.md)
* [Plugin API](../reference/plugin-api.md)

% TODO: check the links above once the pages are written.
