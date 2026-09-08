#!/bin/bash 

#Game variable 
GUESSES=5

#Game functions 
#function - starts the game 
function startGame(){
    generateRandomNum
    echo "Ok! I am thinking of a number between 1 and 100. You have $GUESSES chances to guess the number correctly. What is your first guess?"
    checkGuess
}

#function - generates a random number 
function generateRandomNum(){
    RANDOMNUM=$(( RANDOM % 100 + 1 ))
}

#function - checks the user's guess against RANDOMNUM
function checkGuess(){
    read GUESS
    if [[ ! $GUESS =~ ^[0-9]+$ ]]
        then 
        echo "Please enter a number between 1 and 100."
        checkGuess
    else 
        if [[ $GUESS -gt $RANDOMNUM ]]
            then 
            (( GUESSES-- ))
            checkifZeroGuesses
            echo "Your guess is too high! You have $GUESSES guess(es) remaining."
            checkGuess
        elif [[ $GUESS -lt $RANDOMNUM ]]
            then 
            (( GUESSES-- ))
            checkifZeroGuesses
            echo "Your guess is too low! You have $GUESSES guess(es) remaining."
            checkGuess
        elif [[ $GUESS -eq $RANDOMNUM ]] 
            then 
            echo "You guessed right--the number was $RANDOMNUM!"
            playAgain
        else 
            echo "Please enter a number between 1 and 100."
            checkGuess
        fi
    fi
}

#function - checks if the user has reached 0 guesses
function checkifZeroGuesses(){
    if [[ $GUESSES == 0 ]]
        then
        echo "You are out of guesses--the number was $RANDOMNUM!"
        playAgain
    fi 
}

#function - restarts the game 
function playAgain(){
    GUESSES=5
    echo "Would you like to play again? Type YES or NO."
    read RESPONSE
    if [[ $RESPONSE == "YES" ]]
        then
        startGame
    else
        echo "Maybe later! Bye!"
    fi
}

#Game intro 
echo "Welcome to Guess the Number! Would you like to play? Type YES or NO."
read RESPONSE
if [[ $RESPONSE == "YES" ]]
    then 
    startGame
else 
    echo "Maybe later! Bye!"
fi