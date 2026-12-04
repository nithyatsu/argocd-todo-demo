extension radius

param environment string

@secure()
param postgresPassword string

resource todoApp 'Radius.Core/applications@2025-08-01-preview' = {
  name: 'todo'
  properties: {
    environment: environment
  }
}

resource db 'Radius.Data/postgreSqlDatabases@2025-08-01-preview' = {
  name: 'tododb'
  properties: {
    environment: environment
    application: todoApp.id
    username: 'todo'
    password: postgresPassword
    database: 'todo'
    size: 'S'
  }
}

resource web 'Radius.Compute/containers@2025-08-01-preview' = {
  name: 'todo'
  properties: {
    environment: environment
    application: todoApp.id
    containers: {
      vikunja: {
        image: 'docker.io/vikunja/vikunja:2.8.0'
        ports: {
          web: {
            containerPort: 3456
          }
        }
        env: {
          VIKUNJA_SERVICE_PUBLICURL: {
            value: 'http://localhost:3456/'
          }
          VIKUNJA_DATABASE_TYPE: {
            value: 'postgres'
          }
          VIKUNJA_DATABASE_HOST: {
            value: '${db.properties.host}:5432'
          }
          VIKUNJA_DATABASE_USER: {
            value: 'todo'
          }
          VIKUNJA_DATABASE_PASSWORD: {
            value: postgresPassword
          }
          VIKUNJA_DATABASE_DATABASE: {
            value: 'todo'
          }
        }
      }
    }
    connections: {
      tododb: {
        disableDefaultEnvVars: true
        source: db.id
      }
    }
  }
}
