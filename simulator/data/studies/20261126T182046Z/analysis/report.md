# Análise da bateria `20261126T182046Z`

Semente da bateria `657716052`. As comparações usam os pares desta bateria.

Cada cenário tem 100 execuções. Média ± desvio padrão (dp) resume as execuções. IC 95% é o intervalo de confiança de 95% da média, pela distribuição t de Student. Amostras constantes ficam sem inferência. Mm³ são milhões de m³ e p.p. são pontos percentuais.

## Resultado anual por cenário

Média ± desvio padrão das execuções. A cobertura nacional compara a produção do ano, menos as perdas no transporte, com a demanda do país. A cobertura efetiva soma o que cada região teve no ano (refinação própria e chegadas, menos o que enviou), até a demanda dela, e divide pela demanda do país. Gasolina parada numa região não cobre outra. A linha mobilidade_fut é apenas descritiva: mistura tetos e não recebe IC agregado.

| Cenário | Execuções | Cobertura nacional (%) | Cobertura efetiva (%) | IC 95% da efetiva | Déficit nacional (Mm³) | Produção (Mm³) | FUT (%) | Perdas (Mm³) |
|---|---|---|---|---|---|---|---|---|
| 1. Referência | 100 | 99,31 ± 0,31 | 99,16 ± 0,31 | 99,10 a 99,22 | 0,23 ± 0,10 | 33,31 ± 0,09 | 98,3 ± 0,3 | 0,100 ± 0,027 |
| 2. Rendimento mínimo | 100 | 83,46 ± 0,00 | 83,46 ± 0,00 | 83,45 a 83,46 | 5,53 ± 0,00 | 27,92 ± 0,00 | 100,0 ± 0,0 | 0,005 ± 0,001 |
| 3. Paradas das mais produtivas | 100 | 92,62 ± 1,00 | 92,58 ± 1,00 | 92,38 a 92,78 | 2,47 ± 0,34 | 31,06 ± 0,34 | 98,8 ± 0,4 | 0,082 ± 0,023 |
| 4. Choque de demanda | 100 | 88,20 ± 0,20 | 88,20 ± 0,20 | 88,16 a 88,24 | 4,54 ± 0,08 | 33,97 ± 0,08 | 100,0 ± 0,0 | 0,044 ± 0,007 |
| 5. Demanda mensal | 100 | 94,73 ± 1,29 | 94,72 ± 1,29 | 94,46 a 94,97 | 1,89 ± 0,49 | 33,96 ± 0,08 | 100,0 ± 0,0 | 0,081 ± 0,017 |
| 6. Manutenção escalonada | 100 | 91,47 ± 0,49 | 91,46 ± 0,48 | 91,36 a 91,55 | 2,85 ± 0,16 | 30,66 ± 0,17 | 99,3 ± 0,4 | 0,072 ± 0,010 |
| 7. Falha alta nas remessas | 100 | 98,75 ± 0,25 | 89,06 ± 0,16 | 89,02 a 89,09 | 0,42 ± 0,08 | 33,04 ± 0,08 | 97,7 ± 0,1 | 0,016 ± 0,003 |
| 8. Rotas bloqueadas | 100 | 99,08 ± 0,36 | 98,90 ± 0,40 | 98,82 a 98,98 | 0,31 ± 0,12 | 33,24 ± 0,11 | 98,1 ± 0,3 | 0,100 ± 0,026 |
| 9. Mobilidade do FUT | 100 | 90,03 ± 5,83 | 90,02 ± 5,82 | — | 3,34 ± 1,95 | 30,16 ± 1,98 | 89,0 ± 5,7 | 0,052 ± 0,034 |
| 10. REAM e RPCC com rendimentos históricos | 100 | 96,87 ± 0,18 | 96,84 ± 0,18 | 96,80 a 96,87 | 1,05 ± 0,06 | 32,51 ± 0,06 | 99,2 ± 0,1 | 0,114 ± 0,020 |

## Efeito contra a referência

Δ é a média das diferenças entre execuções de mesmo número e semente. Cada teto de FUT é comparado apenas com suas execuções correspondentes da referência. O teste principal é t pareado bilateral, sem seleção de método pelo diagnóstico de normalidade.

O asterisco marca p ajustado por Holm < 0,05 numa família única de 234 comparações planejadas (todas as 13 medidas, incluindo cada teto). NI indica inferência não estimável, inclusive diferenças constantes; nesses casos o p fica vazio. O asterisco não mede importância prática.

