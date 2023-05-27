library(dplyr)
library(ggplot2)

command_line_args <- commandArgs(trailingOnly = TRUE)

#First command line argument is file path to output

table_file_path <- command_line_args[1]

#print(table_file_path)
#print(save_file_path)
table <- read.delim(table_file_path, header=TRUE, stringsAsFactors=FALSE)

save_file_path <-  command_line_args[2]
#print(table_file_path)
#print(save_file_path)
save_graph <- function(file_name){
  ggsave(paste(save_file_path, "/", file_name, sep=""));
}

true_print <- function(txt){
  cat(txt, "\n")
}

split_col <- function(txt){
  strsplit(txt, ";")
}

select_len <- function(lis){
  for (i in lis){
    if(grepl("SVLEN=",i,fixed=TRUE)){
      return(abs(as.numeric(substr(i,7,nchar(i)))))
    }
  }
}
print("REading file")
#table <- read.delim("DellyPipeline/Pindel_Data/KAS61/KAS61_dataframe.tsv", header=TRUE, stringsAsFactors=FALSE)
info_col <- sapply(table$INFO, split_col)
table$INFOLIST = info_col
col <- sapply(info_col, select_len)
table$LEN = col
print("Plotting")
ggplot(table, aes(x=LEN)) + geom_histogram() + scale_x_log10() + scale_y_log10() + geom_histogram(color="black", fill="purple") + ggtitle("Pindel SV Length Histogram") + labs(x="Structural Variation Length", y="Occurrences")
save_graph("length_histogram.png")
