for i in *.md; do
    [ -f "$i" ] || break
    /usr/bin/python -m readme2tex --output $i $i --branch svgs --usepackage tikz
done
