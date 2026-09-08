#!/bin/bash 
#Game intro 
echo "Welcome to Blackjack! Would you like to play? Type YES or NO."
read RESPONSE
#if [[ $RESPONSE == "YES"]]
   # then 
DECK=(1 2 3 4 5 6 7 8 9 10 "JACK" "QUEEN" "KING" "ACE")

function getRandomCard(){
    echo ${DECK[$(( RANDOM % ${#DECK[@]}))]}
}

PLAYERCARDS+=( "$(getRandomCard)" "$(getRandomCard)" )
echo "You drew ${PLAYERCARDS[0]}."
echo "Would you like to hit or stay? Type HIT or STAY."
read RESPONSE
if [[ $RESPONSE == "HIT" ]]
    then 
    PLAYERCARDS+=( "$(getRandomCard)" )
    echo "You drew ${PLAYERCARDS[2]}."
    fi 
#May need to use a for loop to add up the player's cards and swap out 10s and 1/10s 

