process foo {
    debug true
    input:
    tuple val(sampleId), file(read1), file(read2)

    output:

    script:
    """
    echo your_command --sample $sampleId --reads $read1 $read2 > 
    """
}