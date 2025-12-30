FROM node:24-alpine

WORKDIR /app

# Habilita corepack e instala pnpm
RUN corepack enable && corepack prepare pnpm@latest --activate

# Copia apenas os arquivos de dependência (cache eficiente)
COPY package.json pnpm-lock.yaml* ./

# Instala dependências
RUN pnpm install

# Copia o restante do projeto
COPY . .

EXPOSE 3000

CMD ["pnpm", "run", "dev", "--host", "--port=3000"]
