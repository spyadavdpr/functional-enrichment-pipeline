#!/bin/bash
set -e

TRANSCRIPTOME="data/reference/transcriptome.fasta"
FASTQ_DIR="data/fastq"
INDEX="results/salmon_index"
OUT="results/salmon"

mkdir -p $INDEX $OUT

echo "Building Salmon index..."
salmon index -t $TRANSCRIPTOME -i $INDEX

echo "Running Salmon..."

for FWD in $FASTQ_DIR/*_1.fastq.gz; do
    BASE=$(basename $FWD _1.fastq.gz)
    REV="$FASTQ_DIR/${BASE}_2.fastq.gz"

    if [[ -f $REV ]]; then
        salmon quant -i $INDEX -l A \
        -1 $FWD -2 $REV \
        -p 8 \
        --validateMappings \
        -o $OUT/$BASE
    fi
done
