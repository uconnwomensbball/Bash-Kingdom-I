#!/bin/bash 
#T2D - add feature that user doesn't get same word as long as they play 
#Game variables 
WORDS=( "APPLE" "BANANA" "ORANGE" "SCORPION" "UNICORN" "COMPUTER" "KEYBOARD" "LIZARD" "GUITAR" "ELEPHANT"
    "DOLPHIN" "MOUNTAIN" "RAINBOW" "JOURNEY" "VILLAGE" "CAPTAIN" "LIBRARY" "PICTURE" "HOLIDAY" "TREASURE"
    "ROCKET" "PENGUIN" "DIAMOND" "HOSPITAL" "SUNSHINE")
GUESSEDWORD="" 
GUESSES=()
DUPLICATEGUESS=false
GUESSEDWORDS=()

#function - starts the game and selects the random word
function startGame(){
    CHANCES=7
    GUESSES=()
    RANDOMWORD=$(randomWord)
    GUESSEDWORDS+=("$RANDOMWORD")

#checks if the randomword was already guessed by user in prior round 
    for word in "${GUESSEDWORDS[@]}"
        do 
            while [[ $word == "$RANDOMWORD" ]]; 
                do 
                    RANDOMWORD=$(randomWord)
                done 
        done 

    echo $RANDOMWORD
    sleep 2 
    drawHangman
    sleep 2 
    echo "You have 7 chances to guess the word."
    sleep 1 
    echo "The word has ${#RANDOMWORD} letters."
    sleep 1 
    echo "What is your guess?"
    checkGuess
}

#function - selects random word from WORDS
function randomWord(){
    echo ${WORDS[$(( RANDOM % ${#WORDS[@]}))]}
}

#function - checks whether the user has already guessed the randomword
function checkRandomWordArray(){
    GUESSEDWORDS+=("$RANDOMWORD")
}


#function - checks whether user's guess is right or wrong 
function checkGuess(){

    while [[ $CHANCES != 0 ]];
        do 

        DUPLICATEGUESS=false
        read GUESS
        GUESS=${GUESS^^}
        
#checks if user's guess is duplicative of a prior guess 
        for guess in ${GUESSES[@]}
            do  
                if [[ "$guess" == "$GUESS" ]];
                    then 
                        DUPLICATEGUESS=true
                        break
                fi 
            done 

        while [[ $DUPLICATEGUESS == true ]]; 
            do 
                echo "You have already guessed ${GUESS}. Please choose another letter."
                DUPLICATEGUESS=false
                read GUESS
                GUESS=${GUESS^^}
                
                for guess in ${GUESSES[@]}
                    do  
                        if [[ "$guess" == "$GUESS" ]];
                            then 
                                DUPLICATEGUESS=true
                        fi 
                    done
            done      

#if user's guess is not duplicative, add it to the GUESSES array 
        GUESSES+=("$GUESS")
        DUPLICATEGUESS=false
        LETTERFOUND=false
        echo "Your guesses: ${GUESSES[@]}"
        GUESSEDWORD=""

#logic to check if user's guess is in the word and to display letters in the word
        for ((i = 0; i<${#RANDOMWORD}; i++))
            do 
                for GUESSLETTER in "${GUESSES[@]}"
                    do 
                        if [[ $GUESSLETTER == ${RANDOMWORD:$i:1} ]]; 
                            then 
                                LETTERFOUND=true
                        fi 
                    done 
            if [[ $LETTERFOUND == true ]]; 
                then 
                    GUESSEDWORD+=${RANDOMWORD:$i:1}
                    LETTERFOUND=false
            else 
                GUESSEDWORD+="_"
            fi  
        done 

#displays whether GUESS is in the word in the terminal, decreases CHANCES, draws hangman 
        for guess in $GUESSES
            do  
                if [[ $RANDOMWORD == *$GUESS* && guess != $GUESS ]];
                    then 
                        echo "${GUESS} IS in the word."
                    else 
                        echo "${GUESS} is NOT in the word."
                        ((CHANCES--))
                        drawHangman
                fi 
            done 

#logic for correctly guessing the word 
        if [[ $GUESSEDWORD == $RANDOMWORD ]];
            then
                echo "You guessed the word!"
                echo $GUESSEDWORD
                playAgain
            fi 
#logic for user reaching 7 guesses without guessing the word 
        if [[ $CHANCES == 0 ]];
            then 
                echo "You have no guesses remaining. You lose! The word was ${RANDOMWORD}."
                playAgain
            fi  
            
        sleep 1
        echo $GUESSEDWORD
        sleep 1
        echo "You have ${CHANCES} guesses remaining."
        sleep 1
        echo "What is your next guess?"
        
#end of while loop (see line 54 above)
    done 
}

#function - draws the hangman after each incorrect guess  
function drawHangman(){
    if [[ $CHANCES == 7 ]]; 
        then 
            echo "  +---+"
            echo "      |"
            echo "      |"
            echo "      |"
            echo "      |"
            echo "      |"
            echo "========="
    elif [[ $CHANCES == 6 ]];
        then 
            echo "  +---+"
            echo "  |   |"
            echo "      |"
            echo "      |"
            echo "      |"
            echo "      |"
            echo "========="
    elif [[ $CHANCES == 5 ]];
        then 
            echo "  +---+"
            echo "  |   |"
            echo "  O   |"
            echo "      |"
            echo "      |"
            echo "      |"
            echo "========="
    elif [[ $CHANCES == 4 ]];
        then 
            echo "  +---+"
            echo "  |   |"
            echo "  O   |"
            echo "  |   |"
            echo "      |"
            echo "      |"
            echo "========="
    elif [[ $CHANCES == 3 ]];
        then 
            echo "  +---+"
            echo "  |   |"
            echo "  O   |"
            echo "  |\  |"
            echo "      |"
            echo "      |"
            echo "========="
    elif [[ $CHANCES == 2 ]];
        then 
            echo "  +---+"
            echo "  |   |"
            echo "  O   |"
            echo " /|\  |"
            echo "      |"
            echo "      |"
            echo "========="
   elif [[ $CHANCES == 1 ]];
        then 
            echo "  +---+"
            echo "  |   |"
            echo "  O   |"
            echo " /|\  |"
            echo "   \  |"
            echo "      |"
            echo "========="

    elif [[ $CHANCES == 0 ]]; 
        then 
            echo "  +---+"
            echo "  |   |"
            echo "  O   |"
            echo " /|\  |"
            echo " / \  |"
            echo "      |"
            echo "========="
    fi 
}

#function - play again logic once user completes game 
function playAgain(){
    echo "Would you like to play again or return to the home screen? Type PLAY or HOME."
    read RESPONSE 
    RESPONSE=${RESPONSE^^}

    if [[ $RESPONSE == "PLAY" ]];
        then 
            startGame
    elif [[ $RESPONSE == "HOME" ]];
        then 
            sleep 1 
            ./BashKingdomI.sh
    fi 

    while [[ $RESPONSE != "PLAY" && $RESPONSE != "HOME" ]];
        do 
            echo "I did not understand your response. Please type PLAY or HOME"
            read RESPONSE
            RESPONSE=${RESPONSE^^}   
        done 
}

#Game intro 
echo "You chose Hangman!"
startGame 