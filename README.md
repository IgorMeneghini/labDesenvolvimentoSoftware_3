# LAB03 - Sistema de Moeda Estudantil

**Gabriella Fernanda Silva Pinto**  
**Igor Vidal Meneghini**  
**Izabella Romano Bizerra Seabra**  
**Natália dos Reis Santos**

**Instituição:** Pontifícia Universidade Católica de Minas Gerais — PUC Minas  
**Curso:** Engenharia de Software

## Histórias do Usuário

### US01 — Cadastro de Aluno

**Como** um aluno que deseja ingressar no sistema de mérito,  
**Eu quero** realizar meu cadastro informando nome, e-mail, CPF, RG, endereço, curso, login e senha, e selecionando minha instituição de ensino participante,  
**Para** ter uma conta e participar do sistema de recompensas.

**Critérios de Aceitação:**
- O sistema deve permitir o cadastro com todos os campos obrigatórios preenchidos.
- O aluno deve selecionar uma instituição de ensino previamente cadastrada.
- O sistema deve impedir o cadastro com CPF ou login já existente.
- Após o cadastro, o aluno deve conseguir acessar sua conta.

### US02 — Autenticação do Aluno

**Como** um aluno cadastrado,  
**Eu quero** acessar o sistema utilizando meu login e senha,  
**Para** acessar minhas informações pessoais e saldo com segurança.

**Critérios de Aceitação:**
- O sistema deve permitir o acesso com login e senha válidos.
- O sistema deve impedir o acesso quando as credenciais forem inválidas.
- Após a autenticação, o aluno deve conseguir acessar as funcionalidades disponíveis para seu perfil.

### US03 — Consulta de Extrato

**Como** um aluno autenticado,  
**Eu quero** consultar meu saldo atual de moedas e o histórico de moedas recebidas e vantagens resgatadas,  
**Para** acompanhar meus ganhos e meu histórico de uso.

**Critérios de Aceitação:**
- O sistema deve exibir o saldo atual de moedas do aluno.
- O extrato deve apresentar as moedas recebidas e as vantagens resgatadas.
- Cada transação deve apresentar a data, o tipo e a quantidade de moedas movimentadas.
- O aluno deve visualizar somente o extrato de sua própria conta.

### US04 — Resgate de Vantagens

**Como** um aluno autenticado com saldo suficiente,  
**Eu quero** selecionar uma vantagem disponível e realizar seu resgate,  
**Para** ter o custo descontado do meu saldo e receber por e-mail um cupom com código para a troca presencial.

**Critérios de Aceitação:**
- O sistema deve permitir o resgate de vantagens disponíveis.
- O sistema deve verificar se o aluno possui saldo suficiente antes de confirmar o resgate.
- Após o resgate, o custo da vantagem deve ser descontado do saldo do aluno.
- O sistema deve gerar um código para identificar o resgate.
- O aluno deve receber um e-mail contendo o cupom e seu código.
- A empresa parceira deve receber um e-mail com o mesmo código.

### US13 — Consulta de Vantagens Disponíveis

**Como** um aluno autenticado,  
**Eu quero** visualizar as vantagens disponíveis com descrição, foto e custo em moedas,  
**Para** escolher a vantagem que desejo resgatar conforme meu saldo.

**Critérios de Aceitação:**
- O sistema deve listar as vantagens cadastradas e disponíveis.
- Cada vantagem deve apresentar descrição, foto e custo em moedas.
- O aluno deve conseguir consultar as vantagens sem realizar um resgate.

### US05 — Autenticação do Professor

**Como** um professor pré-cadastrado pela instituição,  
**Eu quero** realizar login com meu login e senha,  
**Para** acessar minhas moedas e reconhecer os alunos.

**Critérios de Aceitação:**
- O sistema deve permitir o acesso de professores previamente cadastrados.
- O sistema deve validar o login e a senha informados.
- O sistema deve impedir o acesso com credenciais inválidas.
- Após a autenticação, o professor deve conseguir acessar suas funcionalidades.

### US06 — Recebimento de Moedas Semestrais

**Como** um professor,  
**Eu quero** receber automaticamente 1.000 moedas a cada semestre, acumuladas com o saldo anterior,  
**Para** ter moedas disponíveis para premiar o mérito dos alunos.

**Critérios de Aceitação:**
- O sistema deve creditar automaticamente 1.000 moedas para cada professor a cada semestre.
- As moedas não utilizadas devem permanecer disponíveis para o semestre seguinte.
- O novo crédito deve ser somado ao saldo existente.
- O sistema não deve realizar o mesmo crédito semestral mais de uma vez para o mesmo professor.

### US07 — Envio de Moedas para Aluno

