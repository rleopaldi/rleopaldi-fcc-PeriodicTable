#!/bin/bash
#submit for freecodecamp Periodic Table project

PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

#if argument is non-existant
if [[ -z $1 ]]
then 
  echo "Please provide an element as an argument."
  exit
else
#Does argument produce a RESULT, have to divide IS NUM vs IS ALPHA
#  if [[ $1 =~ ^[[:alnum:]]+$ ]]
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    RETURNED=$($PSQL "SELECT atomic_number,name,symbol,type, atomic_mass,melting_point_celsius,boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE (atomic_number = $1 );")
    #echo -e "\nRETURNED1= $RETURNED"
  else
    RETURNED=$($PSQL "SELECT atomic_number,name,symbol,type, atomic_mass,melting_point_celsius,boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE (symbol='$1' OR name = '$1');")
    #echo -e "\nRETURNED2= $RETURNED"
  fi

#Check if RETURNED is empty    
  if [[ -z $RETURNED  ]]
  then
    echo "I could not find that element in the database."
  else
  #parse the returned line to get each variable
#   echo $RETURNED | while read THEWHOLELINE
    echo $RETURNED | while IFS=\| read ATOMICNUMBER NAME SYMBOL TYPE ATOMICMASS MELTPT BOILPT
    do
      #echo $THEWHOLELINE
      # "The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."
      echo "The element with atomic number $ATOMICNUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMICMASS amu. $NAME has a melting point of $MELTPT celsius and a boiling point of $BOILPT celsius."
    done
  fi
fi
