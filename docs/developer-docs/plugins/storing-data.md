# Storing plugin data

Plugins often need to remember something: a filter, a selected tab, user settings or a configuration that the whole team uses.
Where you store it depends on **who needs the data** and **how long**.

## Which storage to use

| Data | Example | Store it in |
| ---- | ------- | ----------- |
| For the browser only, can be lost | Last selected tab, open panels, filters | **Local storage** |
| For all users, must be kept | Team settings, templates, mappings | **Custom Resources API** `CoMPAS only` |
| Belongs to the project | Information other tools must read too | **The SCL file** |

:::{admonition} Don't keep state only in your element
:class: caution
CoMPAS can remove your plugin element and create it again, for example when the user switches tabs.
Anything stored only in a property of your element is then lost.
:::

## Local storage

Use the browser's [`localStorage`](https://developer.mozilla.org/docs/Web/API/Window/localStorage) for data that belongs to one user in one browser.
It needs no backend.

```js
const KEY = 'my-plugin:settings';

function loadSettings() {
  return JSON.parse(localStorage.getItem(KEY) ?? '{}');
}

function saveSettings(settings) {
  localStorage.setItem(KEY, JSON.stringify(settings));
}
```

Use it in your plugin:

```js
export default class MyPlugin extends HTMLElement {
  settings = loadSettings();

  setFilter(filter) {
    this.settings = { ...this.settings, filter };
    saveSettings(this.settings);
    this.render();
  }
}
```

**Rules:**

* **Prefix every key** with your plugin name, such as `my-plugin:`. All plugins share the same storage.
* **Store small data only.** The browser allows a few MB for the whole site.
* **Expect it to be gone.** The user can clear it, and another browser does not have it. Always have a default.
* **No secrets, no project data.** Local storage is not encrypted and not shared.

:::{admonition} Only for this session?
:class: tip
Use [`sessionStorage`](https://developer.mozilla.org/docs/Web/API/Window/sessionStorage) with the same code.
It is cleared when the user closes the browser tab.
:::

## Custom Resources API

Use the **Custom Resources API** of the CoMPAS backend for data that must be **kept** and **shared** between users and browsers.
The backend stores the data and keeps its history.

Typical uses:

* Settings that the whole team uses
* Templates and configurations for your plugin
* Mappings that other plugins also read

This API is part of the CoMPAS backend. It does not work in plain OpenSCD.

Each resource has a **type**, a **name** and a **version**.
Use a type that is unique to your plugin, such as `my-plugin_settings`.
Every save creates a new version. Reading `latest` gives you the newest one.

### Save

Send the content as a form. `nextVersionType: 'patch'` lets the backend count up the version for you.

```js
const baseUrl = '/compas-scl-data-service';

async function saveSettings(settings) {
  const form = new FormData();
  form.append('type', 'my-plugin_settings');
  form.append('name', 'team-defaults');
  form.append('content-type', 'application/json');
  form.append('content', new Blob([JSON.stringify(settings)], { type: 'application/json' }));
  form.append('data-compatibility-version', '1.0.0');
  form.append('nextVersionType', 'patch');

  const response = await fetch(`${baseUrl}/plugins/resources`, {
    method: 'POST',
    body: form,
  });
  if (!response.ok) throw new Error(`Save failed: ${response.status}`);
  return response.json(); // { id, type, name, version, ... }
}
```

### Load

Get the newest version by type and name. `content` is a string, so parse it.

```js
async function loadSettings() {
  const response = await fetch(
    `${baseUrl}/plugins/resources/my-plugin_settings/team-defaults/latest`,
  );
  if (response.status === 404) return null; // nothing saved yet
  if (!response.ok) throw new Error(`Load failed: ${response.status}`);

  const entry = await response.json(); // { version, uploadedAt, content, ... }
  return JSON.parse(entry.content);
}
```

`/compas-scl-data-service` is the default address of the SCL Data Service in CoMPAS OpenSCD.
The user can change it in the CoMPAS settings.
The deployment handles the login, so the request needs no token.

Use `data-compatibility-version` for the format of your content.
Increase it when you change the format, so your plugin knows which data it can read.

See [Backend APIs: Plugins Custom Resources](../reference/backend-apis.md) for all endpoints and fields.

## The SCL file

Store data in the SCL file only if it **belongs to the project** and must travel with the file.

The SCL language is defined in the standard **IEC 61850-6**.
It defines the **`Private`** element for exactly this purpose: tool-specific data inside an SCL file.

* Almost every SCL element may contain `Private` elements, after its `Text` element and before all other children.
* The `type` attribute is required. It says what the data is. Use a value that is unique to your plugin, such as `my-plugin:settings`.
* The optional `source` attribute can point to a file with more data.
* The content is free: text, or elements from your own XML namespace.
* Other tools must keep `Private` elements they do not understand.

For the exact definition, see IEC 61850-6, element `Private` (type `tPrivate`) in the SCL schema.

{/* TODO: link to the SCL document concept page and add the section number of IEC 61850-6 (Ed. 2.1). */}

Create the `Private` element and insert it with an [edit](./edits.md), so undo works:

```js
const priv = doc.createElementNS(doc.documentElement.namespaceURI, 'Private');
priv.setAttribute('type', 'my-plugin:owner');
priv.textContent = 'Team A';

// Private comes after Text and other Private elements, before all others.
const reference = ied.querySelector(':scope > :not(Text, Private)');

this.dispatchEvent(newEditEventV2({ parent: ied, node: priv, reference }));
```

The result in the SCL file:

```xml
<IED name="IED1">
  <Private type="my-plugin:owner">Team A</Private>
  ...
</IED>
```

{/* TODO: document the plugin state API (oscdApi), and when to use it instead of local storage. It is not available in every distribution. */}

## See also

* [Changing the document](./edits.md)
* [Backend APIs](../reference/backend-apis.md) (reference)
* [Run CoMPAS with Docker](../deployment/index.md): start the backend locally {/* TODO: link */}
