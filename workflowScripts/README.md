Each folder above contains scripts and documentation on how to run a particular SV detector tool.

To replicate our results, please run the tools on a directory of BAM files in the following order:
1. SvABA
2. Smoove
3. LUMPY
4. BreakDancer
5. Manta
6. Delly
7. Pindel

Unfortunately, our bam files are only available at request as it's not possible to store 800GB on GitHub. For future reference, here is where they're stored on our local servers
1. BAM files: livecomp01.ccbb.utexas.edu:/stor/work/FRI-BigDataBio/mm_analysis_output/structural_variants/old_bam_files/mark-duplicates/
2. BAM files with no RG tags: gsafcomp01.ccbb.utexas.edu:/stor/work/FRI-BigDataBio/lsp655/dataSources/BAM_files
3. Tool output: livecomp01.ccbb.utexas.edu:/stor/work/FRI-BigDataBio/mm_analysis_output/structural_variants/summary

All of this is also discussed in this single Google doc: https://docs.google.com/document/d/1h2ZLEd0cc-WI8nefZpcryQyxiM_Kl_DKRW_7kjZWNWA/edit?usp=sharing

Visual methodology summary figure:
![alt text](../WorkflowPic.png)
