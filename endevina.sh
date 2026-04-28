#!/bin/bash
# endevina -- endevina un nombre entre 1 i 100 en 5 intents
NUMERO=$((RANDOM % 100 + 1))
INTENTS=5
while [ $INTENTS -gt 0 ]; do
read -p "Entra un nombre (1-100): " RESPOSTA

# Comparar RESPOSTA amb NUMERO i donar la pista (mes gran / mes petit)
if [ $RESPOSTA -lt $NUMERO ]; then
  echo "El número és més gran."
elif [ $RESPOSTA -gt $NUMERO ]; then
  echo "El número és més petit."
else
  echo "Has encertat el número!!."
  exit 0
fi
# Actualitzar el comptador d'intents
INTENTS=$((INTENTS - 1))
done
# Missatge final: ha encertat o ha esgotat els intents?
echo