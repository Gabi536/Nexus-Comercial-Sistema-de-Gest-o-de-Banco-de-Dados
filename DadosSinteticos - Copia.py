from flask import Flask, render_template_string, request, jsonify
import random
import pyodbc
from faker import Faker

app = Flask(__name__)
fake = Faker('pt_BR')

# ==========================================
# CONFIGURAÇÃO DO SEU SQL SERVER DO SENAC
# ==========================================
SERVER = 'TIT0676419W11-1\\SQLEXPRESS'
DATABASE = 'Nexus_Comercial'

CONN_STR = (
    f"DRIVER={{ODBC Driver 17 for SQL Server}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    f"Trusted_Connection=yes;"
    f"TrustServerCertificate=yes;"
)

IDS_FUNCIONARIOS_VALIDOS = [7, 8, 9, 10, 11, 12, 16]

HTML_TEMPLATE = """<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gerador Sintético - Nexus Comercial</title>
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --bg: #f8fafc;
            --card-bg: #ffffff;
            --text: #1e293b;
            --border: #e2e8f0;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            margin: 0;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
        }
        .container {
            width: 100%;
            max-width: 920px;
            background: var(--card-bg);
            padding: 32px;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1);
        }
        h1 { font-size: 24px; margin: 0 0 6px 0; color: #0f172a; }
        p.subtitle { color: #64748b; margin: 0 0 24px 0; font-size: 15px; }
        .stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: #f1f5f9;
            padding: 14px;
            border-radius: 8px;
            text-align: center;
            font-size: 13px;
            color: #475569;
            font-weight: 600;
        }
        .stat-card span {
            display: block;
            font-size: 20px;
            font-weight: bold;
            color: var(--primary);
            margin-top: 4px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            margin-bottom: 20px;
        }
        label { display: block; font-weight: 600; margin-bottom: 6px; font-size: 14px; }
        input[type="number"] {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 16px;
            box-sizing: border-box;
        }
        button {
            width: 100%;
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 13px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.2s;
        }
        button:hover { background-color: var(--primary-hover); }
        #loading { display: none; text-align: center; margin-top: 15px; color: #4f46e5; font-weight: 600; }
        #mensagem { margin-top: 15px; padding: 12px; border-radius: 6px; text-align: center; font-weight: 500; display: none; }
        .sucesso { background: #dcfce7; color: #166534; border: 1px solid #bbf7d0; }
        .erro { background: #fee2e2; color: #991b1b; border: 1px solid #fecaca; }
        .preview-section { margin-top: 28px; display: none; }
        h3 { font-size: 16px; margin-bottom: 10px; color: #0f172a; }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        th, td {
            border: 1px solid var(--border);
            padding: 10px 12px;
            text-align: left;
        }
        th { background-color: #f8fafc; font-weight: 600; color: #334155; }
        @media (max-width: 720px) {
            .stats, .form-grid { grid-template-columns: repeat(2, 1fr); }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>⚡ Nexus Comercial — Gerador Sintético</h1>
        <p class="subtitle">Conectado ao seu Banco SQL Server Existente</p>

        {% if erro_conexao %}
        <div class="erro" style="display:block; margin-bottom: 20px;">
            <strong>Aviso de Conexão com o SQL Server:</strong> {{ erro_conexao }}
        </div>
        {% endif %}

        <div class="stats">
            <div class="stat-card">Clientes<span id="statClientes">{{ clientes }}</span></div>
            <div class="stat-card">Pedidos<span id="statPedidos">{{ pedidos }}</span></div>
            <div class="stat-card">ItensPedido<span id="statItens">{{ itens }}</span></div>
            <div class="stat-card">Pagamento<span id="statPagamentos">{{ pagamentos }}</span></div>
        </div>

        <div class="form-grid">
            <div>
                <label for="qtdClientes">Clientes:</label>
                <input type="number" id="qtdClientes" value="50" min="0" max="5000">
            </div>
            <div>
                <label for="qtdPedidos">Pedidos:</label>
                <input type="number" id="qtdPedidos" value="100" min="0" max="10000">
            </div>
            <div>
                <label for="qtdItens">ItensPedido:</label>
                <input type="number" id="qtdItens" value="150" min="0" max="20000">
            </div>
            <div>
                <label for="qtdPagamentos">Pagamento:</label>
                <input type="number" id="qtdPagamentos" value="100" min="0" max="10000">
            </div>
        </div>

        <button id="btnGerar" onclick="gerarDados()">Gerar e Inserir no SQL Server</button>

        <div id="loading">Gravando dados no seu banco SQL Server... Aguarde.</div>
        <div id="mensagem"></div>

        <div id="previewArea" class="preview-section">
            <h3>📋 Amostra dos Últimos Pedidos Gerados</h3>
            <table>
                <thead>
                    <tr>
                        <th>ID Pedido</th>
                        <th>Status</th>
                        <th>Valor Total</th>
                        <th>Pagamento</th>
                    </tr>
                </thead>
                <tbody id="tabelaPedidosBody"></tbody>
            </table>
        </div>
    </div>

    <script>
        function gerarDados() {
            const clientes = document.getElementById('qtdClientes').value;
            const pedidos = document.getElementById('qtdPedidos').value;
            const itens = document.getElementById('qtdItens').value;
            const pagamentos = document.getElementById('qtdPagamentos').value;
            const btn = document.getElementById('btnGerar');
            const loading = document.getElementById('loading');
            const msg = document.getElementById('mensagem');
            const previewArea = document.getElementById('previewArea');

            btn.disabled = true;
            loading.style.display = 'block';
            msg.style.display = 'none';
            previewArea.style.display = 'none';

            fetch('/gerar', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    clientes: clientes,
                    pedidos: pedidos,
                    itens: itens,
                    pagamentos: pagamentos
                })
            })
            .then(res => res.json())
            .then(data => {
                loading.style.display = 'none';
                btn.disabled = false;
                msg.style.display = 'block';

                if (data.status === 'sucesso') {
                    msg.className = 'sucesso';
                    msg.innerText = data.mensagem;

                    document.getElementById('statClientes').innerText = data.totais.clientes;
                    document.getElementById('statPedidos').innerText = data.totais.pedidos;
                    document.getElementById('statItens').innerText = data.totais.itens;
                    document.getElementById('statPagamentos').innerText = data.totais.pagamentos;

                    const tbody = document.getElementById('tabelaPedidosBody');
                    tbody.innerHTML = '';
                    data.preview_pedidos.forEach(p => {
                        tbody.innerHTML += `<tr>
                            <td>#${p.id}</td>
                            <td>${p.status}</td>
                            <td>R$ ${p.valor.toFixed(2)}</td>
                            <td>${p.pagamento}</td>
                        </tr>`;
                    });
                    if (data.preview_pedidos.length > 0) {
                        previewArea.style.display = 'block';
                    }
                } else {
                    msg.className = 'erro';
                    msg.innerText = "Erro: " + data.mensagem;
                }
            })
            .catch(() => {
                loading.style.display = 'none';
                btn.disabled = false;
                msg.style.display = 'block';
                msg.className = 'erro';
                msg.innerText = "Erro de comunicação com o servidor.";
            });
        }
    </script>
</body>
</html>
"""

