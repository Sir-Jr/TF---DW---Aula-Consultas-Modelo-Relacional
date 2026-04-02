-- Lista de Contatos: Precisamos de uma lista com o nome de todos os pacientes e seus respectivos telefones, ordenados alfabeticamente.
SELECT nome_paciente, telefone_paciente 
FROM Paciente 
ORDER BY nome_paciente;

-- Faturamento Total: Qual o valor total arrecadado pela clínica até hoje?
select sum(valor_consulta) as faturamento_total
from Consulta;

-- Agenda do Dia: Liste o nome do paciente, o nome do médico e a hora da consulta para todos os atendimentos. (Dica: Você precisará de 2 JOINs).

SELECT p.nome_paciente, m.nome_medico, c.hora_consulta
FROM Consulta c
JOIN Paciente p ON c.fk_cpf_paciente = p.cpf_paciente
JOIN Medico m ON c.fk_crm_medico = m.crm_medico;

-- Pacientes Ausentes: Liste o nome de todos os pacientes cadastrados que ainda não realizaram nenhuma consulta. (Dica: Use LEFT JOIN e procure por NULL).

SELECT p.nome_paciente
FROM Paciente p
LEFT JOIN Consulta c ON p.cpf_paciente = c.fk_cpf_paciente
WHERE c.id_consulta IS NULL;

-- Especialidades Populares: Qual a especialidade médica que mais realizou consultas na clínica?

SELECT m.especialidade_medico, COUNT(c.id_consulta) AS total_consultas
FROM Medico m
JOIN Consulta c ON m.crm_medico = c.fk_crm_medico
GROUP BY m.especialidade_medico
ORDER BY total_consultas desc
limit 1;