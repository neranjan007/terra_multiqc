version 1.0

import "../tasks/task_mergeqc.wdl" as mergeqc


workflow sra_prep {

    input {
        String terra_project_name
        String workspace_name
        String table_name
        Array[String] sample_names
    }

    call mergeqc.mergeqc {
        input:
            terra_project_name = terra_project_name,
            workspace_name = workspace_name,
            table_name = table_name,
            sample_names = sample_names
    }

    output {
        Array[File] merged_qc_files = mergeqc.merged_qc_files
    }



}