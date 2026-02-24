process FASTQC { 
    label 'process_low'
    container 'ghcr.io/bf528/fastqc:latest'
    publishDir params.outdir, mode: 'copy'

    input: 
    tuple val(sample_id), path(read_file)

    output:
    tuple val(sample_id), path('*.zip'), emit: zip
    tuple val(sample_id), path('*.html'), emit: html

    shell:
    '''
    mkdir -p tmp 
    export TMDIR=\$PWD/tmp
    fastqc !{read_file} --outdir . -t !{task.cpus}
    '''

}