#!/bin/bash

FUNCTION_NAME="packaged_lambda"
ENDPOINT_URL="http://localhost:4566"

echo "Aguardando a função $FUNCTION_NAME ficar ativa..."

# Loop até a função ficar ativa
while true; do
    STATE=$(aws lambda get-function \
        --function-name $FUNCTION_NAME \
        --endpoint-url $ENDPOINT_URL \
        --query 'Configuration.State' \
        --output text 2>/dev/null)

    if [ "$STATE" == "Active" ]; then
        echo "Função $FUNCTION_NAME está ativa!"
        break
    elif [ "$STATE" == "Failed" ]; then
        echo "Erro: a função $FUNCTION_NAME falhou ao criar."
        exit 1
    else
        echo "Estado atual: $STATE. Aguardando..."
        sleep 2
    fi
done

# Invoke
echo "Invocando a função..."
aws lambda invoke \
    --function-name $FUNCTION_NAME \
    --endpoint-url $ENDPOINT_URL \
    output.json

echo "Resultado salvo em output.json"
