#!/bin/bash 
#T2D: Add in ACE logic; restart game logic  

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
    RESPONSE=${RESPONSE^^}

if [[ $RESPONSE == "HIT" ]]
    then 
    PLAYERCARDS+=( "$(getRandomCard)" )
    sleep 1 
    echo "You drew ${PLAYERCARDS[2]}."
    sleep 1 
    echo "Your hidden card was ${PLAYERCARDS[1]}."
    sleep 1 
    echo "Your cards: ${PLAYERCARDS[@]}"
    calculateTotal
    fi 
if [[ $RESPONSE == "STAY" ]]
    then 
    calculateTotal 
    fi 
}

function calculateTotal(){
    PLAYERTOTAL=0
    for ((i = 0; i < ${#PLAYERCARDS[@]}; i++))
        do 
            if [[ ${PLAYERCARDS[$i]} == "JACK" || ${PLAYERCARDS[$i]} == "QUEEN" || ${PLAYERCARDS[$i]} == "KING" ]]
            then 
            (( PLAYERTOTAL+=10 ))
            else 
            (( PLAYERTOTAL+=${PLAYERCARDS[$i]} ))
            fi
            
        

            #T2D add in ACE logic 1/11 pts 
            #if [[ ${PLAYERCARDS:$i:1} == "ACE" ]]
                #then 
               # if [[ ]] 
               #done 
     done 
     
     echo "The total of your cards is $PLAYERTOTAL." 

     if [[ $PLAYERTOTAL > 21 ]]
     then 
            echo "The total of your cards is greater than 21. You lose!"
        else
            echo "The total of your cards is less than or equal to 21. You win!" 
     fi 

     #Restart game logic  
     echo "Would you like to play again? Type YES or NO"
     handleResponse 
}

function handleResponse(){
    PLAYERCARDS=()
    PLAYERTOTAL=0
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    
if [[ $RESPONSE == "YES" ]]
    then 
        echo "Okay!"
        sleep 1
        echo "You will be dealt two cards. One card is hidden."
        sleep 2 
        echo "You can HIT to receive additional cards or STAY to reveal your hidden card and calculate your total."
        sleep 2 
        echo "Your goal is to get as close to 21 as possible without going over."
        sleep 2 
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
