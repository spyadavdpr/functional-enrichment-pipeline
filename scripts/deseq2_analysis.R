library(DESeq2)

counts <- read.table("results/counts/count_matrix.tsv", header=TRUE, row.names=1)

# Example metadata (EDIT THIS!)
condition <- factor(c("control","control","treated","treated"))
coldata <- data.frame(row.names=colnames(counts), condition)

dds <- DESeqDataSetFromMatrix(countData=counts,
                             colData=coldata,
                             design=~condition)

dds <- DESeq(dds)

res <- results(dds)

write.csv(as.data.frame(res), "results/deg/deseq2_results.csv")