Os valores p brutos e ajustados, o IC 95% e os diagnósticos das diferenças estão em `scenario_vs_reference.csv`.

| Cenário / teto | Δ cobertura nacional (p.p.) | Δ cobertura efetiva (p.p.) | Δ déficit nacional (Mm³) | Δ produção (Mm³) | Δ FUT (p.p.) |
|---|---|---|---|---|---|
| rendimento_minimo | -15,85 * | -15,70 * | 5,30 * | -5,40 * | 1,6 * |
| paradas_produtivas | -6,69 * | -6,58 * | 2,24 * | -2,26 * | 0,5 * |
| choque_demanda | -11,11 * | -10,96 * | 4,31 * | 0,65 * | 1,7 * |
| demanda_mensal | -4,58 * | -4,44 * | 1,66 * | 0,65 * | 1,7 * |
| manutencao_escalonada | -7,84 * | -7,70 * | 2,62 * | -2,65 * | 1,0 * |
| falha_alta_remessa | -0,56 * | -10,10 * | 0,19 * | -0,27 * | -0,7 * |
| rotas_bloqueadas | -0,23 * | -0,26 * | 0,08 * | -0,08 * | -0,2 * |
| ream_rpcc_historico | -2,44 * | -2,32 * | 0,82 * | -0,80 * | 0,9 * |
| mobilidade_fut — teto 80% | -18,40 * | -18,29 * | 6,15 * | -6,24 * | -18,3 * |
| mobilidade_fut — teto 82% | -16,37 * | -16,23 * | 5,48 * | -5,56 * | -16,4 * |
| mobilidade_fut — teto 84% | -14,33 * | -14,17 * | 4,79 * | -4,87 * | -14,3 * |
| mobilidade_fut — teto 86% | -12,27 * | -12,07 * | 4,10 * | -4,17 * | -12,3 * |
| mobilidade_fut — teto 88% | -10,23 * | -10,08 * | 3,42 * | -3,48 * | -10,3 * |
| mobilidade_fut — teto 90% | -8,30 * | -8,14 * | 2,78 * | -2,81 * | -8,4 * |
| mobilidade_fut — teto 92% | -6,28 * | -6,16 * | 2,10 * | -2,13 * | -6,4 * |
| mobilidade_fut — teto 94% | -4,25 * | -4,11 * | 1,42 * | -1,45 * | -4,4 * |
| mobilidade_fut — teto 96% | -2,14 * | -2,01 * | 0,72 * | -0,73 * | -2,3 * |
| mobilidade_fut — teto 98% | -0,24 | -0,18 | 0,08 | -0,08 | -0,4 * |

## Diagnósticos da cobertura efetiva

A tabela examina as diferenças pareadas, que são a amostra do teste. Os diagnósticos de cada cenário e teto estão em `statistical_diagnostics.csv`. Nenhuma execução é removida.

Alertas: small_sample = menos de 30 pares; strong_skew = distribuição muito assimétrica; shapiro_p_below_0.05 = distribuição longe da normal; tukey_outliers = pontos muito afastados; boundary_mass = observações no limite da medida.

