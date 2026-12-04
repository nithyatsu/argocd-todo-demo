extension radius

param environment string

@secure()
param mysqlPassword string

@description('Commit of github.com/dockersamples/todo-list-app to run.')
param sourceCommit string = '5a6fbf5caf982f1d928fe6c1c32aa74f1e95e063'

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

// The sample publishes no image, so this runs its source on the stock Node image,
// the same way the sample's compose.yaml does.
resource web 'Radius.Compute/containers@2025-08-01-preview' = {
  name: 'todo'
  properties: {
    environment: environment
    application: todoApp.id
    containers: {
      web: {
        image: 'node:22-alpine'
        workingDir: '/tmp'
        command: [
          '/bin/sh'
          '-c'
        ]
        args: [
          'wget -qO- https://codeload.github.com/dockersamples/todo-list-app/tar.gz/${sourceCommit} | tar xz && cd todo-list-app-${sourceCommit} && yarn install --production && exec node src/index.js'
        ]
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
