list=$1
result_directory=$2
cd $list
for file in $(ls)
do
	java -Xmx8g -jar /stor/work/FRI-BigDataBio/lsp655/snpEff/snpEff.jar GRCh37.75 $file > $result_directory/$file.annotated.vcf 2>$result_directory/$file.annotated.errorlog
done
	
