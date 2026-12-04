# Radius + Argo CD: todo app

The [Docker sample todo app](https://github.com/dockersamples/todo-list-app) with a MySQL database,
deployed by Argo CD through Radius.

- `env/`: the Radius environment (namespace `todo-argo`).
- `app/`: a `Radius.Compute/containers` resource for the app and a `Radius.Data/mySqlDatabases`
  resource for its database.
- `.github/workflows/build-todo-image.yaml`: builds the unmodified sample with its own Dockerfile into
  `ghcr.io/nithyatsu/todo-list-app` for amd64 and arm64.

The database password in `app/app.bicepparam` is a demo value and is stored in plain text.
