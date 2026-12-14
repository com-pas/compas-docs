# Set up your environment

You need three things: Node.js, an editor and an CoMPAS OpenSCD to test in.
This takes about 10 minutes.

## 1. Install Node.js

Install the current **LTS** version of [Node.js](https://nodejs.org/).
It includes `npm` and `npx`.

Check the version:

```bash
node --version
```

## 2. Install pnpm (optional)

The CoMPAS OpenSCD repositories use [pnpm](https://pnpm.io/).
You need it only if you run CoMPAS OpenSCD locally (see step 4).

```bash
npm install --global pnpm
```

## 3. Choose an editor

Any editor works.
We recommend [Visual Studio Code](https://code.visualstudio.com/). It has good support for TypeScript and web components.

## 4. Get an CoMPAS OpenSCD to test in

Your plugin runs inside an OpenSCD.
Choose one of these:

### Option A: Use the demo (fastest)

Open the CoMPAS demo: [demo.compas.energy](https://demo.compas.energy/).
You need nothing else. This is enough for the Quick Start.

### Option B: Run CoMPAS OpenSCD locally

Run OpenSCD on your machine if you want to work offline or debug the shell.

```bash
git clone https://github.com/com-pas/open-scd.git
cd open-scd
pnpm install
pnpm run build
cd packages/distribution
pnpm start
```

This starts a development server. Open the URL that it prints.
See the [distribution README](https://github.com/com-pas/open-scd/blob/main/packages/distribution/README.md) for details.

## 5. Get an SCL file

You need an SCL file to look at.
Use a file from your own project, or create an empty project in CoMPAS the menu.

Or download our sample file: {download}`sample.scd </files/sample.scd>`.
It has one substation with one bay, one bay controller IED with a GOOSE message,
and the data type templates the IED uses.
Open it with **Open project** in the menu.
