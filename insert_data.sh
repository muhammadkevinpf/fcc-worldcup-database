#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

tail -n +2 games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  $PSQL "INSERT INTO teams(name) values('$WINNER') ON CONFLICT(name) DO NOTHING;"
  $PSQL "INSERT INTO teams(name) values('$OPPONENT') ON CONFLICT(name) DO NOTHING;"

  WINNER_ID=$($PSQL "SELECT team_id from teams WHERE name='$WINNER';")
  OPPONENT_ID=$($PSQL "SELECT team_id from teams where name='$OPPONENT'");

  $PSQL "INSERT INTO games(year, round, winner_goals, opponent_goals, winner_id, opponent_id) VALUES($YEAR, '$ROUND', $WINNER_GOALS, $OPPONENT_GOALS, $WINNER_ID, $OPPONENT_ID);"
done