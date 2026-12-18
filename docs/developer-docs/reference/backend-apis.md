# Backend APIs

The CoMPAS backend is a set of REST services.
A plugin can call them, for example to store data or to validate a document.

:::{note}
The backend APIs are **CoMPAS only**. They do not exist in plain OpenSCD.
:::

Each service describes its API in an **OpenAPI** file in its own repository.
That file is always up to date, so this page links to it instead of repeating it.
To browse an API, open the file in [Swagger Editor](https://editor.swagger.io/) (*File → Import URL*), using the raw URL of the file.

## SCL Data Service

Stores SCL files and their versions, and data for plugins.
Repository: [com-pas/compas-scl-data-service](https://github.com/com-pas/compas-scl-data-service).

| API | What it does | OpenAPI |
| --- | ------------ | ------- |
| SCL API | Store, read, update, delete and list SCL files by SCL type. | [scl-data-api.yaml](https://github.com/com-pas/compas-scl-data-service/blob/main/api/src/main/openapi/scl-data-api.yaml) |
| History API | The version history of SCL files. | [history-api.yaml](https://github.com/com-pas/compas-scl-data-service/blob/main/api/src/main/openapi/history-api.yaml) |
| Archiving API | Archive SCL files and resources. | [archiving-api.yaml](https://github.com/com-pas/compas-scl-data-service/blob/main/api/src/main/openapi/archiving-api.yaml) |
| Plugins Custom Resources | Store and share data for your plugin, with versions. See [Storing data](../plugins/storing-data.md#custom-resources-api). | [plugins-custom-resources.yaml](https://github.com/com-pas/compas-scl-data-service/blob/main/api/src/main/openapi/plugins-custom-resources.yaml) |

## Validation Service

Validates SCL files.
Repository: [com-pas/compas-validation-service](https://github.com/com-pas/compas-validation-service).

| API | What it does | OpenAPI |
| --- | ------------ | ------- |
| Validation API | Validate an SCL file, and check the syntax of validation rules. | [validation-api.yaml](https://github.com/com-pas/compas-validation-service/blob/main/api/src/main/openapi/validation-api.yaml) |

## Authentication

The OpenAPI files of the SCL, History and Archiving APIs require **OpenID Connect**, for example with Keycloak.
Send the user's access token as a bearer token in the `Authorization` header.
The OpenAPI files of the Plugins Custom Resources API and the Validation API do not define authentication. Your deployment may still require it.

% TODO: document how a plugin gets the base URL of a service and the user's token in a distribution.

## See also

* [Storing data](../plugins/storing-data.md)
* [Architecture](../core-concepts/architecture.md)
* [Plugin API](./plugin-api.md)
