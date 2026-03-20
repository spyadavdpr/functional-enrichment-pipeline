library(tximport)

files <- list.files("results/salmon", pattern="quant.sf",
                    full.names=TRUE, recursive=TRUE)

names(files) <- basename(dirname(files))

txi <- tximport(files, type="salmon", txOut=TRUE)

write.table(txi$counts,
            "results/counts/count_matrix.tsv",
            sep="\t", quote=FALSE)
