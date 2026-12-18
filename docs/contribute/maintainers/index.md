# Maintainers

For [committers](../governance.md#committers) who look after a CoMPAS repository: release it, set up its automation, deploy it and monitor it.

::::{grid} 1 2 2 2
:gutter: 3

:::{grid-item-card} GitHub Actions
:link: github-actions
:link-type: doc

The workflows every repository needs: **REUSE**, **SonarCloud** and **Docker Hub**.

:::

:::{grid-item-card} Releasing software
:link: releases
:link-type: doc

**Release** CoMPAS OpenSCD and the backend services, and publish **Maven** artifacts and **release notes**.

:::

:::{grid-item-card} Dependabot
:link: dependabot
:link-type: doc

Keep dependencies **up to date** automatically, also from GitHub Packages.

:::

:::{grid-item-card} Deployment
:link: deployment
:link-type: doc

**Deploy** a new version to the **demo** environment.

:::

:::{grid-item-card} Access Tokens
:link: access-tokens
:link-type: doc

The **tokens** the organization uses, who owns them and when they **expire**.

:::

:::{grid-item-card} Monitoring
:link: monitoring
:link-type: doc

Monitor how users use CoMPAS OpenSCD with **Elastic** Real User Monitoring.

:::

::::

```{toctree}
:hidden:
:maxdepth: 2

GitHub Actions <github-actions>
Releasing software <releases>
Dependabot <dependabot>
Deployment <deployment>
Access Tokens <access-tokens>
Monitoring <monitoring>
```
