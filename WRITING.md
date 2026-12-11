# Writing Guidelines

These rules keep the CoMPAS docs easy to read and easy to maintain.
When in doubt, choose the simpler option.

## Principles

* **Simple.** Short pages, plain language, one topic per page.
* **Know your reader.** Each section has one audience. Write for them. See the sections in the [README](README.md#structure).
* **Separate by purpose.** Learning (tutorial), understanding (concepts), doing (guides) and looking up (reference) go on separate pages. This follows [Diátaxis](https://diataxis.fr/).
* **Say it once.** Each topic has one home. Other pages link to it instead of repeating it.
* **Every page leads on.** End each page with a few **See also** links. Sphinx adds the **Next** link.

## Language

* Write in **American English**: "color", "behavior", "organize".
* Use **short sentences**. One idea per sentence.
* Use **active voice** and **present tense**: "The plugin opens the file", not "The file will be opened".
* Talk to the reader as **you**.
* Give steps as **commands**: "Run `make start`", not "You should run `make start`".
* Explain a term the first time you use it, or link to the page that does.
* Avoid filler words like "simply", "just", "easy" and "obviously".

## Pages

* Start with **one `#` heading**: the page title.
* Follow it with one or two sentences that say what the page is about and who it is for.
* Use `##` and `###` for sections. Don't skip levels.
* Write headings in **sentence case**: "Create a plugin", not "Create A Plugin".
* Put **one sentence per line** in the Markdown file. This keeps diffs small and reviews easy.
* Use **numbered lists** for steps and bullet lists for everything else.

## Titles and sidebar labels

1. **Short.** 1–3 words, so they fit without wrapping.
1. **Don't repeat the section.** Under *Plugins*, write "Editor", not "Editor plugins".
1. **No "your" or "how to".** The section gives the context.
1. **Number the tutorial chapters.** The numbers show order and progress.

## Links

* Use **relative links** to other pages: `[Setup](../getting-started/setup.md)`.
* Use **descriptive link text**: "see [Setup](setup.md)", not "click [here](setup.md)".
* Concept, guide and reference pages on the same topic **link to each other**.
* Mark features that need the CoMPAS backend as **CoMPAS only**. They do not work in plain OpenSCD.

## Code and images

* Give every code block a language: ` ```sh `, ` ```ts `, ` ```xml `.
* Keep examples short and make sure they work.
* Put `$` in front of shell commands only when you also show their output.
* Store images next to the page in an `img/` folder and give each one alt text.

## Notes and warnings

Use admonitions only for things the reader must not miss:

```md
:::{note}
Extra information that helps.
:::

:::{warning}
Something that can break or lose data.
:::
```

## Before you open a pull request

* `make html` runs without warnings.
* All links work.
* The page is in the `toctree` of its section.
* Someone else reads it. If they have questions, the page is not done yet.
