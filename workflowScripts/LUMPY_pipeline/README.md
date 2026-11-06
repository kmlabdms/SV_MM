Note that LUMPY is Smoove's predecessor. 

1. Create a conda environment: conda create --name lumpy
2. Activate your conda environment: conda activate lumpy
3. Install LUMPY: conda install -c bioconda lumpy-sv
   Like Smoove, the input will be BAM files with no RG tags. Recall that when rerunning Smoove earlier, you made a directory of BAM fies with no RG tags; please use that.
4. run LUMPY_pipeline_script

5. Like my SvABA script, my LUMPY script stores the output for each input file into separate directories.
To collate all the VCFs into one directory, use this script: https://github.com/kmlabdms/SV_MM/blob/main/workflowScripts/collectingVCFs.sh. Output is here: https://github.com/kmlabdms/SV_MM/tree/main/Figures/OverlapSV/VCFWithoutHeaders/LUMPY
