library(tidyverse)

dir <- "data-raw/pars/WCS_20261015"

detectiondata <- read_csv(file.path(dir, "raw/detectiondata.csv"), col_types = cols(.default = col_character()), na = c("N/A", "NA", "")) |> 
  mutate(
    analysis_protocol_reference = analysis_processing_code,
    analysis_processing_code = "POST_PROCESSED",
    detection_call_type_code = toupper(detection_call_type_code)
  ) |> 
  select(-`...1`)

dir.create(file.path(dir, "clean"), showWarnings = FALSE)
detectiondata |> 
  write_csv(file.path(dir, "clean/detectiondata.csv"), na = "")
file.copy(file.path(dir, "raw/metadata.csv"), file.path(dir, "clean/metadata.csv"), overwrite = TRUE)
