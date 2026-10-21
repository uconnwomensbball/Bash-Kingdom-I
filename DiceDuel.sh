#!/bin/bash 


#Instructions. You and the computer will each roll 3 dice.  
#There are 5 rounds. You and the computer can pick one special ability at the beginning of each round. 
#Ability #1: Reroll 1 of your dice Ability #2: Randomly add either +2 or -1 to your score Ability #3 Switch one of your rolled dice with one of the other player's dice.
#You must win 3 out of 5 rounds to win the game. 
ROUND=1
DICE=(1 2 3 4 5 6)
ABILITIES=("Reroll one of your dice" "Randomly add +2 or -1 to your score" "Switch one of your rolled dice with your opponent")

function startGame(){
    #add startGame logic
    echo "You and the computer will each role 2 dice per round."
    sleep 1 
    echo "You and the computer will pick one special ability at the beginning of each round."
    sleep 1 
    echo "The abilities are: 
    1. Reroll 1 of your dice
    2. Randomly add +2 or -1 to your score
    3. Switch one of your rolled dice with your opponent"
    sleep 1 
    echo "There are 5 rounds." 

    playGame
    
}


function playGame(){
    echo "This is round $ROUND."
    echo "Which special ability do you want this round? Enter the number of the ability:
    1. Reroll 1 of your dice
    2. Randomly add +2 or -1 to your score
    3. Switch one of your rolled dice with your opponent
    "
    read USERABILITY
    #check if user entered 1, 2, or 3 
    if [[ USERABILITY == 1 ]];
        echo "You chose [Ability]"
    
}
#game intro 
echo "You chose Dice Duel!"
startGame