| Cenário / teto | Pares | Δ (p.p.) | IC 95% | p Holm | Alertas |
|---|---|---|---|---|---|
| rendimento_minimo | 100 | -15,70 | -15,76 a -15,64 | 6.73e-169 | shapiro_p_below_0.05;tukey_outliers |
| paradas_produtivas | 100 | -6,58 | -6,78 a -6,38 | 4.62e-80 | shapiro_p_below_0.05 |
| choque_demanda | 100 | -10,96 | -11,04 a -10,89 | 1.06e-145 | tukey_outliers |
| demanda_mensal | 100 | -4,44 | -4,69 a -4,19 | 1.69e-55 | none |
| manutencao_escalonada | 100 | -7,70 | -7,82 a -7,59 | 1.17e-110 | none |
| falha_alta_remessa | 100 | -10,10 | -10,17 a -10,03 | 3.95e-143 | shapiro_p_below_0.05;tukey_outliers |
| rotas_bloqueadas | 100 | -0,26 | -0,33 a -0,19 | 7.83e-09 | none |
| ream_rpcc_historico | 100 | -2,32 | -2,39 a -2,26 | 1.87e-84 | shapiro_p_below_0.05;tukey_outliers |
| mobilidade_fut — teto 80% | 10 | -18,29 | -18,50 a -18,07 | 2.24e-15 | small_sample |
| mobilidade_fut — teto 82% | 10 | -16,23 | -16,58 a -15,88 | 3.98e-13 | small_sample |
| mobilidade_fut — teto 84% | 10 | -14,17 | -14,46 a -13,88 | 2.85e-13 | small_sample |
| mobilidade_fut — teto 86% | 10 | -12,07 | -12,39 a -11,76 | 2.17e-12 | small_sample |
| mobilidade_fut — teto 88% | 10 | -10,08 | -10,22 a -9,94 | 9.41e-15 | small_sample |
| mobilidade_fut — teto 90% | 10 | -8,14 | -8,40 a -7,87 | 1.27e-11 | small_sample;strong_skew;tukey_outliers |
| mobilidade_fut — teto 92% | 10 | -6,16 | -6,39 a -5,92 | 5.66e-11 | small_sample |
| mobilidade_fut — teto 94% | 10 | -4,11 | -4,40 a -3,82 | 1.06e-08 | small_sample |
| mobilidade_fut — teto 96% | 10 | -2,01 | -2,21 a -1,82 | 1.64e-07 | small_sample |
| mobilidade_fut — teto 98% | 10 | -0,18 | -0,43 a 0,07 | 1 | small_sample |


Das 234 comparações planejadas, 18 ficam sem inferência porque a diferença é constante.

## Referência contra o Histórico 2025

Saldo é produção menos demanda.

| Indicador | Histórico | Referência |
|---|---|---|
| Produção (Mm³) | 28,25 | 33,31 ± 0,09 |
| Demanda (Mm³) | 33,44 | 33,44 ± 0,00 |
| Saldo (Mm³) | -5,19 | -0,13 ± 0,09 |
| FUT (%) | 82,8 | 98,3 ± 0,3 |

## Cobertura do Histórico 2025 com as mesmas simplificações

A demanda histórica de cada região usa os mesmos pesos da bateria analisada, com o Centro-Oeste somado ao Sudeste. A cobertura nacional do Histórico compara a produção observada de gasolina A com a demanda estimada do país.

A cobertura efetiva do Histórico é apresentada como uma faixa para a contribuição da produção nacional. O limite inferior assume que cada região utiliza apenas sua produção. O limite superior assume que os excedentes atendem à demanda de outras regiões sem perdas. A faixa descreve duas hipóteses de transferência. Os intervalos de confiança da simulação refletem a variação entre execuções pareadas ou entre execuções de um mesmo cenário.

| Indicador | Histórico | Referência |
|---|---|---|
| Cobertura nacional (%) | 84,47 | 99,31 ± 0,31 |
| Cobertura efetiva (%) | 79,47 a 84,47 | 99,16 ± 0,31 |

Autossuficiência é a produção das refinarias da região dividida pela demanda dela. A cobertura efetiva da referência inclui as chegadas de comboio.

| Região | Produção histórica (Mm³) | Demanda (Mm³) | Autossuficiência histórica (%) | Autossuficiência na referência (%) | Cobertura efetiva na referência (%) |
|---|---|---|---|---|---|
| Norte | 0,34 | 2,58 | 13,2 | 27,0 ± 0,3 | 93,2 ± 5,5 |
| Nordeste | 3,42 | 7,22 | 47,3 | 75,9 ± 0,8 | 98,6 ± 1,5 |
| Sudeste | 17,74 | 16,07 | 110,4 | 121,5 ± 0,4 | 100,0 ± 0,0 |
| Sul | 6,76 | 7,58 | 89,2 | 100,7 ± 0,8 | 100,0 ± 0,0 |

## Fechamento diário

A falta do dia é a soma do que cada região não cobriu naquele dia, com tanque, produção e chegadas. Ela mede quando a gasolina não estava na região certa, mesmo que o ano feche coberto.

