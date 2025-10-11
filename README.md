# 🔗 Encurta Link

Um encurtador de URLs simples e funcional construído com Ruby on Rails. Este projeto permite que usuários cadastrados criem e gerenciem seus próprios links encurtados, garantindo que cada usuário tenha acesso apenas aos seus links.

## ✨ Funcionalidades

* **Autenticação de Usuários:** Sistema completo de login e logout.
* **Criação de Usuários via Console:** Para maior segurança, a criação de novos usuários é feita apenas através do console do Rails.
* **Criação de Links Curtos:** Usuários logados podem submeter uma URL longa para gerar um link curto e aleatório.
* **Links Personalizados:** Cada link pertence a um usuário, garantindo privacidade e organização.
* **Redirecionamento:** Acesso rápido à URL original através do link encurtado.
* **Testes Automatizados:** O projeto conta com um pipeline de Integração Contínua (CI) que roda testes e análises de segurança a cada nova alteração.

## 🛠️ Tecnologias Utilizadas

* **Backend:** Ruby on Rails 8
* **Frontend:** Tailwind CSS, Hotwire/Turbo
* **Banco de Dados:** PostgreSQL
* **Testes:** Minitest
* **Automação:** GitHub Actions

---

## 🚀 Como Rodar o Projeto

Siga os passos abaixo para configurar e rodar o projeto em seu ambiente de desenvolvimento.

### **Pré-requisitos**

* Ruby (a versão está definida no arquivo `.ruby-version`)
* Bundler
* Node.js e Yarn
* PostgreSQL
---


### **1. Clone o Repositório**

```bash
git clone https://github.com/Pablohdantas/encurta-link.git
cd encurta-link
```
---

### **2. Instale a Versão Correta do Ruby**
Se você usa um gerenciador de versões como rbenv ou RVM, a versão correta será selecionada automaticamente. Caso precise instalar manualmente:
```bash
# Exemplo com rbenv
rbenv install
```
---

### **3. Instale as Depêndencias**
Este comando irá instalar todas as "gems" (bibliotecas Ruby) e dependências JavaScript necessárias.
```bash
bundle install --path vendor/bundle
npm install
```
---

### **4. Configure as Variáveis de Ambiente**
O projeto usa um arquivo .env para gerenciar as senhas do banco de dados de forma segura.
```bash
# Crie uma cópia do arquivo de exemplo
cp .env.example .env
```
Agora, abra o arquivo .env e preencha com suas credenciais do PostgreSQL.

---


### **5. Crie e Prepare o Banco de Dados**
Este comando irá criar o banco de dados e rodar todas as "migrations" para criar as tabelas.
```bash
bin/rails db:create
bin/rails db:migrate
```
---

### **6. Crie seu Primeiro Usuário (via Console)**
Abra o console do Rails digitando: 
```bash
rails console
```
Dentro do console, execute o comando abaixo para criar um novo usuário. Lembre-se de trocar o email e a senha.
```bash
User.create(email_address: "seu-email@exemplo.com", password: "sua-senha-forte")
```
Aperte enter e para sair digite  
```bash
exit
```
---

### **7. Iniciando o Servidor**
Para iniciar a aplicação, use o comando bin/dev. Ele iniciará tanto o servidor Rails quanto o compilador de CSS, garantindo que a aplicação funcione e tenha a aparência correta.
```bash
bin/dev
```
Acesse a aplicação em http://localhost:3000 no seu navegador e faça login com o usuário que você acabou de criar.

---

### **🧪 Rodando os Testes**
Para garantir que tudo está funcionando como esperado, você pode rodar a suíte de testes automatizados:
```bash
bin/rails test
```
---
### **📖 Sobre**

| Informação | Detalhe |
| :--- | :--- |
| **Discente** | Pablo Henrique Dantas |
| **Docente** | José Anchieta |
| **Disciplina**| Programação Avançada |

<br>

 Sistema desenvolvido como requisito avaliativo para a disciplina de Programação Avançada.
