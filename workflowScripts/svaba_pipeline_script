#!/bin/bash


#Get directory containing bam files
#bam_abs_directory=$1
bam_abs_directory=/stor/work/FRI-BigDataBio/lsp655/ALMC1_rerun/bam/
cd $bam_abs_directory
#echo $(pwd)

#Gets list of bam files in the bam directory
#bam_list=(ls $bam_abs_directory)
#bam_list=$(ls $bam_abs_directory| egrep *.bam$)
bam_list=$(ls *.bam)

#echo "This is what is stored in bam_list"
#echo $bam_list


#store absolute path of result directory
#result_directory=$2
result_directory=/stor/work/FRI-BigDataBio/lsp655/ALMC1_rerun/SvABA/

count=1
#Get absolute path to fasta file
REF=/stor/work/FRI-BigDataBio/lsp655/data_sources/refGenome/GRCh38.p7.genome.fa
CORES=1 ##set any number of cores


#Iterates through the bam files for each sample (assuming each sample has one merged BAM file
#with read groups and marked duplicates)
for file in $bam_list
do
	echo "Producing VCFs for file " "$count" 
	#move into result directory
	cd $result_directory
	
	#For each sample, create directory in $result_directory to store sample's results
	#I would remove this if there are few output files for each sample
	resultLoc="${result_directory}/${file}/"
	#echo TEST_SEE_HERE
	#echo "$resultLoc"
	mkdir -p "$resultLoc"

	#Move into result directory
	cd $resultLoc || echo failed | exit
	#create time file
	touch time.log
	#start timer
	SECONDS=0
	#run svaba
	#default: svaba run -t $bam_abs_directory/$file -p $CORES -L 6 -I -a germline_run -G $REF
	svaba run -t $bam_abs_directory/$file -p $CORES -L 6 -I -a germline_run -G $REF
	#stop timer
	totalTime=$SECONDS
	#output time
	echo "Total time taken: $(($totalTime / 60)) minutes and $(($totalTime % 60)) seconds elapsed." >> ./time.log
	let count=$count+1	
done
