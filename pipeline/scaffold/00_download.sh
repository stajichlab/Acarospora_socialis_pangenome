#!/usr/bin/bash -l

mkdir -p ref_genome
pushd ref_genome
DOWNLOAD_URL=https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/025/617/375/GCA_025617375.2_glAcaSoci1.1/GCA_025617375.2_glAcaSoci1.1_genomic.fna.gz
NAME=$(basename $DOWNLOAD_URL .gz)
curl -O $DOWNLOAD_URL
pigz -kd $NAME.gz
ln -s $NAME Acarospora_socialis_JNA_AS_CCGP158.fna

