# Radius + Argo CD: todo app

The [Docker sample todo app](https://github.com/dockersamples/todo-list-app) with a MySQL database,
deployed by Argo CD through Radius. It uses only stock images (`node:22-alpine`, `mysql:8.0`), which run
on both amd64 and arm64.

- `env/`: the Radius environment (namespace `todo-argo`).
- `app/`: a `Radius.Compute/containers` resource that runs the sample's source, and a
  `Radius.Data/mySqlDatabases` resource.

The database password in `app/app.bicepparam` is a demo value and is stored in plain text.
