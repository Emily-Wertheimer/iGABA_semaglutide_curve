#!/usr/bin/env Rscript

## MAP GENE ID TO ENSEMBLE NAME
#load R at command line first

# import libraries
library(tidyverse)
library(data.table)

######## option 1: get gene names using Carina's file ########
base_dir <- sprintf('/gpfs/gibbs/pi/huckins/ekw28/')
counts_dir <- sprintf('/gpfs/gibbs/pi/huckins/ekw28/bulkRNAseq/sema_dose_curve_0924/data/3_counts/count_matrices/')
counts <- read.csv(paste0(counts_dir, 'RawCountMatrix_final.txt')) %>% as.data.frame(counts)
anno <- read.csv(paste0(base_dir, 'resources'))
anno <- anno[,c(10,14)]
colnames(anno) <- c("Gene_name", "GeneID")
counts <- merge(anno, counts, by="GeneID")
write.table(counts, file = paste0(counts_dir, "Count_Matrix_Annotated.txt"), quote=F, row.names=F)
