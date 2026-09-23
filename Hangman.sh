#!/bin/bash 
#T2D: Complete hangman figurine logic 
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
    drawHangmanFigure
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

#function - play again logic once user completes game 
function playAgain(){
    echo "Would you like to play again? Type YES or NO."
    read RESPONSE 
    if [[ $RESPONSE == "YES" ]]
        then 
            startGame
    elif [[ $RESPONSE == "NO" ]]
        then 
            sleep 1 
            echo "Maybe later! Bye!"
    fi 

    while [[ $RESPONSE != "YES" && $RESPONSE != "NO" ]];
        do 
            echo "I did not understand your response. Please type YES or NO"
            read RESPONSE 
        done 
}

#function - checks whether user's guess is right or wrong 
function checkGuess(){
    read GUESS
    GUESS=${GUESS^^}
    GUESSES+=("$GUESS")
    LETTERFOUND=false
   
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

# displays results of user's guess 
        sleep 1
        if [[ $RANDOMWORD == *$GUESS* ]]
            then 
            echo "${GUESS} IS in the word."
            else 
            echo "${GUESS} is NOT in the word."
            ((CHANCES--))
        fi 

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
                drawHangmanFigure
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

#fix the figurine logic 
function drawHangmanFigure(){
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
# function play(){
#     read RESPONSE
#     RESPONSE=${RESPONSE^^}
# if [[ $RESPONSE == "YES" ]]
#     then 
#      
#         startGame
# elif [[ $RESPONSE == "NO" ]]
#     then 
#         sleep 1 
#         echo "Maybe later! Bye!"

# else 
#     sleep 1 
#     echo "I did not understand your response. Please type YES or NO"
#     play 
# fi

# }

#Game intro 
echo "You chose Hangman!"
startGame 