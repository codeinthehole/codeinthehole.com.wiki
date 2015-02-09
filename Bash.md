Ensure you are using GNU versions of `sed`

Delete matching lines in files:

    $ sed -i 's/$PATTERN/d' *.txt

Recursive search and replace

    $ find . -type f -print0 | xargs -0 sed -i 's/$PATTERN/$REPLACEMENT/g'

Find average Celery task time:

    $ grep "Task y2klogin.sync.check_health"
    /var/log/upstart/yoyo_login_sync.log | awk '{print $8}' | sed 's/s://' | awk
    '{sum+=$1} END {print sum/NR}'

Find freq and average Celery task time:

    $ cat yoyo_login_sync.log | grep -oP "y2k.* in [0-9.]+" | sed
    's/\[.*\]//' | cut -d" " -f1,4 | awk '{a[$1]+=$2;b[$1]+=1} END {for (i in a)
    printf("%s\t%10.3f\t%s\n", b[i], a[i]/b[i], i)}' | sort -r -k2

Delete unstaged files in Git:

    $ git status | awk '/^\?/ {print $2}' | xargs rm

Find slowest Celery tasks

    $ grep -oP "y2k.* in [0-9.]+" yoyo_*_sync.log | sed 's/\[.*\]//' | cut -d" " -f1,4 | sort -nk2 | tail

Show top URL paths (after grouping for user):

    $ grep "05/Mar/2015:13:0" combined | awk '{print $7}'| sed
    's?users/[[:digit:]]\+?users/XXX?' | sort | uniq -c | sort -rn | awk '{print
    $1"\t"$2}'

Delete all RabbitMQ queues that match a certain pattern (eg a Celery uuid queue
name):

    $ rabbitmqctl list_queues | awk '{test=$1; gsub("-", "", test); if (length(test) == 32) print $1 }' | xargs -I qn rabbitmqadmin delete queue name=qn

Options:

    set -x  # Run in debug mode
    set -e  # Fail fast

Run separate command for each line:

    ... | while read line; do <command>; done
