# Análise Técnica: FTP, Web Form (DVWA) e SMB

## 1. FTP (porta 21)
- Risco: autenticação em texto claro e ausência nativa de MFA.
- Comportamento em brute force: tentativas repetidas geram falhas de login no daemon (`vsftpd`/`pure-ftpd`).
- Mitigação: migrar para SFTP, desativar login anônimo e aplicar `fail2ban`.

## 2. Formulário Web / DVWA (porta 80)
- Risco: endpoints de login sem *rate limiting* ou proteção anti-automação.
- Limitação prática do Medusa: sessões (`PHPSESSID`) e tokens anti-CSRF (níveis superiores do DVWA) quebram ataques simples por formulário estático.
- Mitigação: *rate limiting* por IP/conta, CAPTCHA/MFA em falhas e tokens CSRF por requisição.

## 3. SMB (portas 139/445)
- Risco: enumeração de usuários/compartilhamentos e *password spraying*.
- Mitigação: desabilitar SMBv1, bloquear portas no firewall de borda, exigir assinatura SMB e configurar *account lockout* com janela de detecção.
