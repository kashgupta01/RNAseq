#!/usr/bin/env python3

import argparse
import pandas as pd 

def parse_gtf(gtf_file, output_file): 
    gene_info = {}

    #Open the file
    with open(gtf_file, 'r') as f:
        for line in f:
            if line.startswith('#'):
                continue
            fields = line.strip().split('\t')
            if fields[2] != 'gene':  
                continue

            #Access only the attributes - in the last column 
            attr_field = fields[8]
            attrs = {}
            for attr in attr_field.strip().split(';'):
                if attr.strip() == '':
                    continue
                key, value = attr.strip().split(' ', 1)
                attrs[key] = value.strip('"')
            
            #Get Gene ID and Gene Name after splitting by ; and stripping
            gene_id = attrs.get('gene_id')
            gene_name = attrs.get('gene_name')
            if gene_id and gene_name:
                gene_info[gene_id] = gene_name


    # Write output
    df = pd.DataFrame(list(gene_info.items()), columns=['ensembl_id', 'gene_name'])
    df.to_csv(output_file, sep='\t', index=False) #tab delimited

def main():
    parser = argparse.ArgumentParser(description="Extracting gene ID and conducting gene name mapping from a GTF")
    parser.add_argument('-i', '--input', required=True, help='Input GTF file')
    parser.add_argument('-o', '--output', required=True, help='Output mapping file')
    args = parser.parse_args()

    parse_gtf(args.input, args.output)

if __name__ == "__main__":
    main()