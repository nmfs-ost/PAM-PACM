library(tidyverse)

dir <- "data-raw/pars/JASCO_20261103"

detectiondata <- read_csv(file.path(dir, "raw/detectiondata.csv"), col_types = cols(.default = col_character()), na = c("N/A", "NA", "")) |> 
  mutate(
    detection_call_type_code = case_match(
      detection_call_type_code,
      "RIWH_MIX" ~ "RW_MIX",
      .default = detection_call_type_code
    )
  )

tabyl(detectiondata, detection_call_type_code, detection_sound_source_code)

dir.create(file.path(dir, "clean"), showWarnings = FALSE)
detectiondata |> 
  write_csv(file.path(dir, "clean/detectiondata.csv"), na = "")
file.copy(file.path(dir, "raw/metadata.csv"), file.path(dir, "clean/metadata.csv"), overwrite = TRUE)
