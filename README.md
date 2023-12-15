# Whole-Genome-Based, Whole-Exome-Derived Structural Variant Pipelines in Multiple Myeloma

Code for the paper: Whole-Genome-Based, Whole-Exome-Derived Structural Variant Pipelines in Multiple Myeloma

Authors: Lokesh Pugalenthi, Rahul Nanduri, Raymond Hong, Rohit Prasad, Dhivya Arasappan, Jeanne Kowalski-Muegge

The workflowScripts folder contains scripts and documentation on how to run each particular SV caller. The figures folder also contains scripts and documentation on how each figure was made. 

To replicate our results, first follow the README instructions in workflowScripts/. Then, follow the README instructions in the figures folder.

Paths for input, intermediary and output files: 
- Input BAM files: please read [README in workflowScripts/](https://github.com/kmlabdms/SV_MM/blob/main/workflowScripts/README.md)
- VCFs from each SV caller: https://github.com/kmlabdms/SV_MM/tree/main/Figures/OverlapSV/VCFWithoutHeaders.
- Raw FASTQ files from WES were obtained on 67 MM cell lines from Dr. Jonathan Keats (https://www.keatslab.org/home) is available upon request. The methodology is described in https://pubmed.ncbi.nlm.nih.gov/21430775/. For more information about Dr Keat's cell lines and publications, please visit https://www.keatslab.org/publications-1

Visual methodology summary figure:
![alt text](WorkflowPic.png)
