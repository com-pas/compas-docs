# Plugin API

This page lists what CoMPAS OpenSCD gives a plugin and the events a plugin can send back.
For how it works, see [How plugins work](../core-concepts/how-plugins-work.md).

The base contract for editor plugins is defined in **`oscd-api`**:

* [OpenSCD API for plugins](https://github.com/openscd/oscd-api/blob/main/docs/plugin-api.md): properties, edit events and theming
* [`@openscd/oscd-api` type reference](https://openscd.github.io/oscd-api/): all types and helpers

This page adds what is specific to CoMPAS OpenSCD.

## Plugin

A plugin is a [web component](https://developer.mozilla.org/en-US/docs/Web/API/Web_components): a JavaScript module whose **default export** is a custom element class.

```js
export default class MyPlugin extends HTMLElement {}
```

CoMPAS OpenSCD registers the element itself. See [How plugins work](../core-concepts/how-plugins-work.md).

## Properties

CoMPAS OpenSCD sets these properties on every plugin element: editor, menu and validator.

| Property | Type | Meaning | Defined by |
| -------- | ---- | ------- | ---------- |
| `doc` | `XMLDocument` | The open SCL document. | oscd-api |
| `docName` | `string` | The file name of the open document. | oscd-api |
| `docVersion` | `unknown` | Changes after every edit. Render again when it changes. | oscd-api |
| `docs` | `Record<string, XMLDocument>` | All open documents, by name. | oscd-api |
| `editor` | `Transactor<EditV2>` | Applies edits and keeps the history. | oscd-api |
| `locale` | `string` | The language of the user interface, as an IETF language tag. | oscd-api |
| `pluginId` | `string` | The plugin's `src`. Validators use it as `validatorId`. | CoMPAS |
| `docId` | `string` | The ID of the document in the CoMPAS backend, if it was opened from there. | CoMPAS |
| `editCount` | `number` | The old name of `docVersion`. Use `docVersion`. | CoMPAS (legacy) |
| `nsdoc` | object | The loaded NSDoc files, with the descriptions of data objects and attributes. | CoMPAS |
| `plugins` | `Plugin[]` | The plugin list of the user. See [Plugin list](./plugin-list.md). | CoMPAS |
| `oscdApi` | `OscdApi` | The plugin state API. See [OSCD API](https://github.com/com-pas/compas-open-scd/blob/main/docs/core-api/oscd-api.md). | CoMPAS |
| `compasApi` | `CompasApi` | Access to CoMPAS data, such as the LNode library. | CoMPAS only |

## Plugin kinds

Menu and validator plugins have a method that CoMPAS OpenSCD calls. Editors have none.

### Editor

No method.
CoMPAS OpenSCD shows the element in a tab and sets `docVersion` after each edit.
See [Editor](../plugins/plugin-kinds/editor.md).

### Menu (CoMPAS only)

Implement `run()`:

```ts
run(): Promise<void> | void
```

CoMPAS OpenSCD calls it when the user selects the menu item. The element itself is never shown.
See [Menu](../plugins/plugin-kinds/menu.md).

### Validator (CoMPAS only)

Implement `validate()`:

```ts
validate(): Promise<void>
```

CoMPAS OpenSCD calls it after each edit and when the user runs the validation.
Report each problem with an [`issue` event](#issue-compas-only).
See [Validator](../plugins/plugin-kinds/validator.md).

## Events

A plugin tells CoMPAS OpenSCD what the user wants by dispatching a [custom event](https://developer.mozilla.org/en-US/docs/Web/API/CustomEvent).
Every event is dispatched the same way. Only the event name and the `detail` change:

```js
this.dispatchEvent(
  new CustomEvent('event-name', {
    detail: { /* fields of the event */ },
    bubbles: true,   // required
    composed: true,  // required: leaves the plugin's shadow DOM
  }),
);
```

| Event | What it does | Used by |
| ----- | ------------ | ------- |
| [`oscd-edit-v2`](#oscd-edit-v2) | Changes the document. | All kinds |
| [`oscd-open`](#oscd-open) | Opens a document. | All kinds |
| [`issue`](#issue-compas-only) | Reports a validation issue. **CoMPAS only.** | Validator |
| [`log`](#log-compas-only) | Adds an entry to the log. **CoMPAS only.** | All kinds |
| [`wizard`](#wizard-compas-only) | Opens a dialog that CoMPAS OpenSCD draws. **CoMPAS only.** | All kinds, mostly menu |

### `oscd-edit-v2`

Changes the document. CoMPAS OpenSCD applies the edit and adds it to the history.

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `edit` | `EditV2` | yes | The change. See [Edit API](./edit-api.md). |
| `title` | `string` | no | The name of the undo step in the history. |
| `squash` | `boolean` | no | Merge with the previous edit, so one undo reverts both. |
| `createHistoryEntry` | `boolean` | no | `false`: no entry in the history. **CoMPAS only.** |

```js
this.dispatchEvent(new CustomEvent('oscd-edit-v2', {
  detail: { edit, title: 'Rename IED' },
  bubbles: true,
  composed: true,
}));
```

### `oscd-open`

Opens a document and makes it the current `doc`.

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `doc` | `XMLDocument` | yes | The document to open. |
| `docName` | `string` | yes | Its file name. |

```js
this.dispatchEvent(new CustomEvent('oscd-open', {
  detail: { doc, docName: 'station.scd' },
  bubbles: true,
  composed: true,
}));
```

### `issue` (CoMPAS only)

Reports one validation issue. CoMPAS OpenSCD shows it in the diagnostics view.

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `validatorId` | `string` | yes | Set to `this.pluginId`. CoMPAS OpenSCD uses it to group and clear the issues of a validator. |
| `title` | `string` | yes | Short description of the issue. |
| `message` | `string` | no | More detail. |
| `element` | `Element` | no | The element that has the issue, so the user can find it. |

```js
this.dispatchEvent(new CustomEvent('issue', {
  detail: { validatorId: this.pluginId, title: 'IED has no name', element: ied },
  bubbles: true,
  composed: true,
}));
```

### `log` (CoMPAS only)

Adds an entry to the log and shows it to the user in a snackbar.

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `kind` | `string` | yes | `info`, `warning` or `error`. |
| `title` | `string` | yes | Short description. |
| `message` | `string` | no | More detail. |

```js
this.dispatchEvent(new CustomEvent('log', {
  detail: { kind: 'warning', title: 'No IEDs found' },
  bubbles: true,
  composed: true,
}));
```

### `wizard` (CoMPAS only)

Opens a dialog. You describe it with plain objects, and CoMPAS OpenSCD draws it.
Menu plugins use it to ask the user for input, because their own element is never shown.

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `wizard` | `() => WizardPage[]` or `null` | yes | A function that returns the pages of the dialog. `null` closes the open dialog. |
| `subwizard` | `boolean` | no | Open the dialog on top of the current one, instead of replacing it. |

```js
this.dispatchEvent(new CustomEvent('wizard', {
  detail: { wizard: () => [page] },
  bubbles: true,
  composed: true,
}));
```

A page has these fields:

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `title` | `string` | yes | The title of the dialog. |
| `content` | `WizardInput[]` | no | The inputs, as plain objects. See below. |
| `primary` | `{ icon, label, action }` | no | The main button. `action` gets the inputs in the order of `content` and returns edits or another wizard. |
| `secondary` | `{ icon, label, action }` | no | A second button. |

CoMPAS OpenSCD adds a **Close** button to every page.

An input has a `kind` (`TextField`, `Select` or `Checkbox`), a `label` and a start value `maybeValue`.
`TextField` also takes `required`, `pattern`, `minLength` and `maxLength`. CoMPAS OpenSCD checks them before it calls `action`.
`Select` takes the list `values`.

For an example, see [Opening a wizard](../plugins/plugin-kinds/menu.md#opening-a-wizard).

## Styling

CoMPAS OpenSCD sets the `--oscd-theme-*` CSS variables for plugins.
See [Styling](../plugins/styling.md).

## See also

* [How plugins work](../core-concepts/how-plugins-work.md)
* [Plugin kinds](../plugins/plugin-kinds/index.md)
* [Edit API](./edit-api.md)
* [Plugin list](./plugin-list.md)
