list=/stor/work/FRI-BigDataBio/lsp655/svHotspotConversions/BreakDancer/3-missing_end_col_BEDPE/
result_directory=/stor/work/FRI-BigDataBio/lsp655/svHotspotConversions/BreakDancer/4-bedpeWithoutHeaders/
cd $list
for file in $(ls *.bedpe)
do
	egrep -v '##' $file > $result_directory/$file 2>$result_directory/$file.errorlog
done

