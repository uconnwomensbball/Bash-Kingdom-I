#!/bin/bash 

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
            while [[ $word == $RANDOMWORD ]]; 
                do 
                    RANDOMWORD=$(randomWord)
                done 
        done 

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

        #checks that user guessed a letter and not a number or a character 
        while [[ ! $GUESS =~ ^[a-zA-Z]$ ]];
            do 
                echo "Please guess a letter."
                read GUESS
                GUESS=${GUESS^^} 
            done 

        #if user's guess is not duplicative of a prior guess and is a letter, adds it to the GUESSES array 
        GUESSES+=("$GUESS")
        DUPLICATEGUESS=false
        LETTERFOUND=false
        echo "Your guesses: ${GUESSES[@]}"
        GUESSEDWORD=""

        #logic to check if user's guess is in the word and to display letters in the word in terminal 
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

        #displays whether GUESS is in the word in the terminal, decreases CHANCES, draws hangman figure 
        for guess in $GUESSES
            do  
                if [[ $RANDOMWORD == *$GUESS* && guess != $GUESS ]];
                    then 
                        echo "${GUESS} IS in the word."
                    else 
                        echo "${GUESS} is NOT in the word."
                        ((CHANCES--))
                        sleep 1 
                        drawHangman
                fi 
            done 

        #logic for when user correctly guesses the word 
        if [[ $GUESSEDWORD == $RANDOMWORD ]];
            then
                echo "You guessed the word!"
                sleep 1 
                echo $GUESSEDWORD
                playAgain
            fi 

        #logic for when user reaches 7 incorrect guesses without guessing the word 
        if [[ $CHANCES == 0 ]];
            then 
                sleep 1 
                echo "You have no guesses remaining. You lose! The word was ${RANDOMWORD}."
                playAgain
            fi  
            
        sleep 1
        echo $GUESSEDWORD
        sleep 1
        echo "You have ${CHANCES} guess(es) remaining."
        sleep 1
        echo "What is your next guess?"
        
    #end of while loop (see line 53 above)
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
            startGame
    elif [[ $RESPONSE == "HOME" ]];
        then 
            sleep 1 
            ./BashKingdomI.sh
    elif [[ $RESPONSE == "CLOSE" ]];
        then 
            echo "Okay! See you next time!"
            exit 
    fi 

    return 
}

#Game intro 
echo "You chose Hangman!"
startGame 