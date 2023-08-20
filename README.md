# Whole-Genome-Based, Whole-Exome-Derived Structural Variant Pipelines in Multiple Myeloma

Code for the paper: Whole-Genome-Based, Whole-Exome-Derived Structural Variant Pipelines in Multiple Myeloma
Authors: Lokesh Pugalenthi, Rahul Nanduri, Raymond Hong, Rohit Prasad, Dhivya Arasappan, Jeanne Kowalski-Muegge

The workflowScripts folder contains scripts and documentation on how to run each particular SV caller. The figures folder also contains scripts and documentation on how each figure was made. 

Paths for input, intermediary and output files (can be made available at request, not uploaded here due to large size of several GBs): 
- Input bam file directory: livecomp01.ccbb.utexas.edu:/stor/work/FRI-BigDataBio/mm_analysis_output/structural_variants/old_bam_files/mark-duplicates/
- Tool output: livecomp01.ccbb.utexas.edu:/stor/work/FRI-BigDataBio/mm_analysis_output/structural_variants/summary
- BAM files w/ no RG tags: gsafcomp01.ccbb.utexas.edu:/stor/work/FRI-BigDataBio/lsp655/dataSources/BAM_files
- Raw FASTQ files from WES were obtained on 67 MM cell lines from Dr. Jonathan Keats (https://www.keatslab.org/home) is available upon request. The methodology is described in https://pubmed.ncbi.nlm.nih.gov/21430775/. For more information about Dr Keat's cell lines and publications, please visit https://www.keatslab.org/publications-1

Visual methodology summary figure:
![alt text](WorkflowPic.png)
