# Introduction

These docs show you how to extend CoMPAS OpenSCD with your own plugins.

## Who these docs are for

You are a developer who wants to add a feature to CoMPAS OpenSCD.
You know JavaScript or TypeScript and some HTML.

You build the plugin in your own repository.
You do not need access to the CoMPAS repositories.

You do not need to be an IEC 61850 expert.
The docs explain the parts of the SCL file that you need.

:::{admonition} Want to change CoMPAS itself?
:class: note
To contribute to the CoMPAS core, an official plugin or a backend service, start in [Contribute](../../contribute/index.md).
For example, fix a bug, add a feature or improve the docs.
:::

## What CoMPAS OpenSCD is

CoMPAS OpenSCD is an open source tool to configure electrical substations.
Engineers use it to describe a substation, its devices (IEDs) and how the devices communicate.
All of this lives in one XML file, the **SCL file**, defined by the IEC 61850 standard.

CoMPAS OpenSCD has two parts:

* **The editor** runs in the browser. It opens, edits and saves SCL files. It is built on [OpenSCD](https://github.com/openscd).
* **The backend** stores SCL files on a server with a version history, manages users and their access rights, and validates files.

As a plugin developer, you work in the editor.
Almost every feature of the editor is a **plugin**.
A plugin gets the open SCL file, shows it, and can change it.
Your plugin can also use the backend, for example to store its own data.

Plugins let companies and people build features without changing the editor.
You build your plugin in your own repository.
You can share it with the community or keep it for your own work.

```{mermaid}
flowchart LR
  user(["You, in the browser"])
  subgraph app["CoMPAS OpenSCD"]
    direction TB
    scl[("SCL file")]
    p1["Plugin"] <--> scl
    p2["Plugin"] <--> scl
    p3["Your plugin"] <--> scl
  end
  backend["CoMPAS backend<br/>store · versions · users · validate"]

  user --> app
  app <-- "open / save" --> backend
```

## What you can build

There are three kinds of plugins:

| Kind | What it does | Example |
| ---- | ------------ | ------- |
| **Editor** | Displays and edits the document. | An editor for GOOSE subscriptions. |
| **Menu** | Runs one action from the menu. | Import or export a file. |
| **Validator** | Checks the document and reports issues. | Check the IEC 61850 schema |

## How the docs are organized

| Section | Use it to | Time |
| ------- | --------- | ---- |
| **Getting Started** | Set up and see your first plugin run. | Minutes |
| **Tutorial** | Build one plugin step by step. | Hours |
| **Core Concepts** | Understand how the platform works. | |
| **Plugins** | Solve one task, such as styling or testing. | |
| **Deployment** | Run CoMPAS with its backend. | |
| **Reference** | Look up APIs, events and variables. | |

## See also

* [How plugins work](../core-concepts/index.md)
* [Try the demo](https://demo.compas.energy/)
