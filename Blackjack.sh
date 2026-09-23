#!/bin/bash 
#T2D: Make game more complicated--must add computer 
#T2D: add cool header look for all games? 
#T2D: I think there is a log issue with the aces 

#Variables 
DECK=(1 2 3 4 5 6 7 8 9 10 "JACK" "QUEEN" "KING" "ACE")
ROUND=1
USERWONROUNDS=0
USERLOSTROUNDS=0

#function - begins game 
function startGame(){
    sleep 1 
    echo "You must win 3 out of 5 rounds to win the game."
    sleep 2 
    echo "You will be dealt two cards. One card is hidden."
    sleep 2 
    echo "You can HIT to receive an additional card or STAY to reveal your hidden card and calculate your total."
    sleep 2 
    echo "Your goal is to get as close to 21 as possible without going over."
    sleep 2 
    gameLogic
}

#function - draws random cards 
function getRandomCard(){
    echo ${DECK[$(( RANDOM % ${#DECK[@]}))]}
}

#function - handles game logic 
function gameLogic(){
    sleep 2 
    echo "This is Round $ROUND."
    sleep 2 
    PLAYERCARDS=()
    PLAYERCARDS+=( "$(getRandomCard)" "$(getRandomCard)" )
    echo "You drew ${PLAYERCARDS[0]}."
    sleep 1 
    echo "Would you like to hit or stay? Type HIT or STAY"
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
        echo "Your hidden card was ${PLAYERCARDS[1]}."
        sleep 1 
        echo "Your cards: ${PLAYERCARDS[@]}"
        calculateTotal 
    fi 
}

#function - calculates total of user's cards 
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
        done  
        
      for ((i = 0; i < ${#PLAYERCARDS[@]}; i++))
        do 
            if [[ ${PLAYERCARDS[$i]} == "ACE" ]]
                then 
                    if (( $PLAYERSCORE + 11 > 21 ))
                        then 
                            (( PLAYERTOTAL+=1 ))
                    else 
                        (( PLAYERTOTAL+=11 ))
                    fi 
            fi
        done  
     
     echo "The total of your cards is $PLAYERTOTAL." 
     sleep 1 

     if [[ $PLAYERTOTAL > 21 ]]
        then 
            echo "The total of your cards is greater than 21. You lose!"
            ((USERLOSTROUNDS++))
        else
            echo "The total of your cards is less than or equal to 21. You win!" 
            ((USERWONROUNDS++))
     fi 
     ((ROUND++))
     sleep 1 
     checkRounds 
}

#function - checks how many rounds user has won/lost 
function checkRounds(){
    if [[ $USERWONROUNDS == 3 ]];
        then 
            echo "You won 3 out of 5 rounds! Would you like to play again? Type YES or NO"
            playAgain
    fi 
    
    if [[ $USERLOSTROUNDS == 3 ]];
        then 
            echo "You lost 3 out of 5 rounds! Would you like to play again? Type YES or NO"
            playAgain
    fi 
    
    sleep 1
    gameLogic
}

#function - resets game and checks whether user would like to play again 
function checkResponse(){
    PLAYERCARDS=()
    PLAYERTOTAL=0
    ROUND=1
    USERWONROUNDS=0
    USERLOSTROUNDS=0
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    
while [[ $RESPONSE != "YES" && $RESPONSE != "NO" ]]
    do 
        echo "I did not understand your response. Please type YES or NO"
        RESPONSE=${RESPONSE^^}
        read RESPONSE
    done

if [[ $RESPONSE == "YES" ]]
    then 
        echo "Okay!"
        sleep 1
        startGame
    fi 

if [[ $RESPONSE == "NO" ]]
    then 
        sleep 1 
        echo "Maybe later! Bye!"
fi 
}

#Game intro 
echo "You chose Blackjack!"
startGame