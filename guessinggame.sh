#!/usr/bin/env bash
# guessinggame.sh - A simple Bash guessing game.

set -euo pipefail

# Function to count files in the current directory
file_count() {
  ls -1 | wc -l
}

# Function to prompt the user
prompt() {
  printf "How many files are in the current directory? Enter a number: "
}

echo "Welcome to the Guessing Game!"
target="$(file_count)"
prompt

# Main loop
while read -r guess; do
  if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a whole number."
  elif (( guess < target )); then
    echo "Too low. Try again."
  elif (( guess > target )); then
    echo "Too high. Try again."
  else
    echo "🎉 Correct! There are $target files. Well done."
    break
  fi
  prompt
done
