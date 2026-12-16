# Overview

A plugin adds a feature to CoMPAS OpenSCD.
Almost everything you see in CoMPAS OpenSCD is a plugin: each editor tab, and menu items such as *Open project* or *Save project*.
Your own plugins work the same way as the built-in ones.

## What a plugin is

A plugin is a [web component](https://developer.mozilla.org/en-US/docs/Web/API/Web_components): a custom HTML element in a JavaScript module.
CoMPAS OpenSCD gives it the open document, and the plugin dispatches its changes as [edit events](../core-concepts/editing.md).
[How plugins work](../core-concepts/how-plugins-work.md) explains the details.

## The three kinds

The kind decides where CoMPAS OpenSCD shows the plugin and when it calls it.

| Kind | What you write | When it runs | Where the user sees it |
| ---- | -------------- | ------------ | ---------------------- |
| **Editor** | An element that renders | While its tab is open | A tab in the main window |
| **Menu** | An `async run()` method | When the user selects the menu item | An item in the menu |
| **Validator** | An `async validate()` method | After every change to the document, or manually | Issues in the diagnostics view |

To choose, ask what the user does with your feature:

* **The user works with the document for a while** → **Editor.**
  Example: view and edit the data flow between IEDs.
* **The user triggers one action and is done** → **Menu.**
  Example: import an ICD file or export a report.
* **The user wants to know if the document is correct** → **Validator.**
  Example: check your company's naming rules.

[Plugin kinds](./plugin-kinds/index.md) explains each kind with a minimal example.

## How a plugin gets into CoMPAS OpenSCD

CoMPAS OpenSCD keeps a **plugin list**.
Each entry says where to load the plugin from (`src`), what kind it is (`kind`) and how to show it (`name`, `icon`).
The **Plug-ins** dialog in the menu shows this list, and users can turn each plugin on or off there.

There are two ways to add an entry:

* **Manually by URL.** A user adds the plugin in the **Plug-ins** dialog with **Add custom plug-in**.
  It is then available only to this user, in this browser.
  The [Quick start](../getting-started/quick-start.md) does this.
* **In a distribution.** The distribution adds the plugin to its plugin list.
  It is then available to all users.
  See [Integrating your plugin](./ship/integration.md).

## Real plugins to learn from

| Kind | Plugin | Source |
| ---- | ------ | ------ |
| Editor | Publisher: edit GOOSE, report and SMV control blocks | [com-pas/oscd-publisher](https://github.com/com-pas/oscd-publisher) |
| Editor | Bay template editor | [com-pas/oscd-bay-template-editor](https://github.com/com-pas/oscd-bay-template-editor) |
| Menu | Built-in menu plugins, such as *Save project* | [open-scd: packages/plugins/src/menu](https://github.com/com-pas/open-scd/tree/main/packages/plugins/src/menu) |
| Validator | Validate Schema | [open-scd: ValidateSchema.ts](https://github.com/com-pas/open-scd/blob/main/packages/plugins/src/validators/ValidateSchema.ts) |

The plugin list of CoMPAS OpenSCD is in [`public/js/plugins.js`](https://github.com/com-pas/compas-open-scd/blob/main/public/js/plugins.js).

## See also

* [Quick start: Hello plugin](../getting-started/quick-start.md)
* [How plugins work](../core-concepts/how-plugins-work.md)
* [Plugin kinds](./plugin-kinds/index.md)
* [Integrating your plugin](./ship/integration.md)
* [Plugin API](../reference/plugin-api.md)