def obter_totais(cursor):
    cursor.execute("SELECT COUNT(*) FROM Clientes")
    c = cursor.fetchone()[0]
    cursor.execute("SELECT COUNT(*) FROM Pedidos")
    p = cursor.fetchone()[0]
    cursor.execute("SELECT COUNT(*) FROM ItemPedido")
    i = cursor.fetchone()[0]
    cursor.execute("SELECT COUNT(*) FROM Pagamento")
    pg = cursor.fetchone()[0]
    return {"clientes": c, "pedidos": p, "itens": i, "pagamentos": pg}

@app.route('/')
def index():
    totais = {"clientes": 0, "pedidos": 0, "itens": 0, "pagamentos": 0}
    erro_conexao = None
    conn = None
    cursor = None
    try:
        conn = pyodbc.connect(CONN_STR, timeout=3)
        cursor = conn.cursor()
        totais = obter_totais(cursor)
    except Exception as e:
        erro_conexao = str(e)
    finally:
        if cursor is not None:
            cursor.close()
        if conn is not None:
            conn.close()

    return render_template_string(
        HTML_TEMPLATE,
        clientes=totais["clientes"],
        pedidos=totais["pedidos"],
        itens=totais["itens"],
        pagamentos=totais["pagamentos"],
        erro_conexao=erro_conexao
    )

