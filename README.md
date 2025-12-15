# 🔒 VPN Corporativa (OpenVPN + Docker)

Este projeto implementa um servidor OpenVPN containerizado para fornecer acesso seguro à rede interna (especificamente ao Banco de Dados) para colaboradores remotos.

A infraestrutura é baseada em **Docker**, garantindo isolamento, fácil replicação e backup simplificado.

---

## 📋 Pré-requisitos

1.  **Docker** e **Docker Compose** instalados no servidor.
2.  **Porta UDP 1194** liberada no Firewall (AWS Security Group, UFW, etc).
3.  Permissões de `root` ou `sudo` no servidor.

---

## ⚙️ Configuração Inicial

Antes de rodar, é necessário configurar as variáveis de ambiente. No arquivo `.env.example` configure com seus dados. 

---

## 🚀 Instalação (Passo a Passo)

1.  **Dê permissão de execução aos scripts:**
    ```bash
    chmod +x *.sh
    ```

2.  **Inicialize as configurações e certificados:**
    Este comando vai gerar a Autoridade Certificadora (CA).
    ```bash
    ./init_vpn.sh
    ```
    > ⚠️ **Atenção:** Será solicitada uma **Passphrase (senha)** para a CA. Escolha uma senha forte e armazene-a em um cofre de senhas (LastPass, 1Password, Bitwarden). Você precisará dela para criar novos usuários.

3.  **Suba o serviço:**
    ```bash
    docker compose up -d
    ```

---

## 👥 Gerenciamento de Usuários

Utilize os scripts automatizados para evitar erros manuais.

### Criar um novo usuário
Gera um certificado e um arquivo de configuração `.ovpn`.

```bash
./create_user.sh nome.sobrenome
```

* **Saída:** Será criado um arquivo `nome.sobrenome.ovpn` na raiz do projeto.
* **Ação:** Envie este arquivo para o colaborador via canal seguro.

### Revogar um usuário

Remove o acesso imediatamente (ex: desligamento de funcionário).

```bash
./revoke_user.sh nome.sobrenome
```

---

## 💻 Instruções para o Usuário Final (Cliente)

Para conectar à VPN:

1.  **Baixe o cliente OpenVPN Connect:**
    * [Windows / macOS](https://openvpn.net/client/)
    * Linux: `sudo apt install openvpn`

2.  **Importe o arquivo `.ovpn` recebido.**

3.  **Conecte-se.**

4.  **Acesse o banco de dados utilizando o IP Interno** (da rede `TARGET_SUBNET`), não o IP público.

---

## ⚠️ Backup e Segurança (Para o Admin)

* **DADOS SENSÍVEIS:** A pasta `openvpn-data/` contém as chaves privadas do servidor. Ela nunca deve ser commitada no Git (já está no `.gitignore`).

* **BACKUP:** Configure um backup rotineiro da pasta `openvpn-data/` para um local seguro (S3, Azure Blob, etc). Se perder esta pasta, terá que reconfigurar a VPN e reenviar arquivos para todos os usuários.

* **LOGS:** Para monitorar acessos em tempo real:
    ```bash
    docker compose logs -f
    ```
