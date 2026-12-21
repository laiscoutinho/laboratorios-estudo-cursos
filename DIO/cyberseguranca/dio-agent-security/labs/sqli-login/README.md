# Laboratório: login com SQL Injection

Código **próprio e didático**, em memória (SQLite), sem rede e sem dados reais.

| Arquivo | O que é |
|---------|---------|
| `app_vulnerable.py` | Login que monta o SQL concatenando a entrada (vulnerável) |
| `app_fixed.py` | O mesmo login com consulta parametrizada (corrigido) |
| `test_login.py` | Testes: a versão vulnerável cai, a corrigida resiste e ainda aceita o login legítimo |

```bash
python3 -m unittest labs/sqli-login/test_login.py -v
```

Para praticar com o agente: peça que ele analise `app_vulnerable.py` (e observe as perguntas de contexto antes da análise), aplique a correção você mesmo e peça uma nova varredura.
