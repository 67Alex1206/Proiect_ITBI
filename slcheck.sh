#!/bin/bash
link(){
	local d="$1"
	files+=("$(realpath "$d")")
	for i in "$d"/*; do
        	if [ -h "$i" -a ! -e "$i" ]; then
        		echo "Broken link:$i"
        	fi
        
        	if [ -d "$i" -a ! -h "$i" ]; then
            		local ver=0
        		for j in "${files[@]}"
        		do
        			if [ "$(realpath "$i")" == "$j" ]; then
        				ver=1
        				break
        			fi
        		done
        		if [ "$ver" == 0 ]; then
        			link "$i"
        		fi
        	fi
        	
        	if [ "$ok" == 1 -a -h "$i" -a -e "$i" -a -d "$i" ]; then
        		local ver=0
        		for j in "${files[@]}"
        		do
        			if [ "$(realpath "$i")" == "$j" ]; then
        				ver=1
        				break
        			fi
        		done
        		if [ "$ver" == 0 ]; then
        			link "$i"
        		fi
        	fi
    	done
    	
}

files=()
ok=0
if [ "$1" == "-follow-symlinks" ]; then
	ok=1
fi
director=0
if [ "$ok" -eq 1 ]; then
	director="${2:-$PWD}"
else
	director="${1:-$PWD}"
fi

if [ ! -d "$director" ]; then
	echo "Nu e director"
	exit 1
fi


link "$director"
