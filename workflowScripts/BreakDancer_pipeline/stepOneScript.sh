#!/bin/bash

source_directory=/stor/work/FRI-BigDataBio/lsp655/KMS11_output/gatked_bam/
#/stor/work/FRI-BigDataBio/lsp655/dataSources/new_bam_gatked/
cd "$source_directory" || echo "can not find directory" | exit
result_directory=/stor/work/FRI-BigDataBio/lsp655/KMS11_output/BreakDancer/stepOneConfigurationFile
#/stor/work/FRI-BigDataBio/lsp655/breakdancer_output/new_output/stepOneConfigurationFiles
for file in $(ls *.bam)
do
	/stor/work/FRI-BigDataBio/daras/breakdancer/perl/bam2cfg.pl -g -h \
	$source_directory$file > $result_directory/$file.cfg 2>$result_directory/$file.log 
done
echo Done
