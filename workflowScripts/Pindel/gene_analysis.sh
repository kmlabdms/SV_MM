#!/bin/bash
chmod 755 gene_analysis.sh
 
annotated_VCF=$(ls -d /stor/work/FRI-BigDataBio/rahulnanduri/Pindel/VCF_Directory/Annotated_VCF/*annotated.vcf)

for VCF in $annotated_VCF
do
	echo $VCF
	grep 'KRAS\|NRAS\|FAM46C\|DIS3\|BRAF\|TRAF3\|TP53' $VCF > "$VCF"'.txt'
done
 
