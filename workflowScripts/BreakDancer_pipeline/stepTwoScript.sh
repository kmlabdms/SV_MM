#!/bin/bash

source_directory=/stor/work/FRI-BigDataBio/lsp655/KMS11_output/BreakDancer/stepOneConfigurationFile/
cd "$source_directory" || echo "can not find directory" | exit
result_directory=/stor/work/FRI-BigDataBio/lsp655/KMS11_output/BreakDancer/stepTwo/
for file in $(ls *.bam.cfg)
do
	SECONDS=0
	/stor/work/FRI-BigDataBio/daras/breakdancer/bin/breakdancer-max -q 10 -d \
	$file.ctx $source_directory/$file > $result_directory/$file.ctx 2>$result_directory/$file.errorlog
	echo "Total time taken: $(($SECONDS / 60)) minutes and $(($SECONDS % 60)) seconds elapsed." >> $result_directory/$file.timelog
done
echo Done
