#!/usr/bin/env python3
import pandas as pd
import argparse
from pathlib import Path

parser = argparse.ArgumentParser(description="Merge VERSE exon counts into a single matrix")
parser.add_argument("-i", "--inputs", nargs="+", required=True, help="List of VERSE .exon.txt files")
parser.add_argument("-o", "--output", required=True, help="Output merged counts CSV")
args = parser.parse_args()

dfs = []
for file in args.inputs:
    df = pd.read_csv(file, sep='\t', header=None, names=['gene', Path(file).stem])
    dfs.append(df.set_index('gene'))

merged = pd.concat(dfs, axis=1)
merged.to_csv(args.output)
print(f"Merged counts written to {args.output}")
