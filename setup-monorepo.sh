#!/bin/bash

# Define the root project directory
PROJECT_DIR="monorepo"

# Create the main project directory
mkdir -p $PROJECT_DIR

# Create subdirectories for certs, cmd, config, docker, internal, logs, pkg, and scripts
mkdir -p $PROJECT_DIR/certs
mkdir -p $PROJECT_DIR/cmd/project1
mkdir -p $PROJECT_DIR/cmd/project2
mkdir -p $PROJECT_DIR/config
mkdir -p $PROJECT_DIR/deploy/docker
mkdir -p $PROJECT_DIR/deploy/k8s
mkdir -p $PROJECT_DIR/internal/project1/{dto,handler,models,repository,service}
mkdir -p $PROJECT_DIR/internal/project2/{dto,handler,models,repository,service}
mkdir -p $PROJECT_DIR/logs
mkdir -p $PROJECT_DIR/pkg/{libs,middlewares,res,utils,grpc}
mkdir -p $PROJECT_DIR/scripts

# Create files for certs directory
touch $PROJECT_DIR/certs/server.key
touch $PROJECT_DIR/certs/server.pem

# Create files for cmd/project1 directory
touch $PROJECT_DIR/cmd/project1/main.go

# Create files for cmd/project2 directory
touch $PROJECT_DIR/cmd/project2/main.go

# Create files for config directory
touch $PROJECT_DIR/config/{config.go,db_config.go,environment.go,redis_config.go}

# Create files for docker directory
touch $PROJECT_DIR/deploy/docker/{Dockerfile,Dockerfile.dev,docker-compose.yml}

# Create files for internal/project1/dto directory
touch $PROJECT_DIR/internal/project1/dto/{bet_dto.go,player_dto.go,user_dto.go}

# Create files for internal/project2/dto directory
touch $PROJECT_DIR/internal/project2/dto/{bet_dto.go,player_dto.go,user_dto.go}

# Create files for internal/project1/handler directory
touch $PROJECT_DIR/internal/project1/handler/{admin_handler.go,bet_handler.go,game_handler.go,player_handler.go}

# Create files for internal/project2/handler directory
touch $PROJECT_DIR/internal/project2/handler/{admin_handler.go,bet_handler.go,game_handler.go,player_handler.go}

# Create files for internal/project1/models directory
touch $PROJECT_DIR/internal/project1/models/{bet.go,game_table.go,player.go,user.go}

# Create files for internal/project2/models directory
touch $PROJECT_DIR/internal/project2/models/{bet.go,game_table.go,player.go,user.go}

# Create files for internal/project1/repository directory
touch $PROJECT_DIR/internal/project1/repository/{bet_repo.go,game_repo.go,user_repo.go}

# Create files for internal/project2/repository directory
touch $PROJECT_DIR/internal/project2/repository/{bet_repo.go,game_repo.go,user_repo.go}

# Create files for internal/project1/service directory
touch $PROJECT_DIR/internal/project1/service/{auth_service.go,bet_service.go,game_service.go,player_service.go}

# Create files for internal/project2/service directory
touch $PROJECT_DIR/internal/project2/service/{auth_service.go,bet_service.go,game_service.go,player_service.go}

# Create files for logs directory
touch $PROJECT_DIR/logs/app.log

# Create files for pkg/libs directory
touch $PROJECT_DIR/pkg/libs/{idgenerator.go,logger.go}

# Create files for pkg/middlewares directory
touch $PROJECT_DIR/pkg/middlewares/{auth_middleware.go,cors_middleware.go,error_handling_middleware.go,logging_middleware.go,rate_limit_middleware.go,role_middleware.go}

# Create files for pkg/res directory
touch $PROJECT_DIR/pkg/res/{error.go,pagination.go,success.go}

# Create files for pkg/utils directory
touch $PROJECT_DIR/pkg/utils/{file.go,http.go,i18n.go,jwt.go,string.go,validation.go}

# Create files for scripts directory
touch $PROJECT_DIR/scripts/{make-dir.sh,upload.sh}

# Initialize Go module
cd $PROJECT_DIR
go mod init myapp

echo "Project structure has been created successfully!"
