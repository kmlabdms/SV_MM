- Input to jupyternotebook script is VCFWithoutHeaders/
- 
Figure 6 (Overlap of SV identified by N tools ± k bps):

To produce the table underlying Figure 6, run all code in Jupyternotebook before the header "Adding tools column to characterised SVs", where you'll see this output:

Cutoff: += 1 bps
- Num unique SVs shared by 2 tools: 6426
- Num unique SVs shared by 3 tools: 758
- Num unique SVs shared by 4 tools: 53
- Num unique SVs shared by 5 tools: 2
- Num unique SVs shared by 6 tools: 0
Cutoff: += 10 bps
- Num unique SVs shared by 2 tools: 9042
- Num unique SVs shared by 3 tools: 2198
- Num unique SVs shared by 4 tools: 254
- Num unique SVs shared by 5 tools: 4
- Num unique SVs shared by 6 tools: 0
Cutoff: += 100 bps
- Num unique SVs shared by 2 tools: 16176
- Num unique SVs shared by 3 tools: 4375
- Num unique SVs shared by 4 tools: 903
- Num unique SVs shared by 5 tools: 11
- Num unique SVs shared by 6 tools: 0
Cutoff: += 1000 bps
- Num unique SVs shared by 2 tools: 31928
- Num unique SVs shared by 3 tools: 7752
- Num unique SVs shared by 4 tools: 2868
- Num unique SVs shared by 5 tools: 48
- Num unique SVs shared by 6 tools: 0

In Visualising overlap.xlsx, the above output is put into a table and a bar graph is formed (which is Figure 6 itself). 

Figure 12 (Proportional distribution of characterized SVs across tools) & Figure 13 (Distribution of characterized SVs across cell lines): Code specific to these two figures can be seen after the header "Adding tools column to characterised SVs"

