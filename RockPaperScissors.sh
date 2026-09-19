#!/bin/bash 

#T2D - need to continue testing to identify bugs--need to fix bug where user says NO to playing again and the game keeps running 
#Game variable 
PLAYERSCORE=0
COMPUTERSCORE=0
ROUND=1

#function - starts game 
function startGame(){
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

      if [[ $PLAYERSCORE == 3 ]]
        then 
        echo "You won three rounds--you win the game! Would you like to play again? Type YES or NO"
        playAgain
        
    elif [[ $COMPUTERSCORE == 3 ]]
        then 
        echo "The computer won three rounds--you lost the game! Would you like to play again? Type YES or NO"
        playAgain
    else 
        echo "This is Round $ROUND."
        sleep 2 
        echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
        startGame

    fi 
}

function playAgain(){
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    if [[ $RESPONSE == "YES" ]]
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
    else 
        echo "Maybe later! Bye!"
        return 
    fi 
}

#game intro 
echo "Welcome to Rock, Paper, Scissors! Would you like to play? Type YES or NO."
read RESPONSE
RESPONSE=${RESPONSE^^}
if [[ $RESPONSE == "YES" ]]
    then
        echo "The first player to three, wins." 
        sleep 2 
        echo "This is Round $ROUND."
        sleep 2
        echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
        startGame
else 
    echo "Maybe later! Bye!"
fi