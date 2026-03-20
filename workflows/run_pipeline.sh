#!/bin/bash
set -e

echo "=============================="
echo "STEP 1: Salmon Quantification"
echo "=============================="
bash scripts/run_salmon.sh

echo "=============================="
echo "STEP 2: Generate Count Matrix"
echo "=============================="
Rscript scripts/generate_counts.R

echo "=============================="
echo "STEP 3: DGE + Heatmaps + Z-scores"
echo "=============================="
Rscript scripts/dge_full_analysis.R

echo "=============================="
echo "STEP 4: PCA Analysis"
echo "=============================="
Rscript scripts/pca_analysis.R

echo "=============================="
echo "STEP 5: Functional Enrichment"
echo "=============================="
Rscript scripts/enrichment_analysis.R

echo "=============================="
echo "PIPELINE COMPLETED SUCCESSFULLY"
echo "=============================="
