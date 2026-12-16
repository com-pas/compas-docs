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
templates_path = ["_templates"]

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
html_css_files = ["css/compas.css"]
html_show_sourcelink = False

html_theme_options = {
    "logo": {
        "image_light": "_static/img/compas-logo.png",
        "image_dark": "_static/img/compas-logo-dark.png",
        "alt_text": "LF Energy CoMPAS",
    },
    "navbar_align": "left",
    "header_links_before_dropdown": 6,
    "navbar_end": ["theme-switcher", "navbar-icon-links"],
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
    "use_edit_page_button": True,  # "Edit on GitHub" link, to invite contributions
    "search_as_you_type": True,  # live results under the ⌘K search box
    "navigation_with_keys": True,
    "footer_start": ["compas-footer"],
    "footer_center": [],
    "footer_end": [],
    "pygments_light_style": "github-light",
    "pygments_dark_style": "dracula",
}

html_sidebars = {"index": []}  # landing page: full width, no sidebar
html_context = {
    "default_mode": "auto",  # follow the OS light/dark preference
    # Where the "Edit on GitHub" button points: github.com/com-pas/compas-docs/edit/main/docs/<page>
    "github_user": "com-pas",
    "github_repo": "compas-docs",
    "github_version": "main",
    "doc_path": "docs",
}

# -- Mermaid -----------------------------------------------------------------

mermaid_version = "11"
mermaid_d3_zoom = False
# Diagrams in CoMPAS colors, the same in light and dark mode
mermaid_light_theme = "base"
mermaid_dark_theme = "base"
mermaid_init_config = {
    "startOnLoad": False,
    "themeVariables": {
        "fontFamily": "Roboto, system-ui, -apple-system, Segoe UI, Helvetica, Arial, sans-serif",
        # Set explicitly: in dark mode Mermaid would otherwise invert derived colors.
        "background": "#ffffff",
        "primaryColor": "#e3f3fc",
        "primaryBorderColor": "#009ade",
        "primaryTextColor": "#003764",
        "mainBkg": "#e3f3fc",
        "nodeBorder": "#009ade",
        "nodeTextColor": "#003764",
        "textColor": "#003764",
        "titleColor": "#003764",
        "lineColor": "#003764",
        "clusterBkg": "#f5fafd",
        "clusterBorder": "#0077ad",
        "edgeLabelBackground": "#ffffff",
    },
}
