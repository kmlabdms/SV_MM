#!/bin/bash

#take in a directory filled with BAM files 
#return text file with absolute path [tab] 200 [tab] first few letters of fast name
chmod 755 configcreator.sh 

read -p 'Directory of BAM files: ' BAMDIRECTORY

#BAMPATHS="$BAMDIRECTORY/*.bam \n" 

BAMPATHS=$(ls -d -1 $BAMDIRECTORY/*.bam)
insertsize=200  

for line  in  $BAMPATHS
do 
	tag=${line:56:4}
	config_line="$line\t$insertsize\t$tag"
	echo -e "$config_line"
done

