#!/bin/bash
# problema-2-p2.sh
# Ejercicio 2: Rutas no configuradas

echo "🔴 Preparando Ejercicio 2: Rutas de Red no Configuradas"
echo "========================================================"

# Limpiar contenedores previos
docker rm -f subnet-a subnet-b 2>/dev/null || true

# Limpiar redes previas
docker network rm custom-net-a custom-net-b 2>/dev/null || true

# Crear dos redes bridge separadas (sin subnets múltiples)
echo "Creando red custom-net-a..."
docker network create custom-net-a --driver bridge

echo "Creando red custom-net-b..."
docker network create custom-net-b --driver bridge

# Crear contenedores en diferentes redes
echo "Creando contenedor subnet-a en custom-net-a..."
docker run -d --name subnet-a \
  --network custom-net-a \
  alpine:latest sleep 3600

echo "Creando contenedor subnet-b en custom-net-b..."
docker run -d --name subnet-b \
  --network custom-net-b \
  alpine:latest sleep 3600

echo ""
echo "✅ Problema 2 configurado"
echo "subnet-a: en red custom-net-a (aislada)"
echo "subnet-b: en red custom-net-b (aislada)"
echo ""
echo "Intenta: docker exec subnet-a ping -c 2 subnet-b"
echo "Resultado: Debería fallar porque están en redes diferentes sin conexión"
echo ""
echo "Para conectarlas:"
echo "  docker network connect custom-net-a subnet-b"
echo "  docker network connect custom-net-b subnet-a"