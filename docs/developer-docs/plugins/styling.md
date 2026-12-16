# Styling your plugin

Every distribution of CoMPAS OpenSCD has its own brand: colors, fonts and corner radius.
Users can also switch between light and dark mode.
Your plugin should fit all of them **without any change**.

The rule is simple: **never hardcode colors or fonts. Use the theme variables.**

## The theme variables

The distribution sets the `--oscd-theme-*` CSS variables.
They are the contract between the distribution and your plugin.
The contract is defined in [OpenSCD theming](https://github.com/openscd/oscd-api/blob/main/docs/theming.md) in `oscd-api`.

### Colors

OpenSCD uses the [Solarized](https://ethanschoonover.com/solarized/) palette.

| Variable | Use it for |
| -------- | ---------- |
| `--oscd-theme-base03` … `--oscd-theme-base3` | Backgrounds, surfaces and text. 8 steps from dark to light. They switch in dark mode. |
| `--oscd-theme-primary` | Main actions, selected states and highlights. |
| `--oscd-theme-secondary` | Secondary actions and less prominent highlights. |
| `--oscd-theme-error` | Errors, destructive actions and invalid states. |

CoMPAS OpenSCD also sets these variables. They are **not** part of the `oscd-api` contract, so other distributions may not set them:

| Variable | Use it for |
| -------- | ---------- |
| `--oscd-theme-warning` | Warnings. |
| `--oscd-theme-yellow`, `-orange`, `-red`, `-magenta`, `-violet`, `-blue`, `-cyan`, `-green` | Accent colors, for example in diagrams. Fixed hues. |

### Fonts and shape

| Variable | Use it for |
| -------- | ---------- |
| `--oscd-theme-text-font` | Normal text. |
| `--oscd-theme-text-font-mono` | Code and IDs. |
| `--oscd-theme-icon-font` | Icons. |
| `--oscd-theme-shape` | Base corner radius, for example `8px`. |

## Quick start

Map the theme variables to your **own** variables once, at the root of your plugin.
Always give a fallback: a distribution does not have to set every variable.

```css
:host {
  --my-plugin-primary: var(--oscd-theme-primary, #2aa198);
  --my-plugin-error: var(--oscd-theme-error, #dc322f);
  --my-plugin-surface: var(--oscd-theme-base3, #fdf6e3);
  --my-plugin-text: var(--oscd-theme-base00, #657b83);
  --my-plugin-font: var(--oscd-theme-text-font, 'Roboto');
  --my-plugin-shape: var(--oscd-theme-shape, 8px);
}
```

Then use only your own variables in the rest of the plugin:

```css
.card {
  background: var(--my-plugin-surface);
  color: var(--my-plugin-text);
  font-family: var(--my-plugin-font);
  border-radius: var(--my-plugin-shape);
}

.card button {
  background: var(--my-plugin-primary);
  color: var(--my-plugin-surface);
}
```

Use a prefix that is unique to your plugin, such as `--my-plugin-`.
You set each fallback only once, and if the theme changes later, you change only the mapping.

:::{note}
The `oscd-api` contract uses `--oscd-*` (without `theme`) as the internal prefix in its examples.
These are also the variables that the shared `oscd-ui` components read.
If your plugin uses only `oscd-ui`, you can map `--oscd-theme-*` to `--oscd-*` directly.
:::

The `oscd-api` contract has a [complete mapping](https://github.com/openscd/oscd-api/blob/main/docs/theming.md#supported-openscd-variables) with all variables and their default values. Copy it and remove what you don't need.

## UI components

All plugins run in the same page and share one registry of custom element tags.
If two plugins register the same tag, for example `md-text-button`, in different versions, the second one fails.
So register UI components inside your plugin, then theme them.

### Register

Register UI components **inside your plugin's shadow root** with [scoped elements](https://open-wc.org/docs/development/scoped-elements/):

```ts
import { ScopedElementsMixin } from '@open-wc/scoped-elements/lit-element.js';
import { MdTextButton } from '@scopedelement/material-web/button/MdTextButton.js';

export default class MyPlugin extends ScopedElementsMixin(LitElement) {
  static scopedElements = {
    'md-text-button': MdTextButton,
  };

  render() {
    return html`<md-text-button>Save</md-text-button>`;
  }
}
```

* OpenSCD and CoMPAS already load the scoped registry polyfill. You need it only in your own dev setup.
* For Material Web, use [`@scopedelement/material-web`](https://www.npmjs.com/package/@scopedelement/material-web), a fork that does not register tags globally.
* Import the class file (`button/MdTextButton.js`), not the kebab-case file (`button/text-button.js`). The kebab-case file registers the tag globally.
* Do not use the old `@material/mwc-*` components in new plugins.

### Theme

Libraries such as [Material Web](https://material-web.dev/) have their own variables, for example `--md-sys-color-primary`.
Set them **inside your plugin**, from your own variables:

```css
:host {
  --md-sys-color-primary: var(--my-plugin-primary);
  --md-sys-color-on-primary: var(--my-plugin-surface);
  --md-sys-color-error: var(--my-plugin-error);
  --md-ref-typeface-plain: var(--my-plugin-font);
}
```

For the corner radius, derive the Material shape scale from `--oscd-theme-shape` as described in [Shape](https://github.com/openscd/oscd-api/blob/main/docs/theming.md#shape).

## What not to do

| Don't | Why |
| ----- | --- |
| Hardcode colors, for example `color: #33ffff` | The plugin ignores the brand and breaks dark mode. |
| Set `--oscd-theme-*` in your plugin | These belong to the distribution. Setting them is the same as hardcoding. |
| Use `--oscd-theme-*` without a fallback | A distribution does not have to set every variable. |
| Read `--oscd-internal-*` or `--oscd-compas-theme-*` | These are for the shell only and can change at any time. |
| Use short names such as `--primary` or `--base03` | They are deprecated and will be removed. |
| Rely on `--md-sys-*` or `--mwc-*` from the shell | Configure your library yourself, in your plugin. |

% TODO: oscd-api theming.md and open-scd plugin-theming.md still disagree:
%   - Internal prefix: oscd-api uses --oscd-*, open-scd uses your own prefix (used here).
%   - Default icon font: 'Material Icons' (oscd-api) vs 'Material Symbols Outlined' (open-scd).
%   - --oscd-theme-warning and the accent colors exist only in open-scd.

## See also

* [OpenSCD theming](https://github.com/openscd/oscd-api/blob/main/docs/theming.md): the contract, with all variables and defaults
* [Plugin theming in CoMPAS OpenSCD](https://github.com/com-pas/open-scd/blob/main/docs/how-to/plugin-theming.md): CoMPAS-specific variables and details
* [Customer branding](https://github.com/com-pas/open-scd/blob/main/docs/how-to/customer-branding.md): how a distribution sets its brand
