# Linux Fundamentals

Repositório para meus estudos do curso de fundamentos do Linux da DIO

## Trabalhando com usuários

### Criando e excluindo usuários

Comando para adicionar usuário

`useradd joao`

Comando para excluir usuário (-r remove diretório e mail spool)

`userdel -r joao`

Ajuda com comandos e parâmetros

`useradd --help`

Comando completo para adicionar user (-m, --create-home, -c --comment, -s adiciona o shell como padrão)

`useradd joao -m -c "João da Silva -s /bin/bash"`

Cadastrar senha para usuário

`passwd joao`

Mudar a shell padrão do usuário

`chsh -s /bin/bash joao`

### Editando informações do usuário

-e adiciona uma data de expiração ao usuário

`useradd guest -c "Convidado" -m -e 26/06/2026`

`usermod` modifica parâmetros do usuário (-s /bin/bash, por exemplo)

É possível expirar a senha de um usuário imediatamente com o comando `passwd user -e` e no próximo login o usuário será solicitado trocar a senha

`cat /etc/passwd` retorna todos os usuários cadastrados

### Shel Script - Criando usuários em lote

Cadastra usuário com senha encriptada

`useradd convidado -c "Convidado Especial" -s /bin/bash -m -p $(openssl passwd -crypt Senha123)`

Depois é possível criar um script com esse comando, seguido por:

`passwd convidado -e`

E replicando isso diversas vezes no script

(Inclusive o professor não faz isso, mas ele poderia adicionar um loop pra definir quantos users criar de uma vez dentro do próprio script)

### Adicionando usuários a grupos

Para adicionar usuários a grupos específicos, use o parâmetro **-G**

`usermod -G adm,sudo user`

### Criando novos grupos

Para criar um novo grupo:

`groupadd GRP_ADM`

Para deletar um grupo:

`groupdel GRP_ADM`

Para inserir na criação (useradd) ou modificar (usermod). Notar que ao modificar, se o usuário já pertencia a outro grupo ou mais, ele é removido deles e movido para o novo.

`-G GRP_ADM`

Para adicionar a mais grupos, adicione os grupos separados por vírgula no comando.

`gpasswd -d` mais user e grupo removem o usuário do grupo.

### Conhecendo o sistema de permissões

| diretório ou arquivo | Dono | Grupo | Outros |
| -------------------- | ---- | ----- | ------ |
| - (arquivo)          | rwx  | rwx   | rwx    |
| d (diretório)        | rwx  | rwx   | rwx    |

r = read
w = write
x = execute

### Material de apoio

[Criando e gerenciando usuários no GNU/Linux](https://www.infowester.com/usuarioslinux.php)
