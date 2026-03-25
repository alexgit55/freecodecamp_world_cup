#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != year ]]
  then
    CHECK_WINNER_EXISTS=$($PSQL "select team_id from teams where name='$WINNER'")
    if [[ -z $CHECK_WINNER_EXISTS ]]
    then
      INSERT_WINNER_RESULT=$($PSQL "insert into teams(name) values('$WINNER')")
    fi
    CHECK_OPPONENT_EXISTS=$($PSQL "select team_id from teams where name='$OPPONENT'")
    if [[ -z $CHECK_OPPONENT_EXISTS ]]
    then
      INSERT_OPPONENT_RESULT=$($PSQL "insert into teams(name) values('$OPPONENT')")
    fi

    GET_WINNER_ID=$($PSQL "select team_id from teams where name='$WINNER'")
    GET_OPPONENT_ID=$($PSQL "select team_id from teams where name='$OPPONENT'")

    INSERT_INTO_GAMES_RESULT=$($PSQL "insert into games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) values ('$YEAR', '$ROUND', '$GET_WINNER_ID', '$GET_OPPONENT_ID', '$WINNER_GOALS', '$OPPONENT_GOALS')")
  fi

done