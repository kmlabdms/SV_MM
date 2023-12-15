#!/bin/bash

source_directory=/stor/work/FRI-BigDataBio/lsp655/smoove_output/full_output
cd "$source_directory" || echo "can not find directory" | exit
result_directory=/stor/work/FRI-BigDataBio/lsp655/smoove_output/allUnannotatedVCFs
for folder in $(ls)
do
	cd $folder
	for sample in $(ls)
	do
		cd $sample
		ln -s $source_directory/$folder/$sample/genotypedVCFStepThree-g-smoove.genotyped.vcf $result_directory/$sample.vcf
		cd ../
	done
	cd ../
done
echo Done