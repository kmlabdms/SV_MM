library(dplyr)
library(ggplot2)

true_print <- function(txt){
    cat(txt, "\n")
}
tab <- read.delim("sv_dataframe.tsv", header=TRUE, stringsAsFactors=FALSE)
counts <- tab %>%
  group_by(X.CHROM) %>%
  summarize(count = n())
true_print("Table of chromosome counts of structural variants")
totalSV <- sum(counts[,2]);
for (x in 1:(dim(counts)[1])){
  true_print(paste(counts[x,1]," -- " ,counts[x,2], " -- ", (counts[x,2]/totalSV *  100), "% of SVs", sep=""))
}

sv_counts <- tab %>%
  group_by(ALT) %>%
  filter(!is.na(ALT)) %>%
  summarize(sv_count = n())
(ggplot(sv_counts, aes(x = ALT, y = sv_count)) + geom_col())

true_print("Table of SV type counts")
for (x in 1:(dim(sv_counts)[1])){
  if (substr(sv_counts[x,1],1,1) == "<"){
    true_print(paste(sv_counts[x,1], " structural variation occurred ", sv_counts[x,2], " times", sep=""))
  }
}
qual <- tab %>%
    group_by(FILTER) %>%
    summarize(qual_count = n())
totalQual <- sum(qual[,2])
for (x in 1:(dim(qual)[1])){
    true_print(paste(qual[x,1], " occurred ", qual[x,2], " times.", (qual[x,2] / totalQual) * 100, "%", sep=""))
}
counts <- tab %>%
  group_by(X.CHROM) %>%
  filter(FILTER == "PASS") %>%
  summarize(count = n())
true_print("Table of chromosome counts of structural variants for Pass Quality")
totalSV <- sum(counts[,2]);
for (x in 1:(dim(counts)[1])){
  true_print(paste(counts[x,1]," -- " ,counts[x,2], " -- ", (counts[x,2]/totalSV *  100), "% of SVs", sep=""))
}
sv_counts <- tab %>%
  group_by(ALT) %>%
  filter(!is.na(ALT)) %>%
  filter(FILTER == "PASS") %>%
  summarize(sv_count = n())
true_print("Table of SV type counts for Pass Quality")
for (x in 1:(dim(sv_counts)[1])){
  if (substr(sv_counts[x,1],1,1) == "<"){
    true_print(paste(sv_counts[x,1], " structural variation occurred ", sv_counts[x,2], " times", sep=""))
  }
}

