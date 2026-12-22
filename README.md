# Operação Nuvem Literária

Catálogo de livros com frontend React, API Node.js e PostgreSQL.

O principal desafio técnico foi fazer o frontend usar a URL da API definida no Render. O Vite incorpora as variáveis `VITE_*` durante o build, mas o endereço da API é configurado depois que a imagem já está no Docker Hub. Para usar a mesma imagem em qualquer ambiente, o contêiner gera `runtime-config.js` com o valor de `VITE_API_URL` ao iniciar. O React lê esse arquivo antes de fazer as requisições.

## Deploy

1. Construa e publique as imagens em repositórios públicos no Docker Hub. No PowerShell, substitua o valor de `$dockerHubUser` pelo seu usuário.

   ```powershell
   $dockerHubUser = 'seu-usuario'
   docker login
   docker build --platform linux/amd64 -t "$dockerHubUser/nuvem-literaria-backend:latest" ./backend
   docker build --platform linux/amd64 -t "$dockerHubUser/nuvem-literaria-frontend:latest" ./frontend
   docker push "$dockerHubUser/nuvem-literaria-backend:latest"
   docker push "$dockerHubUser/nuvem-literaria-frontend:latest"
   ```

2. Crie um banco PostgreSQL no Render. Na mesma região, crie um **Web Service** com **Existing Image** para `docker.io/seu-usuario/nuvem-literaria-backend:latest`. Defina `DATABASE_URL` com a URL interna do banco. A API escuta na porta `PORT` definida pelo Render. Use `/api/books` para verificar a API e a conexão com o banco.
3. Crie outro **Web Service** com **Existing Image** para `docker.io/seu-usuario/nuvem-literaria-frontend:latest`. Defina `VITE_API_URL` como a URL HTTPS do backend seguida de `/api`. Abra a URL pública do frontend e teste o cadastro e a listagem de livros.
