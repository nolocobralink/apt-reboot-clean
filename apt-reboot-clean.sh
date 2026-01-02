#!/bin/bash

if [ "$UID" != 0 ];
then
	echo "You must run this as root!"
	which sudo 2>&1 >/dev/null
	if [ $? != 0 ];
	then
		echo "Can't run as root"
		exit 1
	fi

	sudo $0 "$@"
	exit $?
fi

which needsreboot 2>&1 >/dev/null
if [ $? != 0 ];
then
	echo "\"needsreboot\" not found"
	exit 1
fi

needsreboot && reboot || (apt autoremove && apt autoclean)

