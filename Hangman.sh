#!/bin/bash 

#Game variable 
WORDS=( "APPLE" "BANANA" "ORANGE" "SCORPION" "UNICORN" "COMPUTER" "KEYBOARD" "LIZARD" "GUITAR" "ELEPHANT"
    "DOLPHIN" "MOUNTAIN" "RAINBOW" "JOURNEY" "VILLAGE" "CAPTAIN" "LIBRARY" "PICTURE" "HOLIDAY" "TREASURE"
    "ROCKET" "PENGUIN" "DIAMOND" "HOSPITAL" "SUNSHINE")
GUESSEDWORD="" 
GUESSES=()
#function - selects the randomWord 
function randomWord(){
     echo ${WORDS[$(( RANDOM % ${#WORDS[@]}))]}
}

function startGame(){
    CHANCES=7
    GUESSES=()
    RANDOMWORD=$(randomWord)
    echo $RANDOMWORD
    echo "The word has ${#RANDOMWORD} letters."
    sleep 1 
    echo "What is your guess?"
    checkGuess
}

#function - play again logic once user completes game 
function playAgain(){
    echo "Would you like to play again? Type YES or NO."
    play
}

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

#display logic 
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

function play(){
    read RESPONSE
    RESPONSE=${RESPONSE^^}
if [[ $RESPONSE == "YES" ]]
    then 
        echo "Okay! You have 7 chances to guess the word."
        sleep 1
        startGame
elif [[ $RESPONSE == "NO" ]]
    then 
        sleep 1 
        echo "Maybe later! Bye!"

else 
    sleep 1 
    echo "I did not understand your response. Please type YES or NO"
    play 
fi

}

#Game intro 
echo "Welcome to Hangman! Would you like to play? Type YES or NO" 
play 