library(dplyr)
library(ggplot2)

true_print <- function(txt){
  cat(txt, "\n")
}
split_col <- function(txt){
  strsplit(txt, ";")
}

tab <- read.delim("sv_dataframe.tsv", header=TRUE, stringsAsFactors=FALSE)
info_col <- sapply(tab$INFO, split_col)
tab$INFOLIST = info_col
rows = 1:(dim(tab)[1])
tab$ROWNUM = rows
print(length(tab$ROWNUM))
print(length(tab$INFOLIST))
print((tab$INFOLIST[[1]]))
v <- vector()
for (i in rows){
  x<-info_col[[i]][4]
  v <- append(v, strtoi(substr(x,5,nchar(x))))
}
w = v - tab$POS + 1
tab$LEN = w
del_len_data <- tab %>%
  filter(ALT == "<DEL>")
ggplot(del_len_data, aes(x= LEN)) + ggtitle("Deletion Length") + geom_histogram(bins = 10) + scale_x_log10() + scale_y_log10()

dup_len_data <- tab %>%
  filter(ALT == "<DUP>")
ggplot(dup_len_data, aes(x=LEN)) + ggtitle("Duplication Length") + geom_histogram(bins = 10) + scale_x_log10() + scale_y_log10()

inv_len_data <- tab %>%
  filter(ALT == "<INV>")
ggplot(inv_len_data, aes(x=LEN)) + ggtitle("Inversion Length") + geom_histogram(bins = 10) + scale_x_log10() + scale_y_log10()

inv_len_data <- tab %>%
  filter(ALT == "<INS>")
ggplot(inv_len_data, aes(x=LEN)) + ggtitle("Insertion Length") + geom_histogram(bins = 10) + scale_x_log10() + scale_y_log10()


