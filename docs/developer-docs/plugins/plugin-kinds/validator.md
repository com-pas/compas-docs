# Validator plugins

A validator plugin **checks the document** and reports issues.
CoMPAS OpenSCD shows the issues in its diagnostics view.

:::{note}
Validator plugins are supported only by CoMPAS OpenSCD, not by upstream OpenSCD.
:::

Use a validator for rules that the user should always see, such as your company's naming or design rules.

## How it works

* **You write** an `async validate()` method that reports each issue with an `issue` event.
* **CoMPAS OpenSCD calls it** after every change to the document, and when the user runs validation manually.
* **The user sees** the issues in the diagnostics view. Before each run, CoMPAS OpenSCD clears your old issues.

## Minimal example

This validator checks that every IED name has at most 8 characters.

```{code-block} js
:caption: ied-name-length.js

export default class IedNameLength extends HTMLElement {
  doc;
  pluginId = '';

  async validate() {
    const tooLong = [...this.doc.querySelectorAll(':root > IED')]
      .filter((ied) => (ied.getAttribute('name') ?? '').length > 8);

    for (const ied of tooLong) {
      this.report({
        title: `IED name "${ied.getAttribute('name')}" is longer than 8 characters`,
        element: ied,
      });
    }

    if (tooLong.length === 0) {
      this.report({ title: 'All IED names are short enough' });
    }
  }

  report(issue) {
    this.dispatchEvent(
      new CustomEvent('issue', {
        detail: { validatorId: this.pluginId, ...issue },
        bubbles: true,
        composed: true,
      }),
    );
  }
}
```

## Configuration

This is the plugin's entry in the plugin list, `public/js/plugins.js` in CoMPAS OpenSCD.

```js
{
  name: 'IED name length',
  src: 'https://example.com/ied-name-length.js',
  icon: 'rule',
  kind: 'validator',
  activeByDefault: true,
}
```

* Validators have no `requireDoc` or `position`. CoMPAS OpenSCD runs them only when a document is open.

See [Integrating your plugin](../ship/integration.md) for all fields and how to add the entry.

## Reporting issues

Dispatch one `issue` event for each issue. The event detail has these fields:

| Field | Type | Meaning |
| ----- | ---- | ------- |
| `validatorId` | `string` | Set to `this.pluginId`. The shell sets `pluginId` to the plugin's `src`. It uses it to group and clear the issues. |
| `title` | `string` | Short description of the issue. |
| `message` | `string` (optional) | More detail, for example where the issue is. |
| `element` | `Element` (optional) | The element that has the issue. Set it so the user can find the issue. |

The event must bubble and be composed, so it leaves the plugin's shadow DOM.

In TypeScript, use the helper `newIssueEvent` from `@compas-oscd/core`:

```ts
import { newIssueEvent } from '@compas-oscd/core';

this.dispatchEvent(newIssueEvent({ validatorId: this.pluginId, title: 'IED has no name' }));
```

:::{caution}
`newIssueEvent` is part of the deprecated history API in `@compas-oscd/core`.
It is still the way the built-in validators report issues.
:::

% TODO: confirm the future replacement for issue reporting (oscd-api).

## Tips

* **Be fast.** Validators run after every change. A slow check makes the whole tool slow.
* **Report success.** When there are no problems, dispatch one issue with a success title, so the user sees that the check ran. The built-in validators do this.

## Example plugins

* [Validate Schema](https://github.com/com-pas/open-scd/blob/main/packages/plugins/src/validators/ValidateSchema.ts): checks the document against the SCL schema.
* [Validate Templates](https://github.com/com-pas/open-scd/tree/main/packages/plugins/src/validators): checks the data type templates.

## See also

* [Plugins overview](../overview.md)
* [How plugins work](../../core-concepts/how-plugins-work.md)
* [Plugin API](../../reference/plugin-api.md) (reference)
