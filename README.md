# Nexus-Comercial-Sistema-de-Gest-o-de-Banco-de-Dados
Sobre o projeto
O Nexus Comercial é um projeto de banco de dados desenvolvido em SQL Server com o objetivo de simular a estrutura de gerenciamento de informações de uma empresa comercial.

O projeto contempla a criação e organização de um banco de dados relacional, geração de dados sintéticos, consultas para análise de informações comerciais, integração de dados por diferentes métodos, auditoria de alterações, controle de acesso, segurança e monitoramento de desempenho.

A proposta é demonstrar, na prática, conhecimentos relacionados à modelagem de dados, administração de banco de dados, SQL, automação e segurança da informação.
Objetivos
- Desenvolver e estruturar um banco de dados relacional.
- Gerenciar informações de clientes, funcionários, produtos, fornecedores e vendas.
- Trabalhar com grandes volumes de dados sintéticos.
- Realizar consultas para extração e análise de informações.
- Implementar mecanismos de auditoria e rastreabilidade.
- Aplicar controle de acesso baseado em permissões.
- Monitorar o desempenho e a segurança do banco de dados.
- Explorar diferentes formas de integração e alimentação de dados.

Tecnologias utilizadas

Microsoft SQL Server: criação, estruturação e gerenciamento do banco de dados.

SQL / T-SQL: criação de tabelas, relacionamentos, consultas, triggers, procedimentos e gerenciamento de permissões.

Python: desenvolvimento da API responsável pela geração e integração de dados sintéticos com o banco de dados.

HTML5: estruturação das páginas da aplicação Web.

CSS3: estilização e organização visual da interface Web.

Microsoft Excel: organização e geração de dados sintéticos em planilhas.

VBA (Visual Basic for Applications): automação do envio de dados do Excel para o SQL Server.

Git e GitHub: versionamento, organização e documentação do projeto.

Estrutura do banco de dados
O banco de dados foi desenvolvido com tabelas relacionadas por meio de chaves primárias (Primary Keys) e chaves estrangeiras (Foreign Keys).
Tabela	Descrição
Clientes	Armazena informações cadastrais dos clientes.
Funcionarios	Registra os dados dos funcionários.
Fornecedores	Armazena informações dos fornecedores.
Produtos	Gerencia os produtos comercializados.
Estoque	Controla informações relacionadas ao estoque.
Pedidos	Registra os pedidos realizados.
ItemPedido	Armazena os produtos associados aos pedidos.
Pagamento	Registra informações dos pagamentos.
Financeiro	Organiza informações financeiras.
Salario	Armazena informações salariais.
Auditoria	Registra o histórico de alterações monitoradas.
UsuariosSistema	Armazena os usuários e seus níveis de acesso.
Geração e integração de dados
O projeto apresenta duas alternativas para alimentar o banco de dados com informações sintéticas.
1. Integração por API e aplicação Web
Foi desenvolvida uma aplicação que gera dados sintéticos e realiza o envio dessas informações para o banco de dados.

Essa alternativa permite explorar a integração entre uma aplicação e o SQL Server, simulando um fluxo de entrada de dados.
2. Integração com Excel e VBA
Outra alternativa utiliza uma planilha Excel para organizar e gerar dados sintéticos.

Por meio de automações em VBA, os dados são enviados ao banco de dados, permitindo trabalhar com integração entre planilhas e SQL Server.
Funcionalidades desenvolvidas
1. Modelagem e gerenciamento de dados
- Criação do banco de dados Nexus_Comercial.
- Criação e relacionamento entre tabelas.
- Definição de chaves primárias e estrangeiras.
- Inserção e manipulação de registros.
- Geração de dados sintéticos para simulação de cenários comerciais.
2. Consultas e análise de dados
Foram desenvolvidas consultas SQL para extrair informações e apoiar análises comerciais, incluindo:
- Consulta de clientes e pedidos.
- Identificação dos produtos mais vendidos.
- Análise de faturamento.
- Consulta de formas de pagamento.
- Identificação de pedidos cancelados e pagamentos pendentes.
- Contagem e análise de registros das tabelas.
3. Auditoria e rastreabilidade de alterações
Foi implementado um mecanismo de auditoria utilizando a tabela Auditoria e triggers do SQL Server.

O objetivo é registrar alterações realizadas nos dados, mantendo informações sobre os valores anteriores e os valores atualizados.

