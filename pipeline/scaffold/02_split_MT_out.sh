#!/usr/bin/bash -l
#SBATCH -p short -c 2 --mem 4gb

CPU=1
if [ ! -z $SLURM_CPUS_ON_NODE ]; then
    CPU=$SLURM_CPUS_ON_NODE
fi
module load workspace/scratch
module load samtools

MTCHROM=CM055765
INDIR=scaffolded
MTDIR=genomes_MT
NUCDIR=genomes

mkdir -p $MTDIR $NUCDIR

do_MT_extract() {
    IN=$1
    NAME=$(basename $IN .fasta)
    OUTMT=$MTDIR/${NAME}.fasta
    OUTNUC=$NUCDIR/${NAME}.fasta
    INDEX=$SCRATCH/$NAME.fai
    samtools faidx --fai-idx $INDEX $IN
    grep $MTCHROM $INDEX | cut -f1 | samtools faidx --fai-idx $INDEX -r - $IN -o $OUTMT --length 60
    grep -v $MTCHROM $INDEX | cut -f1 | samtools faidx --fai-idx $INDEX -r - $IN -o $OUTNUC --length 60
}
export -f do_MT_extract
export NUCDIR MTDIR MTCHROM
parallel -j $CPU do_MT_extract {} ::: $(ls $INDIR/*.fasta)