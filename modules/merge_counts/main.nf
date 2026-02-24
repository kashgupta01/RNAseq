process MERGE_COUNTS {
    label 'process_high'
    container 'ghcr.io/bf528/pandas:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    path verse_files
    path merge_script

    output:
    path "merged_counts.csv", emit: merged_counts

    script:
    """
    python3 ${merge_script} -i ${verse_files.join(' ')} -o merged_counts.csv
    """
}
