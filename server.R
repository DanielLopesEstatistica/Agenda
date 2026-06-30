server = function(input, output, session) {
  
  calendario_principal = reactiveVal({
    gerar_calendario()
  })
  
  agenda = reactiveVal(
    data.frame(
      Data = character(),
      Evento = character(),
      Cor = character(),
      stringsAsFactors = FALSE
    )
  )
  
  observeEvent(input$add, {
    
    nova = data.frame(
      dias = as.numeric(input$data),
      dias_especiais = input$evento,
      cores = input$cor,
      stringsAsFactors = FALSE
    )
    
    calendario_principal(att_calendario(calendario_principal(), nova))
  })
  
  output$main_calendar = renderPlot({
    plotar_calendario(calendario_principal())
  })
}