#!/bin/bash

#directory with vcfs
vcf_directory=$1
translocation_directory=$2
#final output will go here
result_directory=$3


cd "$vcf_directory" || echo "can not find directory" | exit
translocation_list=$(ls "$translocation_directory")
totalExpected=0
totalFound=0
for file in $translocation_list
do
	#file_address="${translocation_directory}/${file}"
	echo "Printing found expected translocations for" "$file" >> "${result_directory}/${file}_result.log"
	#cd "$vcf_directory" || echo "can not find directory" | exit
	#echo $(pwd)
	chr1=$(head -1 "${translocation_directory}/${file}")
	chr1="chr"$chr1
	#echo "$chr1"
	#takes 2nd line of file
	chr2=$(sed -n '2p' "${translocation_directory}/${file}")
	chr2="chr"$chr2
	#echo "$chr2"
	found=0
	expected=$(cat "${translocation_directory}/${file}"|wc -l)
	#discounting first 2 lines which contain the structural variants
	while IFS= read -r line
	do
		#check if file exist
		#Modify next line to *.vcf or *.ctx or whatever seems fit
		if [ -f $line*.vcf ]
		then	
			echo "Printing found translocation(s) for" "$line" >> "${result_directory}/${file}_result.log"
			#Modify next line to *.vcf or *.ctx or whatever seems fit
			line=$(ls $line*.vcf)
			egrep "$chr1" "$line" |egrep "$chr2" >> "${result_directory}/${file}_result.log"
			((found += $(egrep "$chr1" "$line" |egrep -c "$chr2")))
		else
			((expected-=1))
		fi
	done <  "${translocation_directory}/${file}"
	echo "Found " "$found" "translocations out of " "$expected" " expected translocations" >> "${result_directory}/${file}_result.log"
	((totalExpected += $expected))
	((totalFound += $found))
done
echo "Found " "$totalFound" "translocations out of " "$totalExpected" " expected translocations" >> "${result_directory}/summary.log"

