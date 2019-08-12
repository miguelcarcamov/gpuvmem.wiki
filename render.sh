#!/usr/bin/bash

for i in original/*.md; do
    [ -f "$i" ] || break
	 aux=${i#*/}
	 /usr/bin/python -m readme2tex --readme $i --output $aux
done


#for i in *.md; do
#    [ -f "$i" ] || break
#
#done
