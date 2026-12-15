# Editor plugins

An editor plugin is shown as a **tab** in the main window.
It usually displays a part of the `SCL` document and lets the user change it.
Most plugins are editors.

## How it works

* **You write** an element that renders the UI.
* **CoMPAS OpenSCD shows it** when the user opens your tab, and sets `docVersion` after every change to the document.
* **The user sees** your element in the tab. Render again when `docVersion` changes, and keep it fast.

## Minimal example

This editor lists all IEDs in the document.

```{code-block} js
:caption: ied-list.js

export default class IedList extends HTMLElement {
  #doc;

  set doc(value) {
    this.#doc = value;
    this.render();
  }
  get doc() {
    return this.#doc;
  }

  // Changes after each edit, so the list stays up to date.
  set docVersion(_) { this.render(); }

  connectedCallback() {
    this.render();
  }

  render() {
    const ieds = [...(this.#doc?.querySelectorAll(':root > IED') ?? [])];
    this.innerHTML = `
      <h2>IEDs (${ieds.length})</h2>
      <ul>
        ${ieds.map((ied) => `<li>${ied.getAttribute('name')}</li>`).join('')}
      </ul>
    `;
  }
}
```

## Configuration

This is the plugin's entry in the plugin list, `public/js/plugins.js` in CoMPAS OpenSCD.

```js
{
  name: 'IED List',
  src: 'https://example.com/ied-list.js',
  icon: 'list',
  kind: 'editor',
  requireDoc: true,
  activeByDefault: true,
}
```

* `name` and `icon` label the tab.
* `requireDoc: true` hides the tab while no document is open.

See [Integrating your plugin](../ship/integration.md) for all fields and how to add the entry.

## Changing the document

An editor never changes `doc` directly.
It dispatches an **edit event** to the shell. The shell applies the change, so undo and redo work.

See [Changing the document](../edits.md) for recipes.

## Styling

Use the `--oscd-theme-*` CSS variables so the plugin fits every brand and dark mode.
See [Styling](../styling.md).

## Example plugins

* [com-pas/oscd-publisher](https://github.com/com-pas/oscd-publisher): edit GOOSE, report and SMV control blocks.
* [com-pas/oscd-bay-template-editor](https://github.com/com-pas/oscd-bay-template-editor): edit bay templates.

## See also

* [Plugins overview](../overview.md)
* [How plugins work](../../core-concepts/how-plugins-work.md)
* [Editing the document](../../core-concepts/editing.md)
* [Edit API](../../reference/edit-api.md) (reference)
