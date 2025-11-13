#! /usr/bin/bash

source step0_preparation.sh

# cell type barcode file (promoters)
CELLTYPE_BARCODES="${DIR_STEP0_LIB}/celltype_barcodes.csv"

# Extraction parameters (matching your demultiplexer)
GRNA_START=12         # sgRNA starts at position 12 in Read1
GRNA_LENGTH=20        # sgRNA is 20bp
CELLTYPE_BC_START=22  # Cell-type barcode starts at position 22 in Read2
CELLTYPE_BC_LENGTH=8  # Cell-type barcode is 8bp
MAX_MISMATCHES=1      # Allow 1 mismatch in cell-type barcode


for label in ${LABELS_STEP1[*]}; do
    fq1=${label}.fastq
    fq1gz=${fq1}.gz
    fq2=${label}.fastq
    fq2gz=${fq2}.gz

    ####################

    echo "$(date) unzip ${fq1gz}"
    gunzip ${DIR_STEP0_FASTQ}/${fq1gz}
    echo "$(date) unzip ${fq2gz}"
    gunzip ${DIR_STEP0_FASTQ}/${fq2gz}

    count_sgrna_with_barcode -a "ACCG([ATGC]{20})GTTT[ATGC]{1,35}TGGA([ATCG]{4,6})AACA" \
        -f ${DIR_STEP0_FASTQ}/${fq1} \
        -r ${DIR_STEP0_FASTQ}/${fq2} \
        -l ${DIR_STEP0_LIB}/library.txt \
        -c ${CELLTYPE_BARCODES} \
        -g ${GRNA_START} \
        -n ${GRNA_LENGTH} \
        -b ${CELLTYPE_BC_START} \
        -m ${CELLTYPE_BC_LENGTH} \
        -e ${MAX_MISMATCHES} \
        > ${DIR_STEP1_RAWCOUNT}/${label}.rawcount

    echo "$(date) zip ${fq1}"
    gzip ${DIR_STEP0_FASTQ}/${fq1}
    echo "$(date) zip ${fq2}"
    gzip ${DIR_STEP0_FASTQ}/${fq2}

done
####################
# echo "END"
####################
