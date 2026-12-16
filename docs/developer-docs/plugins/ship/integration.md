# Integrating your plugin

Your plugin is [published](./publishing.md) at a URL.
Now users need to get it into their CoMPAS OpenSCD.

There are three ways, from quick to fully integrated:

| Way | Who does it | Who gets the plugin |
| --- | ----------- | ------------------- |
| **Add by URL** | Each user | Only this user, in this browser |
| **Add to the plugin list** | The distribution | All users of the distribution |
| **Bundle into the distribution** | The distribution | All users, also without internet |

## Add by URL

Any user can add a plugin to their CoMPAS, without a new release:

1. Open the menu and select **Plug-ins**.
1. Select **Add custom plug-in** and enter:
   * **Name**, shown as the tab or menu label
   * **Kind**: Editor, Menu or Validator
   * **URL** of the plugin file
   * **Position** in the menu (menu plugins only)
1. Enable the plugin.

CoMPAS stores the plugin in the browser's local storage.
It stays after a reload, but only in this browser.

Use this to try a plugin, or for plugins that only a few people need.

## Add to the plugin list

A distribution has a list of the plugins it offers.
Add your plugin to it, and every user sees it.

In CoMPAS OpenSCD the list is [`public/js/plugins.js`](https://github.com/com-pas/compas-open-scd/blob/main/public/js/plugins.js).
Add an entry with the URL of your plugin:

```{code-block} js
:caption: public/js/plugins.js

export const officialPlugins = [
  // ...
  {
    name: 'My Plugin',
    src: 'https://example.github.io/my-plugin/1.0.0/index.js',
    icon: 'extension',
    kind: 'editor',
    requireDoc: true,
    activeByDefault: true,
  },
];
```

The entry has these fields:

| Field | Meaning |
| ----- | ------- |
| `name` | The label of the tab or menu item. |
| `src` | The URL of the plugin's JavaScript module. |
| `kind` | `editor`, `menu` or `validator`. |
| `icon` | A [Material Icon](https://fonts.google.com/icons) name. |
| `activeByDefault` | The plugin is turned on when the user resets the plugins. |
| `requireDoc` | The plugin needs an open document. Without one, the tab is hidden and the menu item is disabled. |
| `position` | Menu plugins only: `top`, `middle` or `bottom` of the menu. |

The browser loads the plugin from your server at runtime.
If you [version your plugin](./publishing.md#3-version-it), point to one version, so a new release does not change the distribution without notice.

To add your plugin to CoMPAS OpenSCD itself, open a pull request in [com-pas/compas-open-scd](https://github.com/com-pas/compas-open-scd).

## Bundle into the distribution

A distribution can also copy the built plugin into its own build and serve it itself.
Then the plugin works without access to your server, for example in a **closed network**.

CoMPAS OpenSCD has two ways to do this:

* **[Remote plugins](#remote-plugins)** download the plugin from its URL. Use this when your plugin is hosted at a URL.
* **[Git submodule](#git-submodule)** copies the plugin from a branch of your repository that holds the built files.

Both put the plugin under `/external-plugins/`, and with both you add an entry to `public/js/plugins.js`.

### Remote plugins

1. **Download it.** Add the plugin to [`distribution/remote-plugins.json`](https://github.com/com-pas/compas-open-scd/blob/main/distribution/README.md).
   The build downloads it and puts it into the Docker image under `/external-plugins/`.

   ```{code-block} json
   :caption: distribution/remote-plugins.json
   
   {
     "plugins": [
       {
         "name": "My Plugin",
         "url": "https://example.github.io/my-plugin/1.0.0/index.js",
         "dest": "my-plugin/index.js",
         "sha256": "<64-character hash of the file>"
       }
     ]
   }
   ```

   Always set `sha256` for production: the build fails if the file changes.
   The README also explains how to download plugins from private repositories.

1. **Show it.** Add an entry to `public/js/plugins.js` with the local path:

   ```js
   {
     name: 'My Plugin',
     src: '/external-plugins/my-plugin/index.js',
     icon: 'extension',
     kind: 'editor',
     requireDoc: true,
     activeByDefault: true,
   }
   ```

The download does not change `plugins.js`. You need both steps.

### Git submodule

The distribution includes the plugin repository as a **Git submodule**.
CoMPAS OpenSCD does this for several plugins, such as the Publisher, in [`packages/external-plugins`](https://github.com/com-pas/compas-open-scd/tree/main/packages/external-plugins).
The distribution then chooses which commit of the plugin it uses.

The submodule does not point to the plugin's source code.
It points to a branch that holds the **built** plugin, usually `deploy` or `gh-pages`.
The distribution does not build the plugin: it copies the files.

1. **Add the submodule.** Point it to the branch with the built files:

   ```bash
   git submodule add -b deploy https://github.com/example/my-plugin packages/external-plugins/my-plugin
   ```

   This adds an entry to `.gitmodules`:

   ```{code-block} ini
   :caption: .gitmodules

   [submodule "packages/external-plugins/my-plugin"]
     path = packages/external-plugins/my-plugin
     url = https://github.com/example/my-plugin
     branch = deploy
   ```

1. **Copy it into the build.** `vite.config.ts` copies everything in `packages/external-plugins` to `dist/external-plugins`.
   You do not need to change it.
   The plugin is then served at `/external-plugins/my-plugin/`.

1. **Show it.** Add an entry to `public/js/plugins.js`, as above:

   ```js
   {
     name: 'My Plugin',
     src: '/external-plugins/my-plugin/my-plugin.js',
     icon: 'extension',
     kind: 'editor',
     requireDoc: true,
     activeByDefault: true,
   }
   ```

Anyone who builds the distribution must fetch the submodules first, with `git submodule update --init --recursive`.
The CI workflows do this with `submodules: 'true'` in the checkout step.

To move to a newer version of the plugin, update the submodule and commit the new commit:

```bash
git submodule update --remote packages/external-plugins/my-plugin
git add packages/external-plugins/my-plugin
git commit -m "chore: update my-plugin"
```

## See also

* [Publishing your plugin](./publishing.md)
* [Configure your distribution](../../deployment/index.md)
* [Plugins overview](../overview.md)

% TODO: link "Configure your distribution" to its page once written.
