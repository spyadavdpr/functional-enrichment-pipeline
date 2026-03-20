# Functional Enrichment Analysis Pipeline

## Overview
This repository provides a complete and reproducible pipeline for RNA-seq based functional enrichment analysis.

The workflow starts from transcript quantification using Salmon and proceeds through differential gene expression analysis to functional interpretation using Gene Ontology (GO) and KEGG pathway enrichment.

This pipeline is designed to be simple, modular, and suitable for research and publication.

---

## Workflow

1. Transcript quantification using Salmon  
2. Generation of count matrix  
3. Differential expression analysis using DESeq2  
4. Identification of significant genes  
5. Functional enrichment analysis:
   - Gene Ontology (GO)
   - KEGG pathways  
6. Visualization of expression patterns  

---

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/functional-enrichment-pipeline.git
cd functional-enrichment-pipeline
pip install -r requirements.txt
```

---

## Usage

Run the complete pipeline:

```bash
bash workflows/run_pipeline.sh
```

---

## Outputs

The pipeline generates:

- **count_matrix.tsv**  
  → Gene/transcript count matrix  

- **deseq2_results.csv**  
  → Differential expression results  

- **go_results.csv**  
  → Gene Ontology enrichment results  

- **kegg_results.csv**  
  → KEGG pathway enrichment results  

- **Plots (PNG, PDF, TIFF)**  
  → Expression and summary visualizations  

---

## Methodology

- Transcript quantification is performed using Salmon with quasi-mapping  
- Count data is imported using tximport  
- Differential expression analysis is performed using DESeq2  
- Significant genes are filtered based on p-value and fold change  
- Functional enrichment is performed using clusterProfiler  

---

## Reproducibility

- Fully automated workflow  
- Modular scripts for each step  
- Relative paths (no hardcoded directories)  
- Structured input and output organization  

---

## Repository Structure

```
functional-enrichment-pipeline/
├── data/
├── results/
├── scripts/
├── workflows/
├── README.md
├── requirements.txt
└── LICENSE
```

---

## License

This project is licensed under the MIT License.

---

## Citation

If you use this pipeline in your research, please cite:

[Your Name et al., Year]  
Title of your paper  
Journal / Preprint  

---

## Acknowledgment

This pipeline utilizes widely used bioinformatics tools including Salmon, DESeq2, and clusterProfiler. We acknowledge their developers for their valuable contributions to the scientific community.

---

## Note

This repository is designed to provide a clear, reproducible, and scalable framework for RNA-seq functional enrichment analysis.
