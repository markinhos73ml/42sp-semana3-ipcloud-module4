#!/bin/bash

aws --endpoint-url=http://localhost:4566 lambda invoke \
    --function-name first_lambda \
    --payload '{"message": "Hello from Lambda!"}' \
    response.json
