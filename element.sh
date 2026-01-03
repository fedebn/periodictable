#!/bin/bash

# Connessione al database (sostituisci 'periodic_table' con il nome del tuo DB)
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  # Verifica se l'input è un numero o una stringa
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    # Ricerca per atomic_number
    CONDITION="atomic_number = $1"
  else
    # Ricerca per symbol o name
    CONDITION="symbol = '$1' OR name = '$1'"
  fi

  # Esecuzione della query
  # Modifica questa riga nel tuo script:
ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, types.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE $CONDITION")
#ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE $CONDITION")

  # Se l'elemento non viene trovato
  if [[ -z $ELEMENT_DATA ]]
  then
    echo "I could not find that element in the database."
  else
    # Parsing dei dati (usando il pipe | come separatore)
    echo "$ELEMENT_DATA" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
    done
  fi
fi