@app.route('/gerar', methods=['POST'])
def gerar():
    data = request.json or {}
    qtd_clientes = max(0, int(data.get('clientes', 0) or 0))
    qtd_pedidos = max(0, int(data.get('pedidos', 0) or 0))
    qtd_itens_extra = max(0, int(data.get('itens', 0) or 0))
    qtd_pagamentos_extra = max(0, int(data.get('pagamentos', 0) or 0))
    pedidos_preview = []

    conn = None
    cursor = None
    try:
        conn = pyodbc.connect(CONN_STR, timeout=5)
        cursor = conn.cursor()

        # 1. Inserir Clientes
        if qtd_clientes > 0:
            fake.unique.clear()
            novos_clientes = []
            for _ in range(qtd_clientes):
                nome = fake.name()
                cpf = fake.cpf()
                email = fake.unique.email()
                telefone = f"({random.randint(11, 99)}) 9{random.randint(1000, 9999)}-{random.randint(1000, 9999)}"
                cidade = fake.city()[:100]
                novos_clientes.append((nome, cpf, email, telefone, cidade))

            cursor.executemany(
                "INSERT INTO Clientes (Nome, CPF, Email, Telefone, Cidade) VALUES (?, ?, ?, ?, ?)",
                novos_clientes
            )

        cursor.execute("SELECT ID_Cliente FROM Clientes")
        todos_ids_clientes = [row[0] for row in cursor.fetchall()]

        cursor.execute("SELECT ID_Produto FROM Produtos")
        produtos_db = [row[0] for row in cursor.fetchall()]

        if (qtd_pedidos > 0 or qtd_itens_extra > 0 or qtd_pagamentos_extra > 0) and not todos_ids_clientes:
            conn.rollback()
            return jsonify({"status": "erro", "mensagem": "A tabela Clientes está vazia no banco SQL Server!"})

        if (qtd_pedidos > 0 or qtd_itens_extra > 0) and not produtos_db:
            conn.rollback()
            return jsonify({"status": "erro", "mensagem": "A tabela Produtos está vazia no seu banco SQL Server!"})

        status_pedido_opcoes = ['Concluído', 'Pendente', 'Cancelado', 'Em Processamento']
        formas_pagamento = ['Dinheiro', 'Pix', 'Crédito', 'Débito']

        # 2. Inserir Pedidos
        for _ in range(qtd_pedidos):
            id_cliente = random.choice(todos_ids_clientes)
            id_func = random.choice(IDS_FUNCIONARIOS_VALIDOS)
            status_ped = random.choices(status_pedido_opcoes, weights=[75, 10, 5, 10])[0]

            qtd_itens = random.randint(1, 3)
            produtos_escolhidos = random.sample(produtos_db, min(qtd_itens, len(produtos_db)))

            valor_total = 0.0
            itens_temp = []
            for id_prod in produtos_escolhidos:
                q = random.randint(1, 3)
                p = round(random.uniform(50.0, 1200.0), 2)
                sub = round(q * p, 2)
                valor_total += sub
                comissao = min(round(sub * 0.05, 2), 999.99)
                itens_temp.append((q, p, comissao, id_prod))

            valor_total = round(valor_total, 2)

            cursor.execute(
                "INSERT INTO Pedidos (Status, Valor, ID_Cliente, ID_Funcionarios) OUTPUT INSERTED.ID_Pedidos VALUES (?, ?, ?, ?)",
                (status_ped, valor_total, id_cliente, id_func)
            )
            id_ped_gerado = cursor.fetchone()[0]

            for q, p, com, id_prod in itens_temp:
                cursor.execute(
                    "INSERT INTO ItemPedido (Quantidade_item, preco, comissao_gerada, ID_Produto, ID_Pedidos) VALUES (?, ?, ?, ?, ?)",
                    (q, p, com, id_prod, id_ped_gerado)
                )

            forma_pgto_str = "Sem pagamento (Cancelado)"
            if status_ped != 'Cancelado':
                forma_pgto = random.choices(formas_pagamento, weights=[10, 45, 30, 15])[0]
                status_pgto = 'Aprovado' if status_ped in ['Concluído', 'Em Processamento'] else 'Aguardando'
                forma_pgto_str = f"{forma_pgto} ({status_pgto})"
                cursor.execute(
                    "INSERT INTO Pagamento (Forma_pagamento, Valor, status, ID_Pedidos) VALUES (?, ?, ?, ?)",
                    (forma_pgto, valor_total, status_pgto, id_ped_gerado)
                )

            if len(pedidos_preview) < 8:
                pedidos_preview.append({
                    "id": id_ped_gerado,
                    "status": status_ped,
                    "valor": valor_total,
                    "pagamento": forma_pgto_str
                })

        cursor.execute("SELECT ID_Pedidos, Valor, Status FROM Pedidos")
        pedidos_db = cursor.fetchall()

        # 3. Inserir ItensPedido adicionais
        if qtd_itens_extra > 0:
            if not pedidos_db:
                conn.rollback()
                return jsonify({"status": "erro", "mensagem": "Não há Pedidos no banco para vincular ItemPedido!"})
            for _ in range(qtd_itens_extra):
                id_ped_alvo = random.choice(pedidos_db)[0]
                id_prod = random.choice(produtos_db)
                q = random.randint(1, 3)
                p = round(random.uniform(50.0, 1200.0), 2)
                sub = round(q * p, 2)
                comissao = min(round(sub * 0.05, 2), 999.99)
                cursor.execute(
                    "INSERT INTO ItemPedido (Quantidade_item, preco, comissao_gerada, ID_Produto, ID_Pedidos) VALUES (?, ?, ?, ?, ?)",
                    (q, p, comissao, id_prod, id_ped_alvo)
                )

        # 4. Inserir Pagamento adicionais
        if qtd_pagamentos_extra > 0:
            if not pedidos_db:
                conn.rollback()
                return jsonify({"status": "erro", "mensagem": "Não há Pedidos no banco para vincular Pagamento!"})
            for _ in range(qtd_pagamentos_extra):
                ped_row = random.choice(pedidos_db)
                id_ped_alvo = ped_row[0]
                val_ped = float(ped_row[1]) if ped_row[1] is not None else round(random.uniform(50.0, 1200.0), 2)
                st_ped = ped_row[2]
                forma_pgto = random.choices(formas_pagamento, weights=[10, 45, 30, 15])[0]
                status_pgto = 'Aprovado' if st_ped in ['Concluído', 'Em Processamento'] else 'Aguardando'
                cursor.execute(
                    "INSERT INTO Pagamento (Forma_pagamento, Valor, status, ID_Pedidos) VALUES (?, ?, ?, ?)",
                    (forma_pgto, round(val_ped, 2), status_pgto, id_ped_alvo)
                )

        conn.commit()
        totais = obter_totais(cursor)

        return jsonify({
            "status": "sucesso",
            "mensagem": (
                f"Carga realizada no SQL Server! {qtd_clientes} clientes, {qtd_pedidos} pedidos, "
                f"{qtd_itens_extra} itens e {qtd_pagamentos_extra} pagamentos processados."
            ),
            "totais": totais,
            "preview_pedidos": pedidos_preview
        })

    except Exception as e:
        if conn is not None:
            try:
                conn.rollback()
            except Exception:
                pass
        return jsonify({"status": "erro", "mensagem": str(e)})
    finally:
        if cursor is not None:
            cursor.close()
        if conn is not None:
            conn.close()

if __name__ == '__main__':
    app.run(debug=True)