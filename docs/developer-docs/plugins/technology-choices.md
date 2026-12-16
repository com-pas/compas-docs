# Technology choices

A plugin is simply a web component. You can build it with any tool that produces one.
This page shows what CoMPAS expects, and how to meet it with Lit, plain JavaScript, Vue or Svelte.

## What OpenSCD expects

Whatever tool you use, the result must follow these rules:

1. **One JavaScript module.** CoMPAS loads one file by URL, such as `index.js`. Bundle all dependencies into it. Bare imports such as `import 'lit'` do not work in the browser.
1. **A default export.** The module's default export is the custom element class.
1. **Don't register the plugin yourself.** CoMPAS calls `customElements.define` with its own tag name. Do not call it for the plugin element.
1. **Properties, not attributes.** CoMPAS sets `doc`, `editor` and the others as JavaScript properties. `doc` is an object, so it cannot be an attribute.

## Which one to choose

| Tool | When to use it |
| ---- | -------------- |
| **Lit** (recommended) | Most plugins. OpenSCD and the CoMPAS plugins use it, so you find the most examples and help. |
| **Plain JavaScript** (no framework) | Very small plugins, such as the [Quick start](../getting-started/quick-start.md). |
| **Vue, Svelte, others** | Your team already knows the framework. Expect more setup. |

## Lit

[Lit](https://lit.dev/) is a small library for web components. Use it with TypeScript and [Vite](https://vite.dev/).

```{code-block} ts
:caption: src/my-plugin.ts

import { LitElement, html } from 'lit';
import { property } from 'lit/decorators.js';

export default class MyPlugin extends LitElement {
  @property({ attribute: false }) doc?: XMLDocument;
  @property() docName = '';
  @property({ attribute: false }) docVersion: unknown;
  // ... more properties as defined in PluginAPI

  render() {
    const ieds = this.doc?.querySelectorAll(':root > IED').length ?? 0;
    return html`<h2>${this.docName}</h2><p>${ieds} IEDs</p>`;
  }
}
```

Note that there is no `@customElement(...)` decorator: CoMPAS registers the element.

Build one ES module with Vite in library mode:

```{code-block} ts
:caption: vite.config.ts

import { defineConfig } from 'vite';

export default defineConfig({
  build: {
    lib: { entry: 'src/my-plugin.ts', formats: ['es'], fileName: 'index' },
  },
  resolve: {
    dedupe: ['lit', 'lit-html', 'lit-element', '@lit/reactive-element'],
  },
});
```

`dedupe` makes sure the bundle contains only one copy of Lit, even if a dependency brings an older one.

For Lit decorators, set these options in `tsconfig.json`:

```json
{
  "compilerOptions": {
    "experimentalDecorators": true,
    "useDefineForClassFields": false
  }
}
```

**Example:** the [Publisher plugin](https://github.com/com-pas/oscd-plugins/tree/main/apps/oscd-publisher) in `com-pas/oscd-plugins` uses Lit, TypeScript and Vite.

To use UI components such as Material Web, see [UI components](./styling.md#ui-components).

## Plain JavaScript

Extend `HTMLElement` and default-export the class. No build step is needed.
See the [Quick start](../getting-started/quick-start.md) for a full example.

## Vue

Vue can turn a component into a custom element with `defineCustomElement`.
Default-export the result instead of registering it:

```{code-block} ts
:caption: src/main.ts

import { defineCustomElement } from 'vue';
import MyPlugin from './MyPlugin.ce.vue';

export default defineCustomElement(MyPlugin);
```

Declare `doc`, `docName` and the other properties as props of the component.
Bundle with Vite in library mode, as for Lit.

## Svelte

Svelte can compile a component to a custom element (`customElement: true`).
Default-export the element class, and do not set a tag name, so that OpenSCD can register it.

## Other libraries

* **Bundle everything.** The shell does not provide Lit, Material Web or any other library to plugins.
* **Keep the bundle small.** Every plugin is downloaded by every user who enables it.
* **XML helpers.** Use the browser's DOM API (`querySelector`, `createElementNS`) on `doc`. No XML library is needed for most plugins.

## See also

* [Styling your plugin](./styling.md)
* [Cross-framework web components](https://github.com/com-pas/cross-framework-web-components): Lit components used in Vue
* [com-pas/oscd-plugins](https://github.com/com-pas/oscd-plugins): monorepo with CoMPAS plugins and dev notes
