#!/bin/bash 


#Instructions. You and the computer will each roll 3 dice.  
#There are 5 rounds. You and the computer can pick one special ability at the beginning of each round. 
#Ability #1: Reroll 1 of your dice Ability #2: Randomly add either +2 or -1 to your score Ability #3 Switch one of your rolled dice with one of the other player's dice.
#You must win 3 out of 5 rounds to win the game. 
ROUND=1
DICE=(1 2 3 4 5 6)
ABILITIES=("Reroll one of your dice" "Randomly add +2 or -1 to your score" "Switch one of your rolled dice with your opponent")

function getRandomDice(){
    echo ${DICE[$(( RANDOM % ${#DICE[@]}))]}
}

function startGame(){
    sleep 1
    echo "You and the computer will each role 2 dice per round and will pick a special ability at the beginning of each round."
    sleep 2 
    echo "The abilities are:" 
    sleep 1 
    echo "1. Reroll 1 of your dice"
    sleep 1
    echo "2. Randomly add +2 or -1 to your score"
    sleep 1 
    echo "3. Switch one of your rolled dice with your opponent"
    sleep 3 
    echo "The goal is for the total of your dice to be greater than the computer's."
    sleep 1 
    echo "There are 5 rounds. You must win 3 out of 5 rounds to win the game." 
    sleep 1 
    playGame
}

function playGame(){
    PLAYERDICE=( $(getRandomDice) $(getRandomDice) )
    COMPUTERDICE=( $(getRandomDice) $(getRandomDice) )

    echo "This is round $ROUND."
    sleep 1 
    echo "Which special ability will you use this round? Enter the number of the ability:
    1. Reroll 1 of your dice
    2. Randomly add +2 or -1 to your score
    3. Switch one of your rolled dice with your opponent
    "
    read USERABILITY
    #check if user entered 1, 2, or 3 
    if [[ $USERABILITY == 1 ]];
        then 
            echo "You chose ${ABILITIES[0]}."
    elif [[ $USERABILITY == 2 ]];
        then 
            echo "You chose ${ABILITIES[1]}."
    elif [[ $USERABILITY == 3 ]]; 
        then 
            echo "You chose ${ABILITIES[2]}."
    fi 

    echo "Your first roll: ${PLAYERDICE[0]}"
    sleep 1 
    echo "The computer's first roll: ${COMPUTERDICE[0]}"
    sleep 1 
    echo "Your second roll: ${PLAYERDICE[1]}"
    sleep 1 
    echo "The computer's second roll: ${COMPUTERDICE[1]}"
    sleep 1 
    echo "Your dice: ${PLAYERDICE[@]}"
    sleep 1 
    echo "Computer's dice: ${COMPUTERDICE[@]}"
}

#game intro 
echo "You chose Dice Duel!"
startGame