library(dplyr)
library(ggplot2)

true_print <- function(txt){
  cat(txt, "\n")
}

time<-read.delim("/stor/home/rh33396/DellyPipeline/results_folder_excl/time_delly",sep=" ", header=FALSE, stringsAsFactors=FALSE)
len<-read.delim("/stor/home/rh33396/DellyPipeline/01-align_fq/exome_fastq/readcounts",sep=" ", header=FALSE, stringsAsFactors=FALSE)

len_vec = c()
for (i in 1:dim(time)[1]){
  #if (i < 33){
  	len_vec <- append(len_vec, len[i,2])
  #}
  #else{
  #  len_vec <- append(len_vec, len[i+1,2])
  #}
}
time$LEN <- len_vec
time$MIN <- time$V2 / 60
ggplot(time, aes(x=LEN,y=MIN))+ geom_jitter() + ggtitle("Delly Read Count vs Time") + labs(x="Reads",y="Time (Minutes)")

ggsave("delly_time.png")
