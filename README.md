# Copa do Mundo 2026

Estudo de portfólio baseado em uma situação simulada.

Como o Brasil se compara às seleções classificadas para as quartas de final e o que a comissão técnica deve rever primeiro?

## Contexto e objetivo

### Contexto

O projeto analisa dados relacionados à Copa do Mundo de 2026, com foco na comparação entre o Brasil e as seleções classificadas para as quartas de final. A análise está em andamento e deve apoiar uma decisão da comissão técnica sobre qual aspecto do desempenho merece atenção prioritária.

### Problema e decisão

O objetivo é identificar, com base nos dados disponíveis, qual aspecto do desempenho do Brasil deve ser revisto primeiro. A recomendação será definida após a validação e a comparação dos dados.

### Dados e origem

Os arquivos de origem estão em [`data/original/`](data/original/). A base SQLite usada no trabalho está em [`data/trabalho/copa.db`](data/trabalho/copa.db).

Fonte: [FIFA World Cup 2026 Dataset — Kaggle](https://www.kaggle.com/datasets/mominullptr/fifa-world-cup-2026-dataset).

### Indicadores e critérios

A comparação deverá considerar os indicadores disponíveis na base, como gols marcados e sofridos, finalizações, finalizações no alvo, posse de bola e gols esperados (xG), quando houver cobertura adequada. O recorte das partidas e os critérios finais ainda serão definidos durante a validação.

## Execução técnica

Este estudo de portfólio usa SQLite. Os arquivos de origem estão em `data/original/`, e a base de trabalho está em `data/trabalho/copa.db`.

Os diagnósticos 01 a 05 avaliam duplicidades, nulos e vazios, tipos e formatos, regras de negócio e valores extremos. O diagnóstico 05 usa o intervalo interquartil (IQR) para sinalizar valores que se afastam da distribuição observada. Esses sinais orientam revisão e não confirmam, por si só, erros nos dados.

Para executar, abra `data/trabalho/copa.db` em um cliente compatível com SQLite e execute, em ordem, os arquivos `01_diagnostico_duplicados.sql` a `05_diagnostico_valores_extremos_outliers.sql`.

## Análise e decisão

### Validação

Nos formatos verificados no diagnóstico 03, não foram encontrados valores inválidos. Foi identificada uma divergência em `tournament_stages.is_knockout`: o esquema declara `INTEGER`, mas os sete valores armazenados são textos (`True`/`False`).

As consultas de regras de negócio do diagnóstico 04 executaram sem erro e não retornaram registros que violassem as regras avaliadas.

### Análise e hipóteses

[Em aberto]

### Principal descoberta

[Em aberto]

### Ação recomendada

[Em aberto]

### Como medir o resultado

[Em aberto]

## Referências do roteiro

- [Dataset utilizado](https://www.kaggle.com/datasets/mominullptr/fifa-world-cup-2026-dataset)
- [Roteiro de referência](https://github.com/samuelbzds/fifa-world-cup-2026-sql-analysis/tree/9cb3d2c6c647f97127f64f9f0cc22efb0c20e11b)
