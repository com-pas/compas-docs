# Sphinx configuration for the CoMPAS OpenSCD documentation.
# https://www.sphinx-doc.org/en/master/usage/configuration.html

project = "CoMPAS OpenSCD"
author = "Contributors to the CoMPAS project"
copyright = "%Y, Contributors to the CoMPAS project. Documentation licensed under CC BY 4.0"

extensions = [
    "myst_parser",
    "sphinx_design",
    "sphinx_copybutton",
    "sphinxcontrib.mermaid",
]

exclude_patterns = ["_build", "Thumbs.db", ".DS_Store"]

# -- MyST (Markdown) ---------------------------------------------------------

myst_enable_extensions = [
    "colon_fence",  # ::: admonitions and grids
    "deflist",
    "strikethrough",
]
# Generate anchors for headings, so links such as page.md#some-heading work.
myst_heading_anchors = 4

# -- HTML output -------------------------------------------------------------

html_theme = "pydata_sphinx_theme"
html_title = "CoMPAS OpenSCD"
html_favicon = "_static/img/compas-favicon.png"
html_static_path = ["_static"]
html_show_sourcelink = False

html_theme_options = {
    "logo": {
        "image_light": "_static/img/compas-logo.png",
        "image_dark": "_static/img/compas-logo-dark.png",
        "alt_text": "LF Energy CoMPAS",
    },
    "navbar_align": "left",
    "icon_links": [
        {
            "name": "CoMPAS on GitHub",
            "url": "https://github.com/com-pas",
            "icon": "fa-brands fa-github",
        },
        {
            "name": "CoMPAS on LinkedIn",
            "url": "https://www.linkedin.com/showcase/compas-energy/",
            "icon": "fa-brands fa-linkedin",
        },
    ],
    "show_toc_level": 2,
}

html_sidebars = {"index": []}  # landing page: full width, no sidebar
html_context = {"default_mode": "auto"}  # follow the OS light/dark preference

# -- Mermaid -----------------------------------------------------------------

mermaid_version = "11"
