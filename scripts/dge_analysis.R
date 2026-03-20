library(tximport)
library(DESeq2)
library(pheatmap)
library(ggplot2)

# -----------------------------
# Load Salmon outputs
# -----------------------------
files <- list.files("results/salmon", pattern="quant.sf",
                    full.names=TRUE, recursive=TRUE)

names(files) <- basename(dirname(files))

txi <- tximport(files, type="salmon", txOut=TRUE)

# -----------------------------
# Sample info (auto)
# -----------------------------
sample_info <- data.frame(
  row.names = names(files),
  condition = factor(names(files))
)

# -----------------------------
# DESeq2
# -----------------------------
dds <- DESeqDataSetFromTximport(txi, colData=sample_info, design=~1)

dds <- estimateSizeFactors(dds)

vsd <- vst(dds)

# -----------------------------
# PCA
# -----------------------------
pca <- prcomp(t(assay(vsd)))

pcaData <- as.data.frame(pca$x)
pcaData$sample <- rownames(pcaData)

ggplot(pcaData, aes(PC1, PC2, label=sample)) +
  geom_point(size=4) +
  geom_text() +
  theme_bw()

ggsave("results/plots/pca_plot.png", width=6, height=5)

# -----------------------------
# Heatmap (top variable genes)
# -----------------------------
vars <- apply(assay(vsd), 1, var)
top_genes <- names(sort(vars, decreasing=TRUE))[1:50]

mat <- assay(vsd)[top_genes, ]

pheatmap(mat, filename="results/plots/heatmap_top50.png")
