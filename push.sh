for i in *.md; do
    [ -f "$i" ] || break
    /usr/bin/python -m readme2tex --readme $i --output "$i_postproccesed.md" --branch svgs
done
