# Plugins

::::{grid} 1 2 2 2
:gutter: 3

:::{grid-item-card} Overview
:link: overview
:link-type: doc

CoMPAS OpenSCD has three kinds of plugins: **Editor**, **Menu** and **Validator**. All three are web components. The kind decides where …

:::

:::{grid-item-card} Plugin Kinds
:link: plugin-kinds/index
:link-type: doc

3 items

:::

:::{grid-item-card} Edits
:link: edits
:link-type: doc

A plugin **never changes `doc` directly**. It describes the change as an **edit** and dispatches it to the shell in an event. The shell …

:::

:::{grid-item-card} Styling
:link: styling
:link-type: doc

Every distribution of OpenSCD has its own brand: colors, fonts and corner radius. Users can also switch between light and dark mode. …

:::

:::{grid-item-card} Technology Choices
:link: technology-choices
:link-type: doc

A plugin is a web component. You can build it with any tool that produces one. This page shows what OpenSCD expects, and how to meet it …

:::

:::{grid-item-card} Storing Data
:link: storing-data
:link-type: doc

Plugins often need to remember something: a filter, a selected tab, user settings or a configuration that the whole team uses. Where you …

:::

:::{grid-item-card} Ship
:link: ship/index
:link-type: doc

2 items

:::

::::

```{toctree}
:hidden:
:maxdepth: 2

Overview <overview>
Plugin Kinds <plugin-kinds/index>
Edits <edits>
Styling <styling>
Technology Choices <technology-choices>
Storing Data <storing-data>
Ship <ship/index>
```
