<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tutorial Interativo - Banco de Dados</title>
    <style>
        body {
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #667eea 100%);
            min-height: 100vh;
            animation: gradientShift 10s ease infinite;
        }

        @keyframes gradientShift {
            0%, 100% { background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #667eea 100%); }
            50% { background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%); }
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            text-align: center;
            color: white;
            margin-bottom: 30px;
        }

        .header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .tutorial-nav {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .nav-btn {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 25px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.3);
        }

        .nav-btn:hover {
            background: linear-gradient(135deg, #ee5a24, #ff6b6b);
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(255, 107, 107, 0.4);
        }

        .nav-btn.active {
            background: linear-gradient(135deg, #00d2d3, #54a0ff);
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(0, 210, 211, 0.4);
        }

        .lesson {
            display: none;
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            margin-bottom: 20px;
        }

        .lesson.active {
            display: block;
        }

        .lesson-title {
            color: #667eea;
            font-size: 1.8rem;
            margin-bottom: 20px;
            border-bottom: 3px solid #667eea;
            padding-bottom: 10px;
        }

        .concept-box {
            background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fecfef 100%);
            color: #2d3748;
            padding: 25px;
            border-radius: 15px;
            margin: 20px 0;
            box-shadow: 0 8px 25px rgba(255, 154, 158, 0.3);
            border-left: 5px solid #ff6b6b;
            position: relative;
            overflow: hidden;
        }

        .concept-box::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: shimmer 3s ease-in-out infinite;
        }

        @keyframes shimmer {
            0%, 100% { transform: rotate(0deg); }
            50% { transform: rotate(180deg); }
        }

        .concept-box h3 {
            margin-top: 0;
            font-size: 1.3rem;
        }

        .split-view {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin: 20px 0;
        }

        .code-panel {
            background: #2d3748;
            color: #e2e8f0;
            padding: 20px;
            border-radius: 10px;
            font-family: 'Courier New', monospace;
            position: relative;
        }

        .code-panel h4 {
            color: #4fd1c7;
            margin-top: 0;
            margin-bottom: 15px;
        }

        .result-panel {
            background: #f7fafc;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            padding: 20px;
        }

        .result-panel h4 {
            color: #2d3748;
            margin-top: 0;
            margin-bottom: 15px;
        }

        .interactive-editor {
            background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%);
            border: 3px solid #00d2d3;
            border-radius: 15px;
            padding: 20px;
            margin: 20px 0;
            box-shadow: 0 10px 30px rgba(0, 210, 211, 0.2);
            position: relative;
            animation: pulse-border 2s ease-in-out infinite;
        }

        @keyframes pulse-border {
            0%, 100% { border-color: #00d2d3; box-shadow: 0 10px 30px rgba(0, 210, 211, 0.2); }
            50% { border-color: #54a0ff; box-shadow: 0 10px 30px rgba(84, 160, 255, 0.3); }
        }

        .interactive-editor textarea {
            width: 100%;
            background: rgba(45, 55, 72, 0.8);
            color: #e2e8f0;
            border: 2px solid rgba(0, 210, 211, 0.3);
            border-radius: 8px;
            padding: 15px;
            font-family: 'Courier New', monospace;
            font-size: 16px;
            resize: vertical;
            min-height: 120px;
            outline: none;
            transition: all 0.3s ease;
        }

        .interactive-editor textarea:focus {
            border-color: #00d2d3;
            box-shadow: 0 0 15px rgba(0, 210, 211, 0.3);
            background: rgba(45, 55, 72, 1);
        }

        .typing-indicator {
            position: absolute;
            top: 10px;
            right: 15px;
            background: #00d2d3;
            color: white;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 12px;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .typing-indicator.show {
            opacity: 1;
        }

        .execute-btn {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 700;
            font-size: 16px;
            margin-top: 15px;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
            position: relative;
            overflow: hidden;
        }

        .execute-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.5s;
        }

        .execute-btn:hover {
            background: linear-gradient(135deg, #00d2d3, #54a0ff);
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 8px 25px rgba(0, 210, 211, 0.4);
        }

        .execute-btn:hover::before {
            left: 100%;
        }

        .execute-btn:active {
            transform: translateY(-1px) scale(1.02);
        }

        .table-container {
            overflow-x: auto;
            margin: 15px 0;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .data-table th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: 600;
        }

        .data-table td {
            padding: 12px;
            border-bottom: 1px solid #e2e8f0;
        }

        .data-table tr:hover {
            background: #f7fafc;
        }

        .success-msg {
            background: #c6f6d5;
            color: #22543d;
            padding: 12px;
            border-radius: 6px;
            margin: 10px 0;
            border-left: 4px solid #48bb78;
        }

        .error-msg {
            background: #fed7d7;
            color: #742a2a;
            padding: 12px;
            border-radius: 6px;
            margin: 10px 0;
            border-left: 4px solid #f56565;
        }

        .tip-box {
            background: #bee3f8;
            color: #2a4365;
            padding: 15px;
            border-radius: 8px;
            margin: 15px 0;
            border-left: 4px solid #3182ce;
        }

        .tip-box strong {
            color: #1a365d;
        }

        .schema-visual {
            background: #f7fafc;
            border: 2px dashed #cbd5e0;
            border-radius: 10px;
            padding: 20px;
            margin: 15px 0;
            text-align: center;
        }

        .table-box {
            background: white;
            border: 2px solid #667eea;
            border-radius: 8px;
            padding: 15px;
            margin: 10px;
            display: inline-block;
            min-width: 200px;
        }

        .table-box h5 {
            color: #667eea;
            margin: 0 0 10px 0;
            font-size: 1.1rem;
        }

        .field-list {
            font-size: 0.9rem;
            color: #4a5568;
            text-align: left;
        }

        .progress-bar {
            background: rgba(255,255,255,0.2);
            height: 8px;
            border-radius: 10px;
            margin: 20px 0;
            overflow: hidden;
        }

        .progress-fill {
            background: linear-gradient(90deg, #00d2d3, #54a0ff);
            height: 100%;
            width: 0%;
            border-radius: 10px;
            transition: width 0.5s ease;
            box-shadow: 0 0 10px rgba(0, 210, 211, 0.5);
        }

        .score-display {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 15px 25px;
            border-radius: 25px;
            text-align: center;
            margin: 20px 0;
            font-weight: 700;
            font-size: 18px;
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3);
            animation: scoreGlow 2s ease-in-out infinite;
        }

        @keyframes scoreGlow {
            0%, 100% { box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3); }
            50% { box-shadow: 0 5px 25px rgba(255, 107, 107, 0.6); }
        }

        .hint-system {
            background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
            color: #2d3748;
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            border-left: 4px solid #e17055;
            display: none;
        }

        .hint-system.show {
            display: block;
            animation: slideIn 0.5s ease;
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .celebration {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: linear-gradient(135deg, #00d2d3, #54a0ff);
            color: white;
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: 700;
            z-index: 1000;
            display: none;
            box-shadow: 0 20px 40px rgba(0, 210, 211, 0.3);
        }

        .celebration.show {
            display: block;
            animation: celebrate 1s ease;
        }

        @keyframes celebrate {
            0% { transform: translate(-50%, -50%) scale(0.5); opacity: 0; }
            50% { transform: translate(-50%, -50%) scale(1.1); }
            100% { transform: translate(-50%, -50%) scale(1); opacity: 1; }
        }

        @media (max-width: 768px) {
            .split-view {
                grid-template-columns: 1fr;
            }
            
            .tutorial-nav {
                flex-direction: column;
                align-items: center;
            }
            
            .nav-btn {
                width: 200px;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🗄️ Tutorial Interativo de Banco de Dados</h1>
            <p>Aprenda criando um sistema completo de e-commerce passo a passo!</p>
            
            <div class="score-display">
                🏆 Pontuação: <span id="score">0</span> pontos | 🎯 Nível: <span id="level">Iniciante</span>
            </div>
            
            <div class="progress-bar">
                <div class="progress-fill" id="progress-fill"></div>
            </div>
        </div>

        <div class="tutorial-nav">
            <button class="nav-btn active" onclick="showLesson(0)">1. Conceitos</button>
            <button class="nav-btn" onclick="showLesson(1)">2. Criar DB</button>
            <button class="nav-btn" onclick="showLesson(2)">3. Criar Tabelas</button>
            <button class="nav-btn" onclick="showLesson(3)">4. Inserir Dados</button>
            <button class="nav-btn" onclick="showLesson(4)">5. Consultar</button>
            <button class="nav-btn" onclick="showLesson(5)">6. Atualizar</button>
            <button class="nav-btn" onclick="showLesson(6)">7. Excluir</button>
        </div>

        <!-- Lição 1: Conceitos -->
        <div class="lesson active">
            <h2 class="lesson-title">📚 Conceitos Fundamentais</h2>
            
            <div class="concept-box">
                <h3>🎯 O que é um Banco de Dados?</h3>
                <p>Um banco de dados é como um armário digital organizado onde guardamos informações de forma estruturada. Imagine uma loja online - precisamos guardar dados dos produtos, clientes, pedidos, etc.</p>
            </div>

            <div class="concept-box">
                <h3>📋 Principais Conceitos:</h3>
                <ul>
                    <li><strong>Tabela:</strong> Como uma planilha, organiza dados em linhas e colunas</li>
                    <li><strong>Registro (Linha):</strong> Uma entrada completa de dados (ex: um produto)</li>
                    <li><strong>Campo (Coluna):</strong> Um tipo específico de informação (ex: nome, preço)</li>
                    <li><strong>Chave Primária:</strong> Identificador único de cada registro</li>
                    <li><strong>SQL:</strong> Linguagem para "conversar" com o banco de dados</li>
                </ul>
            </div>

            <div class="schema-visual">
                <h4>🏪 Estrutura do nosso E-commerce</h4>
                <div class="table-box">
                    <h5>👥 CLIENTES</h5>
                    <div class="field-list">
                        • id (chave primária)<br>
                        • nome<br>
                        • email<br>
                        • telefone
                    </div>
                </div>
                <div class="table-box">
                    <h5>📦 PRODUTOS</h5>
                    <div class="field-list">
                        • id (chave primária)<br>
                        • nome<br>
                        • preco<br>
                        • estoque
                    </div>
                </div>
                <div class="table-box">
                    <h5>🛒 PEDIDOS</h5>
                    <div class="field-list">
                        • id (chave primária)<br>
                        • cliente_id<br>
                        • produto_id<br>
                        • quantidade<br>
                        • data_pedido
                    </div>
                </div>
            </div>

            <div class="tip-box">
                <strong>💡 Dica:</strong> Pense no banco de dados como a "memória" do seu sistema. Tudo que precisa ser lembrado (clientes, produtos, vendas) vai ficar guardado aqui de forma organizada!
            </div>
        </div>

        <!-- Lição 2: Criar Banco -->
        <div class="lesson">
            <h2 class="lesson-title">🏗️ Criando o Banco de Dados</h2>
            
            <div class="concept-box">
                <h3>🎯 Objetivo</h3>
                <p>Vamos criar nosso banco de dados chamado "ecommerce_db" onde guardaremos todas as informações da nossa loja online.</p>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Comando SQL</h4>
                    <pre>CREATE DATABASE ecommerce_db;

USE ecommerce_db;

-- Verificar se o banco foi criado
SHOW DATABASES;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Resultado</h4>
                    <div id="db-result">
                        <div class="success-msg">✅ Banco de dados 'ecommerce_db' criado com sucesso!</div>
                        <div class="table-container">
                            <table class="data-table">
                                <thead>
                                    <tr><th>Bancos de Dados Disponíveis</th></tr>
                                </thead>
                                <tbody>
                                    <tr><td>information_schema</td></tr>
                                    <tr><td>mysql</td></tr>
                                    <tr><td><strong>ecommerce_db</strong> ⭐</td></tr>
                                    <tr><td>performance_schema</td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="concept-box">
                <h3>🔍 Explicação do Código</h3>
                <ul>
                    <li><strong>CREATE DATABASE:</strong> Comando para criar um novo banco</li>
                    <li><strong>USE:</strong> Seleciona o banco que vamos usar</li>
                    <li><strong>SHOW DATABASES:</strong> Lista todos os bancos disponíveis</li>
                </ul>
            </div>

            <div class="interactive-editor">
                <div class="typing-indicator" id="typing-indicator-1">✍️ Digitando...</div>
                <h4>🎮 Sua Vez! Tente criar um banco:</h4>
                <textarea placeholder="Digite: CREATE DATABASE minha_loja;" id="db-input" oninput="showTypingIndicator('typing-indicator-1')" onblur="hideTypingIndicator('typing-indicator-1')"></textarea>
                <button class="execute-btn" onclick="executeDBCommand()">🚀 Executar Comando</button>
                <button class="execute-btn" onclick="showHint('hint-1')" style="background: linear-gradient(135deg, #ffeaa7, #fdcb6e); color: #2d3748; margin-left: 10px;">💡 Preciso de Ajuda</button>
                <div class="hint-system" id="hint-1">
                    <strong>💡 Dica:</strong> O comando CREATE DATABASE cria um novo banco. A sintaxe é:<br>
                    <code>CREATE DATABASE nome_do_banco;</code><br>
                    Lembre-se do ponto e vírgula no final!
                </div>
                <div id="db-feedback"></div>
            </div>

            <div class="tip-box">
                <strong>💡 Dica:</strong> O nome do banco não pode ter espaços. Use underscore (_) ou hífen (-) para separar palavras!
            </div>
        </div>

        <!-- Lição 3: Criar Tabelas -->
        <div class="lesson">
            <h2 class="lesson-title">📋 Criando as Tabelas</h2>
            
            <div class="concept-box">
                <h3>🎯 Objetivo</h3>
                <p>Agora vamos criar as tabelas que vão organizar nossos dados. Começaremos com a tabela de CLIENTES.</p>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Criando Tabela CLIENTES</h4>
                    <pre>CREATE TABLE clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Verificar estrutura da tabela
DESCRIBE clientes;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Estrutura da Tabela</h4>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Campo</th>
                                    <th>Tipo</th>
                                    <th>Nulo</th>
                                    <th>Chave</th>
                                    <th>Padrão</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>id</td>
                                    <td>int</td>
                                    <td>NÃO</td>
                                    <td>PRI</td>
                                    <td>auto_increment</td>
                                </tr>
                                <tr>
                                    <td>nome</td>
                                    <td>varchar(100)</td>
                                    <td>NÃO</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>email</td>
                                    <td>varchar(100)</td>
                                    <td>NÃO</td>
                                    <td>UNI</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>telefone</td>
                                    <td>varchar(15)</td>
                                    <td>SIM</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>data_cadastro</td>
                                    <td>timestamp</td>
                                    <td>NÃO</td>
                                    <td></td>
                                    <td>CURRENT_TIMESTAMP</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="concept-box">
                <h3>🔍 Tipos de Dados Importantes</h3>
                <ul>
                    <li><strong>INT:</strong> Números inteiros (1, 2, 3...)</li>
                    <li><strong>VARCHAR(n):</strong> Texto com até n caracteres</li>
                    <li><strong>TIMESTAMP:</strong> Data e hora</li>
                    <li><strong>PRIMARY KEY:</strong> Chave primária (identificador único)</li>
                    <li><strong>AUTO_INCREMENT:</strong> Numera automaticamente (1, 2, 3...)</li>
                    <li><strong>NOT NULL:</strong> Campo obrigatório</li>
                    <li><strong>UNIQUE:</strong> Valor deve ser único na tabela</li>
                </ul>
            </div>

            <div class="interactive-editor">
                <div class="typing-indicator" id="typing-indicator-2">✍️ Digitando...</div>
                <h4>🎮 Sua Vez! Crie a tabela PRODUTOS:</h4>
                <textarea placeholder="CREATE TABLE produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT DEFAULT 0
);" id="table-input" oninput="showTypingIndicator('typing-indicator-2')" onblur="hideTypingIndicator('typing-indicator-2')"></textarea>
                <button class="execute-btn" onclick="executeTableCommand()">🚀 Criar Tabela</button>
                <button class="execute-btn" onclick="showHint('hint-2')" style="background: linear-gradient(135deg, #ffeaa7, #fdcb6e); color: #2d3748; margin-left: 10px;">💡 Preciso de Ajuda</button>
                <div class="hint-system" id="hint-2">
                    <strong>💡 Dica:</strong> Para criar uma tabela, use:<br>
                    <code>CREATE TABLE nome_tabela (campo1 TIPO, campo2 TIPO, ...);</code><br>
                    Não esqueça da PRIMARY KEY e AUTO_INCREMENT para o ID!
                </div>
                <div id="table-feedback"></div>
            </div>

            <div class="tip-box">
                <strong>💡 Dica:</strong> DECIMAL(10,2) significa um número com até 10 dígitos, sendo 2 após a vírgula. Perfeito para preços!
            </div>
        </div>

        <!-- Lição 4: Inserir Dados -->
        <div class="lesson">
            <h2 class="lesson-title">➕ Inserindo Dados</h2>
            
            <div class="concept-box">
                <h3>🎯 Objetivo</h3>
                <p>Agora vamos popular nossas tabelas com dados reais. É como adicionar produtos ao estoque da nossa loja!</p>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Inserindo Clientes</h4>
                    <pre>INSERT INTO clientes (nome, email, telefone) 
VALUES 
    ('João Silva', 'joao@email.com', '11999887766'),
    ('Maria Santos', 'maria@email.com', '11888776655'),
    ('Pedro Costa', 'pedro@email.com', '11777665544');

-- Ver os dados inseridos
SELECT * FROM clientes;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Dados Inseridos</h4>
                    <div class="table-container">
                        <table class="data-table" id="clientes-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nome</th>
                                    <th>Email</th>
                                    <th>Telefone</th>
                                    <th>Data Cadastro</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>1</td>
                                    <td>João Silva</td>
                                    <td>joao@email.com</td>
                                    <td>11999887766</td>
                                    <td>2024-01-15 10:30:00</td>
                                </tr>
                                <tr>
                                    <td>2</td>
                                    <td>Maria Santos</td>
                                    <td>maria@email.com</td>
                                    <td>11888776655</td>
                                    <td>2024-01-15 10:31:00</td>
                                </tr>
                                <tr>
                                    <td>3</td>
                                    <td>Pedro Costa</td>
                                    <td>pedro@email.com</td>
                                    <td>11777665544</td>
                                    <td>2024-01-15 10:32:00</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Inserindo Produtos</h4>
                    <pre>INSERT INTO produtos (nome, preco, estoque) 
VALUES 
    ('Smartphone Samsung', 899.99, 50),
    ('Notebook Dell', 2499.90, 25),
    ('Fone Bluetooth', 199.99, 100),
    ('Mouse Gamer', 89.90, 75);

SELECT * FROM produtos;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Produtos Cadastrados</h4>
                    <div class="table-container">
                        <table class="data-table" id="produtos-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nome</th>
                                    <th>Preço</th>
                                    <th>Estoque</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>1</td>
                                    <td>Smartphone Samsung</td>
                                    <td>R$ 899,99</td>
                                    <td>50</td>
                                </tr>
                                <tr>
                                    <td>2</td>
                                    <td>Notebook Dell</td>
                                    <td>R$ 2.499,90</td>
                                    <td>25</td>
                                </tr>
                                <tr>
                                    <td>3</td>
                                    <td>Fone Bluetooth</td>
                                    <td>R$ 199,99</td>
                                    <td>100</td>
                                </tr>
                                <tr>
                                    <td>4</td>
                                    <td>Mouse Gamer</td>
                                    <td>R$ 89,90</td>
                                    <td>75</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="interactive-editor">
                <div class="typing-indicator" id="typing-indicator-3">✍️ Digitando...</div>
                <h4>🎮 Sua Vez! Adicione um novo produto:</h4>
                <textarea placeholder="INSERT INTO produtos (nome, preco, estoque) 
VALUES ('Teclado Mecânico', 299.99, 30);" id="insert-input" oninput="showTypingIndicator('typing-indicator-3')" onblur="hideTypingIndicator('typing-indicator-3')"></textarea>
                <button class="execute-btn" onclick="executeInsertCommand()">🚀 Inserir Produto</button>
                <button class="execute-btn" onclick="showHint('hint-3')" style="background: linear-gradient(135deg, #ffeaa7, #fdcb6e); color: #2d3748; margin-left: 10px;">💡 Preciso de Ajuda</button>
                <div class="hint-system" id="hint-3">
                    <strong>💡 Dica:</strong> Para inserir dados, use:<br>
                    <code>INSERT INTO tabela (campo1, campo2) VALUES (valor1, valor2);</code><br>
                    Textos devem estar entre aspas simples!
                </div>
                <div id="insert-feedback"></div>
            </div>

            <div class="tip-box">
                <strong>💡 Dica:</strong> Não precisamos inserir o ID pois ele é AUTO_INCREMENT. O banco gera automaticamente!
            </div>
        </div>

        <!-- Lição 5: Consultar Dados -->
        <div class="lesson">
            <h2 class="lesson-title">🔍 Consultando Dados</h2>
            
            <div class="concept-box">
                <h3>🎯 Objetivo</h3>
                <p>Agora vamos aprender a buscar informações específicas no banco. É como procurar produtos na loja!</p>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Consultas Básicas</h4>
                    <pre>-- Buscar todos os produtos
SELECT * FROM produtos;

-- Buscar apenas nome e preço
SELECT nome, preco FROM produtos;

-- Produtos com preço menor que R$ 500
SELECT * FROM produtos 
WHERE preco < 500;

-- Buscar por nome específico
SELECT * FROM produtos 
WHERE nome LIKE '%Samsung%';</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Resultado da Consulta</h4>
                    <div id="query-result">
                        <div class="table-container">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Nome</th>
                                        <th>Preço</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>Fone Bluetooth</td>
                                        <td>R$ 199,99</td>
                                    </tr>
                                    <tr>
                                        <td>Mouse Gamer</td>
                                        <td>R$ 89,90</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                        <p><em>Produtos com preço menor que R$ 500</em></p>
                    </div>
                </div>
            </div>

            <div class="concept-box">
                <h3>🔍 Operadores de Consulta</h3>
                <ul>
                    <li><strong>SELECT *:</strong> Seleciona todas as colunas</li>
                    <li><strong>WHERE:</strong> Filtra registros por condição</li>
                    <li><strong>LIKE '%texto%':</strong> Busca texto parcial</li>
                    <li><strong>ORDER BY:</strong> Ordena resultados</li>
                    <li><strong>LIMIT:</strong> Limita quantidade de resultados</li>
                </ul>
            </div>

            <div class="interactive-editor">
                <div class="typing-indicator" id="typing-indicator-4">✍️ Digitando...</div>
                <h4>🎮 Sua Vez! Faça uma consulta:</h4>
                <textarea placeholder="SELECT nome, preco FROM produtos WHERE estoque > 50;" id="select-input" oninput="showTypingIndicator('typing-indicator-4')" onblur="hideTypingIndicator('typing-indicator-4')"></textarea>
                <button class="execute-btn" onclick="executeSelectCommand()">🚀 Consultar Dados</button>
                <button class="execute-btn" onclick="showHint('hint-4')" style="background: linear-gradient(135deg, #ffeaa7, #fdcb6e); color: #2d3748; margin-left: 10px;">💡 Preciso de Ajuda</button>
                <div class="hint-system" id="hint-4">
                    <strong>💡 Dica:</strong> Para consultar dados, use:<br>
                    <code>SELECT campo1, campo2 FROM tabela WHERE condição;</code><br>
                    Use * para selecionar todos os campos!
                </div>
                <div id="select-feedback"></div>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Consultas Avançadas</h4>
                    <pre>-- Ordenar por preço (menor para maior)
SELECT * FROM produtos 
ORDER BY preco ASC;

-- Top 3 produtos mais caros
SELECT * FROM produtos 
ORDER BY preco DESC 
LIMIT 3;

-- Contar total de produtos
SELECT COUNT(*) as total_produtos 
FROM produtos;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Produtos Ordenados por Preço</h4>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Nome</th>
                                    <th>Preço</th>
                                    <th>Estoque</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Mouse Gamer</td>
                                    <td>R$ 89,90</td>
                                    <td>75</td>
                                </tr>
                                <tr>
                                    <td>Fone Bluetooth</td>
                                    <td>R$ 199,99</td>
                                    <td>100</td>
                                </tr>
                                <tr>
                                    <td>Smartphone Samsung</td>
                                    <td>R$ 899,99</td>
                                    <td>50</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="tip-box">
                <strong>💡 Dica:</strong> Use ASC para ordem crescente e DESC para decrescente. LIMIT é útil para paginação!
            </div>
        </div>

        <!-- Lição 6: Atualizar Dados -->
        <div class="lesson">
            <h2 class="lesson-title">✏️ Atualizando Dados</h2>
            
            <div class="concept-box">
                <h3>🎯 Objetivo</h3>
                <p>Vamos aprender a modificar dados existentes. Como quando um produto muda de preço ou um cliente atualiza seu telefone!</p>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Atualizando um Registro</h4>
                    <pre>-- Atualizar preço de um produto específico
UPDATE produtos 
SET preco = 799.99 
WHERE id = 1;

-- Verificar a alteração
SELECT * FROM produtos WHERE id = 1;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Antes e Depois</h4>
                    <div style="margin-bottom: 15px;">
                        <strong>Antes:</strong>
                        <div class="table-container">
                            <table class="data-table">
                                <thead>
                                    <tr><th>ID</th><th>Nome</th><th>Preço</th></tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>1</td>
                                        <td>Smartphone Samsung</td>
                                        <td style="background: #fed7d7;">R$ 899,99</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div>
                        <strong>Depois:</strong>
                        <div class="table-container">
                            <table class="data-table">
                                <thead>
                                    <tr><th>ID</th><th>Nome</th><th>Preço</th></tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>1</td>
                                        <td>Smartphone Samsung</td>
                                        <td style="background: #c6f6d5;">R$ 799,99</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Atualizações Múltiplas</h4>
                    <pre>-- Atualizar múltiplos campos
UPDATE clientes 
SET telefone = '11999999999', 
    nome = 'João Silva Santos'
WHERE id = 1;

-- Atualizar múltiplos registros
UPDATE produtos 
SET estoque = estoque + 10 
WHERE preco < 200;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Estoque Atualizado</h4>
                    <div class="success-msg">✅ Estoque de produtos baratos aumentado em 10 unidades!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>Nome</th><th>Preço</th><th>Estoque Anterior</th><th>Estoque Atual</th></tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Fone Bluetooth</td>
                                    <td>R$ 199,99</td>
                                    <td>100</td>
                                    <td style="background: #c6f6d5;">110</td>
                                </tr>
                                <tr>
                                    <td>Mouse Gamer</td>
                                    <td>R$ 89,90</td>
                                    <td>75</td>
                                    <td style="background: #c6f6d5;">85</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="interactive-editor">
                <div class="typing-indicator" id="typing-indicator-5">✍️ Digitando...</div>
                <h4>🎮 Sua Vez! Atualize um produto:</h4>
                <textarea placeholder="UPDATE produtos SET preco = 2299.90 WHERE nome = 'Notebook Dell';" id="update-input" oninput="showTypingIndicator('typing-indicator-5')" onblur="hideTypingIndicator('typing-indicator-5')"></textarea>
                <button class="execute-btn" onclick="executeUpdateCommand()">🚀 Atualizar Dados</button>
                <button class="execute-btn" onclick="showHint('hint-5')" style="background: linear-gradient(135deg, #ffeaa7, #fdcb6e); color: #2d3748; margin-left: 10px;">💡 Preciso de Ajuda</button>
                <div class="hint-system" id="hint-5">
                    <strong>💡 Dica:</strong> Para atualizar dados, use:<br>
                    <code>UPDATE tabela SET campo = novo_valor WHERE condição;</code><br>
                    SEMPRE use WHERE para não alterar todos os registros!
                </div>
                <div id="update-feedback"></div>
            </div>

            <div class="concept-box">
                <h3>⚠️ CUIDADO com UPDATE!</h3>
                <ul>
                    <li><strong>SEMPRE use WHERE:</strong> Sem WHERE, TODOS os registros são alterados!</li>
                    <li><strong>Teste primeiro:</strong> Use SELECT com a mesma condição para ver o que será alterado</li>
                    <li><strong>Backup:</strong> Em produção, sempre faça backup antes de grandes alterações</li>
                </ul>
            </div>

            <div class="tip-box">
                <strong>💡 Dica:</strong> Você pode usar operações matemáticas no UPDATE, como estoque = estoque + 10 para aumentar o estoque!
            </div>
        </div>

        <!-- Lição 7: Excluir Dados -->
        <div class="lesson">
            <h2 class="lesson-title">🗑️ Excluindo Dados</h2>
            
            <div class="concept-box">
                <h3>🎯 Objetivo</h3>
                <p>Vamos aprender a remover dados do banco. Como quando um produto sai de linha ou um cliente cancela sua conta.</p>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Excluindo um Registro</h4>
                    <pre>-- Ver produtos antes da exclusão
SELECT * FROM produtos;

-- Excluir produto específico
DELETE FROM produtos 
WHERE id = 4;

-- Verificar após exclusão
SELECT * FROM produtos;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Produto Removido</h4>
                    <div style="margin-bottom: 15px;">
                        <strong>Antes (4 produtos):</strong>
                        <div class="table-container">
                            <table class="data-table">
                                <thead>
                                    <tr><th>ID</th><th>Nome</th><th>Preço</th></tr>
                                </thead>
                                <tbody>
                                    <tr><td>1</td><td>Smartphone Samsung</td><td>R$ 799,99</td></tr>
                                    <tr><td>2</td><td>Notebook Dell</td><td>R$ 2.299,90</td></tr>
                                    <tr><td>3</td><td>Fone Bluetooth</td><td>R$ 199,99</td></tr>
                                    <tr style="background: #fed7d7;"><td>4</td><td>Mouse Gamer</td><td>R$ 89,90</td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div>
                        <strong>Depois (3 produtos):</strong>
                        <div class="table-container">
                            <table class="data-table">
                                <thead>
                                    <tr><th>ID</th><th>Nome</th><th>Preço</th></tr>
                                </thead>
                                <tbody>
                                    <tr><td>1</td><td>Smartphone Samsung</td><td>R$ 799,99</td></tr>
                                    <tr><td>2</td><td>Notebook Dell</td><td>R$ 2.299,90</td></tr>
                                    <tr><td>3</td><td>Fone Bluetooth</td><td>R$ 199,99</td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="split-view">
                <div class="code-panel">
                    <h4>💻 Exclusões Condicionais</h4>
                    <pre>-- Excluir produtos sem estoque
DELETE FROM produtos 
WHERE estoque = 0;

-- Excluir produtos caros (acima de R$ 2000)
DELETE FROM produtos 
WHERE preco > 2000;

-- Contar registros restantes
SELECT COUNT(*) as total FROM produtos;</pre>
                </div>
                <div class="result-panel">
                    <h4>✅ Limpeza Realizada</h4>
                    <div class="success-msg">✅ Produtos caros removidos do catálogo!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>Estatística</th><th>Valor</th></tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Produtos removidos</td>
                                    <td>1 (Notebook Dell)</td>
                                </tr>
                                <tr>
                                    <td>Produtos restantes</td>
                                    <td>2</td>
                                </tr>
                                <tr>
                                    <td>Valor médio</td>
                                    <td>R$ 499,99</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="interactive-editor">
                <div class="typing-indicator" id="typing-indicator-6">✍️ Digitando...</div>
                <h4>🎮 Sua Vez! Remova um cliente:</h4>
                <textarea placeholder="DELETE FROM clientes WHERE email = 'pedro@email.com';" id="delete-input" oninput="showTypingIndicator('typing-indicator-6')" onblur="hideTypingIndicator('typing-indicator-6')"></textarea>
                <button class="execute-btn" onclick="executeDeleteCommand()">🚀 Excluir Dados</button>
                <button class="execute-btn" onclick="showHint('hint-6')" style="background: linear-gradient(135deg, #ffeaa7, #fdcb6e); color: #2d3748; margin-left: 10px;">💡 Preciso de Ajuda</button>
                <div class="hint-system" id="hint-6">
                    <strong>💡 Dica:</strong> Para excluir dados, use:<br>
                    <code>DELETE FROM tabela WHERE condição;</code><br>
                    ⚠️ CUIDADO: Sem WHERE, todos os dados serão excluídos!
                </div>
                <div id="delete-feedback"></div>
            </div>

            <div class="concept-box">
                <h3>⚠️ PERIGO com DELETE!</h3>
                <ul>
                    <li><strong>NUNCA esqueça o WHERE:</strong> DELETE sem WHERE apaga TUDO!</li>
                    <li><strong>Teste com SELECT:</strong> Primeiro veja o que será excluído</li>
                    <li><strong>Backup obrigatório:</strong> Sempre tenha backup antes de excluir</li>
                    <li><strong>Considere desativar:</strong> Às vezes é melhor marcar como "inativo" do que excluir</li>
                </ul>
            </div>

            <div class="tip-box">
                <strong>💡 Dica Final:</strong> Parabéns! Você aprendeu as 4 operações fundamentais do SQL: CREATE, INSERT (Create), SELECT (Read), UPDATE (Update), DELETE (Delete) - o famoso CRUD!
            </div>

            <div class="concept-box">
                <h3>🎉 Resumo do que Aprendemos</h3>
                <ul>
                    <li>✅ Criar banco de dados e tabelas</li>
                    <li>✅ Inserir dados (INSERT)</li>
                    <li>✅ Consultar dados (SELECT)</li>
                    <li>✅ Atualizar dados (UPDATE)</li>
                    <li>✅ Excluir dados (DELETE)</li>
                    <li>✅ Boas práticas e cuidados de segurança</li>
                </ul>
                <p><strong>Agora você tem o conhecimento básico para trabalhar com bancos de dados! 🚀</strong></p>
            </div>
        </div>
    </div>

    <!-- Elemento de celebração -->
    <div class="celebration" id="celebration">
        🎉 Parabéns! 🎉<br>
        <span id="celebration-text">Comando executado com sucesso!</span>
    </div>

    <script>
        // Sistema de pontuação e gamificação
        let gameState = {
            score: 0,
            level: 'Iniciante',
            completedExercises: 0,
            totalExercises: 6,
            attempts: {},
            hints: {}
        };

        // Dados simulados
        let database = {
            clientes: [
                {id: 1, nome: 'João Silva', email: 'joao@email.com', telefone: '11999887766'},
                {id: 2, nome: 'Maria Santos', email: 'maria@email.com', telefone: '11888776655'},
                {id: 3, nome: 'Pedro Costa', email: 'pedro@email.com', telefone: '11777665544'}
            ],
            produtos: [
                {id: 1, nome: 'Smartphone Samsung', preco: 899.99, estoque: 50},
                {id: 2, nome: 'Notebook Dell', preco: 2499.90, estoque: 25},
                {id: 3, nome: 'Fone Bluetooth', preco: 199.99, estoque: 100},
                {id: 4, nome: 'Mouse Gamer', preco: 89.90, estoque: 75}
            ]
        };

        let currentLesson = 0;

        // Funções de gamificação
        function updateScore(points) {
            gameState.score += points;
            document.getElementById('score').textContent = gameState.score;
            updateLevel();
            updateProgress();
        }

        function updateLevel() {
            if (gameState.score >= 500) {
                gameState.level = 'Expert SQL';
            } else if (gameState.score >= 300) {
                gameState.level = 'Desenvolvedor';
            } else if (gameState.score >= 150) {
                gameState.level = 'Intermediário';
            } else {
                gameState.level = 'Iniciante';
            }
            document.getElementById('level').textContent = gameState.level;
        }

        function updateProgress() {
            const progress = (gameState.completedExercises / gameState.totalExercises) * 100;
            document.getElementById('progress-fill').style.width = progress + '%';
        }

        function showCelebration(message) {
            const celebration = document.getElementById('celebration');
            const celebrationText = document.getElementById('celebration-text');
            celebrationText.textContent = message;
            celebration.classList.add('show');
            
            setTimeout(() => {
                celebration.classList.remove('show');
            }, 2000);
        }

        function showTypingIndicator(indicatorId) {
            document.getElementById(indicatorId).classList.add('show');
        }

        function hideTypingIndicator(indicatorId) {
            setTimeout(() => {
                document.getElementById(indicatorId).classList.remove('show');
            }, 500);
        }

        function showHint(hintId) {
            const hint = document.getElementById(hintId);
            hint.classList.add('show');
            
            // Penalidade por usar dica
            if (!gameState.hints[hintId]) {
                gameState.hints[hintId] = true;
                updateScore(-5);
            }
        }

        function showLesson(lessonIndex) {
            // Remover classe active de todas as lições e botões
            document.querySelectorAll('.lesson').forEach(lesson => lesson.classList.remove('active'));
            document.querySelectorAll('.nav-btn').forEach(btn => btn.classList.remove('active'));
            
            // Ativar lição e botão atual
            document.querySelectorAll('.lesson')[lessonIndex].classList.add('active');
            document.querySelectorAll('.nav-btn')[lessonIndex].classList.add('active');
            
            currentLesson = lessonIndex;
        }

        function executeDBCommand() {
            const input = document.getElementById('db-input').value.trim().toLowerCase();
            const feedback = document.getElementById('db-feedback');
            const exerciseId = 'db-exercise';
            
            if (!gameState.attempts[exerciseId]) {
                gameState.attempts[exerciseId] = 0;
            }
            gameState.attempts[exerciseId]++;
            
            if (input.includes('create database') && input.includes(';')) {
                const points = Math.max(50 - (gameState.attempts[exerciseId] - 1) * 10, 10);
                updateScore(points);
                gameState.completedExercises++;
                
                feedback.innerHTML = `
                    <div class="success-msg">
                        ✅ Perfeito! Banco de dados criado com sucesso! 
                        <br>🏆 +${points} pontos!
                    </div>
                `;
                
                showCelebration(`Excelente! Você ganhou ${points} pontos!`);
                
                // Desabilitar o exercício após sucesso
                document.getElementById('db-input').disabled = true;
                document.querySelector('button[onclick="executeDBCommand()"]').disabled = true;
                
            } else {
                updateScore(-2);
                let errorMsg = '❌ Comando incorreto. ';
                
                if (!input.includes('create database')) {
                    errorMsg += 'Use CREATE DATABASE. ';
                }
                if (!input.includes(';')) {
                    errorMsg += 'Não esqueça do ponto e vírgula no final!';
                }
                
                feedback.innerHTML = `<div class="error-msg">${errorMsg}<br>💔 -2 pontos. Tentativa ${gameState.attempts[exerciseId]}</div>`;
            }
        }

        function executeTableCommand() {
            const input = document.getElementById('table-input').value.trim().toLowerCase();
            const feedback = document.getElementById('table-feedback');
            
            if (input.includes('create table produtos') && input.includes('primary key')) {
                feedback.innerHTML = `
                    <div class="success-msg">✅ Excelente! Tabela PRODUTOS criada!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>Campo</th><th>Tipo</th><th>Chave</th></tr>
                            </thead>
                            <tbody>
                                <tr><td>id</td><td>int</td><td>PRI</td></tr>
                                <tr><td>nome</td><td>varchar(100)</td><td></td></tr>
                                <tr><td>preco</td><td>decimal(10,2)</td><td></td></tr>
                                <tr><td>estoque</td><td>int</td><td></td></tr>
                            </tbody>
                        </table>
                    </div>
                `;
            } else {
                feedback.innerHTML = '<div class="error-msg">❌ Verifique a sintaxe. Lembre-se da PRIMARY KEY!</div>';
            }
        }

        function executeInsertCommand() {
            const input = document.getElementById('insert-input').value.trim().toLowerCase();
            const feedback = document.getElementById('insert-feedback');
            
            if (input.includes('insert into produtos') && input.includes('values')) {
                feedback.innerHTML = `
                    <div class="success-msg">✅ Produto adicionado com sucesso!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>ID</th><th>Nome</th><th>Preço</th><th>Estoque</th></tr>
                            </thead>
                            <tbody>
                                <tr style="background: #c6f6d5;">
                                    <td>5</td><td>Teclado Mecânico</td><td>R$ 299,99</td><td>30</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                `;
            } else {
                feedback.innerHTML = '<div class="error-msg">❌ Verifique a sintaxe do INSERT. Lembre-se dos VALUES!</div>';
            }
        }

        function executeSelectCommand() {
            const input = document.getElementById('select-input').value.trim().toLowerCase();
            const feedback = document.getElementById('select-feedback');
            
            if (input.includes('select') && input.includes('where')) {
                feedback.innerHTML = `
                    <div class="success-msg">✅ Consulta executada!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>Nome</th><th>Preço</th></tr>
                            </thead>
                            <tbody>
                                <tr><td>Fone Bluetooth</td><td>R$ 199,99</td></tr>
                                <tr><td>Mouse Gamer</td><td>R$ 89,90</td></tr>
                            </tbody>
                        </table>
                    </div>
                    <p><em>Produtos com estoque > 50</em></p>
                `;
            } else {
                feedback.innerHTML = '<div class="error-msg">❌ Lembre-se de usar SELECT e WHERE na consulta!</div>';
            }
        }

        function executeUpdateCommand() {
            const input = document.getElementById('update-input').value.trim().toLowerCase();
            const feedback = document.getElementById('update-feedback');
            
            if (input.includes('update produtos') && input.includes('set') && input.includes('where')) {
                feedback.innerHTML = `
                    <div class="success-msg">✅ Produto atualizado com sucesso!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>Nome</th><th>Preço Anterior</th><th>Preço Atual</th></tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Notebook Dell</td>
                                    <td style="background: #fed7d7;">R$ 2.499,90</td>
                                    <td style="background: #c6f6d5;">R$ 2.299,90</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                `;
            } else {
                feedback.innerHTML = '<div class="error-msg">❌ Verifique a sintaxe: UPDATE tabela SET campo = valor WHERE condição;</div>';
            }
        }

        function executeDeleteCommand() {
            const input = document.getElementById('delete-input').value.trim().toLowerCase();
            const feedback = document.getElementById('delete-feedback');
            
            if (input.includes('delete from') && input.includes('where')) {
                feedback.innerHTML = `
                    <div class="success-msg">✅ Cliente removido com sucesso!</div>
                    <div class="table-container">
                        <table class="data-table">
                            <thead>
                                <tr><th>Ação</th><th>Detalhes</th></tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Cliente removido</td>
                                    <td>Pedro Costa (pedro@email.com)</td>
                                </tr>
                                <tr>
                                    <td>Clientes restantes</td>
                                    <td>2</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                `;
            } else {
                feedback.innerHTML = '<div class="error-msg">❌ CUIDADO! Sempre use WHERE no DELETE para evitar excluir tudo!</div>';
            }
        }

        // Inicializar primeira lição
        showLesson(0);
    </script>
<script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'987d923031a1c20f',t:'MTc1OTMzODYwMS4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>