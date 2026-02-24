process STAR_MAPPING { 
    tag "${sample_id}"

    label 'process_high'
    container 'ghcr.io/bf528/star:latest'
    publishDir params.outdir, mode: 'copy'

    input: 
    tuple val(sample_id), path(reads) 
    path genomeDir

    output:
    path "${sample_id}.aligned.out.bam", emit: bam
    path "${sample_id}.Log.final.out", emit: log

    script:
    """
    STAR --runThreadN ${task.cpus} \
         --genomeDir ${genomeDir} \
         --readFilesIn ${reads[0]} ${reads[1]} \
         --readFilesCommand zcat \
         --outFileNamePrefix ${sample_id}. \
         --outSAMtype BAM SortedByCoordinate \
         2> ${sample_id}.Log.final.out
    
    mv ${sample_id}.Aligned.sortedByCoord.out.bam ${sample_id}.aligned.out.bam
    """

}