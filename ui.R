ui = fluidPage(
  titlePanel("Agenda"),
  
  sidebarLayout(
    sidebarPanel(
      dateInput("data", "Data"),
      textInput("evento", "Compromisso"),
      textInput("cor", "Cor da Marcação"),
      actionButton("add", "Adicionar")
    ),
    
    mainPanel(
      plotOutput("main_calendar")
    )
  )
)