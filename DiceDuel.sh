#!/bin/bash 

#game variables 
ROUND=1
USERWONROUNDS=0
USERLOSTROUNDS=0
DICE=(1 2 3 4 5 6)
ABILITIES=("1. Reroll one dice" "2. Add +2 or -1 to score" "3. Switch one rolled dice with opponent")
COMPUTERSCORE=0
USERSCORE=0
COMPUTERGOESFIRST=false

#function - generates random die 
function getRandomDice(){
    echo ${DICE[$(( RANDOM % ${#DICE[@]}))]}
}

#function - starts the game/gives game instructions to user  
function startGame(){
    sleep 1
    echo "You and the computer will each role 2 dice per round and will pick a special ability at the beginning of each round."
    sleep 2 
    echo "Yes--'die' is the plural form of 'dice,' however, because it sounds morbid, the gramatically incorrect 'dice' is used throughout. :)"
    sleep 2 
    echo "You will alternate who selects an ability first. Once a player has selected an ability, you cannot select it for that round."
    sleep 2 
    echo "The abilities are:" 
    sleep 1.5 
    echo "1. Randomly reroll 1 of your dice"
    sleep 1.5
    echo "2. Randomly add +2 or -1 to your score"
    sleep 1.5
    echo "3. Randomly switch one of your rolled dice with your opponent"
    sleep 3 
    echo "The goal for every round is for the total of your dice to be greater than the computer's."
    sleep 2 
    echo "There are 5 rounds. You must win 3 out of 5 rounds to win the game." 
    sleep 2 
    playGame
}

#function - core game logic 
function playGame(){
    #logic - switches who goes first every round 
    if [[ $ROUND > 1 && $COMPUTERGOESFIRST == false ]]; 
        then 
            COMPUTERGOESFIRST=true
    else 
        COMPUTERGOESFIRST=false
    fi 

    #resets variables each round 
    COMPUTERSCORE=0
    USERSCORE=0
    PLAYERDICE=( $(getRandomDice) $(getRandomDice) )
    COMPUTERDICE=( $(getRandomDice) $(getRandomDice) )
    NEWPLAYERDICE=()
    NEWCOMPUTERDICE=()
    sleep 1 
    echo "This is Round $ROUND."
    sleep 2 

    #logic for when user goes first 
    if [[ $COMPUTERGOESFIRST == false ]];
        then 
            echo "You will go first this round."
            sleep 1 
            echo "Which special ability will you use this round? Enter the number of the ability:"
            sleep 1.5 
            echo "1. Reroll 1 dice"
            sleep 1 
            echo "2. Add +2 or subtract -1 to score"
            sleep 1 
            echo "3. Switch one of rolled dice with opponent"
            sleep 1 
            read USERABILITYNUM

   #while loop to check whether user has entered 1, 2, or 3
    while [[ $USERABILITYNUM != 1 && $USERABILITYNUM != 2 && $USERABILITYNUM != 3 ]];
        do 
            echo "Please enter either 1, 2, or 3."
            read USERABILITYNUM 
        done 

    #allows computer to only select an ability not chosen by the user 
    AVAILABLECOMPUTERABILITIES=("${ABILITIES[@]:0:$USERABILITYNUM-1}"
                                "${ABILITIES[@]:$((USERABILITYNUM))}")

    COMPUTERABILITYNUM=$(( RANDOM % ${#AVAILABLECOMPUTERABILITIES[@]} ))

    #makes COMPUTERABILITYNUM match indexing of ABILITIES array
    if (( USERABILITYNUM == 1 ));
        then 
            (( COMPUTERABILITYNUM++ ))
    elif (( USERABILITYNUM == 2 ));
        then 
            if (( COMPUTERABILITYNUM == 1 ));
                then 
                    (( COMPUTERABILITYNUM++ ))
            fi 
    fi 

    #logic for when computer goes first 
    elif [[ $COMPUTERGOESFIRST == true ]];
        then 
            echo "The computer will go first this round."
            sleep 2
            COMPUTERABILITYNUM=$(( RANDOM % ${#ABILITIES[@]} ))
            echo "The computer chose ${ABILITIES[$COMPUTERABILITYNUM]}." 
            sleep 2
            AVAILABLEUSERABILITIES=("${ABILITIES[@]:0:$COMPUTERABILITYNUM}"
                                    "${ABILITIES[@]:$((COMPUTERABILITYNUM + 1))}")
            echo "Which special ability will you use this round? Enter the number of the ability:"
            echo "${AVAILABLEUSERABILITIES[@]}"
            
            passedChecks=false
            while [[ $passedChecks == false ]];
                do 
                    read USERABILITYNUM
                    validateUserInput
                done 
    fi

    sleep 1 
    echo "You chose ${ABILITIES[$USERABILITYNUM -1]}"
    sleep 1.5 

    if [[ $COMPUTERGOESFIRST == false ]];
        then  
            echo "The computer chose ${ABILITIES[$COMPUTERABILITYNUM]}"
    fi 
    sleep 2 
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
    sleep 2 

  #game logic - order of functions is determined by who goes first
  if [[ $COMPUTERGOESFIRST == false ]];
        then 
            usersturn
            computersturn
            calculateScores
    elif [[ $COMPUTERGOESFIRST == true ]];
        then 
            computersturn
            usersturn 
            calculateScores
    fi 
}

#function - checks that user entered the number of an available ability 
function validateUserInput(){
  passedCheckOne=false
  passedCheckTwo=false

    #checks whether user entered 1, 2, or 3
    if [[ ! $USERABILITYNUM =~ ^[123]$ || $USERABILITYNUM < 1 || $USERABILITYNUM > 3 ]]; 
        then 
            echo "Please enter a number from 1 to 3."
    else 
        passedCheckOne=true 
    fi  

    #checks that user did not pick the same ability as the computer 
    if (( USERABILITYNUM == COMPUTERABILITYNUM + 1 ));
        then 
            if (( COMPUTERABILITYNUM == 0 ));
                then 
                echo "The computer already chose that ability. You must enter either 2 or 3."
            elif (( COMPUTERABILITYNUM == 1 )); 
                then 
                echo "The computer already chose that ability. You must enter either 1 or 3."
            elif (( COMPUTERABILITYNUM == 2 ));
                then 
                echo "The computer already chose that ability. You must enter either 1 or 2."
            fi
    else 
        passedCheckTwo=true 
    fi

    #if both checks pass, passedChecks = true  
   if [[ $passedCheckOne == true && $passedCheckTwo == true ]];
        then 
            passedChecks=true 
        fi 
}

#function - handles user's turn 
    function usersturn(){
        USERCHOICE=(1 2)
        RANDOMUSERCHOICE=$(( RANDOM % ${#USERCHOICE[@]} + 1 ))
        #if user selects Ability 1 
        if (( USERABILITYNUM == 1 ));
            then 
                if (( RANDOMUSERCHOICE == 1 ));
                    then 
                        echo "Your ${PLAYERDICE[0]} was rerolled."
                        sleep 2 
                        PLAYERDICE=( $(getRandomDice) "${PLAYERDICE[1]}" )
                        echo "You rolled a ${PLAYERDICE[0]}."
                        sleep 2
                        echo "These are your new dice: ${PLAYERDICE[@]}"
                elif (( RANDOMUSERCHOICE == 2 ));
                    then 
                        echo "Your ${PLAYERDICE[1]} was rerolled."
                        sleep 2 
                        PLAYERDICE=( "${PLAYERDICE[0]}" $(getRandomDice) )
                        echo "You rolled a ${PLAYERDICE[1]}."
                        sleep 2
                        echo "These are your new dice: ${PLAYERDICE[@]}"
                fi 
        #if user selects Ability 2 
        elif (( USERABILITYNUM == 2 ));
            then 
                if (( RANDOMUSERCHOICE == 1 ));
                    then 
                        echo "+2 will be added to your score."
                        (( USERSCORE+=2 ))
                elif (( RANDOMUSERCHOICE == 2 ));
                    then 
                        echo "-1 will be subtracted from your score."
                        (( USERSCORE-=1 ))
                fi 
        #if user selects Ability 3 
        elif (( USERABILITYNUM == 3 )); 
            then 
                if (( RANDOMUSERCHOICE == 1 ));
                    then 
                        NEWPLAYERDICE=( ${PLAYERDICE[0]} ${COMPUTERDICE[1]} )
                        NEWCOMPUTERDICE=( ${COMPUTERDICE[0]} ${PLAYERDICE[1]} )
                        echo "Your ${PLAYERDICE[1]} was switched with the computer's ${COMPUTERDICE[1]}."
                        sleep 2 
                        echo "The computer's dice are now ${NEWCOMPUTERDICE[@]}."
                        sleep 2 
                        echo "Your dice are now ${NEWPLAYERDICE[@]}."
                elif (( RANDOMUSERCHOICE == 2 ));
                    then 
                        NEWPLAYERDICE=( ${COMPUTERDICE[0]} ${PLAYERDICE[1]} )
                        NEWCOMPUTERDICE=( ${PLAYERDICE[0]} ${COMPUTERDICE[1]} )

                        echo "Your ${PLAYERDICE[0]} was switched with the computer's ${COMPUTERDICE[0]}."
                        sleep 2 
                        echo "The computer's dice are now ${NEWCOMPUTERDICE[@]}."
                        sleep 2 
                        echo "Your dice are now ${NEWPLAYERDICE[@]}."
                fi 
                PLAYERDICE=("${NEWPLAYERDICE[@]}")
                COMPUTERDICE=("${NEWCOMPUTERDICE[@]}")
        fi 
    }

#function - handles computer's turn 
function computersturn(){
    COMPUTERCHOICE=(1 2)
    RANDOMCOMPUTERCHOICE=$(( RANDOM % ${#COMPUTERCHOICE[@]} + 1))
    #if computer selects Ability 1 
    if (( COMPUTERABILITYNUM == 0 )); 
        then            
                if (( RANDOMCOMPUTERCHOICE == 1 ));
                    then 
                        echo "The computer's ${COMPUTERDICE[0]} was rerolled."
                        sleep 2 
                        COMPUTERDICE=( $(getRandomDice) "${COMPUTERDICE[1]}" )
                        echo "The computer rolled a ${COMPUTERDICE[0]}."
                        sleep 2
                        echo "These are the computer's new dice: ${COMPUTERDICE[@]}"
                        sleep 2
                elif (( RANDOMCOMPUTERCHOICE == 2 ));
                    then 
                        echo "The computer's ${COMPUTERDICE[1]} was rerolled."
                        sleep 2 
                        COMPUTERDICE=( "${COMPUTERDICE[0]}" $(getRandomDice) )
                        echo "The computer rolled a ${COMPUTERDICE[1]}."
                        sleep 2 
                        echo "These are the computer's new dice: ${COMPUTERDICE[@]}"
                fi 
    #if computer selects Ability 2
    elif (( COMPUTERABILITYNUM == 1 ));
        then
           if (( RANDOMCOMPUTERCHOICE == 1 ));
                then 
                    echo "-1 will be subtracted from the computer's score."
                    (( COMPUTERSCORE-=1 ))
            elif (( RANDOMCOMPUTERCHOICE == 2 ));
                then 
                    echo "+2 will be added to the computer's score."
                    (( COMPUTERSCORE+=2 ))
            fi 
    #if computer selects Ability 3 
    elif (( COMPUTERABILITYNUM == 2 )); 
        then 
            if (( RANDOMCOMPUTERCHOICE == 1 ));
                then 
                    NEWCOMPUTERDICE=( ${PLAYERDICE[0]} ${COMPUTERDICE[1]} )
                    NEWPLAYERDICE=( ${COMPUTERDICE[0]} ${PLAYERDICE[1]} )
                    echo "The computer switched your ${PLAYERDICE[0]} with its ${COMPUTERDICE[0]}."
                    sleep 2
                    echo "The computer's dice are now ${NEWCOMPUTERDICE[@]}."
                    sleep 2 
                    echo "Your dice are now ${NEWPLAYERDICE[@]}."
            elif (( RANDOMCOMPUTERCHOICE == 2 ));
                then 
                    NEWCOMPUTERDICE=( ${COMPUTERDICE[0]} ${PLAYERDICE[1]} )
                    NEWPLAYERDICE=( ${PLAYERDICE[0]} ${COMPUTERDICE[1]} )
                 
                    echo "The computer switched your ${PLAYERDICE[1]} with its ${COMPUTERDICE[1]}."
                    sleep 2 
                    echo "The computer's dice are now ${NEWCOMPUTERDICE[@]}."
                    sleep 2 
                    echo "Your dice are now ${NEWPLAYERDICE[@]}."
            fi 
              PLAYERDICE=("${NEWPLAYERDICE[@]}")
              COMPUTERDICE=("${NEWCOMPUTERDICE[@]}")
    fi 
}

#function - calculates the user's and computer's scores for each round; initiates start of next round 
function calculateScores(){
   
    (( COMPUTERSCORE += COMPUTERDICE[0] + COMPUTERDICE[1] )) 
    (( USERSCORE += PLAYERDICE[0] + PLAYERDICE[1] ))   

    sleep 2 
    echo "Your score for this round is $USERSCORE."
    sleep 2 
    echo "The computer's score for this round is $COMPUTERSCORE."
    sleep 2 
   
    if (( $USERSCORE > $COMPUTERSCORE )); 
        then 
            echo "Your score is greater than the computer's--you win the round!"
            (( USERWONROUNDS++ ))
       
    elif (( $USERSCORE < $COMPUTERSCORE ));
        then 
            echo "Your score is less than the computer's--you lose the round!"
            (( USERLOSTROUNDS++ ))
              
    elif (( $USERSCORE == $COMPUTERSCORE )); 
        then 
            echo "Your score is not greater than the computer's--you lose the round!"
            (( USERLOSTROUNDS++ ))
    fi 

    if (( $USERWONROUNDS == 3 )); 
        then 
            sleep 1.5
            echo "You won 3 rounds! You win the game!"
            playAgain
    fi 

    if (( $USERLOSTROUNDS == 3 ));
        then    
            sleep 1.5
            echo "You lost 3 rounds! You lose the game!"
            playAgain
    fi 

    sleep 2 
    (( ROUND++ ))
    playGame
}

#function - checks whether user would like to play again, return to home interface, or close BashKingdom I; also resets game 
function playAgain(){
    echo "Would you like to play again, return to the home interface, or close BashKingdom? Type PLAY, HOME or CLOSE."
    read RESPONSE
    RESPONSE=${RESPONSE^^}

    #logic for if user types something other than "PLAY", "HOME" or "CLOSE"
    while [[ $RESPONSE != "PLAY" && $RESPONSE != "HOME" && $RESPONSE != "CLOSE" ]]; 
        do 
            echo "I did not understand your response. Please type PLAY, HOME or CLOSE."
            read RESPONSE
            RESPONSE=${RESPONSE^^} 
        done 
    
    if [[ $RESPONSE == "PLAY" ]];
        then 
            ROUND=1
            USERWONROUNDS=0
            USERLOSTROUNDS=0
            playGame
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
echo "You chose Dice Duel!"
startGame