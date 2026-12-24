#!/bin/bash

# Count regular files in the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the number the player needs to guess.
correct_answer=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Keep asking until the player finds the correct number.
while [ "$guess" -ne "$correct_answer" ]; do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
        guess=-1
    elif [ "$guess" -lt "$correct_answer" ]; then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct_answer" ]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the correct number!"
    fi
done

echo "Thank you for playing!"
