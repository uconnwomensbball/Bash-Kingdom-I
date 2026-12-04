#!/bin/bash 
#IDEAS - if CPU's first card is 10 or more, make it only 30% likely to hit?
#T2D - I think there is a bug where Queen and King equal 10 for player and computer totals 
#Variables 
DECK=(1 2 3 4 5 6 7 8 9 10 "JACK" "QUEEN" "KING" "ACE")
ROUND=1
USERWONROUNDS=0
USERLOSTROUNDS=0

#function - begins game 
function startGame(){
    sleep 1 
    echo "You must win 3 out of 5 rounds against the computer to win the game."
    sleep 2 
    echo "You will be dealt two cards. One card is hidden."
    sleep 2 
    echo "You can HIT to receive an additional card or STAY to reveal your hidden card and calculate your total."
    sleep 2 
    echo "Your goal is to get as close to 21 as possible without going over."
    sleep 2 
    echo "If the computer gets closer to 21 than you without going over, the computer wins the round."
    sleep 2 
    echo "Non-numbered cards have the following values: JACK - 10 QUEEN - 11 KING - 12 ACE - 11 unless it will cause you to go over 21, then 1."
    gameLogic
}

#function - draws random cards for user and computer 
function getRandomCard(){
    echo ${DECK[$(( RANDOM % ${#DECK[@]}))]}
}

#function - handles game logic 
function gameLogic(){
    PLAYERCARDS=()
    PLAYERCARDS+=( "$(getRandomCard)" "$(getRandomCard)" )
    COMPUTERCARDS=()
    COMPUTERCARDS+=( "$(getRandomCard)" "$(getRandomCard)" )

 case ${COMPUTERCARDS[0]} in
    11|12|13|JACK|QUEEN|KING|ACE)
        if (( RANDOM % 10 < 3 )); then
            COMPUTERCHOICE="HIT"
        else
            COMPUTERCHOICE="STAY"
        fi
        ;;
    *)
        COMPUTERCHOICE="HIT"
        ;;
esac

    sleep 2 
    echo "This is Round $ROUND."
    sleep 2 

#computer's decision on whether to HIT or STAY
    echo "The computer drew ${COMPUTERCARDS[0]}." 
    sleep 2 
    echo "The computer chose to $COMPUTERCHOICE."

#logic for user's decision to HIT or STAY
    sleep 2 
    echo "You drew ${PLAYERCARDS[0]}."
    sleep 1 
    echo "Would you like to hit or stay? Type HIT or STAY"
    read RESPONSE
    RESPONSE=${RESPONSE^^}

while [[ $RESPONSE != "HIT" && $RESPONSE != "STAY" ]];
    do
       echo "I did not understand your response. Please type HIT or STAY"
       read RESPONSE 
       RESPONSE=${RESPONSE^^}
    done 

if [[ $RESPONSE == "HIT" ]]
    then 
        PLAYERCARDS+=( "$(getRandomCard)" )
        sleep 1
        echo "You chose to HIT."
        sleep 1 
        echo "You drew ${PLAYERCARDS[2]}."
        sleep 1 
        echo "Your hidden card was ${PLAYERCARDS[1]}."
        sleep 1 
        echo "Your cards: ${PLAYERCARDS[@]}"
        calculatePlayerTotal
    fi 

if [[ $RESPONSE == "STAY" ]]
    then 
        echo "You chose to STAY."
        sleep 1 
        echo "Your hidden card was ${PLAYERCARDS[1]}."
        sleep 1 
        echo "Your cards: ${PLAYERCARDS[@]}"
        calculatePlayerTotal 
    fi 

#logic for computer's decision on whether to HIT or STAY
if [[ $COMPUTERCHOICE == "HIT" ]];
    then 
        COMPUTERCARDS+=( "$(getRandomCard)" )
        sleep 1 
        echo "The computer drew ${COMPUTERCARDS[2]}."
        sleep 1 
        echo "The computer's hidden card was ${COMPUTERCARDS[1]}."
        sleep 1 
        echo "Computer's cards: ${COMPUTERCARDS[@]}"
        calculateComputerTotal
    fi 

if [[ $COMPUTERCHOICE == "STAY" ]];
    then 
        echo "The computer's hidden card was ${COMPUTERCARDS[1]}."
        sleep 1 
        echo "Computer's cards: ${COMPUTERCARDS[@]}"
        calculateComputerTotal 
    fi 

#totals announced in terminal 
    echo "The total of your cards is $PLAYERTOTAL." 
    sleep 1 
    echo "The total of the computer's cards is $COMPUTERTOTAL."
    sleep 1 

#logic for determining who won the round 
     if (( $PLAYERTOTAL > 21 && $COMPUTERTOTAL <= 21 )); 
        then 
            echo "The total of your cards is greater than 21 and the total of the computer's cards is less than or equal to 21. You lose!"
            ((USERLOSTROUNDS++))
    elif (( $PLAYERTOTAL > 21 && $COMPUTERTOTAL > 21 ));
        then 
            echo "You and the computer both went over 21. You lose!"
            ((USERLOSTROUNDS++))
    elif (( $PLAYERTOTAL <= 21 && $COMPUTERTOTAL > 21 ));
        then 
            echo "The total of your cards is less than 21 and the total of the computer's cards is greater than 21. You win!"
            ((USERWONROUNDS++))
    elif (( $PLAYERTOTAL <= 21 && $COMPUTERTOTAL <=21 ));
        then 
            if (( 21 - $PLAYERTOTAL < 21 - $COMPUTERTOTAL ));
                then 
                    echo "The total of your cards is closer to 21 than the computer. You win!" 
                    ((USERWONROUNDS++))
            elif (( 21 - $PLAYERTOTAL > 21 - $COMPUTERTOTAL ));
                then 
                    echo "The total of the computer's cards is closer to 21 than you. You lose!"
                    ((USERLOSTROUNDS++))
            else 
                echo "The total of your cards and the computer's cards is the same! You lose!"
            fi 
     fi 

     sleep 1 
     checkRounds 
}

#function - calculates total of user's cards 
function calculatePlayerTotal(){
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
                    if (( $PLAYERTOTAL + 11 > 21 ))
                        then 
                            (( PLAYERTOTAL+=1 ))
                    else 
                        (( PLAYERTOTAL+=11 ))
                    fi 
            fi
        done  
}

#function - calculate total of computer's cards 
function calculateComputerTotal(){
    COMPUTERTOTAL=0
    
    for ((i = 0; i < ${#COMPUTERCARDS[@]}; i++))
        do 
            if [[ ${COMPUTERCARDS[$i]} == "JACK" || ${COMPUTERCARDS[$i]} == "QUEEN" || ${COMPUTERCARDS[$i]} == "KING" ]]
                then 
                    (( COMPUTERTOTAL+=10 ))
            else 
                (( COMPUTERTOTAL+=${COMPUTERCARDS[$i]} ))
            fi
        done  
        
    for ((i = 0; i < ${#COMPUTERCARDS[@]}; i++))
        do 
            if [[ ${COMPUTERCARDS[$i]} == "ACE" ]]
                then 
                    if (( $COMPUTERTOTAL + 11 > 21 ))
                        then 
                            (( COMPUTERTOTAL+=1 ))
                    else 
                        (( COMPUTERTOTAL+=11 ))
                    fi 
            fi
        done  
}

#function - checks how many rounds user has won/lost 
function checkRounds(){
    if [[ $USERWONROUNDS == 3 ]];
        then 
            echo "You won 3 rounds!"
            playAgain
    elif [[ $USERLOSTROUNDS == 3 ]];
        then 
            echo "You lost 3 rounds!"
            playAgain
    else 
        echo "You have won $USERWONROUNDS out of $ROUND rounds."
    fi

    ((ROUND++))
    sleep 1
    gameLogic
}

#function - checks whether user would like to play again and resets game 
function playAgain(){
    echo "Would you like to play again or return to the home screen? Type PLAY, HOME or NO."
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    
    if [[ $RESPONSE == "PLAY" ]];
        then 
            PLAYERCARDS=()
            PLAYERTOTAL=0
            ROUND=1
            USERWONROUNDS=0
            USERLOSTROUNDS=0
            startGame
    elif [[ $RESPONSE == "HOME" ]];
        then 
            ./BashKingdomI.sh
    elif [[ $RESPONSE == "NO" ]];
        then 
            echo "Okay! Bye!"
            exit 
    fi 

    while [[ $RESPONSE != "PLAY" && $RESPONSE != "HOME" && $RESPONSE != "NO" ]]
        do 
            echo "I did not understand your response. Please type PLAY, HOME, or NO."
            RESPONSE=${RESPONSE^^}
            read RESPONSE
        done
}

#Game intro 
echo "You chose Blackjack!"
startGame