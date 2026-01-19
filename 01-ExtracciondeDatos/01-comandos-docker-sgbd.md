# Documentación de Comandos de Contenedores de SGBD

## Contenedores sin Volumen
**Comando para creación de contenedor con nombre de imagen**
```shell
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -p 1438:1433 --name servidorsqlserverDev  \
   -d \
   mcr.microsoft.com/mssql/server:2019-latest
```
**Comando para creación de contenedor con id**
```shell
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -p 1438:1433 --name servidorsqlserverDev  \
   -d \
   db9a
```

## Contenedores con volume Volumen

```shell
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -p 1440:1433 --name servidorsqlserverDev -v volume-sqlserverdev:/var/opt/mssql \
   -d \
   db9a
```

docker volume create volume-sqlserverdev


docker run -e "ACCEPT_EULA=Y" \
-e "MSSQL_SA_PASSWORD=P@ssw0rdSQL2024!" \
-p 1439:1433 \
--name servidorsqlserverDev2 \
-v volume-sqlserverdev:/var/opt/mssql \
-d \
mcr.microsoft.com/mssql/server:2022-latest