| Cenário | Dias com falta | Maior falta diária (m³) | Falta no percentil 95 (m³) | Maior sequência (dias) | Falta diária somada (Mm³) |
|---|---|---|---|---|---|
| referencia | 208 ± 69 | 13.067 ± 2.191 | 4.490 ± 1.559 | 57 ± 22 | 0,289 ± 0,110 |
| rendimento_minimo | 365 ± 0 | 28.186 ± 0 | 28.186 ± 0 | 365 ± 0 | 5,533 ± 0,001 |
| paradas_produtivas | 262 ± 47 | 33.695 ± 5.886 | 28.265 ± 5.319 | 118 ± 29 | 2,493 ± 0,333 |
| choque_demanda | 365 ± 0 | 34.205 ± 1.652 | 26.229 ± 888 | 358 ± 21 | 4,539 ± 0,078 |
| demanda_mensal | 315 ± 30 | 25.944 ± 5.315 | 18.859 ± 3.919 | 121 ± 50 | 1,896 ± 0,487 |
| manutencao_escalonada | 337 ± 14 | 26.799 ± 3.517 | 20.173 ± 3.264 | 140 ± 48 | 2,859 ± 0,161 |
| falha_alta_remessa | 365 ± 0 | 20.011 ± 718 | 15.335 ± 526 | 365 ± 0 | 3,660 ± 0,055 |
| rotas_bloqueadas | 197 ± 60 | 12.524 ± 2.004 | 5.202 ± 1.491 | 57 ± 22 | 0,388 ± 0,142 |
| mobilidade_fut | 337 ± 53 | 27.598 ± 6.145 | 20.491 ± 6.795 | 248 ± 133 | 3,339 ± 1,944 |
| ream_rpcc_historico | 277 ± 21 | 21.618 ± 1.120 | 13.348 ± 1.061 | 54 ± 18 | 1,058 ± 0,060 |

## Mobilidade do FUT por teto

Em `mobilidade_fut`, cada bloco de execuções seguidas tem o mesmo teto de FUT, e a média da tabela anual mistura tetos diferentes. Aqui cada linha junta as execuções de um teto. Média ± desvio padrão. Δ é a cobertura efetiva da execução menos a da execução de mesmo número da referência, que tem teto de 100% e os mesmos rendimentos e taxas de falha. O IC 95% de cada linha está em `scenario_ceiling.csv`.

| Teto (%) | Execuções | FUT (%) | Produção (Mm³) | Cobertura efetiva (%) | Δ cobertura efetiva (p.p.) | Déficit nacional (Mm³) | Dias com falta | Falta diária somada (Mm³) |
|---|---|---|---|---|---|---|---|---|
| 80 | 10 | 80,0 ± 0,0 | 27,08 ± 0,06 | 80,94 ± 0,17 | -18,29 ± 0,30 | 6,37 ± 0,06 | 365 ± 0 | 6,373 ± 0,057 |
| 82 | 10 | 82,0 ± 0,0 | 27,72 ± 0,08 | 82,83 ± 0,25 | -16,23 ± 0,49 | 5,74 ± 0,08 | 365 ± 0 | 5,741 ± 0,082 |
| 84 | 10 | 84,0 ± 0,0 | 28,43 ± 0,06 | 84,95 ± 0,18 | -14,17 ± 0,41 | 5,03 ± 0,06 | 365 ± 0 | 5,035 ± 0,061 |
| 86 | 10 | 86,0 ± 0,0 | 29,13 ± 0,04 | 87,01 ± 0,13 | -12,07 ± 0,44 | 4,35 ± 0,04 | 365 ± 0 | 4,345 ± 0,043 |
| 88 | 10 | 88,0 ± 0,0 | 29,88 ± 0,05 | 89,21 ± 0,14 | -10,08 ± 0,20 | 3,61 ± 0,05 | 364 ± 1 | 3,610 ± 0,048 |
| 90 | 10 | 90,0 ± 0,0 | 30,52 ± 0,08 | 91,09 ± 0,22 | -8,14 ± 0,37 | 2,98 ± 0,07 | 364 ± 1 | 2,980 ± 0,073 |
| 92 | 10 | 92,0 ± 0,0 | 31,19 ± 0,08 | 93,06 ± 0,24 | -6,16 ± 0,33 | 2,32 ± 0,08 | 353 ± 5 | 2,321 ± 0,079 |
| 94 | 10 | 94,0 ± 0,0 | 31,88 ± 0,07 | 95,08 ± 0,20 | -4,11 ± 0,40 | 1,64 ± 0,07 | 324 ± 12 | 1,646 ± 0,068 |
| 96 | 10 | 96,0 ± 0,0 | 32,57 ± 0,09 | 97,09 ± 0,25 | -2,01 ± 0,27 | 0,97 ± 0,09 | 258 ± 42 | 0,974 ± 0,084 |
| 98 | 10 | 97,8 ± 0,1 | 33,21 ± 0,05 | 98,92 ± 0,13 | -0,18 ± 0,35 | 0,34 ± 0,05 | 243 ± 78 | 0,367 ± 0,049 |

