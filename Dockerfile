## Aqui ocorrerao as configurações do python para o projeto rodar no container Docker
# 1. Imagem base oficial do Python otimizada para containers (slim)
FROM python:3.11-slim

# 2. Define variáveis de ambiente para o Python dentro do container
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 3. Define a pasta interna do container onde o projeto vai morar
WORKDIR /app

# 4. Instala as dependências do sistema necessárias para compilar pacotes se preciso
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# 5. Copia o arquivo de dependências e instala as bibliotecas do Python
COPY requirements.txt /app/
RUN pip install --upgrade pip && pip install -r requirements.txt

# 6. Copia o resto do código do seu computador para dentro do container
COPY . /app/

