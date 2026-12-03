version 1.0

import "../tasks/task_mergeqc.wdl" as mergeqc


workflow multiqcwf {

    input {
        Array[File] fastqc_zips
    }

    # input {
    #     String terra_project_name
    #     String workspace_name
    #     String table_name
    #     Array[String] sample_names
    # }

    call mergeqc.merge_qc {
        input:
            fastqc_zips = fastqc_zips
    }


    # call mergeqc.merge_qc {
    #     input:
    #         terra_project_name = terra_project_name,
    #         workspace_name = workspace_name,
    #         table_name = table_name,
    #         sample_names = sample_names
    # }

    output {
        File multiqc_report = merge_qc.multiqc_report
    }



}