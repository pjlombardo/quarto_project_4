# here we will write the batch processing script.

library(quarto)
library(stringr)

# use some r code to get a list of the files in the data directory
my_files <- list.files("./data/")

n <- length(my_files)

# loop over those files 
for (i in 1:n){
  wine_number <- str_match(my_files[i],"wine_type_([0-9]+).csv")[1,2]
  file_name <- paste0("data/",my_files[i])
  report_name <- paste0("wine_type_report_",wine_number,".html")
  output_name <- paste0("reports/","wine_type_report_",wine_number,".html")

  # use quarto_render with params to make report
  quarto_render(
    "report.qmd",
    execute_params = list(data_path = file_name),
    output_file = report_name
  )
  
  
  # move the report into a reports folder
  file.rename(
    from = report_name,
    to = output_name
  )
  
}



