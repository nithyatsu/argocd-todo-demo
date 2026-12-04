# Radius + Argo CD: todo app

A todo app ([Vikunja](https://vikunja.io), official multi-arch image) with a Postgres database, deployed
by Argo CD through Radius. No custom images.

- `env/`: the Radius environment (namespace `todo-argo`).
- `app/`: the app: a `Radius.Compute/containers` resource and a `Radius.Data/postgreSqlDatabases`
  resource.

The database password in `app/app.bicepparam` is a demo value and is stored in plain text.
