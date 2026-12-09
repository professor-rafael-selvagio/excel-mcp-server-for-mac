# Excel MCP Plugin para Google Antigravity (macOS)

Plugin do **Google Antigravity** para automação completa de planilhas Excel (`.xlsx`) no **macOS**, criado como alternativa cross-platform à extensão `sbroenne.excel-mcp` do VS Code (que depende de COM API exclusiva de Windows).

Combina o servidor MCP [`excel-mcp-server`](https://github.com/haris-musa/excel-mcp-server) (via `uvx`) com uma skill dedicada que inclui **edição ao vivo via AppleScript** para planilhas já abertas no Microsoft Excel do macOS.

## Funcionalidades

- **47 ferramentas MCP** via `excel-mcp-server`:
  - Criar, inspecionar e listar arquivos `.xlsx` e abas.
  - Ler, escrever, copiar, limpar, ordenar e transformar intervalos.
  - Inserir fórmulas reais do Excel (OOXML em inglês), rastrear dependências (`trace_formula`) e usar Atingir Meta (`goal_seek`).
  - Formatação completa, formatação condicional e validação de dados (listas suspensas, intervalos).
  - Tabelas estruturadas, gráficos, minigráficos (Sparklines), Tabelas Dinâmicas (PivotTables), Slicers, imagens e leitura de VBA.
  - Importação e exportação de CSV.
- **Edição ao vivo no macOS (AppleScript):**
  - Quando a planilha já está aberta no Microsoft Excel, o agente aplica valores, fórmulas, cores, bordas e `autofit` diretamente na janela aberta e salva automaticamente — sem precisar fechar e reabrir o Excel.

## Pré-requisitos

- **macOS**
- [`uv` / `uvx`](https://docs.astral.sh/uv/) instalado e disponível no `PATH`
- **Microsoft Excel para Mac** (opcional, necessário apenas para visualização/edição ao vivo via AppleScript)

## Instalação rápida

```bash
git clone https://github.com/professor-rafael-selvagio/excel-mcp-server-for-mac.git
cd excel-mcp-server-for-mac
chmod +x install.sh
./install.sh
```

O script copia o plugin para `~/.gemini/config/plugins/excel/`. Ele será carregado automaticamente pelo Antigravity.

## Estrutura do repositório

```text
.
├── plugin.json                 # Manifesto do plugin Antigravity
├── mcp_config.json             # Configuração do servidor MCP (uvx excel-mcp-server stdio)
├── install.sh                  # Script de instalação local no Antigravity
├── assets/
│   └── logo.svg                # Ícone do plugin
├── skills/
│   └── excel-mcp/
│       └── SKILL.md            # Instruções do agente + fluxo ao vivo via AppleScript
└── examples/
    └── tabela_3x3.xlsx         # Planilha de exemplo gerada com o plugin
```

## Exemplos de uso

- *"Crie uma planilha `ControleVendas.xlsx` com tabela de vendas, fórmulas de total e gráfico"*
- *"Adicione uma coluna calculada multiplicando Preço × Quantidade no Excel aberto, sem fechar e reabrir"*
- *"Coloque as linhas 2 e 4 com fundo verde claro, linha 3 amarelo e borda de 2px em tudo"*

Consulte o arquivo de exemplo em [`examples/tabela_3x3.xlsx`](examples/tabela_3x3.xlsx).

## Licença

MIT — veja [LICENSE](LICENSE).
