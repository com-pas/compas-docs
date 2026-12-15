# Menu plugins

A menu plugin is an **item in the project menu**.
When the user clicks it, the plugin runs one action, for example import, export or save.

:::{note}
Menu plugins are supported only by CoMPAS OpenSCD, not by upstream OpenSCD.
:::

## How it works

* **You write** an `async run()` method.
* **CoMPAS OpenSCD calls it** when the user selects your menu item.
* **The user sees** a progress indicator until `run()` finishes. Your element itself is never shown.

## Minimal example

This menu plugin exports the names of all IEDs as a CSV file.

```{code-block} js
:caption: export-ieds.js

export default class ExportIeds extends HTMLElement {
  doc;
  docName = '';

  async run() {
    const names = [...this.doc.querySelectorAll(':root > IED')]
      .map((ied) => ied.getAttribute('name'));

    const csv = ['name', ...names].join('\n');
    const blob = new Blob([csv], { type: 'text/csv' });

    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = `${this.docName.replace(/\.\w+$/, '')}-ieds.csv`;
    link.click();
    URL.revokeObjectURL(link.href);
  }
}
```

## Configuration

This is the plugin's entry in the plugin list, `public/js/plugins.js` in CoMPAS OpenSCD.

```js
{
  name: 'Export IEDs',
  src: 'https://example.com/export-ieds.js',
  icon: 'download',
  kind: 'menu',
  requireDoc: true,
  position: 'middle',
  activeByDefault: true,
}
```

* `name` and `icon` label the menu item.
* `position` is `top`, `middle` or `bottom` of the menu.
  Items at `top` also appear on the start screen when no document is open, unless they are disabled.
* `requireDoc: true` disables the item while no document is open.

See [Integrating your plugin](../ship/integration.md) for all fields and how to add the entry.

## Opening a wizard

Your element is not shown, so a menu plugin that needs input shows a dialog.
It can do this without building one.
In `run()`, it dispatches a **`wizard` event** that describes the dialog, and the CoMPAS OpenSCD shell draws it.
The built-in *New project* plugin works this way.

```{code-block} js
:caption: hello-wizard.js

export default class HelloWizard extends HTMLElement {
  async run() {
    const page = {
      title: 'Hello',
      content: [
        { kind: 'TextField', label: 'name', maybeValue: 'World', required: true },
      ],
      primary: {
        icon: 'send',
        label: 'Greet',
        // Return the next wizard: the shell closes this one and opens it.
        action: (inputs) => [() => [{ title: `Hello, ${inputs[0].value}!` }]],
      },
    };
    this.dispatchEvent(new CustomEvent('wizard', {
      bubbles: true,
      composed: true,
      detail: { wizard: () => [page] },
    }));
  }
}
```

* **`detail.wizard`** is a function that returns the pages of the wizard.
* **`content`** lists the inputs as plain objects. `kind` is `TextField`, `Select` or `Checkbox`.
  The shell checks `required` before it calls `action`.
* **`primary.action`** runs when the user clicks the button. It gets the inputs in the same order as `content`.
  It returns edits or another wizard. Here it returns a wizard that shows the greeting.
* The shell adds a **Close** button to every page.
* `bubbles` and `composed` let the event reach the shell.

:::{note}
The `wizard` event is a feature of the CoMPAS OpenSCD shell, not of the OpenSCD plugin API.
:::

## Changing the document

An import plugin changes the document.
Like an editor, it dispatches an **edit event** and does not change `doc` directly.
See [Changing the document](../edits.md).

## Example plugins

The built-in menu plugins, such as *Open project*, *Save project* and *Import IEDs*, live in [open-scd: packages/plugins/src](https://github.com/com-pas/open-scd/tree/main/packages/plugins/src).

## See also

* [Plugins overview](../overview.md)
* [How plugins work](../../core-concepts/how-plugins-work.md)
* [Plugin API](../../reference/plugin-api.md) (reference)
