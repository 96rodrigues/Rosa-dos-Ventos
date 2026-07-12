# 🌬️ Geração de Rosa dos Ventos em R

Este script foi desenvolvido para automatizar a geração de uma **Rosa dos Ventos** a partir de dados de velocidade e direção do vento armazenados em uma planilha do Excel. O processamento é realizado utilizando os pacotes **openair**, **dplyr** e **readxl**, permitindo transformar os dados brutos em uma representação gráfica pronta para análise e publicação.

## Como o script funciona

### 1. Importação das bibliotecas

Inicialmente são carregados os pacotes necessários para a leitura da planilha, manipulação dos dados e criação da Rosa dos Ventos.

* **readxl**: leitura de arquivos Excel;
* **dplyr**: organização e processamento dos dados;
* **openair**: geração da Rosa dos Ventos.

### 2. Leitura da planilha

O script importa a planilha contendo os registros meteorológicos e seleciona apenas as colunas necessárias:

* **Data** (`date`);
* **Velocidade do vento** (`ws`);
* **Direção do vento** (`wd`).

As colunas são renomeadas para o padrão utilizado pelo pacote **openair**, garantindo compatibilidade com a função `windRose()`.

### 3. Tratamento dos dados

Após a leitura da planilha, o script realiza o pré-processamento das informações:

* agrupa os registros por data;
* calcula a **velocidade média diária do vento**;
* calcula a **direção média diária do vento**;
* converte a coluna de datas para o formato `Date`.

Esse tratamento reduz múltiplas observações de um mesmo dia para um único valor representativo.

### 4. Construção da Rosa dos Ventos

Foi criada uma função denominada **`rosa.vento()`**, responsável por gerar automaticamente o gráfico.

A função realiza as seguintes etapas:

* define classes de velocidade do vento com intervalos de **1 m/s**;
* cria automaticamente os rótulos da legenda;
* configura a aparência da Rosa dos Ventos;
* aplica uma paleta de cores para representar as diferentes faixas de velocidade;
* organiza a legenda e os elementos gráficos para facilitar a interpretação dos resultados.

O gráfico é gerado utilizando a função `windRose()` do pacote **openair**.

### 5. Exportação da figura

Após a criação da Rosa dos Ventos, o script salva automaticamente a figura em formato **PNG**, com resolução adequada para utilização em artigos científicos, relatórios técnicos e apresentações.

## Fluxo do processamento

```text
Planilha Excel
        │
        ▼
Leitura dos dados
        │
        ▼
Seleção das colunas (Data, Velocidade e Direção)
        │
        ▼
Cálculo das médias diárias
        │
        ▼
Conversão das datas
        │
        ▼
Definição das classes de velocidade
        │
        ▼
Geração da Rosa dos Ventos
        │
        ▼
Exportação da imagem (.png)
```

## Resultado

Ao final da execução, o script produz uma Rosa dos Ventos contendo:

* frequência das direções predominantes;
* distribuição das velocidades do vento por classes de 1 m/s;
* legenda automática;
* gráfico em alta resolução salvo em formato PNG.

Esse fluxo automatiza todo o processamento, desde a leitura da planilha até a geração da figura final, reduzindo o tempo de preparação dos dados e garantindo padronização na elaboração de Rosas dos Ventos para diferentes períodos de análise.
