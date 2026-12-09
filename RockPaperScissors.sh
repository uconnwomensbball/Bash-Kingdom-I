#!/bin/bash 

#Game variables 
PLAYERSCORE=0
COMPUTERSCORE=0
ROUND=1

#function - begins game; recites game instructions  
function startGame(){
    sleep 1
    echo "Each round, you will choose either rock, paper or scissors."
    sleep 1 
    echo "Rock beats scissors, paper beats rock, and scissors beats paper."
    sleep 2 
    echo "The first player to win three rounds, wins the game." 
    sleep 2 
    echo "This is Round $ROUND."
    sleep 2
    echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
    gameLogic
}

#function - handles game logic 
function gameLogic(){
    read RESPONSE
    RESPONSE=${RESPONSE^^}

    #logic for if user types something other than "ROCK", "PAPER", or "SCISSORS"
    while [[ ! $RESPONSE == "ROCK" && ! $RESPONSE == "PAPER" && ! $RESPONSE == "SCISSORS" ]];
        do  
            echo "Please type either ROCK, PAPER or SCISSORS."
            read RESPONSE 
            RESPONSE=${RESPONSE^^}
        done 

    #announces user and computer selection in terminal 
    PLAYERCHOICE=$RESPONSE
    echo "You chose $PLAYERCHOICE."
    sleep 2 
    echo "The computer is making its selection..."
    sleep 2 
    CHOICES=("ROCK" "PAPER" "SCISSORS")
    COMPUTERCHOICE=${CHOICES[$(( RANDOM % ${#CHOICES[@]}))]}    
    echo "The computer chose $COMPUTERCHOICE."
    sleep 2 
        
    #logic to determine who wins round based on user and computer choices 
    if [[ $PLAYERCHOICE == $COMPUTERCHOICE ]];
        then 
            echo "You both chose $PLAYERCHOICE. It's a tie!"   
    elif [[ $PLAYERCHOICE == "ROCK" ]];
            then 
                if [[ $COMPUTERCHOICE == "SCISSORS" ]];
                        then 
                            echo "$PLAYERCHOICE beats $COMPUTERCHOICE! You won the round!"
                            ((PLAYERSCORE++))
                elif [[ $COMPUTERCHOICE == "PAPER" ]];
                    then 
                        echo "$COMPUTERCHOICE beats $PLAYERCHOICE! You lost the round!"
                        ((COMPUTERSCORE++))
                fi 
    elif [[ $PLAYERCHOICE == "PAPER" ]];
        then 
            if [[ $COMPUTERCHOICE == "SCISSORS" ]];
                then 
                    echo "$COMPUTERCHOICE beats $PLAYERCHOICE! You lost the round!"
                    ((COMPUTERSCORE++))
            elif [[ $COMPUTERCHOICE == "ROCK" ]];
                then 
                    echo "$PLAYERCHOICE beats $COMPUTERCHOICE! You won the round!"
                    ((PLAYERSCORE++))
            fi 
    elif [[ $PLAYERCHOICE == "SCISSORS" ]];
        then 
            if [[ $COMPUTERCHOICE == "ROCK" ]];
                then 
                    echo "$COMPUTERCHOICE beats $PLAYERCHOICE! You lost the round!"
                    ((COMPUTERSCORE++))
            elif [[ $COMPUTERCHOICE == "PAPER" ]];
                then 
                    echo "$PLAYERCHOICE beats $COMPUTERCHOICE! You won the round!"
                    ((PLAYERSCORE++))
            fi 
    fi 
  
    #announces game standings in terminal
    sleep 2 
    echo "Game standings after Round $ROUND: PLAYERSCORE - $PLAYERSCORE COMPUTERSCORE - $COMPUTERSCORE"
    ((ROUND++))
    sleep 2
    checkScore 
    return 
}

#function - checks whether user has won 3 rounds or lost 3 rounds 
function checkScore(){
    if [[ $PLAYERSCORE == 3 ]];
        then 
            echo "You won three rounds--you win the game!" 
            sleep 1 
            playAgain
    elif [[ $COMPUTERSCORE == 3 ]];
        then 
            echo "The computer won three rounds--you lost the game!"
            sleep 1 
            playAgain
    else 
        echo "This is Round $ROUND."
        sleep 2 
        echo "Select rock, paper, or scissors. Type ROCK, PAPER or SCISSORS."
        gameLogic
    fi 
    return 
}

#function - checks whether user would like to play again, return to home interface, or close BashKingdom I; also resets game 
function playAgain(){
    echo "Would you like to play again, return to the home interface, or close BashKingdom? Type PLAY, HOME or CLOSE."
    read RESPONSE
    RESPONSE=${RESPONSE^^}
    
#logic for if user types something other than "PLAY", "HOME" or "CLOSE"
    while [[ $RESPONSE != "PLAY" && $RESPONSE != "HOME" && $RESPONSE != "CLOSE" ]];
        do 
            echo "I did not understand your response. Please type PLAY, HOME, or CLOSE."
            read RESPONSE
            RESPONSE=${RESPONSE^^}
        done

    if [[ $RESPONSE == "PLAY" ]];
        then 
            ROUND=1
            PLAYERSCORE=0
            COMPUTERSCORE=0
            startGame
    elif [[ $RESPONSE == "HOME" ]]; 
        then  
            ./BashKingdomI.sh
    elif [[ $RESPONSE == "CLOSE" ]];
        then 
            echo "Okay! See you next time!"
            exit 
    fi
    return  
}

#game intro 
echo "You chose Rock, Paper, Scissors!"
startGame