## FUT mensal (%)

Média das execuções. FUT é a carga da destilação sobre a capacidade.

| Mês | referencia | rendimento_minimo | paradas_produtivas | choque_demanda | demanda_mensal | manutencao_escalonada | falha_alta_remessa | rotas_bloqueadas | mobilidade_fut | ream_rpcc_historico |
|---|---|---|---|---|---|---|---|---|---|---|
| 2025-01 | 97,9 | 99,9 | 98,1 | 100,0 | 100,0 | 99,4 | 97,7 | 97,9 | 88,9 | 98,6 |
| 2025-02 | 97,4 | 100,0 | 98,0 | 100,0 | 100,0 | 98,3 | 97,4 | 97,4 | 89,0 | 98,3 |
| 2025-03 | 97,5 | 100,0 | 98,2 | 100,0 | 100,0 | 98,0 | 97,5 | 97,4 | 89,0 | 97,7 |
| 2025-04 | 97,5 | 100,0 | 98,3 | 100,0 | 100,0 | 99,0 | 97,5 | 97,4 | 89,0 | 98,6 |
| 2025-05 | 97,6 | 100,0 | 98,1 | 100,0 | 100,0 | 99,0 | 97,6 | 97,6 | 89,0 | 98,7 |
| 2025-06 | 97,9 | 100,0 | 98,6 | 100,0 | 100,0 | 99,3 | 97,5 | 97,8 | 89,0 | 99,0 |
| 2025-07 | 98,4 | 100,0 | 99,2 | 100,0 | 100,0 | 99,7 | 97,5 | 98,1 | 89,0 | 99,8 |
| 2025-08 | 98,8 | 100,0 | 99,3 | 100,0 | 100,0 | 99,8 | 97,4 | 98,4 | 89,0 | 100,0 |
| 2025-09 | 99,1 | 100,0 | 99,7 | 100,0 | 100,0 | 100,0 | 97,5 | 98,8 | 89,0 | 100,0 |
| 2025-10 | 99,4 | 100,0 | 99,9 | 100,0 | 100,0 | 100,0 | 98,0 | 99,0 | 89,0 | 100,0 |
| 2025-11 | 99,5 | 100,0 | 99,9 | 100,0 | 100,0 | 100,0 | 97,6 | 99,1 | 89,0 | 100,0 |
| 2025-12 | 99,0 | 100,0 | 99,7 | 100,0 | 100,0 | 100,0 | 98,6 | 98,7 | 89,0 | 100,0 |

## Cobertura efetiva por região (%)

Quanto da demanda de cada região foi servido no ano, com a refinação dela e as chegadas de comboio. Média ± desvio padrão das execuções.

| Cenário | Norte | Nordeste | Sudeste | Sul |
|---|---|---|---|---|
| referencia | 93,2 ± 5,5 | 98,6 ± 1,5 | 100,0 ± 0,0 | 100,0 ± 0,0 |
| rendimento_minimo | 27,5 ± 0,0 | 57,8 ± 0,0 | 97,8 ± 0,0 | 96,5 ± 0,0 |
| paradas_produtivas | 75,8 ± 4,2 | 87,3 ± 6,6 | 96,9 ± 3,0 | 94,1 ± 5,6 |
| choque_demanda | 42,1 ± 1,5 | 77,0 ± 0,5 | 99,3 ± 0,1 | 91,1 ± 0,2 |
| demanda_mensal | 71,5 ± 7,1 | 89,7 ± 2,6 | 99,8 ± 0,2 | 96,7 ± 1,0 |
| manutencao_escalonada | 52,4 ± 3,4 | 84,3 ± 1,3 | 98,1 ± 0,5 | 97,5 ± 1,0 |
| falha_alta_remessa | 27,5 ± 0,1 | 75,9 ± 0,8 | 100,0 ± 0,0 | 99,3 ± 0,1 |
| rotas_bloqueadas | 90,5 ± 7,2 | 98,4 ± 1,9 | 100,0 ± 0,0 | 99,9 ± 0,1 |
| mobilidade_fut | 53,4 ± 22,5 | 80,7 ± 11,2 | 99,1 ± 1,1 | 92,3 ± 5,5 |
| ream_rpcc_historico | 81,5 ± 3,7 | 92,8 ± 1,2 | 100,0 ± 0,0 | 99,2 ± 0,1 |

