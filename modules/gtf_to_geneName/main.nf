process GTF_TO_GENE_NAME { 
    label 'process_low'
    container 'ghcr.io/bf528/pandas:latest'
    publishDir params.outdir, mode: 'copy'

    input: 
    path gtf

    output:
    path "gene_names.tsv"

    shell:
    '''
    gtf_to_geneName.py -i !{gtf} -o gene_names.tsv
    '''

}