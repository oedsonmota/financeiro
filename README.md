# Finanças · Edson Mota

Controle mensal simples: uma tela por mês, com o que entra e o que sai, e um check para cada conta.

- Site estático no GitHub Pages: https://financeiro.edsonmota.com
- Login e dados no Supabase (conta "Edson", tabela `fin_docs`)
- `config.js` tem só a chave pública. Nenhum dado financeiro fica neste repositório: tudo está no banco, protegido por login e pelas regras de acesso (RLS) em `supabase/financeiro.sql`.
