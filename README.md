## ConnectU — Instrucciones de ejecución

## 1. Levantar contenedores

En la carpeta del proyecto ejecutar:

docker compose up -d


Verificar que estén corriendo:

docker ps

--- 
## 2. Usar Neo4j

Abrir en el navegador:

http://localhost:7474


Iniciar sesión

Usuario: neo4j

Contraseña: password123

Copiar el contenido del archivo setup.cypher y pegarlo en Neo4j Browser para crear nodos y relaciones.

---
## 3. Usar Redis

Abrir consola Redis dentro del contenedor:

docker exec -it connectu_redis redis-cli


Ejecutar comandos manualmente o copiar los incluidos en redis_commands.txt