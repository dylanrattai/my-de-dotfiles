#!/bin/bash

if [[ -z "$1" ]]; then
	pactl list sinks | grep 'Description:' | sed 's/.*Description: //' 
	echo "Open Mixer"
else
	if [[ "$1" == "Open Mixer" ]]; then
		pavucontrol &
	else
		sink=$(pactl list sinks | grep -B5 "Description: $1" | grep 'Name:' | sed 's/.*Name: //') 
		pactl set-default-sink "$sink"
	fi
fi
