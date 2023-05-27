#!/bin/bash
cd /stor/work/FRI-BigDataBio/lsp655/svHotspot/SV-Hotspot

source_directory=/stor/work/FRI-BigDataBio/lsp655/svHotspot/Overlap/input
result_directory=/stor/work/FRI-BigDataBio/lsp655/svHotspot/Overlap/output

alias svHotspot=/stor/home/lsp655/miniconda3/bin/sv-hotspot.pl
for file in $(ls $source_directory)
do
	mkdir $result_directory/$file

	#note svHotspot is a command added to bashrc file

	/stor/home/lsp655/miniconda3/bin/sv-hotspot.pl --genome hg38 --sv $source_directory/$file -a /stor/work/FRI-BigDataBio/lsp655/svHotspot/SV-Hotspot/annotations/hg38/genes.bed \
	--chrom chr1,chr2,chr3,chr4,chr5,chr6,chr7,chr8,chr9,chr10,chr11,chr12,chr13,chr14,chr15,chr16,chr17,chr18,chr19,chr20,chr21,chr22 \
	--output $result_directory/$file > $result_directory/$file/$file.log 2>$result_directory/$file/$file.error.log

done
echo Done