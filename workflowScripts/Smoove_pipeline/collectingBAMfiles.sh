#!/bin/bash

source_directory=/stor/work/FRI-BigDataBio/lsp655/smoove_output/newBAMFileOutput/
cd "$source_directory" || echo "can not find directory" | exit
result_directory=/stor/work/FRI-BigDataBio/lsp655/dataSources/new_bam_gatked/

for folder in $(ls)
do
	cd $folder
	for sample in $(ls)
	do
		cd $sample
		ln -s $source_directory/$folder/$sample/gatkStepOne.bam $result_directory/$sample.bam
		cd ../
	done
	cd ../
done
echo Done