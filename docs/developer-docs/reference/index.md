# Reference

Look up the exact properties, events, fields and endpoints.
Many APIs are defined in other repositories. These pages sum them up and link to the source, which is always up to date.

::::{grid} 1 2 2 2
:gutter: 3

:::{grid-item-card} Plugin API
:link: plugin-api
:link-type: doc

The **properties** a plugin gets, the **methods** CoMPAS OpenSCD calls and the **events** a plugin can dispatch.

:::

:::{grid-item-card} Edit API
:link: edit-api
:link-type: doc

The `oscd-edit-v2` **event** and the **edit types** that change the document.

:::

:::{grid-item-card} Plugin List
:link: plugin-list
:link-type: doc

The **fields** of a plugin entry in `plugins.js`.

:::

:::{grid-item-card} Backend APIs
:link: backend-apis
:link-type: doc

The **REST APIs** of the CoMPAS backend services, with links to their OpenAPI files. *CoMPAS only.*

:::

::::

```{toctree}
:hidden:
:maxdepth: 2

Plugin API <plugin-api>
Edit API <edit-api>
Plugin List <plugin-list>
Backend APIs <backend-apis>
```
