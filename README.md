 # :hospital: HealthCare Analytics -Análise de Eficiência Operacional

Este projeto foi desenvolvido no intuito de aplicar análise de dados no setor da saúde, assim como desenvolver storytelling e visualização de dados para coletar insights e direcionamento estratégicas. Desenvolver uma cultura de Data Driven em HealthCare, permite melhorar e otimizar os processos operacionais, tão quanto os resultado em saúde. Na produção de grande volume de dados gerados todos os dias, a área apresenta um grande potencial no uso de dados em tomadas de decisões, além de ter o potencial de reduzir custos operacionais, aumentar a eficiência e melhorar o tratamento de pacientes. 

## Contexto de Negócio

  A gestão hospitalar deseja **identificar quais setores apresentam maior impacto na eficiência operacional e quais grupos de pacientes representam a maior demanda de recursos.** O desafio é orientar decisões estratégicas que aumentem a qualidade do atendimento e diminuam os custos operacionais do hospital. Objetivo **gerar uma visão clara que permita otimizar a alocação de leitos, melhorar o dimensionamento de pessoal e reduzir o tempo médio de internação.**

### Sobre os dados
  O dados foram coletados na plataforma de dados públicos Kaggle, o conjuntos de dados de simula dados hospitalar que estudam a carga de trabalho, o fluxo de pacientes e a capacidade de leitos. A base de dados também carece dados relevantes e possui problemas de relacionamento entre tabelas, que permitia identificar outras informações

#### O conjunto de dados consiste em quatro arquivos CSV:

- **hospital_staff.csv** – *Lista de funcionários do hospital*
- **hospital_patients.csv** – *Registros de pacientes*
- **hospital_service_weekly.csv** – *Dados semanais de nível de serviço*
- **hospital_staff_schedule.csv** – *Escala semanal*

## Principais Insights

- **KPI: Taxa de Ocupação de Leitos (%) - 92,7%**
- Os **meses mais crítico foram Janeiro e Outubro**, responsável por atuarem acima de 95% da capacidade.
- **A Emergencia vem atuando com sua capacidade maxima, Tal setor correr riscos de superlotação.**
- Efeitos: **sobrecarga da equipe de saúde** (aumentando a rotatividade dos profissionais), diminuição drástica de satisfação do paciente por espera por atendimento, aumento do consumo de recursos hospitalar para o setor.
- **KPI: Tempo Médio de Internação - 7,4 dias**
- Podemos considerar que **o giro de pacientes esta diminuindo, menos leitos disponíveis dificultando o acesso de novos pacientes** e colaborando o risco de superlotação dos setores.
- Pacientes acima de 60 anos vem contribuindo no volume de internações no hospital.
- **O Hospital apresenta um volume muito grande de pacientes sem diagnostico, isso é 78% das internações. Podendo esta sofrendo por subnotificações de casos**, logo, dificultando o remanejamentos de pacientes para os setores de real necessidade, disponibilidade de leitos e aumentando o risco de superlotação.
- **Quase 60% da nossa força de trabalho está concentrada na enfermagem**, o que reforça a importância estratégica desse grupo para a continuidade do cuidado. No entanto, a **baixa proporção de técnicos pode estar pressionando enfermeiros.**
- **A Cirurgia apresenta um possível gargalo de médicos, com apenas 3 doutores para sustentar a operação, o que pode impactar eficiência e agenda cirúrgica.**

### Recomendações Estratégicas

- Gerenciar capacidade de forma proativa: monitorar ocupação com alertas acima de 90% e planos de contingência para meses críticos.
- Reduzir risco de superlotação: priorizar ações imediatas na Emergência e Clínico Geral, com redistribuição de leitos e fluxo mais ágil de pacientes.
- Diminuir tempo médio de internação: revisar processos de alta, principalmente em Cirurgia e UTI, para melhorar o giro de leitos.
- Reforçar e otimizar a força de trabalho: ajustar o mix de cargos, ampliando técnicos de enfermagem e reduzindo a sobrecarga dos enfermeiros.
- Melhorar qualidade dos dados clínicos: reduzir internações sem diagnóstico para apoiar alocação correta de recursos e decisões estratégicas.
