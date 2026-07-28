#!/bin/bash
# Extract sequences from FASTA files by gene ID list using seqkit
#
# Dependencies: seqkit (load via 'module load seqkit' on HPC)
# Usage: bash get_seq.sh <fasta_dir> <id_list_file> [output_file]
#
# Example:
#   bash get_seq.sh amino_acid/ name_ids.txt res.fasta

set -euo pipefail

FASTA_DIR="${1:-.}"
ID_FILE="${2:-name}"
OUTPUT="${3:-res.fasta}"

# Try to load seqkit (HPC environment) or assume it's in PATH
if command -v module &>/dev/null; then
    module load seqkit 2>/dev/null || true
fi

if ! command -v seqkit &>/dev/null; then
    echo "Error: seqkit not found. Load it with 'module load seqkit' or install it."
    exit 1
fi

> "$OUTPUT"  # Clear output file

for fasta in "$FASTA_DIR"/*.fasta "$FASTA_DIR"/*.fa "$FASTA_DIR"/*.faa; do
    [[ -f "$fasta" ]] || continue
    echo "Processing: $fasta"
    seqkit grep -f "$ID_FILE" "$fasta" >> "$OUTPUT"
done

echo "Done. Output written to: $OUTPUT"
