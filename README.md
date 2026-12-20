# Simulação de Ataques de Força Bruta com Kali Linux e Medusa (Lab DIO)

Projeto prático do desafio da DIO focado em auditoria controlada em rede isolada (Host-only), análise de exposição em **FTP**, **formulário web (DVWA)** e **SMB**, além de medidas de mitigação.

## Disclaimer
Ambiente 100% controlado e isolado para fins educacionais. Nenhuma ação foi executada fora das VMs locais.

## Arquitetura do Laboratório
- **Atacante:** Kali Linux (VirtualBox - Host-only)
- **Alvos:** Metasploitable 2 / DVWA (VirtualBox - Host-only)
- **Ferramentas:** `nmap`, `medusa`

## Cenários Executados
1. **Enumeração:** identificação de portas e serviços.
2. **FTP (`-M ftp`):** teste de credenciais com wordlist controlada.
3. **Web Form (DVWA):** automação de login e validação de resposta de falha.
4. **SMB (`-M smbnt`):** simulação de *password spraying* e análise de bloqueio.

## Evidências
- Wordlists em `./wordlists/`
- Capturas de tela em `./images/`

## Mitigações Recomendadas
- Substituir FTP por SFTP e restringir portas administrativas.
- Aplicar MFA, *rate limiting* e bloqueio de conta.
- Alertar falhas repetidas de autenticação nos logs.
