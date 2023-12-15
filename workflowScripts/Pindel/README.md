Conda installation link:https://anaconda.org/bioconda/pindel
To install pindel:
1. conda create --name runPindel
2. conda activate runPindel
3. conda install -c bioconda pindel

There are 4 steps to run Pindel on your directory of BAM files:

1. On a directory of BAM files, run configcreator_multiple.sh. An alternative is configcreator.sh

2. Using the config file generated, run this command: nohup time ./pindel -f /stor/work/FRI-BigDataBio/rahulnanduri/reference_genome/reference_genome_sequence/GRCh38.p7.genome.fa -i /stor/work/FRI-BigDataBio/rahulnanduri/Pindel/OH2/OH2_config -c ALL -o OH2_output & > OH2.log &

3. Using output from previous step, run this command: nohup time ./pindel2vcf -P /stor/work/FRI-BigDataBio/rahulnanduri/Pindel/OH2/OH2_output -r /stor/work/FRI-BigDataBio/rahulnanduri/reference_genome/reference_genome_sequence/GRCh38.p7.genome.fa -R GenomeReferenceConsortiumHumanBuild38-patchrelease7 -d 20160321 -co -1 -v OH2_output.vcf &> OH2_output.vcf.log &

4. Run this command to convert Pindel output to VCF:  pindel2vcf -P jensenBAM/jensenBAM_output -r jensenBAM/GRCh38.p7.genome.fa -R GenomeReferenceConsortiumHumanBuild38-patchrelease7 -d 20160321 -v jensenBAM_output_all.vcf

More documentation on Pindel commands: http://gmt.genome.wustl.edu/packages/pindel/quick-start.html


To save time, it’s recommended to run the above commands parallelly on all BAM files through TACC

