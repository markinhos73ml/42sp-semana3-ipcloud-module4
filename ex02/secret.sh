#!/bin/bash
# ex02/secret.sh
# Invoca a função Lambda secret_token e salva o resultado

aws lambda invoke \
  --function-name secret_token \
  --cli-binary-format raw-in-base64-out \
  --payload '{"token": "secret"}' \
  response.json
