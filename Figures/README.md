In each subdirectory, scripts and input to scripts are included for reproducing figures 

How subdirectories line up with figures in the paper:
- toolSV&GeneCounts: Figure 1a (Vertical bar chart of the # SVs detected by each tool)
- SvType: Figure 1c (Horizontal bar chart displaying the distribution of SV types in each tool’s detected SVs)
- RuntimeGraph&Clustering: Figure 2 (Relationship between read count and runtime)
- ToolRecall: Figure 3 (Tool recall of experimentally derived SVs): 
- RecallAcrossCellLine: Figure 4 (Recall of each cell line’s experimentally determined SVs) & Figure 5 (K-means analysis of recall results)
- OverlapSV: Figure 6 (Overlap of SV identified by N tools ± k bps), Figure 12 (Proportional distribution of characterized SVs across tools), Figure 13 (Distribution of characterized SVs across cell lines)
- CircosPlot: Figure 7 (Circos plots of SVs identified by N tools ± k bps)
- MostFrequentGenesAndConcordanceGeneOverlap: Figure 8 (Top 10 most frequent genes in each tool’s output) and Figure 9 (Concordance plot of gene overlap between tools)
- SVHotspot: Figure 10 (SV hotspots in characterized SVs) and Figure 11 (Homogenously typed SV hotspots)

When trying to reproduce figures, note that figure x may depend on prior figures (e.g. To replicate Figure 10 in the SVHotspot folder, you'll need output from previous figures e.g. Figure 6 in the OverlapSV folder). Each figure's folder will clearly state the required input and expected output. 

Visual methodology summary figure:
![alt text](../WorkflowPic_11_06_2026_V2.jpg)
