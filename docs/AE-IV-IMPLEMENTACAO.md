# AE IV — LógicaLab 2.0

## Objetivo da edição
Implementar e aplicar a plataforma LógicaLab junto à comunidade, registrando evidências verificáveis de participação, aprendizagem e avaliação.

## Identificador da edição
`AE-IV-2026-2027`

## Preservação dos dados
Os registros originais das tabelas `progress`, `exercise_progress`, `quiz_attempts` e `feedback` não são migrados nem apagados. A migração 0002 cria estruturas adicionais com escopo de edição:
- `participant_editions`: vínculo de participante à edição e último acesso;
- `edition_progress`, `edition_exercise_progress`, `edition_quiz_attempts` e `edition_feedback`: estruturas preparadas para manter os registros pedagógicos separados por edição;
- `access_events`: histórico cronológico de eventos da edição, sem coleta de IP.

## Eventos registrados nesta etapa
- sessão autenticada;
- abertura de aula;
- abertura de exercício;
- início de quiz;
- resposta e conclusão de quiz;
- envio de feedback.

Os horários são gravados em ISO 8601 no servidor. Os dados de detalhes devem permanecer mínimos e não devem conter respostas discursivas, credenciais ou informações pessoais desnecessárias.

## Requisitos aprovados para o escopo
1. Separação dos resultados por edição;
2. Histórico de acessos;
3. Painel administrativo com filtros por edição;
4. Exportação de evidências;
5. Aprimoramento das explicações e exercícios;
6. Avaliação diagnóstica e final;
7. Acessibilidade e usabilidade;
8. Editor Python no navegador;
9. Correção automática de exercícios;
10. Documentação técnica.

## Estado de implementação
Esta branch contém a primeira etapa de infraestrutura de participação e eventos. As tabelas de progresso e avaliações específicas da edição já foram criadas no esquema, mas a integração completa dos fluxos pedagógicos, painel, filtros e exportação ainda precisa ser concluída e testada. Os itens 5–9 ainda não devem ser considerados concluídos.

## Aplicação e implantação
Antes de implantar esta branch:
1. executar os testes e a compilação local;
2. revisar o SQL e o snapshot Drizzle;
3. aplicar `drizzle/0002_aeiv_participation_tracking.sql` no banco de desenvolvimento;
4. validar login, matrícula, abertura de aulas/exercícios, quizzes e feedback;
5. só então preparar a implantação de produção.

Não aplicar migrações diretamente no banco de produção antes da validação e do backup. A migração 0002 é aditiva e não apaga tabelas legadas, mas ainda requer validação no ambiente real.

## Evidências para o relatório acadêmico
Após a aplicação real, exportar apenas dados necessários: total de participantes, datas/horários de acesso, progresso, resultados agregados e feedback autorizado. Não inventar participantes, acessos, notas ou resultados. A meta operacional é alcançar até 10 participantes, não um resultado já obtido.
