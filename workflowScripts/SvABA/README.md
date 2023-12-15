1. create a new conda environment i.e. conda create –name svaba
2. Install svaba: conda install -c bioconda svaba
3. Time to run SvABA on each BAM file: about 2 hours

Notes about the script:
- The script might seem a bit overkill/formal because it's essentially calling this sv command on each of the BAM files: svaba run -t $bam_abs_directory/$file -p $CORES -L 6 -I -a germline_run -G $REF. Feel free to adapt as you see fit
- For each input BAM file in the directory, this script creates a folder with the output VCF and time log
- After running the script, the output directory will have many folders with one for each BAM input file. To collect all the VCFs made from this script and place them into one directory, use collectingUnannotatedVCFs.sh

