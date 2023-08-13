Install delly from here: https://anaconda.org/bioconda/delly

Definitions of each step are provided below 

01-align_fastq: Fasta files aligned to the GRCh38.p7 reference genome using bwa mem

02-sam_to_bam: The resulting sam files converted to BAM files using samtools view, collated using samtools collate, mate paired fixed using samtools fixmate, sorted using samtools sort, duplicates marked using samtools markdup and indexed using samtools index

03-delly_call: Delly is run on the indexed bam files

04-bcf-to-tsv: Resulting bcf files converted to vcf files using bcftools

05-delly-analysis: R script used to further analyze the delly results to get counts and lengths of SVs found

