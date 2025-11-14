#!/bin/bash

# limpar restos de execuções anteriores
rm -rf package package.zip

# criar pasta para dependências
mkdir package

# instalar pillow dentro da pasta package/ usando a imagem AWS Lambda Python 3.13
docker run --rm -v "$PWD":/var/task \
    --entrypoint /bin/sh \
    public.ecr.aws/lambda/python:3.13 \
    -c "pip install pillow -t package/"

# copiar a função lambda para dentro do pacote
cp packaged_lambda.py package/

# criar o arquivo ZIP
(cd package && zip -r ../package.zip .)

# deletar função anterior (se existir)
aws --endpoint-url=http://localhost:4566 lambda delete-function \
    --function-name packaged_lambda 2>/dev/null

# criar a função lambda
aws --endpoint-url=http://localhost:4566 lambda create-function \
    --function-name packaged_lambda \
    --handler packaged_lambda.lambda_handler \
    --zip-file fileb://package.zip \
    --runtime python3.8 \
    --role arn:aws:iam::000000000000:role/lambda-role

# apagar arquivos temporários
rm -rf package package.zip
