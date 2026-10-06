#!/bin/bash 

#T2D - need to continue testing to identify bugs--need to fix bug where user says NO to playing again and the game keeps running 
#Game variable 
PLAYERSCORE=0
COMPUTERSCORE=0
ROUND=1

#function - starts game 
function startGame(){
    echo "The first player to three, wins." 
    sleep 2 
    echo "This is Round $ROUND."
    sleep 2
    echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    if [[ ! $RESPONSE == "ROCK" && ! $RESPONSE == "PAPER" && ! $RESPONSE == "SCISSORS" ]]
        then 
        echo "Please type either ROCK, PAPER or SCISSORS."
        startGame
    else 
        PLAYERCHOICE=$RESPONSE
        echo "You chose $PLAYERCHOICE."
        sleep 2 
        echo "The computer is making its selection..."
        sleep 2 
        CHOICES=("ROCK" "PAPER" "SCISSORS")
        COMPUTERCHOICE=${CHOICES[$(( RANDOM % ${#CHOICES[@]}))]}
        echo "The computer chose $COMPUTERCHOICE."
        sleep 2 
        if [[ $PLAYERCHOICE == $COMPUTERCHOICE ]]
            then 
            echo "You both chose $PLAYERCHOICE. It's a tie!"
            
        elif [[ $PLAYERCHOICE == "ROCK" ]]
            then 
                if [[ $COMPUTERCHOICE == "SCISSORS" ]]
                    then 
                    echo "$PLAYERCHOICE beats $COMPUTERCHOICE! You won the round!"
                    ((PLAYERSCORE++))
                elif [[ $COMPUTERCHOICE == "PAPER" ]]
                    then 
                    echo "$COMPUTERCHOICE beats $PLAYERCHOICE! You lost the round!"
                    ((COMPUTERSCORE++))
                fi 
        elif [[ $PLAYERCHOICE == "PAPER" ]]
            then 
                if [[ $COMPUTERCHOICE == "SCISSORS" ]]
                    then 
                    echo "$COMPUTERCHOICE beats $PLAYERCHOICE! You lost the round!"
                    ((COMPUTERSCORE++))
                elif [[ $COMPUTERCHOICE == "ROCK" ]]
                    then 
                    echo "$PLAYERCHOICE beats $COMPUTERCHOICE! You won the round!"
                    ((PLAYERSCORE++))
                fi 
        elif [[ $PLAYERCHOICE == "SCISSORS" ]]
            then 
                if [[ $COMPUTERCHOICE == "ROCK" ]]
                    then 
                    echo "$COMPUTERCHOICE beats $PLAYERCHOICE! You lost the round!"
                    ((COMPUTERSCORE++))
                elif [[ $COMPUTERCHOICE == "PAPER" ]]
                    then 
                    echo "$PLAYERCHOICE beats $COMPUTERCHOICE! You won the round!"
                    ((PLAYERSCORE++))
                fi 
        fi 
    fi
  
    sleep 2 
    echo "Game standings after Round $ROUND: PLAYERSCORE - $PLAYERSCORE COMPUTERSCORE - $COMPUTERSCORE"
    ((ROUND++))
    sleep 2 

      if [[ $PLAYERSCORE == 3 ]];
        then 
        echo "You won three rounds--you win the game!" 
        playAgain
    elif [[ $COMPUTERSCORE == 3 ]]
        then 
        echo "The computer won three rounds--you lost the game!"
        playAgain
    else 
        echo "This is Round $ROUND."
        sleep 2 
        echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
        startGame

    fi 
}

function playAgain(){
    echo "Would you like to play again or return to the home screen? Type PLAY or HOME."
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    if [[ $RESPONSE == "PLAY" ]];
        then 
            ROUND=1
            PLAYERSCORE=0
            COMPUTERSCORE=0
            echo "The first player to three, wins." 
            sleep 2 
            echo "This is Round $ROUND."
            sleep 2
            echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
            startGame
    elif [[ $RESPONSE == "HOME" ]]; 
        then  
            ./BashKingdomI.sh
    fi 

while [[ $RESPONSE != "PLAY" && $RESPONSE != "HOME" ]]
    do 
        echo "I did not understand your response. Please type PLAY or HOME"
        read RESPONSE
        RESPONSE=${RESPONSE^^}  
    done 
}

#game intro 
echo "You chose Rock, Paper, Scissors!"
startGame