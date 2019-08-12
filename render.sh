for i in original/*.md; do
    [ -f "$i" ] || break
	 aux=${i#*/}
	 /usr/bin/python -m readme2tex --readme $i --output $aux --branch svgs
done