Recursos:
- Identificação da tabela afetada.
- Registro do tipo de operação.
- Comparação entre dados antigos e novos.
- Registro de informações sobre o usuário e o momento da alteração, conforme a estrutura de auditoria.
- Armazenamento do histórico para consulta posterior.
Foi utilizada a trigger trg_Auditoria_Clientes, que monitora atualizações na tabela Clientes.

Para identificar as alterações, são utilizadas as estruturas deleted e inserted do SQL Server, permitindo comparar os valores antes e depois da atualização.

Exemplo: quando o telefone de um cliente é alterado, o sistema registra o telefone anterior e o novo telefone na tabela de auditoria.
4. Segurança e controle de acesso
O projeto utiliza mecanismos de controle de acesso para limitar as operações realizadas pelos usuários.

Foi aplicado o princípio do Privilégio Mínimo (Least Privilege), no qual cada usuário deve possuir somente as permissões necessárias para executar suas atividades.

Recursos implementados:
- Cadastro de usuários do sistema.
- Definição de níveis de acesso.
- Criação de roles para agrupamento de permissões.
- Concessão e restrição de permissões por perfil.
- Testes de operações autorizadas e não autorizadas.
- Restrição de operações como exclusão de registros para usuários sem permissão.
5. Proteção de dados e mascaramento
Foi implementado o recurso de Dynamic Data Masking do SQL Server para proteger informações sensíveis dos clientes.

Os campos contemplados incluem:
- CPF.
- E-mail.
- Telefone.
O mascaramento permite que usuários sem autorização para visualizar os dados completos tenham acesso a versões parcialmente ocultas dessas informações.
6. Monitoramento de desempenho
Foram desenvolvidas consultas de diagnóstico para acompanhar o funcionamento do banco de dados e identificar possíveis problemas de desempenho.

Recursos utilizados:
- Monitoramento de sessões e requisições em execução.
- Identificação de consultas com maior tempo médio de processamento.
- Verificação de bloqueios entre sessões.
- Consulta de índices existentes.
- Análise de estatísticas de execução das consultas.
- Identificação de possíveis gargalos de processamento.
Essas consultas auxiliam na análise de desempenho e na identificação de oportunidades de otimização.
7. Backup e monitoramento
O projeto também contempla comandos de backup e consultas ao histórico de operações de salvamento do banco de dados.

São verificadas informações como:
- Nome do banco de dados.
- Data e horário de conclusão.
- Tamanho do backup.
- Tipo de backup realizado.
Demonstrações do projeto
O projeto possui demonstrações em vídeo para apresentar as funcionalidades desenvolvidas.
[Vídeo fixado com todos os arquivos do projeto.](https://youtu.be/arsmG8OBBWc)
[Vídeo fixado com todos os arquivos do projeto.]([https://youtu.be/arsmG8OBBWc](https://youtu.be/mLqBLWnGldU))


Como executar
1. Instale e configure o Microsoft SQL Server.
2. Abra o SQL Server Management Studio (SSMS).
3. Abra o arquivo SQL disponibilizado na pasta SQL.
4. Execute o script para criar e estruturar o banco de dados.
5. Execute as consultas e testes de acordo com as demonstrações.
6. Para testar as integrações, consulte os arquivos e instruções das pastas API e Excel-VBA.
Observação: antes da execução, revise configurações de ambiente, permissões e caminhos de armazenamento de backup.
Aprendizados e conhecimentos aplicados
Durante o desenvolvimento do Nexus Comercial, foram trabalhados conhecimentos de:
- Banco de dados relacionais.
- SQL Server e linguagem T-SQL.
- Modelagem e relacionamento de dados.
- Manipulação e consulta de grandes volumes de registros.
- Geração de dados sintéticos.
- Integração entre aplicações e banco de dados.
- Automação com Excel e VBA.
- Triggers e auditoria de dados.
- Segurança da informação e controle de permissões.
- Princípio do privilégio mínimo.
- Mascaramento de dados.
- Monitoramento e análise de desempenho.
- Backup e administração de banco de dados.
Considerações finais
O Nexus Comercial foi desenvolvido como um projeto prático para explorar diferentes etapas do gerenciamento de um banco de dados, desde sua modelagem e alimentação até a auditoria, segurança e monitoramento.

Além de trabalhar com consultas e manipulação de dados, o projeto busca demonstrar a importância da integridade, proteção e rastreabilidade das informações em um ambiente de banco de dados.

Projeto desenvolvido para fins de estudo e portfólio.

Banco de dados: Nexus_Comercial

Tecnologia principal: Microsoft SQL Server
