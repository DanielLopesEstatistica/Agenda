ui = fluidPage(
  titlePanel("Agenda"),
  
  sidebarLayout(
    sidebarPanel(
      dateInput("data", "Data"),
      textInput("hora", "Hora", "09:00"),
      textInput("evento", "Compromisso"),
      actionButton("add", "Adicionar")
    ),
    
    mainPanel(
      plotOutput("main_calendar")
    )
  )
)