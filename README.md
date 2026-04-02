# TF---DW---Aula-Consultas-Modelo-Relacional

# 📊 Lab 01: Explorando Dados com SQL

## 🎯 Objetivo

Este projeto tem como objetivo praticar consultas SQL para extração de informações estratégicas a partir de um banco de dados já estruturado, simulando um cenário real de uma clínica médica.

---

## 🧩 Estrutura do Projeto

O banco de dados é composto por três tabelas principais:

* **Paciente** → Armazena informações dos pacientes
* **Medico** → Contém dados dos médicos e suas especialidades
* **Consulta** → Registra as consultas realizadas

---

## ⚙️ Preparação do Ambiente

1. Abra seu gerenciador de banco de dados (ex: DBeaver)
2. Execute o script `setup_mysql.sql` ou `setup_postgres.sql`
3. Isso criará as tabelas e preencherá com dados fictícios

---

## 🧠 Desafios Propostos

Foram desenvolvidas consultas SQL para responder às seguintes perguntas de negócio:

### 1️⃣ Lista de Contatos

Lista o nome e telefone de todos os pacientes em ordem alfabética.

```sql
SELECT nome_paciente, telefone_paciente 
FROM Paciente 
ORDER BY nome_paciente ASC;
```

---

### 2️⃣ Faturamento Total

Calcula o valor total arrecadado pela clínica.

```sql
SELECT SUM(valor_consulta) AS faturamento_total
FROM Consulta;
```

---

### 3️⃣ Agenda de Consultas

Exibe o nome do paciente, médico e horário de cada consulta.

```sql
SELECT p.nome_paciente, m.nome_medico, c.hora_consulta
FROM Consulta c
JOIN Paciente p ON c.fk_cpf_paciente = p.cpf_paciente
JOIN Medico m ON c.fk_crm_medico = m.crm_medico;
```

---

### 4️⃣ Pacientes Ausentes

Lista pacientes que ainda não realizaram nenhuma consulta.

```sql
SELECT p.nome_paciente
FROM Paciente p
LEFT JOIN Consulta c ON p.cpf_paciente = c.fk_cpf_paciente
WHERE c.id_consulta IS NULL;
```

---

### 5️⃣ Especialidade Mais Popular

Identifica a especialidade médica com maior número de consultas.

```sql
SELECT m.especialidade_medico, COUNT(c.id_consulta) AS total_consultas
FROM Medico m
JOIN Consulta c ON m.crm_medico = c.fk_crm_medico
GROUP BY m.especialidade_medico
ORDER BY total_consultas DESC
LIMIT 1;
```

---

## 🚀 Como Executar

1. Clone o repositório:

```bash
git clone https://github.com/seu-usuario/seu-repositorio.git
```

2. Abra no DBeaver ou outro cliente SQL

3. Execute o script de criação do banco

4. Execute o arquivo `respostas.sql`

---

## 🛠️ Tecnologias Utilizadas

* SQL (MySQL ou PostgreSQL)
* DBeaver (ou outro cliente SQL)
* Git e GitHub

---

## 📌 Considerações Finais

Este laboratório permite praticar:

* Uso de `SELECT`, `JOIN`, `GROUP BY`
* Funções de agregação como `SUM()` e `COUNT()`
* Filtros com `WHERE` e `NULL`
* Organização e leitura de dados

---

## 👨‍💻 Autor

Desenvolvido como atividade prática da disciplina de Desenvolvimento Web.

---

## ✅ Status

✔️ Concluído
✔️ Pronto para entrega
