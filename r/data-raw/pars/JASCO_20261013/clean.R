library(tidyverse)

dir <- "data-raw/pars/JASCO_20261013"

metadata <- read_csv(file.path(dir, "raw/metadata.csv"), col_types = cols(.default = col_character()), na = c("N/A", "NA", "")) |> 
  mutate(
    points_of_contact = "Grace Saba <saba@marine.rutgers.edu>, Rutgers Ecosystem Data Team <ecosystemdata@marine.rutgers.edu>"
  )


dir.create(file.path(dir, "clean"), showWarnings = FALSE)
metadata |> 
  write_csv(file.path(dir, "clean/metadata.csv"), na = "")
file.copy(file.path(dir, "raw/detectiondata.csv"), file.path(dir, "clean/detectiondata.csv"), overwrite = TRUE)
file.copy(file.path(dir, "raw/gpsdata.csv"), file.path(dir, "clean/gpsdata.csv"), overwrite = TRUE)
