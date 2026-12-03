version 1.0

task merge_qc {
#   input { 
#     String table_name
#     String workspace_name
#     String terra_project_name
#     Array[String] sample_names
#     Int cpu = 8
#     String docker = "staphb/multiqc:1.31"
#     Int memory = 100

#   }

    input {
    Array[File] R1_fastqc_zips
    Array[File] R2_fastqc_zips
    String output_dir_name = "multiqc_output"
    Int cpu = 8
    String docker = "staphb/multiqc:1.31"
    Int memory = 100
  }

    command <<<
    set -e
    multiqc ~{sep=" " R1_fastqc_zips} ~{sep=" " R2_fastqc_zips} \
      --outdir ~{output_dir_name}
    >>>

    output {
        File multiqc_report = "~{output_dir_name}/multiqc_report.html"
    }


    runtime{
        docker: "~{docker}"
        memory: "~{memory} GB"
        cpu: cpu
        disks: "local-disk 50 SSD"
        preemptible: 0
    }

}

