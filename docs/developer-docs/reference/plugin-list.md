# Plugin list

[`public/js/plugins.js`](https://github.com/com-pas/compas-open-scd/blob/main/public/js/plugins.js) defines the plugins that CoMPAS OpenSCD offers.

To add your plugin, see [Integrating your plugin](../plugins/ship/integration.md#add-to-the-plugin-list).

## Fields

| Field | Type | Required | Meaning |
| ----- | ---- | -------- | ------- |
| `name` | `string` | yes | The label of the tab or menu item. |
| `src` | `string` | yes | The URL of the plugin's JavaScript module. It also identifies the plugin: CoMPAS OpenSCD makes the tag name and `pluginId` from it. |
| `kind` | `'editor' \| 'menu' \| 'validator'` | yes | The [plugin kind](../plugins/plugin-kinds/index.md). |
| `activeByDefault` | `boolean` | yes | The plugin is turned on for new users and when the user resets the plugins. |
| `icon` | `string` | no | A [Material Icon](https://fonts.google.com/icons) name. |
| `requireDoc` | `boolean` | no | The plugin needs an open document. Without one, the tab is hidden and the menu item is disabled. |
| `position` | `'top' \| 'middle' \| 'bottom'` | menu only | Menu plugins: the group in the menu. A menu plugin without `position` is not shown. Other kinds ignore it. |

## Examples

```{code-block} js
:caption: public/js/plugins.js

export const officialPlugins = [
  {
    name: 'IED List',
    src: 'https://example.com/ied-list.js',
    icon: 'list',
    kind: 'editor',
    requireDoc: true,
    activeByDefault: true,
  },
  {
    name: 'Export IED names',
    src: 'https://example.com/export-ied-names.js',
    icon: 'download',
    kind: 'menu',
    position: 'middle',
    requireDoc: true,
    activeByDefault: true,
  },
  {
    name: 'IED name length',
    src: 'https://example.com/ied-name-length.js',
    icon: 'rule',
    kind: 'validator',
    activeByDefault: true,
  },
];
```

## See also

* [Integrating your plugin](../plugins/ship/integration.md)
* [How plugins work](../core-concepts/how-plugins-work.md)
* [Plugin API](./plugin-api.md)
