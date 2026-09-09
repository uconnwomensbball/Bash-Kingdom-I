#!/bin/bash 
#T2D: May need to use a for loop to add up the player's cards and swap out 10s and 1/10s 
#Variables 
DECK=(1 2 3 4 5 6 7 8 9 10 "JACK" "QUEEN" "KING" "ACE")

function getRandomCard(){
    echo ${DECK[$(( RANDOM % ${#DECK[@]}))]}
}

function startGame(){
    PLAYERCARDS+=( "$(getRandomCard)" "$(getRandomCard)" )
    echo "You drew ${PLAYERCARDS[0]}."
    sleep 1 
    echo "Would you like to hit or stay? Type HIT or STAY."
    read RESPONSE
if [[ $RESPONSE == "HIT" ]]
    then 
    PLAYERCARDS+=( "$(getRandomCard)" )
    echo "You drew ${PLAYERCARDS[2]}."
    fi 
}

function handleResponse(){
    read RESPONSE
    RESPONSE=${RESPONSE^^}
if [[ $RESPONSE == "YES" ]]
    then 
        echo "Okay!"
        sleep 1
        startGame
elif [[ $RESPONSE == "NO" ]]
    then 
        sleep 1 
        echo "Maybe later! Bye!"

else 
    sleep 1 
    echo "I did not understand your response. Please type YES or NO"
    handleResponse
fi
}

#Game intro 
echo "Welcome to Blackjack! Would you like to play? Type YES or NO."
handleResponse
