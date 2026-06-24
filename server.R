server = function(input, output, session) {
  
  calendario_principal = gerar_calendario()
  
  agenda = reactiveVal(
    data.frame(
      Data = character(),
      Hora = character(),
      Evento = character(),
      stringsAsFactors = FALSE
    )
  )
  
  observeEvent(input$add, {
    
    nova = data.frame(
      Data = as.character(input$data),
      Hora = input$hora,
      Evento = input$evento,
      stringsAsFactors = FALSE
    )
    
    agenda(rbind(agenda(), nova))
  })
  
  output$main_calendar = renderPlot({
    plotar_calendario(calendario_principal)
  })
}