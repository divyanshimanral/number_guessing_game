#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read NAME_SENT

# Fetch user details
USER_INFO=$($PSQL "SELECT games_played, best_game FROM users WHERE username = '$NAME_SENT'")

if [[ -z $USER_INFO ]]
then
  # New User
  echo "Welcome, $NAME_SENT! It looks like this is your first time here."
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$NAME_SENT')")
else
  # Existing User
  IFS='|' read GAMES_PLAYED BEST_GAME <<< "$USER_INFO"
  echo "Welcome back, $NAME_SENT! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Fetch updated user_id for the database update at the end
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$NAME_SENT'")

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
NUMBER_OF_GUESSES=0

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESSED_NUMBER
  ((NUMBER_OF_GUESSES++))

  # Check if input is an integer
  if [[ ! $GUESSED_NUMBER =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  elif (( GUESSED_NUMBER == SECRET_NUMBER ))
  then
    break
  elif (( GUESSED_NUMBER > SECRET_NUMBER ))
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

# Update database record
UPDATE_RESULT=$($PSQL "UPDATE users SET games_played = games_played + 1, best_game = LEAST(best_game, $NUMBER_OF_GUESSES) WHERE user_id = $USER_ID")
