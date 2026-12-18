# Changing the document

A plugin never changes `doc` directly. It dispatches an **edit**, and CoMPAS OpenSCD applies it.
This gives you undo, redo and history capabilities out of the box. See [Editing the document](../core-concepts/editing.md) for why.

This page is an overview of what you can do, with a short example for each.

## Setup

Install [`@openscd/oscd-api`](https://www.npmjs.com/package/@openscd/oscd-api). It has the edit types and the `newEditEventV2` helper:

```bash
npm install @openscd/oscd-api
```

Dispatch every edit like this:

```ts
import { newEditEventV2 } from '@openscd/oscd-api';

this.dispatchEvent(newEditEventV2(edit));
```

:::{admonition} What the helper builds
:class: note
`newEditEventV2` creates an `oscd-edit-v2` event with `bubbles: true` and `composed: true`, so it leaves your plugin and reaches CoMPAS OpenSCD:

```js
new CustomEvent('oscd-edit-v2', {
  detail: { edit },
  bubbles: true,
  composed: true,
});
```
:::

## Edit types

| Type | Fields | What it does |
| ---- | ------ | ------------ |
| `Insert` | `parent`, `node`, `reference` | Inserts `node` into `parent` before `reference`. Moves `node` if it is already in the document. |
| `SetAttributes` | `element`, `attributes`, `attributesNS` | Sets or removes attributes. |
| `SetTextContent` | `element`, `textContent` | Replaces the content of an element with text. |
| `Remove` | `node` | Removes a node and its children. |
| `EditV2[]` | an array of edits | Applies several edits as one undo step. |

`EditV2` is the union of all of these.
There is no `type` field: CoMPAS OpenSCD knows the type from the fields.

## Insert

```ts
const ns = this.doc.documentElement.namespaceURI;
const bay = this.doc.createElementNS(ns, 'Bay');
bay.setAttribute('name', 'Q01');

this.dispatchEvent(
  newEditEventV2({ parent: voltageLevel, node: bay, reference: null }),
);
```

* `reference: null` adds the node at the end.
* Set `reference` to the element that must come **after** the new one.

:::{caution}
Create elements with `createElementNS` and the document's namespace.
`createElement` creates an element without the SCL namespace, and the file becomes invalid.
:::

## Move

There is no move edit. Use **Insert** with an element that is already in the document:
it is taken out of its old parent and inserted at the new place.

This moves bay `Q01` from voltage level `E1` to the end of voltage level `E2`:

```ts
const bay = this.doc.querySelector('VoltageLevel[name="E1"] > Bay[name="Q01"]');
const e2 = this.doc.querySelector('VoltageLevel[name="E2"]');

this.dispatchEvent(
  newEditEventV2({ parent: e2, node: bay, reference: null }),
);
```

`reference: null` puts the bay last. To put it before another element, pass that element as `reference`.
Undo moves the bay back to `E1`.

## Set attributes

```ts
this.dispatchEvent(
  newEditEventV2({
    element: ied,
    attributes: {
      name: 'IED2', // sets name="IED2"
      desc: null,   // removes the desc attribute
    },
  }),
);
```

A string value sets the attribute. `null` removes it. Attributes you leave out stay as they are.

Attributes from other namespaces, for example vendor extensions, go into `attributesNS`, grouped by namespace URI:

```ts
this.dispatchEvent(
  newEditEventV2({
    element: ied,
    attributesNS: { 'https://example.com/my-vendor': { 'myv:owner': 'Team A' } },
  }),
);
```

## Set text content

```ts
this.dispatchEvent(
  newEditEventV2({ element: val, textContent: 'direct-with-normal-security' }),
);
```

`textContent` replaces **all** children, including child elements. Use it only on elements that hold text, such as `Val` or `Text`.

## Remove

```ts
this.dispatchEvent(newEditEventV2({ node: bay }));
```

## Several edits in one step

Pass an array. The edits are applied in order and undone in **one** step:

```ts
this.dispatchEvent(
  newEditEventV2([
    { parent: voltageLevel, node: newBay, reference: null },
    { element: voltageLevel, attributes: { desc: 'Updated' } },
    { node: oldBay },
  ]),
);
```

Arrays may contain arrays, so you can build edits in small functions and combine them.
Dispatch one array per user action, not many single edits: otherwise the user must undo each one.

## Options

The second argument of `newEditEventV2` takes options:

| Option | What it does |
| ------ | ------------ |
| `title` | Names the undo step in the history, for example `'Remove bay Q01'`. |
| `squash` | Merges the edit into the previous one. Use it for changes in many small steps, such as typing in a text field. |

```ts
this.dispatchEvent(newEditEventV2({ node: bay }, { title: 'Remove bay Q01' }));

this.dispatchEvent(
  newEditEventV2({ element: ied, attributes: { desc } }, { squash: true }),
);
```

## See also

* [Editing the document](../core-concepts/editing.md): why plugins dispatch edits
* [Edit API](../reference/edit-api.md) (reference)
* [`@openscd/oscd-api`](https://github.com/openscd/oscd-api): edit types and helpers
* [Edit API v2 in open-scd](https://github.com/com-pas/open-scd/blob/main/docs/core-api/edit-api.md): full specification
