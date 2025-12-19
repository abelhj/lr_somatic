#ref=/storage1/fs1/timley/Active/aml_ppg/analysis/longread/abelhj/refs/GCA_000001405.15_GRCh38_no_alt_analysis_set.fa
ref=/storage1/fs1/dspencer/Active/spencerlab/mohamed/ref_data/genomes/hg38/BWAIndex/all_sequences.fa

# cat  SR008714_pool1_ont_bam_paths.samplesheet.csv | awk '{if(NR==1 || $1~/C18_0541-ont/ || $1~/C21_1007-ont/) print $0;}' > samplesheet1.csv

bsub -q dspencer -oo logs/log.%J.log \
-a 'docker(ghcr.io/dhslab/docker-baseimage:latest)' \
-G compute-dspencer  /bin/bash -lc \
"nextflow run ./main.nf  --input ./test.csv --fasta $ref --fasta_index $ref.fai -profile dhslab,ris  --outdir batch0219"



