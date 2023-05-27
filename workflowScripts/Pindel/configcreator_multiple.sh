#!/bin/bash

#take in a directory filled with BAM files 
#return some number of text file with absolute path [tab] 200 [tab] first few letters of fast name
chmod 755 configcreator.sh 

read -p 'Directory of BAM files: ' BAMDIRECTORY
read -p 'How many configuration files should be generated? ' NUMCONFIG

NUMBAMFILES=$(ls -1 $BAMDIRECTORY | wc -l)
let FILESPERCONFIG=$NUMBAMFILES/$NUMCONFIG
insertsize=200
#BAMPATHS="$BAMDIRECTORY/*.bam \n" 

counter=1
while $counter -le $FILESPERCONFIG
do
for line  in  $BAMPATHS
	do
        tag=${line:57:59}
        config_line="$line\t$insertsize\t$tag"
        echo -e "$config_line"
done		


	
BAMPATHS=$(ls -d -1 $BAMDIRECTORY/*.bam)
insertsize=200  

for line  in  $BAMPATHS
do 
	tag=${line:57:59}
	config_line="$line\t$insertsize\t$tag"
	echo -e $config_line
done

