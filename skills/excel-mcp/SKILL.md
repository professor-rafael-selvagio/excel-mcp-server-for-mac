---
name: excel-mcp
description: >
  Automação de planilhas Excel (.xlsx) no macOS usando o servidor MCP excel-mcp-server.
  Use ao criar, ler, editar, formatar, validar ou analisar arquivos Excel, planilhas,
  abas, intervalos, fórmulas, tabelas, gráficos ou dashboards.
  Triggers: Excel, planilha, spreadsheet, workbook, xlsx, tabela, fórmula, gráfico.
---

# Excel MCP Skill (macOS)

Guia prático para operar planilhas `.xlsx` usando as ferramentas do servidor MCP `excel-mcp` (`excel-mcp-server` via `uvx`).

## Antes de editar uma planilha existente

1. **Inspecione primeiro:** Sempre liste os metadados do arquivo, os nomes das abas (`sheets`) e o intervalo utilizado (`used range`) antes de escrever ou alterar células.
2. **Use caminhos absolutos:** Sempre passe o caminho completo (absoluto) do arquivo `.xlsx` nas chamadas às ferramentas `excel-mcp`.
3. **Preserve o que já existe:** Não sobrescreva dados nem apague formatações existentes, a menos que o usuário peça explicitamente.

## Fórmulas e cálculos

- **Prefira fórmulas a valores estáticos:** Sempre que houver totais, médias, contagens ou buscas, escreva fórmulas reais do Excel em vez de calcular e gravar apenas o número final.
- **Use nomes de funções em inglês (padrão OOXML):** Exemplos: `SUM`, `AVERAGE`, `COUNT`, `COUNTA`, `IF`, `SUMIFS`, `COUNTIFS`, `XLOOKUP`, `VLOOKUP`, `INDEX`, `MATCH`. O Excel localiza automaticamente para o idioma do usuário ao abrir o arquivo.

## Formatação e apresentação

- Aplique estilo claro nos cabeçalhos (negrito, cor de preenchimento contrastante, alinhamento adequado).
- Use formatos numéricos apropriados: moeda (ex.: `R$ #,##0.00` ou `$#,##0.00`), percentual (`0.0%`), datas (`yyyy-mm-dd` ou `dd/mm/yyyy`).
- Adicione bordas sutis em tabelas e ajuste a largura das colunas para evitar células exibindo `#####`.

## Segurança e confirmações

- **Confirme antes de ações destrutivas:** Antes de excluir abas, limpar intervalos grandes ou sobrescrever dados existentes, confirme com o usuário se a intenção não estiver 100% explícita.

## Edição ao vivo no macOS (Excel aberto via AppleScript)

O servidor MCP `excel-mcp` edita arquivos `.xlsx` diretamente no disco (via `openpyxl`). Quando o arquivo já estiver aberto no Microsoft Excel do macOS, siga este fluxo para evitar conflitos e para que o usuário veja as alterações imediatamente sem fechar e reabrir o Excel:

1. **Detecção automática:** Antes de editar um arquivo `.xlsx` existente, verifique quais pastas de trabalho estão abertas no Excel (`BypassSandbox: true` para AppleEvents):
   ```bash
   osascript -e 'tell application "Microsoft Excel" to get name of every workbook'
   ```
2. **Quando usar edição ao vivo (AppleScript / `osascript`):**
   - Se o workbook de destino já estiver aberto no Excel — ou se o usuário pedir para alterar o Excel aberto sem fechar/reabrir — aplique valores (`set value of range`), fórmulas (`set formula of range`), preenchimentos (`interior object`), bordas (`get border ... which border ...`), `autofit`, `save wb` e `activate` diretamente via AppleScript (`osascript` com `BypassSandbox: true`).
3. **Quando usar o servidor MCP (`excel-mcp`):**
   - Para criar arquivos novos, editar arquivos fechados no disco ou executar operações estruturais avançadas (PivotTables, gráficos, slicers, importação/exportação CSV, formatação condicional complexa, `goal_seek`, `trace_formula`).
   - Se uma operação avançada via MCP precisar ser feita em um arquivo que está aberto no Excel, avise o usuário para salvar e fechar o arquivo antes (ou reabri-lo depois).
4. **Abrir no Excel:** Após criar ou editar um arquivo no disco via MCP, você pode abri-lo diretamente no Microsoft Excel para visualização ou recálculo das fórmulas com:
   ```bash
   open -a "Microsoft Excel" "/caminho/absoluto/para/arquivo.xlsx"
   ```