**Como** um professor com saldo suficiente,  
**Eu quero** enviar moedas a um aluno, informando a quantidade e uma mensagem aberta obrigatória com o motivo,  
**Para** recompensar o aluno e fazer com que ele seja notificado por e-mail.

**Critérios de Aceitação:**
- O professor deve selecionar um aluno cadastrado para receber as moedas.
- O sistema deve exigir uma quantidade de moedas maior que zero.
- O sistema deve exigir o preenchimento da mensagem com o motivo do reconhecimento.
- O sistema deve impedir transferências superiores ao saldo disponível.
- Após a transferência, o saldo do professor deve ser reduzido e o saldo do aluno aumentado.
- O aluno deve receber uma notificação por e-mail sobre o recebimento das moedas.

### US08 — Consulta de Extrato do Professor

**Como** um professor autenticado,  
**Eu quero** consultar meu saldo atual e o histórico de moedas enviadas,  
**Para** acompanhar a distribuição das minhas moedas.

**Critérios de Aceitação:**
- O sistema deve apresentar o saldo atual de moedas do professor.
- O extrato deve apresentar o histórico das transferências realizadas.
- Cada transferência deve apresentar a data, a quantidade de moedas e o aluno destinatário.
- O professor deve visualizar somente as movimentações de sua própria conta.

### US09 — Cadastro de Empresa Parceira

**Como** uma empresa interessada em participar do sistema,  
**Eu quero** realizar meu cadastro no sistema,  
**Para** oferecer vantagens aos alunos.

**Critérios de Aceitação:**
- O sistema deve disponibilizar um formulário de cadastro para empresas parceiras.
- O sistema deve exigir o preenchimento dos dados obrigatórios de cadastro e das credenciais de acesso.
- O sistema deve impedir o cadastro com login já existente.
- Após o cadastro, a empresa deve conseguir acessar sua conta.

### US10 — Autenticação da Empresa Parceira

**Como** um representante de uma empresa parceira cadastrada,  
**Eu quero** realizar login com as credenciais da empresa,  
**Para** gerenciar as vantagens oferecidas.

**Critérios de Aceitação:**
- O sistema deve permitir o acesso com credenciais válidas.
- O sistema deve impedir o acesso com login ou senha incorretos.
- Após a autenticação, a empresa deve conseguir acessar as funcionalidades de gerenciamento de vantagens.

### US11 — Cadastro de Vantagens

**Como** uma empresa parceira autenticada,  
**Eu quero** cadastrar vantagens informando descrição, custo em moedas e foto do produto,  
**Para** disponibilizar as ofertas aos alunos.

**Critérios de Aceitação:**
- O sistema deve permitir que empresas autenticadas cadastrem vantagens.
- O cadastro deve exigir descrição, custo em moedas e foto.
- O custo da vantagem deve ser maior que zero.
- Após o cadastro, a vantagem deve ficar disponível para consulta pelos alunos.
- Cada vantagem deve ficar vinculada à empresa que a cadastrou.

### US12 — Conferência de Resgate por E-mail

**Como** uma empresa parceira,  
**Eu quero** receber um e-mail com o código gerado pelo sistema quando um aluno resgatar uma de nossas vantagens,  
**Para** conferir o cupom apresentado pelo aluno na troca presencial.

**Critérios de Aceitação:**
- O sistema deve enviar um e-mail à empresa parceira quando uma de suas vantagens for resgatada.
- O e-mail deve conter o código gerado para identificar o resgate.
- O código enviado à empresa deve ser o mesmo presente no cupom recebido pelo aluno.
- A empresa deve conseguir utilizar o código recebido para conferir o cupom apresentado presencialmente.

## Diagrama de Casos de Uso
![diagrama](documentacao/release01/S01/casosUsoMoedaEstudantil.svg)

## Diagrama de Classes
![diagrama](documentacao/release01/S01/classesMoedaEstudantil.svg)

## Diagrama de Componentes
![diagrama](documentacao/release01/S01/componenteMoedaEstudantil.svg)

## Diagrama ER
![diagrama](documentacao/release01/S02/diagramaERMoedaEstudantil.svg)

## Diagramas de Sequência

### Autenticar Usuário
![diagrama](documentacao/release02/S01/sequenciaAutenticarUsuario.svg)

### Cadastrar Aluno
![diagrama](documentacao/release02/S01/sequenciaCadastrarAluno.svg)

### Cadastrar Empresa Parceira
![diagrama](documentacao/release02/S01/sequenciaCadastrarEmpresaParceira.svg)

### Consultar Extrato
![diagrama](documentacao/release02/S01/sequenciaConsultarExtrato.svg)

### Enviar Moedas
![diagrama](documentacao/release02/S01/sequenciaEnviarMoedas.svg)

### Cadastrar Vantagem
![diagrama](documentacao/release02/S01/sequenciaCadastrarVantagem.svg)

