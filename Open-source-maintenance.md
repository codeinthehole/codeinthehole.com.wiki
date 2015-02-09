When working on a project for the first time in ages, do the following:

- Ensure tests pass
- Ensure tox tests pass
- Ensure tox is running against correct set of dependencies (and passes)
- Ensure travis is running against correct set of dependencies (and is in sync with tox)
- Ensure `requirements.txt` is using the latest versions (see commands below)
- Remove local merged branches `git branch --merged | grep -v “^*” | xargs git branch -d`
- Clean remote dead branches (using Github)

## Useful commands

### Finding packages with updates available

Look for packages that have updates (from all installed in virtualenv):

    for x in `yolk -l | awk '{print $1}'`; do echo $x; yolk -U $x 2>/dev/null; done

Look for packages from `requirements.txt` that have updates (assumes your dependencies are pinned with `==`):

    for x in `grep "^[a-zA-Z]" requirements.txt | cut -d"=" -f1`; do yolk -U $x 2>/dev/null; done

Or use:

    pip list --outdated

Or use the `pip-tools` package and:
    
    pip-review

Reading:

- http://tech.marksblogg.com/better-python-package-management.html

### Debugging dependency conflicts

Show all package dependencies:

    for x in `yolk -l | awk '{print $1}'`; do yolk -d $x 2>/dev/null; done

### Analysing dependencies

See all packages imported:

    grep -rhoP "^from \K\w+" . | sort | uniq

## Trouble-shooting

If tox is installing from Github, the pip cache will prevent the latest version being picked up
https://github.com/pypa/pip/issues/685
