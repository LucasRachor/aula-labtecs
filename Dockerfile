# Usa uma imagem oficial do Node
FROM node:20-alpine

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia apenas os arquivos de dependências primeiro (melhor para cache)
COPY package*.json ./

# Instala dependências
RUN npm install

# Copia o restante do código do projeto
COPY . .

# Expõe a porta que a aplicação usa
EXPOSE 3000

# Comando para iniciar o servidor
CMD ["npm", "start"]
