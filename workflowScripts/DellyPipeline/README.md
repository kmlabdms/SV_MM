To install Delly:
1. conda create --name Delly
2. conda activate Delly
3. conda install -c bioconda delly

There are 5 subfolders for the 5 steps for running Delly. Each subfolder has their own scripts.

1. 01-align_fastq: Fasta files aligned to the GRCh38.p7 reference genome using bwa mem. Run 01-align_fastq/align-script-multi on your input folder of fastq files

2. 02-sam_to_bam: The resulting sam files converted to BAM files using samtools view, collated using samtools collate, mate paired fixed using samtools fixmate, sorted using samtools sort, duplicates marked using samtools markdup and indexed using samtools index. On your input from 01-align_fastq, run 02-sam_to_bam.sam-to-bam-script-multi

3. 03-delly_call: Delly is run on the indexed bam files. Run 03-delly_call/delly-run-script-multi on your output from 02-sam_to_bam

4. 04-bcf-to-tsv: Resulting bcf files converted to vcf files using bcftools. Run 04-bcf-to-tsv. Run 04-bcf_to_tsv/bcf-to-tsv-script-multi on your output from 03-delly_call

5. 05-delly-analysis: R script used to further analyze the delly results to get counts and lengths of SVs found. Run 05-delly-analysis/delly_bcf_analysis.R on your output from 04-bcf-to-tsv
