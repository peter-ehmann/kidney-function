library(dplyr)
library(downloadthis)
library(DT)

show_dataset <- function(dataset) {

  df <- read.csv(dataset, stringsAsFactors = TRUE) |>
    select(-c(Group_ID,Section,Day_ID,Time_ID,Variable_ID)) |>
    mutate(
      Group_Name = factor(Group_Name, levels = c("H20", "Salt")),
      Section_Day = factor(Section_Day, levels = c("Mon", "Tues", "Wed", "Thurs", "Fri")),
      Section_Time = factor(Section_Time, levels = c("8:40am", "1:40pm", "6:40pm"))
    )

  button <- df |>
    download_this(
      output_name = "S2019_Renal_Data",
      output_extension = ".csv",
      button_label = " Download CSV",
      button_type = "primary",
      has_icon = TRUE,
      icon = "fa fa-save",
      csv2 = FALSE
    )
  
  preview <- df |>
    datatable(
      filter = "top",
      rownames = FALSE,
      options = list(
        dom = "ltipr",
        pageLength = 25,
        lengthMenu = c(25, 50, 100, 200)
      )
    )
  
  return(
    list(button, preview)
  )

}