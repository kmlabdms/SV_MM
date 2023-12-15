# Whole-Genome-Based, Whole-Exome-Derived Structural Variant Pipelines in Multiple Myeloma

Code for the paper: Whole-Genome-Based, Whole-Exome-Derived Structural Variant Pipelines in Multiple Myeloma

Authors: Lokesh Pugalenthi, Rahul Nanduri, Raymond Hong, Rohit Prasad, Dhivya Arasappan, Jeanne Kowalski-Muegge

To replicate our results, first follow the [README instructions in the folder workflowScripts.](https://github.com/kmlabdms/SV_MM/blob/main/workflowScripts/). Then, follow the [README instructions in the figures folder.](https://github.com/kmlabdms/SV_MM/blob/main/Figures/)

Locations of input, intermediary and output files: 
- Input Raw FASTQ files from WES were obtained on 67 MM cell lines from Dr. Jonathan Keats (https://www.keatslab.org/home) is available upon request. The methodology is described in https://pubmed.ncbi.nlm.nih.gov/21430775/. For more information about Dr Keat's cell lines and publications, please visit https://www.keatslab.org/publications-1
- BAM files derived from fastq files, which was fed into each SV caller: please read [README in the workflowScripts folder](https://github.com/kmlabdms/SV_MM/blob/main/workflowScripts/README.md)
- Output VCFs from each SV caller: https://github.com/kmlabdms/SV_MM/tree/main/Figures/OverlapSV/VCFWithoutHeaders.


Visual methodology summary figure:
![alt text](WorkflowPic.png)
