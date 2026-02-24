#!/usr/bin/env nextflow

include {FASTQC} from './modules/fastqc/'
include {GTF_TO_GENE_NAME} from './modules/gtf_to_geneName/'
include {STAR} from './modules/star/'
include {STAR_MAPPING} from './modules/star_mapping/'
include {MULTIQC} from './modules/multiqc/'
include {VERSE} from './modules/verse/'
include {MERGE_COUNTS} from './modules/merge_counts/'

workflow {
    Channel.fromFilePairs(params.reads, checkIfExists: true)
    | set { align_ch }

    align_ch 
        .flatMap { sample_id, read_files -> 
        read_files.collect { read_file -> tuple(sample_id, read_file)}}
        | set { fastqc_channel }

    //Week 1
    FASTQC(fastqc_channel)

    GTF_TO_GENE_NAME(params.gtf)
    STAR(params.genome, params.gtf)

    //Week 2 
    
    STAR_MAPPING(align_ch, STAR.out)
    
    fastqc_logs = FASTQC.out.zip.map { sample_id, zip -> zip }

    star_logs = STAR_MAPPING.out.log.map { log -> log }

    multiqc_ch = fastqc_logs
        .mix(star_logs)
        .collect()
    
    MULTIQC(multiqc_ch)

    verse_inputs = STAR_MAPPING.out.bam.map { bam -> 
        tuple(bam.baseName.replace('.aligned.out', ""), bam) }

    VERSE(verse_inputs, params.gtf)

    merge_script = file('/projectnb/bf528/students/kashishg/project-2-kashgupta01/bin/merge_verse_counts.py')
    MERGE_COUNTS(VERSE.out.exon_counts.collect(), merge_script)
}