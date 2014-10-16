When working on a project for the first time in ages, do the following:

- Ensure tests pass
- Ensure tox runs
- Ensure tox is running against correct version
- Ensure travis is running against correct versions
- Ensure `requirements.txt` is using the latest versions (see commands below)
- Clean local dead branches `git branch --merged | grep -v “^*” | xargs git branch -d`
- Clean remote dead branches (using Github)

## Useful commands

Look for packages that have updates (from all installed in virtualenv):

    for x in `yolk -l | awk '{print $1}'`; do echo $x; yolk -U $x 2>/dev/null; done

Look for packages from `requirements.txt` that have updates:

    for x in `grep "^[a-zA-Z]" requirements.txt | cut -d"=" -f1`; do yolk -U $x 2>/dev/null; done

## Trouble-shooting

If tox is installing from Github, the pip cache will prevent the latest version being picked up
https://github.com/pypa/pip/issues/685