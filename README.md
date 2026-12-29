# Linux Fundamentals

Repositório para meus estudos do curso de fundamentos do Linux da DIO

## Projeto 2 — Infraestrutura como Código: provisionamento de servidor web (Apache)

O script `scritps/iac2.sh` provisiona um servidor web do zero em uma VM Debian/Ubuntu: atualiza o
servidor, instala o `apache2` e o `unzip`, baixa a aplicação de exemplo em `/tmp` e copia os
arquivos para o diretório padrão do Apache (`/var/www/html`).

Dentro da VM, como root:

```bash
sudo bash scritps/iac2.sh
```

Depois, acesse `http://<IP-da-VM>` no navegador.

