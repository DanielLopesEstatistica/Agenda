gerar_calendario = function(n_days = 30){
  hoje = today() |> as.numeric()
  dias = hoje:(hoje+n_days-1)
  dias_especiais = rep("comum", n_days)
  dias_especiais[1] = "hoje"
  cores = c("#FF62BC", rep("white", n_days-1))
  df = data.frame(dias, dias_especiais, cores)
  return(df)
}

is.color <- function(x) {
  res <- tryCatch(
    col2rgb(x),
    error = function(e) return(FALSE)
  )
  if (is.logical(res)) return(res)
  return(TRUE)
}

validar_cores = function(cor, cores){
  n_cores = length(cores)+1
  all_colors = scales::hue_pal()(n_cores)
  all_colors = all_colors[!(all_colors %in% cores)]
  if((cor %in% cores) || !is.color(cor)){
    warning("Cor inválida! Escolhendo uma aleatoriamente.")
    cor = sample(all_colors, 1)
  }
  return(cor)
}

parear_fatores_dias_cores = function(df){
  
  x = df$dias_especiais
  y = df$cores
  
  pares = unique(data.frame(x, y))
  pares = arrange(pares, x)
  pares$x = as.factor(pares$x)
  pares$y = as.factor(pares$y)
  
  mapa = c(
    setNames(seq_len(nrow(pares)), pares$x),
    setNames(seq_len(nrow(pares)), pares$y)
  )
  x = factor(mapa[x])
  y = factor(mapa[y])
  
  mapa = as.data.frame(mapa)
  
  
  atuais = unique(x) |> rev() |> as.numeric()
  novos = pares$x |> as.character()
  
  x = recode(x, !!!set_names(novos, atuais))

  
  atuais - unique(y) |> as.numeric()
  novos = pares$y |> as.character()
  
  y = recode(y, !!!set_names(novos, atuais))

  
  df$dias_especiais = x
  df$cores = y
  return(df)
}

#Nessa versão, só suporta uma adição por vez. O que é compatível com o shiny atual

att_calendario = function(df, df_aux){
  df_aux$cores = validar_cores(df_aux$cores[1], df$cores |> unique())
  index = match(df_aux$dias, df$dias)
  df[index,] = df_aux
  return(df)
}

plotar_calendario = function(calendario){
  #browser()
  comeca = first(calendario$dias)
  termina = last(calendario$dias)
  
  calendario = parear_fatores_dias_cores(calendario)
  
  
  p = calendR(from = comeca, to = termina, 
              special.days = calendario$dias_especiais |> as.character(),
              special.col = calendario$cores |> unique() |> sort() |> as.character())
  return(p)
}


#gerar_calendario() |> att_calendario(df_aux = data.frame(dias = 20630, dias_especiais = "acad", cores = "cebola")) |> plotar_calendario()
