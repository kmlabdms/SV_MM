1. conda create --name runManta
2. conda activate runManta
3. Manta requires python2 version 2.6+. Conda installation link: conda install -c bioconda manta

Here is the single command to run Manta on a bam file:
/stor/home/rh33396/manta_install/build/bin/configManta.py --bam /stor/home/rh33396/MantaPipeline/bamFileReferences/bamDirectory2/ARP1_JJKsccF8_p20_CL_Whole_T1_TSE61_K01457_D06VTACXX_TGACCA.markdup.bam --referenceFasta /stor/home/rh33396/MantaPipeline/refGenome/GRCh38.p7.genome.fa --runDir /stor/home/rh33396/MantaPipeline/MantaResults/ARP1_JJKsccF8_p20_CL_Whole_T1_TSE61_K01457_D06VTACXX_TGACCA.markdup.bam
