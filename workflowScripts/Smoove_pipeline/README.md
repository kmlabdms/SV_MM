Installation code (requires you to make a conda environment w/ python 2): conda install -c bioconda smoove


Smoove requires BAM files with no read group tags. Read group tags were removed and replaced with a ‘missing RG’ tag using GATK25 v3.6 to indicate that the BAM files must have no read groups. My smoove pipeline script creates takes care of this before running smoove  itself

Like my SvABA script, my smoove scripts creates stores the output for each input folder into separate directories. To collate all the VCFs into one directory by running collectingVCFs.sh

Now, let’s collect all the BAM files with no read group tags by running collectingBAMfiles.sh

Approx runtime: 20 minutes for each sample (including time for removing RG tags and re-indexing, smoove commands themselves take 3 minutes)
