#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.


# Read games.csv file
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WIN_GOALS OPP_GOALS
do

	# Exclude winner column title row
	if [[ $WINNER != "winner" ]]
	then

		# Get winner ID from teams table, if available 
		WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")

			# If winner not in teams table
			if [[ -z $WINNER_ID ]]
			then

				# Insert winning team into teams table
				INSERT_WINNER_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
				
				# If winner inserted
				if [[ $INSERT_WINNER_RESULT == "INSERT 0 1" ]]
				then

          # Get new winner ID from teams table
          WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$WINNER'")

					# Show winner insert confirmation
					echo Inserted winner $WINNER into teams
				
				fi
			fi
    

	  # Exclude opponent column title row
	  if [[ $OPPONENT != "opponent" ]]
	  then

  		# Get opponent ID from teams table, if available 
  		OPP_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT'")

  			# If opponent not in teams table
  			if [[ -z $OPP_ID ]]
  			then

  				# Insert opponent into teams table
  				INSERT_OPP_RESULT=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
				
  				# If opponent inserted
  				if [[ $INSERT_OPP_RESULT == "INSERT 0 1" ]]
  				then

            # Get new opponent ID from teams table
            OPP_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$OPPONENT'")

  					# Show opponent insert confirmation
  					echo Inserted opponent $OPPONENT into teams
				
  				fi
  			fi
    
  
  	# Insert game into games() table
  	INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES('$YEAR', '$ROUND', '$WINNER_ID', '$OPP_ID', '$WIN_GOALS', '$OPP_GOALS')")

  	# If game inserted
  	if [[ $INSERT_GAME_RESULT == "INSERT 0 1" ]]
  	then

	  	# Show game insert confirmation
	  	echo Inserted game $YEAR, $ROUND - $WINNER v. $OPPONENT into games

    fi
	fi
fi

done