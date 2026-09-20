#!/bin/bash 
#T2D - handle if user types things randomly during game
#T2D - test for bugs 
#T2D - final code clean up 

#Game variables 
GUESSES=6
ROUND=1
USERWONROUNDS=0
USERLOSTROUNDS=0

#Game functions 

#function - starts the game 
function startGame(){
    USERWONROUNDS=0
    USERLOSTROUNDS=0
    generateRandomNum 
    echo "Ok!"
    sleep 1
    echo "To win the game, you must win 2 out of 3 rounds."
    sleep 1
    echo "For each round, I will think of a number between 1 and 100. You have $GUESSES chances to guess the number correctly. What is your first guess?"
    checkGuess
}

#function - generates a random number 
function generateRandomNum(){
    RANDOMNUM=$(( RANDOM % 99 + 1 ))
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
            ((GUESSES--))
            checkifZeroGuesses
            echo "Your guess is too high! You have $GUESSES guess(es) remaining."
            checkGuess
        elif [[ $GUESS -lt $RANDOMNUM ]]
            then 
            ((GUESSES--))
            checkifZeroGuesses
            echo "Your guess is too low! You have $GUESSES guess(es) remaining."
            checkGuess
        elif [[ $GUESS -eq $RANDOMNUM ]] 
            then 
            echo "You guessed right--the number was $RANDOMNUM!"
            ((USERWONROUNDS++))
            nextRound
        else 
            echo "Please enter a number between 1 and 100."
            checkGuess
        fi
    fi
}

#function - handles game rounds
function nextRound(){
    generateRandomNum 
    GUESSES=6
    checkRounds
    echo "You have won $USERWONROUNDS out of $ROUND rounds."
    sleep 1 
    #there is an issue here where ROUND isn't adding and there is a syntax error 
    ((ROUND++))
    echo "This is round $ROUND."
    echo "I will think of a number between 1 and 100. You have 6 chances to guess the number correctly. What is your first guess?"
    checkGuess
}

#function - checks if the user has reached 0 guesses
function checkifZeroGuesses(){
    if [[ $GUESSES == 0 ]]
        then
        echo "You are out of guesses--the number was $RANDOMNUM!"
        ((USERLOSTROUNDS++))
        nextRound
    fi 
}

#function - checks if user has finished 3 rounds or won/lost 2 rounds
function checkRounds(){
    if [[ $USERWONROUNDS == 2 ]]
        then 
        echo "You won two out of three rounds!"
        sleep 2 
        playAgain
        fi 

    if [[ $USERLOSTROUNDS == 2 ]]
        then 
        echo "You lost two out of three rounds!"
        sleep 2 
        playAgain 
        fi 
}

#function - restarts the game 
function playAgain(){
    GUESSES=6
    ROUND=1
    echo "Would you like to play again? Type YES or NO."
    checkResponse
}

#function - checks the user's response re: whether they want to play the game 
function checkResponse(){
    read RESPONSE 
    RESPONSE=${RESPONSE^^}
   
    while [[ $RESPONSE != "YES" && $RESPONSE != "NO" ]]
        do
            echo "I didn't understand that. Please type YES or NO."
            read RESPONSE    
            RESPONSE=${RESPONSE^^}
    done

    if [[ $RESPONSE == "YES" ]]
        then 
        startGame
    elif [[ $RESPONSE == "NO" ]]
        then 
        echo "Maybe later! Bye!"
    fi
}

#Game intro 
echo "Welcome to Guess the Number! Would you like to play? Type YES or NO."
checkResponse