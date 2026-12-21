# ⚙️ Configuração do Ambiente de Laboratório

Guia para montar o laboratório isolado com **VirtualBox**, **Kali Linux** (atacante) e **Metasploitable 2** (alvo), em **rede host-only**.

> 🔒 **Isolamento é obrigatório.** A rede host-only garante que o Metasploitable 2 — propositalmente cheio de vulnerabilidades — **nunca** fique exposto à internet.

---

## 1. Pré-requisitos

- [VirtualBox](https://www.virtualbox.org/) instalado.
- ISO/appliance do [Kali Linux](https://www.kali.org/get-kali/).
- Appliance do [Metasploitable 2](https://sourceforge.net/projects/metasploitable/) (arquivo `.vmdk`).

---

## 2. Criar a rede host-only

1. VirtualBox → **Arquivo → Ferramentas → Gerenciador de Rede de Host**.
2. **Criar** → surge uma rede (ex.: `vboxnet0`).
3. Configurar IPv4, por exemplo:
   - Endereço: `192.168.56.1`
   - Máscara: `255.255.255.0`
4. (Opcional) Habilitar o servidor **DHCP** da rede host-only, faixa `192.168.56.10 – 192.168.56.100`.

---

## 3. Conectar as VMs à rede host-only

Para **cada VM** (Kali e Metasploitable):

1. Selecione a VM → **Configurações → Rede**.
2. **Adaptador 1** → Conectado a: **Placa de rede somente-hospedeiro (Host-only)**.
3. Nome: `vboxnet0` (a rede criada acima).

> 💡 Se quiser que o Kali tenha internet para atualizar pacotes, adicione um **Adaptador 2** em modo **NAT** apenas no Kali. O Metasploitable deve ficar **somente** em host-only.

---

## 4. Descobrir os IPs

**No Kali:**
```bash
ip a            # procure a interface da host-only (ex.: eth0/eth1 -> 192.168.56.x)
```

**No Metasploitable** (login padrão `msfadmin` / `msfadmin`):
```bash
ifconfig        # anote o IP (ex.: 192.168.56.20)
```

**Teste de conectividade (do Kali):**
```bash
ping -c 3 192.168.56.20
```

---

## 5. Verificar os serviços-alvo

```bash
nmap -sV -p 21,80,139,445 192.168.56.20
```

Você deve ver FTP (21), HTTP/DVWA (80) e SMB (139/445) abertos.

---

## 6. Acessar o DVWA

1. No navegador do Kali: `http://192.168.56.20/dvwa/`
2. Login inicial: `admin` / `password`.
3. Em **DVWA Security**, ajuste o nível para **`low`** (necessário para os testes didáticos).

---

## ✅ Checklist

- [ ] Rede host-only criada (`192.168.56.0/24`).
- [ ] Kali e Metasploitable na mesma rede host-only.
- [ ] `ping` entre as VMs funcionando.
- [ ] Nmap mostra FTP/HTTP/SMB abertos.
- [ ] DVWA acessível e em nível `low`.
- [ ] **Metasploitable sem adaptador NAT/Bridge** (isolado da internet).
