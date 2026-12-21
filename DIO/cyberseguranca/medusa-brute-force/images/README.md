# 📸 Evidências (Capturas de Tela)

Coloque aqui as capturas de tela do seu laboratório, usando nomes numerados
para manter a ordem da jornada. Depois, referencie-as no `README.md` principal.

## Convenção de nomes sugerida

| Arquivo | O que capturar |
|---------|----------------|
| `00-rede-hostonly.png` | Configuração da rede host-only no VirtualBox. |
| `01-nmap-scan.png` | Saída do Nmap mostrando FTP/HTTP/SMB abertos. |
| `02-medusa-ftp.png` | Medusa encontrando a senha do FTP (`ACCOUNT FOUND ... SUCCESS`). |
| `03-ftp-login.png` | Validação do acesso via cliente `ftp`. |
| `04-dvwa-login.png` | Tela de login do DVWA. |
| `05-medusa-dvwa.png` | Medusa/Hydra quebrando o formulário web. |
| `06-enum-smb.png` | Enumeração de usuários com `enum4linux`. |
| `07-medusa-smb.png` | Password spraying SMB com Medusa. |

## Como referenciar no README

```markdown
![Nmap - varredura de serviços](images/01-nmap-scan.png)
![Medusa - FTP SUCCESS](images/02-medusa-ftp.png)
```

> 💡 Dica: borre/oculte qualquer dado sensível que não faça parte do laboratório.