## Autossuficiência por região (%)

Produção das refinarias da região dividida pela demanda da região, antes dos comboios. Abaixo de 100% a região depende de outras.

| Cenário | Norte | Nordeste | Sudeste | Sul |
|---|---|---|---|---|
| referencia | 27,0 ± 0,3 | 75,9 ± 0,8 | 121,5 ± 0,4 | 100,7 ± 0,8 |
| rendimento_minimo | 27,4 ± 0,0 | 55,5 ± 0,0 | 98,8 ± 0,0 | 96,8 ± 0,0 |
| paradas_produtivas | 27,2 ± 0,2 | 67,7 ± 8,7 | 113,6 ± 5,1 | 95,2 ± 7,3 |
| choque_demanda | 23,9 ± 0,0 | 66,0 ± 0,7 | 107,4 ± 0,3 | 91,0 ± 0,2 |
| demanda_mensal | 25,7 ± 0,4 | 70,9 ± 1,2 | 115,5 ± 1,6 | 97,9 ± 1,4 |
| manutencao_escalonada | 24,8 ± 0,7 | 69,1 ± 1,5 | 111,3 ± 1,3 | 94,3 ± 1,9 |
| falha_alta_remessa | 27,4 ± 0,0 | 75,9 ± 0,8 | 120,3 ± 0,3 | 99,3 ± 0,1 |
| rotas_bloqueadas | 26,9 ± 0,3 | 75,9 ± 0,8 | 121,2 ± 0,4 | 100,2 ± 0,9 |
| mobilidade_fut | 24,4 ± 1,6 | 67,3 ± 4,5 | 109,8 ± 7,2 | 92,8 ± 6,1 |
| ream_rpcc_historico | 0,0 ± 0,0 | 69,5 ± 0,7 | 122,2 ± 0,3 | 103,7 ± 0,3 |

## Refinarias na referência

Dias no teto conta os dias com FUT de pelo menos 99,5%.

| Refinaria | Produção (Mm³) | Participação (%) | FUT (%) | Dias no teto | Dias fora do modelo |
|---|---|---|---|---|---|
| REAM | 0,696 ± 0,008 | 2,1 ± 0,0 | 98,2 ± 1,1 | 256,2 ± 68,7 | 0,0 ± 0,0 |
| RECAP | 1,263 ± 0,010 | 3,8 ± 0,0 | 96,2 ± 0,7 | 133,5 ± 43,9 | 0,0 ± 0,0 |
| REDUC | 2,751 ± 0,020 | 8,3 ± 0,1 | 100,0 ± 0,0 | 364,0 ± 0,0 | 0,0 ± 0,0 |
| REFAP | 3,538 ± 0,030 | 10,6 ± 0,1 | 96,3 ± 0,7 | 137,4 ± 42,7 | 0,0 ± 0,0 |
| REFMAT | 5,009 ± 0,051 | 15,0 ± 0,2 | 100,0 ± 0,0 | 364,6 ± 0,9 | 0,0 ± 0,0 |
| REGAP | 2,512 ± 0,018 | 7,5 ± 0,0 | 96,6 ± 0,7 | 138,0 ± 43,1 | 0,0 ± 0,0 |
| REPAR | 4,090 ± 0,031 | 12,3 ± 0,1 | 96,2 ± 0,7 | 134,7 ± 42,6 | 0,0 ± 0,0 |
| REPLAN | 6,605 ± 0,029 | 19,8 ± 0,1 | 98,5 ± 0,4 | 256,4 ± 27,4 | 0,0 ± 0,0 |
| REVAP | 3,545 ± 0,038 | 10,6 ± 0,1 | 100,0 ± 0,0 | 363,2 ± 1,3 | 0,0 ± 0,0 |
| RPBC | 2,837 ± 0,018 | 8,5 ± 0,0 | 97,0 ± 0,6 | 172,4 ± 37,9 | 0,0 ± 0,0 |
| RPCC | 0,466 ± 0,016 | 1,4 ± 0,0 | 100,0 ± 0,0 | 364,1 ± 2,0 | 0,0 ± 0,0 |

