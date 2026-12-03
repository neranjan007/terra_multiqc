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
    Array[File] fastqc_zips
    String output_dir_name = "multiqc_output"
    Int cpu = 8
    String docker = "staphb/multiqc:1.31"
    Int memory = 100
  }

    command <<<
    set -e
    multiqc ~{sep=" " fastqc_zips} \
      --outdir ~{output_dir_name}
    >>>

#   command <<< 
#     set -e

#     # download terra table
#     python3 /scripts/export_large_tsv/export_large_tsv.py --project "~{terra_project_name}" --workspace "~{workspace_name}" --entity_type ~{table_name} --tsv_filename ~{table_name}-data.tsv

#     python3 <<CODE
#     import pandas as pd
#     import numpy as np

#     # convert table into dataframe
#     tablename = "~{table_name}-data.tsv"
#     table = pd.read_csv(tablename, delimiter='\t', header=0, dtype={"~{table_name}_id": 'str'}) # ensure sample_id is always a string)

#     # selected sample only
#     #  It takes a single string containing multiple sample names joined by asterisks (*) and uses .split("*") to turn it into a standard Python list of strings.
#     #  Then targets a specific column in your DataFrame table["~{table_name}_id"], and checks every row in that column against the list of sample names,
#     #  Then filtering overides the original variable table with the filtered DataFrame, which now contains only the rows where the "~{table_name}_id" column matches one of the sample names in your list.
#     # table = table[table["~{table_name}_id"].isin("~{sep='*' sample_names}".split("*"))] 
    
#     sample_list = "~{sep='*' sample_names}".split("*")
#     filtered_table = table[table["~{table_name}_id"].isin(sample_list)]

#     # Write just the target column IDs to a text file, one per line
#     filtered_table["~{table_name}_id"].to_csv("selected_ids.txt", index=False, header=False)

#     # Extract the 'fastq_zip' column and drop any empty rows
#     paths = filtered_table["fastq_zip"].dropna().tolist()

#     # Write the paths to a file list for MultiQC, one path per line
#     with open("multiqc_file_list.txt", "w") as f:
#         for path in paths:
#             f.write(f"{path}\n")
#     CODE

#     # 2. Read that text file back into a bash array or use it directly
#     # readlines converts the file into a space-separated string for tools
#     # SELECTED_SAMPLES=$(cat selected_ids.txt | tr '\n' ' ')

#     # 3. Call your tool using the space-separated variable
#     # echo "Selected samples: $SELECTED_SAMPLES"

#     multiqc . --file-list multiqc_file_list.txt --outdir multiqc_output/
#     >>>


    # This automatically takes your WDL Array and separates it by spaces
    #multiqc ~{sep=" " sample_names} \
    #    --outdir ~{output_dir_name} 


    output {
        File multiqc_report = "~{output_dir_name}/multiqc_report.html"
    }
    # output {
    #     File multiqc_report = "multiqc_output/multiqc_report.html"
    # }

    runtime{
        docker: "~{docker}"
        memory: "~{memory} GB"
        cpu: cpu
        disks: "local-disk 50 SSD"
        preemptible: 0
    }

}

