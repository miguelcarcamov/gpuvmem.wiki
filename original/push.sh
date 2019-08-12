for i in *.md; do
    [ -f "$i" ] || break
    /usr/bin/python -m readme2tex --readme $i --output "./../$i" --branch svgs
done
