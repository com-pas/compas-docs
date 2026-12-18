# Set up your environment

You need three things: Node.js, an editor and a local CoMPAS OpenSCD to test in.
This takes about 10 minutes.

## 1. Install Node.js

Install [Node.js](https://nodejs.org/) **24 or newer**.
It includes `npm` and `npx`.

Check the version:

```bash
node --version
```

It must print `v24` or higher.

## 2. Install pnpm

The CoMPAS OpenSCD repositories use [pnpm](https://pnpm.io/).

```bash
npm install --global pnpm
```

## 3. Choose an editor

Any editor works.
We recommend [Visual Studio Code](https://code.visualstudio.com/). It has good support for TypeScript and web components.

## 4. Run CoMPAS OpenSCD locally

Your plugin runs inside CoMPAS OpenSCD.
Run it on your machine:

:::{note}
This is the quickest way to get started: it runs CoMPAS OpenSCD **without the backend**.
Features and plugins that need the backend, such as saving SCL files with version history, will not work.
To get them, see [Running the CoMPAS stack locally](../../contribute/development.md#running-the-compas-stack-locally).
:::

```bash
git clone https://github.com/com-pas/compas-open-scd.git
cd compas-open-scd
git submodule update --init --recursive
pnpm install
pnpm start
```

This starts a development server.
Open the URL that it prints.

### Alternative Setups (ToDo)

- Run CoMPAS locally with backend: see [Running the CoMPAS stack locally](../../contribute/development.md#running-the-compas-stack-locally)
- Run with Development Shell

## 5. Get an SCL file

You need an SCL file to look at.
Use a file from your own project, or create an empty project in CoMPAS the menu.

Or download our sample file: {download}`sample.scd </files/sample.scd>`.
It has one substation with one bay, one bay controller IED with a GOOSE message,
and the data type templates the IED uses.
Open it with **Open project** in the menu and selecte the `scl` file.
