#!/bin/bash 
#T2D: Need to handle the situation where the user guesses the same right or wrong guess twice 

#Game variables 
WORDS=( "APPLE" "BANANA" "ORANGE" "SCORPION" "UNICORN" "COMPUTER" "KEYBOARD" "LIZARD" "GUITAR" "ELEPHANT"
    "DOLPHIN" "MOUNTAIN" "RAINBOW" "JOURNEY" "VILLAGE" "CAPTAIN" "LIBRARY" "PICTURE" "HOLIDAY" "TREASURE"
    "ROCKET" "PENGUIN" "DIAMOND" "HOSPITAL" "SUNSHINE")
GUESSEDWORD="" 
GUESSES=()

#function - starts the game and selects the randomWord 
function startGame(){
    CHANCES=7
    GUESSES=()
    RANDOMWORD=$(randomWord)
    echo $RANDOMWORD
    sleep 1 
    drawHangman
    sleep 1 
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

#function - checks whether user's guess is right or wrong 
function checkGuess(){
    read GUESS
    GUESS=${GUESS^^}
    GUESSES+=("$GUESS")
    LETTERFOUND=false
    echo ${GUESSES[@]}
    GUESSEDWORD=""

    for ((i = 0; i<${#RANDOMWORD}; i++))
        do 
            for GUESSLETTER in "${GUESSES[@]}"
                do 
                
                if [[ $GUESSLETTER == ${RANDOMWORD:$i:1} ]]
                    then 
                        LETTERFOUND=true
                fi 
    done 
    
  if [[ $LETTERFOUND == true ]]
        then 
         
           GUESSEDWORD+=${RANDOMWORD:$i:1}
           LETTERFOUND=false
  else 
        GUESSEDWORD+="_"
    fi  
done 

# displays results of user's guess FIX THE BELOW LOGIC IT IS MESSED UP!!!
        sleep 1
        for guess in $GUESSES
            do  

        if [[ $RANDOMWORD == *$GUESS* && guess != $GUESS]];
            then 
                echo "${GUESS} IS in the word."
            else 
                echo "${GUESS} is NOT in the word."
                ((CHANCES--))
                drawHangman
        fi 
        while [[ guess == $GUESS ]]; 
            do 
                echo "You have already guessed ${GUESS}. Please choose another letter."
            done 
        done 

     
                

        #logic - user guesses word
        if [[ $GUESSEDWORD == $RANDOMWORD ]]
            then
                echo "You guessed the word!"
                echo $GUESSEDWORD
                playAgain
        fi 
        #logic - user reaches 7 guesses without guessing the word 
        if [[ $CHANCES == 0 ]]
            then 
                echo "You have no guesses remaining. You lose! The word was ${RANDOMWORD}."
                drawHangman
                playAgain
        fi  
        
        sleep 1
        echo $GUESSEDWORD
        sleep 1
        echo "You have ${CHANCES} guesses remaining."
        sleep 1
        echo "What is your next guess?"
        checkGuess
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
    if [[ $RESPONSE == "PLAY" ]]
        then 
            startGame
    elif [[ $RESPONSE == "HOME" ]]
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