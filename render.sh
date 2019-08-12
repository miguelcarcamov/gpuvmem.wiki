#!/usr/bin/bash

for i in original/*.md; do
    [ -f "$i" ] || break
	 aux=${i#*/}
	 /usr/bin/python -m readme2tex --readme $i --output $aux --branch master
done


for i in *.md; do
    [ -f "$i" ] || break
		sed -i -e 's/?invert_in_darkmode//g' $i
		sed -i -e 's!https://rawgit.com/miguelcarcamov/gpuvmem.wiki/master!https://github.com/miguelcarcamov/gpuvmem/wiki!g' $i
done
