# Usar imagem oficial do Python
FROM python:3.10

# Criar diretório de trabalho
WORKDIR /app

# Copiar os arquivos para dentro do container
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Comando para rodar a aplicação
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
