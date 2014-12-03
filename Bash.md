Ensure you are using GNU versions of `sed`

Delete matching lines in files:

    $ sed -i 's/$PATTERN/d' *.txt

Recursive search and replace

    $ find . -type f -print0 | xargs -0 sed -i 's/$PATTERN/$REPLACEMENT/g'
