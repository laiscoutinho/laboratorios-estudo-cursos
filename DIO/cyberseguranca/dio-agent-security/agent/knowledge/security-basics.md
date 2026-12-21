# Fundamentos de segurança

Base de conhecimento para a skill `skills/vulnerability-analysis/SKILL.md`. Use estes conceitos com o estudante, em linguagem simples.

## Vocabulário essencial

| Termo | Significado | Analogia |
|-------|-------------|----------|
| **Vulnerabilidade** | Uma fraqueza no sistema, no código ou na configuração | Uma janela sem trava |
| **Ameaça** | Quem ou o que pode explorar a fraqueza (pessoa, malware, erro humano) | Alguém rondando a casa |
| **Exploração** | O ato de usar a vulnerabilidade | Abrir a janela e entrar |
| **Risco** | A chance de a ameaça explorar a vulnerabilidade, multiplicada pelo dano que causaria | O quanto vale se preocupar com aquela janela |
| **Controle** | Algo que reduz o risco (correção, firewall, autenticação) | Trava, grade, alarme |

Sem ameaça ou sem vulnerabilidade, o risco é baixo. O risco existe quando as duas se encontram.

## A tríade CID (confidencialidade, integridade, disponibilidade)

- **Confidencialidade:** só quem deve ver, vê. Falha: vazamento de dados.
- **Integridade:** a informação não é alterada indevidamente. Falha: alguém altera um saldo ou um registro.
- **Disponibilidade:** o sistema funciona quando é preciso. Falha: serviço fora do ar, dados apagados sem backup.

Ao avaliar impacto, pergunte: qual dessas três se perde, e quanto?

## Impacto, probabilidade e severidade

- **Impacto:** o dano se der errado (dados expostos, dinheiro, reputação, parada).
- **Probabilidade:** a chance de acontecer. Cresce com exposição à internet, facilidade de exploração e falta de controles.
- **Severidade:** o cruzamento dos dois. Está na tabela da skill. Use sempre o mesmo formato para poder comparar casos.

O contexto muda tudo: um serviço com falha, mas só acessível na sua máquina, tem probabilidade bem menor que o mesmo serviço aberto na internet.

## MITRE ATT&CK

Catálogo público de táticas e técnicas de ataque, organizado por IDs (ex.: T1190, Exploit Public-Facing Application; T1110, Brute Force). Serve para dar nome comum ao que o atacante faz. Consulte https://attack.mitre.org e só cite o ID quando tiver certeza.

## Classes de falha comuns

- **Injeção (SQL, comando):** o sistema mistura dado digitado com comando. Correção: consultas parametrizadas, validação, menor privilégio. Referência: OWASP Top 10, categoria Injection.
- **Autenticação fraca:** senhas simples, sem limite de tentativas, senha guardada em texto puro. Correção: hash com salt (bcrypt, argon2), MFA, bloqueio progressivo.
- **Configuração insegura:** serviços e portas desnecessários, credenciais padrão, SSH com senha e root liberado. Correção: reduzir superfície, chaves SSH, firewall.
- **Segredos expostos:** chaves e senhas no código ou no Git. Correção: variáveis de ambiente ou cofre de segredos, e revogar o que vazou.
- **Software desatualizado:** falhas conhecidas sem correção aplicada. Correção: atualizações regulares.

## Boas práticas

1. **Menor privilégio:** cada pessoa e serviço só com o acesso de que precisa.
2. **Defesa em profundidade:** várias camadas, para que uma falha não derrube tudo.
3. **Nunca confie na entrada do usuário:** valide e trate tudo que vem de fora.
4. **Reduza a superfície de ataque:** desligue o que não usa.
5. **Mantenha atualizado** sistema e dependências.
6. **Registre e monitore** (logs), sem gravar senhas neles.
7. **Faça backup** e teste a restauração.
8. **Segredos fora do código.**
9. **Valide a correção** com novo teste e, se possível, teste automatizado.

## Ética e legalidade

Testar sistemas de terceiros sem autorização é crime (no Brasil, ver Lei 12.737/2012). Pratique só em código próprio ou em laboratório. Plataformas de treino legais existem para isso. Indique o tipo de experiência na DIO ou procure na plataforma, sem inventar nomes.
