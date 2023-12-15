To install Smoove:
1. conda create --name runSmoove
2. conda activate runSmoove
3. conda install -c bioconda smoove

Instructions for running Smoove:
- Smoove requires BAM files with no read group tags. Read group tags were removed and replaced with a ‘missing RG’ tag using GATK25 v3.6 to indicate that the BAM files must have no read groups.
- The smoove pipeline script above takes care of this before running Smoove itself.
- Now, let’s collect all the BAM files with no read group tags by running collectingBAMfiles.sh
- Approx runtime: 20 minutes for each sample (including time for removing RG tags and re-indexing, smoove commands themselves take 3 minutes)
- Like my SvABA script, my smoove scripts creates stores the output for each input folder into separate directories. To collate all the VCFs into one directory by running collectingVCFs.sh
