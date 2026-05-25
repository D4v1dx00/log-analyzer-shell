#!/bin/bash

if [ -z "$1" ]; then
	echo "No file was provided"
	exit 1
else
 	if [ ! -f "$1" ]; then
		echo "File does not exist or is not a regular file"
		exit 1
	else
		echo "Provided file:" $1
		LINES=$(wc -l < "$1")
		FAIL=$(grep -ic "failed" "$1")
		ERROR=$(grep -ic "error" "$1" )
		WARNING=$(grep -ic "warning" "$1")
		SSH=$(grep -ic "ssh" "$1")
		echo "Total number of lines in the file:" $LINES
		echo "Failed entries:" $FAIL
		echo "Error entries:" $ERROR
		echo "Warning entries:" $WARNING
		echo "SSH entries:" $SSH

		echo "Choose option:"
		echo "1 - Print all suspicious entries"
		echo "2 - Generate Raport"
		echo "Press anything else to exit"
		read -r OPTION
		if [ "$OPTION" = "1" ]; then
			echo "Suspicious entries:"
			grep -Ei "failed|warning|error" "$1"
			exit 0
		elif [ "$OPTION" = "2" ]; then
		echo "Choose file path:"
		read -r FILEPATH
		echo "Raport was made based on file:" $1 > "$FILEPATH"

		echo "Total number of lines in the file:" "$LINES" >> "$FILEPATH"
		echo "Failed entries:" "$FAIL" >> "$FILEPATH"
		echo "Error entries:" "$ERROR" >> "$FILEPATH"
		echo "Warning entries:" "$WARNING" >> "$FILEPATH"
		echo "SSH entries:" "$SSH" >> "$FILEPATH"
		exit 0


		else
			exit 0
		fi
	fi 
fi
