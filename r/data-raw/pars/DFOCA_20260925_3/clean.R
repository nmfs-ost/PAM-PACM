library(tidyverse)

dir <- "data-raw/pars/DFOCA_20260925_3"

# exclude RIWH detections per request by Joy Stanistreet (11/9/2026)
exclude <- c(
  "CS1-2022-10-128",
  "CS2-2022-10-128",
  "CS3-2022-10-128",
  "CSE-2022-10-48",
  "CBN-2023-08-32",
  "CS1-2023-08-32",
  "CS2-2023-08-32",
  "CS3-2023-08-32",
  "CSE-2023-08-32",
  "CSW-2023-08-32"
)

metadata <- read_csv(file.path(dir, "raw/metadata.csv"), col_types = cols(.default = col_character()), na = c("N/A", "NA", "")) |> 
  mutate(
    across(everything(), ~iconv(., from = "UTF-8", to = "UTF-8", sub = "")),
  )
detectiondata <- read_csv(file.path(dir, "raw/detectiondata.csv"), col_types = cols(.default = col_character()), na = c("N/A", "NA", "")) |> 
  mutate(
    across(everything(), ~iconv(., from = "UTF-8", to = "UTF-8", sub = ""))
  ) |> 
  filter(!(deployment_code %in% exclude & analysis_sound_source_codes == "RIWH"))

tabyl(detectiondata, analysis_sound_source_codes, analysis_detector_code)

dir.create(file.path(dir, "clean"), showWarnings = FALSE)
write_csv(metadata, file.path(dir, "clean/metadata.csv"), na = "")
write_csv(detectiondata, file.path(dir, "clean/detectiondata.csv"), na = "")
