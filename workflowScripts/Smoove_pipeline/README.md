Installation code (requires you to make a conda environment w/ python 2): conda install -c bioconda smoove


Smoove requires BAM files with no read group tags. Read group tags were removed and replaced with a ‘missing RG’ tag using GATK25 v3.6 to indicate that the BAM files must have no read groups. My smoove pipeline script creates takes care of this before running smoove  itself

Like my SvABA script, my smoove scripts creates stores the output for each input folder into separate directories. To collate all the VCFs into one directory, use this script: /stor/work/FRI-BigDataBio/lsp655/smoove_output/analysisScriptsAndResults/collectingVCFs

Now, let’s collect all the BAM files with no read group tags by running collectingBAMfiles