### Resgatar Vantagem
![diagrama](documentacao/release02/S01/sequenciaResgatarVantagem.svg)

### Validar Cupom
![diagrama](documentacao/release02/S01/sequenciaValidarCupom.svg)

### Creditar Moedas Semestrais
![diagrama](documentacao/release02/S01/sequenciaCreditarMoedasSemestrais.svg)

## Diagrama de Visão Geral de Interação
![diagrama](documentacao/release02/S01/visaoGeralInteracaoMoedaEstudantil.svg)

## Diagrama de Implantação
![diagrama](documentacao/release02/S02/diagramaImplantacaoMoedaEstudantil.svg)

## Implantação na Nuvem (Vercel + Render)

A aplicação está dividida em três partes, conforme o diagrama de implantação:

| Camada | Serviço | Configuração no repositório |
|---|---|---|
| Front-end (HTML/CSS/JS) | **Vercel** | `vercel.json` (publica `codigo/src/main/resources/static` e redireciona `/api/*` para o Render) |
| Back-end (Spring Boot) | **Render** (Docker) | `render.yaml` e `codigo/Dockerfile` |
| Banco de dados (MySQL) | **TiDB Cloud Starter** (compatível com MySQL, gratuito) | variáveis `DB_URL`, `DB_USER`, `DB_PASSWORD` |

Como a Vercel repassa as chamadas `/api/*` para o Render, o navegador conversa com um único domínio: o cookie de sessão funciona sem configuração de CORS.

### 1. Banco de dados (TiDB Cloud Starter)

