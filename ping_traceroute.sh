#!/bin/bash

# Verifica se foi informado um endereço
if [ $# -eq 0 ]; then
    echo "Endereço inválido"
    exit 1
fi

ip=$1

# Loop para testar TTL (simulação de traceroute)
seq 1 64 | while read TTL; do

    ping=$(ping $ip -t $TTL -c 1)

    cod=$?

    end=$(echo "$ping" | grep "From" | awk '{print $2}')

    saltos=$TTL

    echo "$TTL - $end"

    if [ $cod -eq 0 ]; then
        resultado=$saltos
        break
    fi

done

echo "Número de saltos: $resultado"
