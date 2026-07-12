install.packages('dplyr')
library(openair)
library(dplyr)
library('readxl')
setwd('C:/RIF/vento_funceme/2023/teste')#Diretorio 
dados <- read_excel('2_semestre_2024.xltx') %>% #Leitura de dados do Excel
  select(1:3) %>% #Selecionando a data, velocidade e direção do vento
  setNames(c('date','ws','wd')) %>%  
  #Renomeando as colunas de dados (obrigatoriamente as colunas date(data) eas  colunas Hs (Altura Significativa) D(Direção) devem estar presentes)
  as.data.frame() %>% group_by(date) %>% 
  summarise(ws=mean(ws,na.rm=T),wd=mean(wd,na.rm=T))  #Extrair a média

Data=as.Date(dados$date) #transformar characteres para Data
dados$Data=Data # Adicionar a coluna data 
dados$date=NULL # remover o coluna date

rosa.vento = function(rosa){
  
  # Classes de velocidade (1 m/s)
  classes.if <- seq(0, ceiling(max(dados$ws)) + 1, by = 1)
  
  # Rótulos da legenda
  fta <- paste0(
    head(classes.if, -1),
    "-",
    tail(classes.if, -1)
  )
  
  r.vento = windRose(
    dados,
    ws = "ws",
    wd = "wd",
    breaks = classes.if,
    outo.text = FALSE,
    paddle = FALSE,
    annotate = TRUE,
    grid.line = 15,
    key = list(labels = fta),
    key.footer = "ws (m/s)",
    key.position = "right",
    par.settings = list(axis.line = list(col = "lightgray")),
    col = c(
      "#FF0000",
      "#FF4500",
      "#FFFF00",
      "#00FF00",
      "#1E90FF",
      "#0000CD",
      "#0D0DB8",
      "#9400D3"
    )
  )
  
  return(r.vento)
  
}





rosa.vento(dados)




png(paste0('segundo_semestre_TESTE_2024.png'),width = 1800,height = 1000,res=100)
rosa.vento(dados)
graphics.off()