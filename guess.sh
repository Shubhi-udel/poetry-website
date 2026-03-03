#!/bin/bash

# Number guessing game: guess a number between 1 and 10
target=$((RANDOM % 10 + 1))

echo "I'm thinking of a number between 1 and 10. Can you guess it?"

while true; do
  read -r -p "Your guess: " guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
    continue
  fi

  if (( guess == target )); then
    echo "Correct! Good job!"
    exit 0
  elif (( guess > target )); then
    echo "Wrong guess! Too High!"
  else
    echo "Wrong guess! Too Low!"
  fi
done
