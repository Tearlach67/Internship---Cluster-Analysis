# Pre-miRNA Conservation Pipeline

This repository contains an R script developed during my MSc internship project at Wageningen University and CRAG.  
The script automates the following tasks:

- Runs **CD-HIT** on genome FASTA files to cluster homologous sequences.  
- Screens for the presence of a target sequence within clustered output.  
- Uses **RNAfold** (ViennaRNA Package) to predict secondary structures and calculate minimum free energy (MFE).  
- Exports results to a CSV file for downstream comparison.

## Requirements
- R (version 2024.12.0+467 or later)
- R packages: `Biostrings`, `seqinr`, `dplyr`, `stringr`
- CD-HIT installed locally
- ViennaRNA package (for RNAfold)

## Usage
1. Clone or download this repository.  
2. Update the file paths for input FASTA and executables inside the script.  
3. Run the script in R.  
4. The script will output RNAfold predictions as `rnafold_results.csv`.

---

This script was used for exploratory analysis of pre-miRNA conservation across species in *Nicotiana attenuata* and related taxa.
