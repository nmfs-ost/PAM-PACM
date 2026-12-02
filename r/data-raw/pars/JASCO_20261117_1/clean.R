library(tidyverse)

dir <- "data-raw/pars/JASCO_20261117_1"

gpsdata <- read_csv(file.path(dir, "raw/gpsdata.csv"), col_types = cols(.default = col_character()), na = c("N/A", "NA", "")) |> 
  filter(!is.na(deployment_code), !is.na(datetime))

dir.create(file.path(dir, "clean"), showWarnings = FALSE)
gpsdata |> 
  write_csv(file.path(dir, "clean/gpsdata.csv"), na = "")
file.copy(file.path(dir, "raw/metadata.csv"), file.path(dir, "clean/metadata.csv"), overwrite = TRUE)
file.copy(file.path(dir, "raw/detectiondata.csv"), file.path(dir, "clean/detectiondata.csv"), overwrite = TRUE)

