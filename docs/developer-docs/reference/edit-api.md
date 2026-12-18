# Edit API

A plugin changes the document by dispatching an `oscd-edit-v2` event.
CoMPAS OpenSCD applies the edit and adds it to the history, so undo and redo work.

* For why it works this way, see [Editing the document](../core-concepts/editing.md).
* For what each edit does, with examples, see [Changing the document](../plugins/edits.md).

The Edit API is defined in **`oscd-api`**, which all OpenSCD distributions share:

* [Edit events in the OpenSCD API](https://github.com/openscd/oscd-api/blob/main/docs/plugin-api.md#editeventv2): the full definition
* [`@openscd/oscd-api` type reference](https://openscd.github.io/oscd-api/): all types and helpers

## Event

```ts
function newEditEventV2<E extends EditV2>(
  edit: E,
  options?: EditEventOptionsV2,
): EditEventV2<E>;

type EditEventOptionsV2 = {
  title?: string;
  squash?: boolean;
  createHistoryEntry?: boolean; // CoMPAS only
};

type EditEventV2<E extends EditV2 = EditV2> = CustomEvent<
  EditEventOptionsV2 & { edit: E }
>;
```

The event type is `oscd-edit-v2`. The helper sets `bubbles: true` and `composed: true`.

`createHistoryEntry: false` applies the edit without an entry in the history.
It is not part of `oscd-api`.

## Edit types

```ts
type EditV2 = Insert | SetAttributes | SetTextContent | Remove | EditV2[];

/** Intent to `parent.insertBefore(node, reference)` */
type Insert = {
  parent: Node;
  node: Node;
  reference: Node | null;
};

/** Intent to remove a `node` from the `doc` */
type Remove = {
  node: Node;
};

/** Intent to set the `textContent` of `element` */
type SetTextContent = {
  element: Element;
  textContent: string;
};

/** Intent to set or remove (if `null`) `attributes`(-`NS`) on `element` */
type SetAttributes = {
  element: Element;
  attributes?: Partial<Record<string, string | null>>;
  attributesNS?: Partial<Record<string, Partial<Record<string, string | null>>>>;
};
```

There is no `type` field. CoMPAS OpenSCD tells the edits apart by their fields.

| Edit | What it does |
| ---- | ------------ |
| `Insert` | Inserts `node` into `parent` before `reference`. `reference: null` inserts at the end. `reference` must be a child of `parent`. If `node` is already in the document, it moves. |
| `Remove` | Removes `node` and all its children. |
| `SetAttributes` | Sets each attribute to its value. `null` removes the attribute. Attributes you leave out stay as they are. `attributesNS` groups attributes by namespace URI. |
| `SetTextContent` | Replaces **all** children of `element`, including child elements, with the text. |
| `EditV2[]` | Applies the edits in order, as one undo step. Arrays may contain arrays. |

Import the types from `@openscd/oscd-api`, and the helper `newEditEventV2` from `@openscd/oscd-api/utils.js`.
The second also has type guards: `isInsert`, `isRemove`, `isSetAttributes`, `isSetTextContent`, `isComplexEditV2` and `isEditV2`.

## See also

* [Changing the document](../plugins/edits.md)
* [Editing the document](../core-concepts/editing.md)
* [Plugin API](./plugin-api.md)
