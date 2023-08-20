list=/stor/work/FRI-BigDataBio/lsp655/overlapSVs/VCFsWithoutHeaders/finalAnnotatedVCFs/
result_directory=/stor/work/FRI-BigDataBio/lsp655/overlapSVs/VCFsWithoutHeaders/newKMS11WithoutHeaders/
cd $list
for file in $(ls *.vcf)
do
	egrep -v '##' $file > $result_directory/$file 2>$result_directory/$file.errorlog
done

