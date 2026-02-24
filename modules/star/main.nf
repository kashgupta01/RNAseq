process STAR { 
    label 'process_high'
    container 'ghcr.io/bf528/star:latest'
    publishDir params.outdir, mode: 'copy'

    input: 
    path genome 
    path gtf

    output:
    path "genome_index"

    shell:
    '''
    mkdir -p genome_index

    STAR --runThreadN !{task.cpus} \
         --runMode genomeGenerate \
         --genomeDir $PWD/genome_index \
         --genomeFastaFiles !{genome} \
         --sjdbGTFfile !{gtf} \
         --sjdbOverhang 99 
    '''

}