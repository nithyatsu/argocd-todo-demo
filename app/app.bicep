extension radius

param environment string

@secure()
param mysqlPassword string

@description('Image built from github.com/dockersamples/todo-list-app by .github/workflows/build-todo-image.yaml.')
param image string = 'ghcr.io/nithyatsu/todo-list-app:5a6fbf5caf982f1d928fe6c1c32aa74f1e95e063'

resource todoApp 'Radius.Core/applications@2025-08-01-preview' = {
  name: 'todo'
  properties: {
    environment: environment
  }
}

resource db 'Radius.Data/mySqlDatabases@2025-08-01-preview' = {
  name: 'mysql'
  properties: {
    environment: environment
    application: todoApp.id
    version: '8.0'
    username: 'todo'
    password: mysqlPassword
    database: 'todos'
  }
}

resource web 'Radius.Compute/containers@2025-08-01-preview' = {
  name: 'todo'
  properties: {
    environment: environment
    application: todoApp.id
    containers: {
      web: {
        image: image
        ports: {
          web: {
            containerPort: 3000
          }
        }
        env: {
          MYSQL_HOST: {
            value: db.properties.host
          }
          MYSQL_USER: {
            value: 'todo'
          }
          MYSQL_PASSWORD: {
            value: mysqlPassword
          }
          MYSQL_DB: {
            value: 'todos'
          }
        }
      }
    }
    connections: {
      mysql: {
        disableDefaultEnvVars: true
        source: db.id
      }
    }
  }
}
