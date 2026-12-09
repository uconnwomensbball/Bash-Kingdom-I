echo "==============================================="
echo "           B A S H   K I N G D O M  I          "
echo "==============================================="
echo "               CHOOSE YOUR GAME                "
echo "==============================================="
echo
echo "     [1] Guess the Number"
echo "     [2] Blackjack"
echo "     [3] Hangman"
echo "     [4] Rock, Paper, Scissors"
echo "     [5] Dice Duel"
echo
echo "=============================================="

read -p "Your choice: " RESPONSE

function checkResponse(){
    sleep 1 
    if [[ $RESPONSE == 1 || $RESPONSE == "[1]" ]];
        then ./GuesstheNum.sh 
    elif [[ $RESPONSE == 2 || $RESPONSE == "[2]" ]];
        then ./Blackjack.sh 
    elif [[ $RESPONSE == 3 || $RESPONSE == "[3]" ]];
        then ./Hangman.sh
    elif [[ $RESPONSE == 4 || $RESPONSE == "[4]" ]];
        then ./RockPaperScissors.sh
    elif [[ $RESPONSE == 5 || $RESPONSE == "[5]" ]];
        then ./DiceDuel.sh
    fi 
}

checkResponse

while [[ $RESPONSE != 1 && $RESPONSE != 2 && $RESPONSE != 3 && $RESPONSE != 4 && $RESPONSE != 5 ]]
    do 
        echo "I did not understand your response. Please type 1, 2, 3, 4 or 5."
        read RESPONSE 
        checkResponse 
    done 