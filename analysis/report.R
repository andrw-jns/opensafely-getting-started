
library("ggplot2")
library("readr")
library("here")

df_input <- readr::read_csv(
  here("output", "dataset.csv.gz"),
  col_types = cols(
    patient_id = col_integer(),
    age = col_double()
    )
)

plot_age <- ggplot(data=df_input, aes(df_input$age)) + geom_histogram()

ggsave(
  plot= plot_age,
  filename="report.png", path=here("output"),
)