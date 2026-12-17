#!/bin/bash

set -e
set -x

NCORE=4

tract=`jq -r '.track' config.json`
names=(`cat names.txt`)
indices='index.txt'

# make output directory: the neuro/tcks output (./tcks) holds the bundles in tcks/ beside tcks.json
[ ! -d ./tcks/tcks ] && mkdir -p ./tcks/tcks
outdir='./tcks/tcks'

# generate individual tractograms of all nodes
echo "generating individual tractograms using connectome2tck"
connectome2tck ${tract} ${indices} tmp -files per_node

# updating names
echo "updating names"
for (( i=0; i<${#names[*]}; i++ ))
do
    name=${names[$i]}
    mv tmp$((i+1)).tck $outdir/$name.tck
done
