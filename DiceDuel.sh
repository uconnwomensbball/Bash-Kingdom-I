#!/bin/bash 

#Make it so that you can't pick the same ability -- take turns with who goes first? 

ROUND=1
DICE=(1 2 3 4 5 6)
ABILITIES=("1. Reroll one dice" "2. Randomly add +2 or -1 to score" "3. Switch one rolled dice with opponent")
COMPUTERSCORE=0
USERSCORE=0

function getRandomDice(){
    echo ${DICE[$(( RANDOM % ${#DICE[@]}))]}
}

function startGame(){
    sleep 1
    echo "You and the computer will each role 2 dice per round and will pick a special ability at the beginning of each round."
    sleep 2 
    echo "You will alternate who selects an ability first. Once a player has selected an ability, you cannot select it for that round."
    sleep 2 
    echo "The abilities are:" 
    sleep 1.5 
    echo "1. Reroll 1 of your dice"
    sleep 1.5
    echo "2. Randomly add +2 or -1 to your score"
    sleep 1.5
    echo "3. Switch one of your rolled dice with your opponent"
    sleep 3 
    echo "The goal is for the total of your dice to be greater than the computer's."
    sleep 1 
    echo "There are 5 rounds. You must win 3 out of 5 rounds to win the game." 
    sleep 1 
    playGame
}

function playGame(){
    COMPUTERGOESFIRST=false
    PLAYERDICE=( $(getRandomDice) $(getRandomDice) )
    COMPUTERDICE=( $(getRandomDice) $(getRandomDice) )
    sleep 1 
    echo "This is round $ROUND."
    sleep 1 
    #logic for if user goes first 
    if [[ $COMPUTERGOESFIRST == false ]];
        then 
            echo "Which special ability will you use this round? Enter the number of the ability:"
            echo "
            1. Reroll 1 dice
            2. Randomly add +2 or subtract -1 to score
            3. Switch one of rolled dice with opponent
            "
            read USERABILITYNUM

   #while loop to check whether user has entered 1, 2, or 3
    while [[ $USERABILITYNUM != 1 && $USERABILITYNUM != 2 && $USERABILITYNUM != 3 ]];
        do 
            echo "Please enter either 1, 2, or 3."
            read USERABILITY 
        done 

    elif [[ $COMPUTERGOESFIRST == true ]];
        then 
            COMPUTERABILITYNUM=$(( RANDOM % ${#ABILITIES[@]} ))
            echo "The computer chose ${ABILITIES[$COMPUTERABILITYNUM]}." 
            sleep 1
            AVAILABLEUSERABILITIES=("${ABILITIES[@]:0:$COMPUTERABILITYNUM}"
                                    "${ABILITIES[@]:$((COMPUTERABILITYNUM + 1))}")
            echo "Which special ability will you use this round? Enter the number of the ability:"
            echo "${AVAILABLEUSERABILITIES[@]}"
read USERABILITYNUM
   #while loop to check whether user has entered 1, 2, or 3
   #fix this! IT IS NOT RIGHT! 
    while [[ $AVAILABLEUSERABILITIES != 1 && $AVAILABLEUSERABILITIES != 2 && $AVAILABLEUSERABILITIES != 3 ]];
        do 
            echo "Please enter either 1, 2, or 3."
            read USERABILITYNUM 
        done 

    fi 
   sleep 1 
    echo "You chose ${ABILITIES[$USERABILITYNUM -1]}"
    #add in logic here where the computer can only choose what you didn't choose 
    echo "The computer chose ${ABILITIES[$COMPUTERABILITYNUM]}"

    echo "Your first roll: ${PLAYERDICE[0]}"
    sleep 2 
    echo "The computer's first roll: ${COMPUTERDICE[0]}"
    sleep 2 
    echo "Your second roll: ${PLAYERDICE[1]}"
    sleep 2 
    echo "The computer's second roll: ${COMPUTERDICE[1]}"
    sleep 2 
    echo "Your dice: ${PLAYERDICE[@]}"
    sleep 2 
    echo "Computer's dice: ${COMPUTERDICE[@]}"

    echo "USERABILITYNUM ${USERABILITYNUM}"
    #logic for which ability user chooses
    USERCHOICE=(1 2)
    RANDOMUSERCHOICE=$(( RANDOM % ${#USERCHOICE[@]} + 1))
    if [[ $USERABILITYNUM == 1 ]];
        then 
           
        
            if [[ $RANDOMUSERCHOICE == 1 ]];
                then 
                    echo "Your ${PLAYERDICE[0]} was rerolled."
                    PLAYERDICE=( $(getRandomDice) "${PLAYERDICE[1]}" )
                    echo "These are your new dice: ${PLAYERDICE[@]}"
            elif [[ $RANDOMUSERCHOICE == 2 ]];
                then 
                    echo "Your ${PLAYERDICE[1]} was rerolled."
                    PLAYERDICE=( "${PLAYERDICE[0]}" $(getRandomDice) )
                    echo "These are your new dice: ${PLAYERDICE[@]}"
            fi 

    elif [[ $USERABILITYNUM == 2 ]];
          then 
            if [[ $RANDOMUSERCHOICE == 1 ]];
                then 
                    PLAYERDICE=( "${PLAYERDICE[0]}" "${PLAYERDICE[1]}" 2 )
                    echo "These are the new PLAYERDICE: ${PLAYERDICE[@]}"
            elif [[ $RANDOMUSERCHOICE == 2 ]];
                then 
                    PLAYERDICE=( ${PLAYERDICE[0]} ${PLAYERDICE[1]} -1 )
                    echo "These are the new PLAYERDICE: ${PLAYERDICE[@]}"
            fi 
     elif [[ $USERABILITYNUM == 3 ]]; 
         then 
            if [[ $RANDOMUSERCHOICE == 1 ]];
                then 
                    NEWUSERRDICE=(${PLAYERDICE[0]}, ${COMPUTERDICE[1]})
                    NEWPCOMPUTERDICE=(${COMPUTERDICE[0]} ${PLAYERDICE[1]})
                    echo "Your ${PLAYERDICE[1]} was switched with computer's ${COMPUTERDICE[1]}."
                    sleep 1 
                    echo "The computer's dice are now ${NEWCOMPUTERDICE[@]}."
                    sleep 1 
                    echo "Your dice are now ${NEWCOMPUTERDICE[@]}."
            elif [[ $RANDOMUSERCHOICE == 2 ]];
                then 
                    NEWCOMPUTERDICE=(${COMPUTERDICE[0]} ${PLAYERDICE[1]})
                    NEWUSERDICE=(${PLAYERDICE[0]} ${COMPUTERDICE[1]})
                 
                    echo "Your ${PLAYERDICE[0]} was switched with computer's ${COMPUTERDICE[0]}."
                    sleep 1 
                    echo "The computer's dice are now ${NEWCOMPUTERDICE[@]}."
                    sleep 1 
                    echo "Your dice are now ${NEWPLAYERDICE[@]}."
            fi 
    fi 

    #computer's ability randomly decided
    #COMPUTERABILITYNUM=$(( RANDOM % ${#ABILITIES[@]} ))
    
#if computer selects Ability 1 
    if [[ $COMPUTERABILITYNUM == 1 ]]; 
        then 
       
            NEWCOMPUTERDICE=(${COMPUTERDICE[0]} getRandomDice)

#if computer selects Ability 2
    elif [[ $COMPUTERABILITYNUM == 2 ]];
        then

            ADDTOSCORE=(1 2)
            RANDOMADDTOSCORE=$(( RANDOM % ${#ADDTOSCORE[@]} ))

            if [[ $RANDOMADDTOSCORE == 1 ]];
                then 
                    echo "1 was subtracted from the computer's score."
                    COMPUTERSCORE-=1
            elif [[ $RANDOMADDTOSCORE == 2 ]];
                then 
                    echo "+2 was added to the computer's score."
                    COMPUTERSCORE+=2
            fi 
#if computer selects Ability 3 
    elif [[ $COMPUTERABILITYNUM == 3 ]]; 
        then 
      
         
            WHICHOPPDICE=(1 2)
            RANDOMWHICHOPPDICE=$(( RANDOM % ${#WHICHOPPDICE[@]} ))
            if [[ $RANDOMWHICHOPPDICE == 1 ]];
                then 
                    NEWCOMPUTERDICE=(${PLAYERDICE[0]}, ${COMPUTERDICE[1]})
                    NEWPLAYERDICE=(${COMPUTERDICE[0]} ${PLAYERDICE[1]})
                    echo "The computer switched your ${PLAYERDICE[0]} with its ${COMPUTERDICE[0]}."
                    sleep 1 
                    echo "The computer's dice are now $NEWCOMPUTERDICE."
                    sleep 1 
                    echo "Your dice are now $NEWCOMPUTERDICE."
            elif [[ $RANDOMWHICHOPPDICE == 2 ]];
                then 
                    NEWCOMPUTERDICE=(${COMPUTERDICE[0]} ${PLAYERDICE[1]})
                    NEWPLAYERDICE=(${PLAYERDICE[0]} ${COMPUTERDICE[1]})
                 
                    echo "The computer switched your ${PLAYERDICE[1]} with its ${COMPUTERDICE[1]}."
                    sleep 1 
                    echo "The computer's dice are now $NEWCOMPUTERDICE."
                    sleep 1 
                    echo "Your dice are now $NEWPLAYERDICE."
            fi 

    fi 

  

    calculateScores

}

function calculateScores(){
    COMPUTERGOESFIRST=!COMPUTERGOESFIRST
    COMPUTERSCORE=$(( ${COMPUTERDICE[0]} + ${COMPUTERDICE[1]} ))
    PLAYERSCORE=$(( ${PLAYERDICE[0]} + ${PLAYERDICE[1]} ))
    echo "After using ${ABILITIES[$COMPUTERABILITYNUM - 1]}, the computer's score is $COMPUTERSCORE."
    echo "After using ${ABILITIES[$USERABILITYNUM - 1]}, your score is $PLAYERSCORE."
}
#game intro 
echo "You chose Dice Duel!"
startGame