1. Crie uma conta em [tidbcloud.com](https://tidbcloud.com) e um cluster **Starter** na região AWS `us-east-1`.
2. Em **Connect**, gere a senha e copie host, porta (4000) e usuário.
3. Crie o banco: `CREATE DATABASE moeda_estudantil;`
4. Monte a URL JDBC (o TiDB exige TLS):

```text
jdbc:mysql://HOST:4000/moeda_estudantil?sslMode=VERIFY_IDENTITY&enabledTLSProtocols=TLSv1.2,TLSv1.3&serverTimezone=America/Sao_Paulo
```

As migrations do Flyway criam as tabelas automaticamente na primeira inicialização do back-end.

### 2. Back-end (Render)

1. No Render, clique em **New > Blueprint** e selecione este repositório (branch `main`). O arquivo `render.yaml` cria o serviço `moeda-estudantil-api`.
2. Preencha as variáveis pedidas:
   - `DB_URL`, `DB_USER`, `DB_PASSWORD`: dados do TiDB.
   - `ADMIN_PASSWORD`: senha do usuário `admin` (não use o padrão `123456`).
   - `ALLOWED_ORIGINS`: URL do front-end na Vercel, ex.: `https://moeda-estudantil.vercel.app`.
   - `MAIL_FROM` e `BREVO_API_KEY`: opcionais, para os e-mails (mude `MAIL_ENABLED` para `true`).
3. Após o deploy, confirme a URL do serviço (ex.: `https://moeda-estudantil-api-1ca2.onrender.com`).

> No plano gratuito o serviço "dorme" após 15 minutos sem acesso; a primeira requisição depois disso pode levar cerca de 1 minuto.

### 3. Front-end (Vercel)

1. Na Vercel, clique em **Add New > Project** e importe este repositório.
2. Mantenha **Root Directory** como a raiz do repositório e **Framework Preset** como *Other*. O `vercel.json` já define a pasta publicada.
3. Se a URL do Render for diferente de `moeda-estudantil-api-1ca2.onrender.com`, ajuste o `destination` em `vercel.json`.
4. Faça o deploy e acesse a URL gerada pela Vercel.

Depois disso, cada `push` na `main` dispara novo deploy na Vercel e, quando houver mudanças em `codigo/`, no Render.

## Como Usar o Sistema

### 1. Pré-requisitos

Antes de executar o projeto, é necessário ter instalado:

- **Java JDK 21**
- **MySQL Server**
- **Maven** (ou utilizar o Maven Wrapper, caso esteja disponível no projeto)
- **Git**
- Uma IDE, como VS Code ou IntelliJ IDEA

### 2. Clonar o repositório

Abra o terminal e execute:

```bash
git clone URL_DO_REPOSITORIO
cd labDesenvolvimentoSoftware_3/codigo
```

Substitua `URL_DO_REPOSITORIO` pelo endereço do repositório no GitHub.

### 3. Configurar o banco de dados

Inicie o MySQL e configure a conexão no arquivo:

`codigo/src/main/resources/application.properties`

Confira as propriedades de conexão com o banco, incluindo URL, usuário e senha.

Exemplo:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/moeda_estudantil
spring.datasource.username=root
spring.datasource.password=${DB_PASSWORD}
```

Os valores devem corresponder à configuração do MySQL local. O nome do banco também deve ser compatível com a configuração do projeto.

A senha pode ser informada por uma variável de ambiente chamada `DB_PASSWORD`, evitando armazená-la diretamente no código.

### 4. Executar as migrations

O projeto utiliza o **Flyway** para realizar o versionamento do banco de dados.

As migrations são arquivos SQL responsáveis por criar tabelas, adicionar colunas, estabelecer relacionamentos e inserir dados necessários ao funcionamento do sistema.

Esses arquivos ficam em:

`codigo/src/main/resources/db/migration`

Cada migration possui um número de versão e uma descrição, seguindo o padrão:

```text
V1__estrutura_inicial.sql
V2__dados_iniciais.sql
V3__alteracoes.sql
```

**Como executar:**

Não é necessário executar manualmente cada arquivo SQL. Com o MySQL configurado e o Flyway habilitado, as migrations pendentes são executadas automaticamente quando a aplicação Spring Boot é iniciada.

O Flyway registra as versões executadas na tabela `flyway_schema_history`, evitando a repetição das mesmas alterações.

**Importante:** não modifique migrations que já foram executadas. Para alterar a estrutura do banco, crie uma nova migration com uma versão ainda não utilizada.

Ao atualizar o projeto com `git pull`, verifique se foram adicionadas novas migrations. Caso existam, reinicie a aplicação para que o Flyway possa aplicá-las.

### 5. Executar o sistema

Abra o terminal na pasta `codigo`, onde está localizado o arquivo `pom.xml`.

Caso o Maven esteja instalado, execute:

```bash
mvn spring-boot:run
```

Se o projeto possuir Maven Wrapper, no Windows também é possível executar:

```powershell
.\mvnw.cmd spring-boot:run
```

Aguarde a inicialização do Spring Boot. Com a aplicação iniciada corretamente, acesse:

`http://localhost:8080`

### 6. Utilizar as funcionalidades

O sistema possui três perfis de usuário:

**Aluno**
- Realizar cadastro e autenticação.
- Consultar saldo e extrato de moedas.
- Visualizar, pesquisar e filtrar vantagens por categoria.
- Resgatar vantagens disponíveis utilizando suas moedas.
- Consultar os cupons gerados pelos resgates.

**Professor**
- Acessar o sistema com suas credenciais.
- Consultar saldo e histórico de movimentações.
- Selecionar alunos e enviar moedas como reconhecimento.
- Informar o motivo da transferência.
- Receber automaticamente 1.000 moedas por semestre, acumulando o saldo não utilizado.

**Empresa Parceira**
- Realizar cadastro e autenticação.
- Cadastrar vantagens com título, descrição, imagem, custo e categoria opcional.
- Editar, visualizar, ativar e desativar vantagens.
- Informar opcionalmente a quantidade disponível.
- Consultar resgates e validar cupons apresentados pelos alunos.

### 7. Configurar o envio de e-mails (opcional)

O sistema envia e-mails nas transferências de moedas e nos resgates de vantagens. O envio fica desligado por padrão e é configurado apenas por variáveis de ambiente (nenhuma credencial fica no código).

**Localmente (SMTP do Gmail):**

```powershell
$env:MAIL_ENABLED="true"
$env:SMTP_USER="seu-email@gmail.com"
$env:SMTP_PASSWORD="senha-de-app-do-google"
```

`SMTP_PASSWORD` deve ser uma senha de aplicativo gerada na conta Google, nunca a senha normal da conta.

**Na nuvem (Render):** o plano gratuito do Render bloqueia as portas SMTP (25, 465 e 587). Por isso, em produção o envio é feito pela API HTTP do [Brevo](https://www.brevo.com/) (plano gratuito): defina `MAIL_ENABLED=true`, `MAIL_FROM` (remetente verificado no Brevo) e `BREVO_API_KEY`. Quando `BREVO_API_KEY` está definida, ela tem prioridade sobre o SMTP.

### 8. Atualizar o projeto

Para obter as alterações mais recentes do repositório, execute:

```bash
git pull
```

Após a atualização, reinicie a aplicação. Caso existam novas migrations, o Flyway tentará executá-las automaticamente.

### 9. Possíveis problemas

- **Erro de conexão com o banco:** verifique se o MySQL está iniciado e se as credenciais estão corretas.
- **Erro de migration:** confira se alguma migration já executada foi modificada ou se existem versões duplicadas.
- **Porta 8080 ocupada:** finalize a aplicação que está utilizando a porta ou configure outra porta.
- **Falha no envio de e-mail:** confira as configurações SMTP e as variáveis de ambiente.
- **Alterações não aparecem no navegador:** reinicie a aplicação e atualize a página utilizando `Ctrl + Shift + R`.
