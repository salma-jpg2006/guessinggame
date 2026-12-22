#!/usr/bin/env bash

# File: guessinggame.sh

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

function guessing_game {
    actual=$(count_files)

    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while true
    do
        read -r -p "Enter your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]
        then
            echo "Please enter a valid number."
        else
            guess=$((10#$guess))

            if [[ $guess -lt $actual ]]
            then
                echo "Your guess is too low. Try again."
            elif [[ $guess -gt $actual ]]
            then
                echo "Your guess is too high. Try again."
            else
                echo "Congratulations! You guessed correctly!"
                break
            fi
        fi
    done
}

guessing_game
