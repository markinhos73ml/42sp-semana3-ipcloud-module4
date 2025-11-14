#!/bin/bash

# remove a função se já existir
aws --endpoint-url=http://localhost:4566 lambda delete-function \
    --function-name first_lambda 2>/dev/null

# compacta o arquivo
zip first_lambda.zip first_lambda.py

# cria a função lambda
aws --endpoint-url=http://localhost:4566 lambda create-function \
    --function-name first_lambda \
    --handler first_lambda.lambda_handler \
    --zip-file fileb://first_lambda.zip \
    --runtime python3.13 \
    --role arn:aws:iam::000000000000:role/lambda-role
