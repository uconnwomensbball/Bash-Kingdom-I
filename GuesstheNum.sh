#!/bin/bash 

#Game variables 
GUESSES=6
ROUND=1
USERWONROUNDS=0
USERLOSTROUNDS=0

#function - begins game; recites game instructions  
function startGame(){
    USERWONROUNDS=0
    USERLOSTROUNDS=0
    generateRandomNum 
    sleep 1
    echo "To win the game, you must win 2 out of 3 rounds."
    sleep 1
    echo "For each round, I will think of a number between 1 and 100. You have $GUESSES chances to guess the number correctly. What is your first guess?"
    checkGuess
    return 
}

#function - generates a random number 
function generateRandomNum(){
    RANDOMNUM=$(( RANDOM % 99 + 1 ))
}

#function - checks the user's guess against RANDOMNUM
function checkGuess(){
    read GUESS
    while [[ ! $GUESS =~ ^[0-9]+$ || $GUESS -gt 99 || $GUESS -lt 2 ]];
        do  
            echo "Please enter a number between 1 and 100."
            read GUESS
            GUESS=${GUESS^^}
        done 
   
    if [[ $GUESS -gt $RANDOMNUM ]];
        then 
            ((GUESSES--))
            checkifZeroGuesses
            echo "Your guess is too high! You have $GUESSES guess(es) remaining. What is your next guess?"
            checkGuess
    elif [[ $GUESS -lt $RANDOMNUM ]];
        then 
            ((GUESSES--))
            checkifZeroGuesses
            echo "Your guess is too low! You have $GUESSES guess(es) remaining. What is your next guess?"
            checkGuess   
    elif [[ $GUESS -eq $RANDOMNUM ]]; 
        then 
            echo "You guessed right--the number was $RANDOMNUM!"
            sleep 1
            ((USERWONROUNDS++))
            nextRound      
    fi
    return 
}

#function - handles game rounds
function nextRound(){
    generateRandomNum 
    GUESSES=6
    checkRounds
    echo "You have won $USERWONROUNDS out of $ROUND round(s)."
    sleep 1 
    ((ROUND++))
    echo "This is Round $ROUND."
    echo "I will think of a number between 1 and 100. You have 6 chances to guess the number correctly. What is your first guess?"
    checkGuess
    return 
}

#function - checks if the user has reached 0 guesses
function checkifZeroGuesses(){
    if [[ $GUESSES == 0 ]];
        then
            echo "You are out of guesses--the number was $RANDOMNUM!"
            ((USERLOSTROUNDS++))
            nextRound
             
    fi 
    return
}

#function - checks whether user has won or lost 2 out of 3 rounds
function checkRounds(){
    if [[ $USERWONROUNDS == 2 ]];
        then 
            echo "You won two out of three rounds!"
            sleep 2 
            playAgain
        fi 

    if [[ $USERLOSTROUNDS == 2 ]];
        then 
            echo "You lost two out of three rounds!"
            sleep 2 
            playAgain  
        fi 
    return 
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
            GUESSES=6
            ROUND=1
            startGame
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

#Game intro 
echo "You chose Guess the Number!"
startGame