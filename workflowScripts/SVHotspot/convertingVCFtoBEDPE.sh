#!/bin/bash

source_directory=/stor/work/FRI-BigDataBio/lsp655/svHotspotConversions/SvABA/1-originalVCFs/
cd "$source_directory" || echo "can not find directory" | exit
result_directory=/stor/work/FRI-BigDataBio/lsp655/svHotspotConversions/SvABA/2-originalBEDPE/
for VCF in $(ls)
do
	svtools vcftobedpe -i $VCF -o $result_directory/$VCF.bedpe
	#cd $source_directory
done
echo Done
