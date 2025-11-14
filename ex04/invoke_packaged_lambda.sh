#!/bin/bash

aws --endpoint-url=http://localhost:4566 lambda invoke \
    --function-name packaged_lambda \
    response.json
