#!/usr/bin/bash -l
#SBATCH -p short -c 1

IN=$(realpath ../Acarospora_socialis_CCGP/MAG_metashot/results/)
OUT=asm/metashot
for strain in $(ls $IN)
do
    ln -s $IN/$strain/scaffolds/*.fa ./$OUT/$strain.fa
done

ln -s $(realpath ../Acarospora_metagenome/asm/AS_BSP_2.sorted.fasta) ./$OUT/AS_BSP_2.fa
ln -s $(realpath ../Acarospora_metagenome/asm/AS_PC_2.sorted.fasta) ./$OUT/AS_PC_2.fa
