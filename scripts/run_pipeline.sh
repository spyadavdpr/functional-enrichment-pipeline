#!/bin/bash
set -e

echo "Step 1: Salmon"
bash scripts/run_salmon.sh

echo "Step 2: Counts"
Rscript scripts/generate_counts.R

echo "Step 3: DGE + PCA"
Rscript scripts/dge_analysis.R

echo "DONE"
