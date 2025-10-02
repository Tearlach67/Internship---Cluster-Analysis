# Install required libraries
if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

BiocManager::install("Biostrings")

if (!requireNamespace("seqinr", quietly = TRUE)) {
  install.packages("seqinr")
}

if (!requireNamespace("dplyr", quietly = TRUE)) {
  install.packages("dplyr")
}

# Load required libraries
library(Biostrings) # For handling FASTA files
library(stringr)    # For string manipulations
library(seqinr)
library(dplyr)

# Define paths
cdhit_path <- readline(prompt = "Enter the path to the CD-HIT executable: ")
vienna_rnafold_path <- readline(prompt = "Enter the path to the ViennaRNA RNAfold executable: ")
input_fasta <- "Arabidopsis_thaliana_Genome.fna"
output_fasta <- "cdhit_output.fna"
target_sequence <- readline(prompt = "Enter the target RNA sequence: ")

# Run CD-HIT
system(paste(cdhit_path, "-i", input_fasta, "-o", output_fasta, "-c 0.9"))

# Read CD-HIT output
cdhit_output <- read.fasta(output_fasta)

# Check for presence of target sequence
sequence_present <- any(sapply(cdhit_output, function(seq) {
  grepl(target_sequence, paste(seq, collapse = ""))
}))

if (sequence_present) {
  cat("Target sequence found in the genome.\n")
  
  # Predict RNA structure using ViennaRNA RNAfold
  rnafold_input <- tempfile(fileext = ".fasta")
  write.fasta(sequences = list(target_sequence), names = "target_sequence", file.out = rnafold_input)
  
  rnafold_output <- tempfile(fileext = ".txt")
  system(paste(vienna_rnafold_path, "<", rnafold_input, ">", rnafold_output))
  
  # Read RNAfold output
  rnafold_results <- readLines(rnafold_output)
  
  # Parse RNAfold output
  structure <- rnafold_results[2]
  free_energy <- as.numeric(gsub(".*\\((.*)\\).*", "\\1", rnafold_results[2]))
  
  # Create a data frame
  results_df <- data.frame(
    Sequence = target_sequence,
    Structure = structure,
    FreeEnergy = free_energy,
    stringsAsFactors = FALSE
  )
  
  # View the results
  print(results_df)
  
  # Save the results to a CSV file
  write.csv(results_df, "rnafold_results.csv", row.names = FALSE)
  
  cat("RNA structure prediction completed. Results saved to: rnafold_results.csv\n")
} else {
  cat("Target sequence not found in the genome.\n")
}