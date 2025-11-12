#!/usr/bin/bash -l
#SBATCH -c 96 -p short --mem 96gb -C ryzen --out logs/scaffold.log

module load ragtag
REF=ref_genome/Acarospora_socialis_JNA_AS_CCGP158.fna
INDIR=asm
OUTDIR=scaffolded
WORKING=results/ragtag
mkdir -p $OUTDIR $WORKING


run_ragtag() {
    ref=$1
    target=$2
    outdir=$3
    scaffolded=$4

    if [ ! -f "$ref" ]; then
        echo "Ref genome $ref does not exist."
        return 1
    fi

    if [ ! -f "$target" ]; then
        echo "Target genome file $target does not exist."
        return 1
    fi
    if [ -z "$outdir" ]; then
        echo "Output file not specified."
        return 1
    fi
    if [ ! -f $outdir/ragtag.scaffold.agp ]; then
        rm -rf "$outdir"
        ragtag.py scaffold -u -t 4 "$ref" "$target" -o "$outdir"
    fi
    rsync -a "${outdir}/ragtag.scaffold.fasta" "$scaffolded"
}

export -f run_ragtag
parallel -j 24 run_ragtag $REF $INDIR/{}.fa "$WORKING"/{} $OUTDIR/{}.fasta ::: $(tail -n +2 samples.csv | cut -d, -f1)
