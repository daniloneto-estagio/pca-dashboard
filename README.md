# Dashboard do PCA (Plano de Contratações Anual)

Painel de transparência do Plano de Contratações Anual da Prefeitura de Pato Branco. Mostra o que a Prefeitura planeja contratar, com filtros por secretaria, categoria, tipo, modalidade, mês e valor, além de gráficos, tabela completa e comparação entre anos.

É um **site estático**: só arquivos HTML, JSON e JavaScript. Não precisa de banco de dados, PHP nem servidor especial. Funciona em qualquer hospedagem: GitHub Pages, o servidor do site da prefeitura ou uma pasta compartilhada.

## Estrutura

```
index.html              o painel completo
dados/pca.json          os dados publicados (hoje: PCA 2026 e 2027)
vendor/pdfjs/           leitor de PDF (pdf.js, Mozilla, licença Apache 2.0)
servidor.ps1            servidor local para testes no Windows
Iniciar-Dashboard.bat   abre o painel no computador com dois cliques
exemplo-iframe.html     como encaixar o painel numa página do site da prefeitura
PUBLICAR.md             passo a passo para publicar no GitHub Pages e no site da prefeitura
```

## Testar no computador

Clique duas vezes em `Iniciar-Dashboard.bat`. O navegador abre em `http://localhost:8080`, já com os dados de 2026 e 2027. Para encerrar, feche a janela preta.

## Endereços especiais

| Endereço | Para quê |
|---|---|
| `…/index.html` | Painel público. O cidadão consulta, filtra e exporta. |
| `…/index.html?admin` | Mostra o botão **Importar PDF** e as opções de administração. |
| `…/index.html?embed=1` | Sem cabeçalho e em tema claro, para colocar dentro de um iframe no site da prefeitura. Use `?embed=1&tema=escuro` para o tema escuro. |
| `…/index.html#ano=2027&sec=…` | Link que já abre com filtros aplicados. Use o menu ⋯ → *Copiar link desta consulta*. |

## Atualizar os dados (quando sair um PCA novo)

1. Abra o painel com `?admin`, por exemplo `http://localhost:8080/?admin`.
2. Clique em **Importar PDF** e escolha o PDF do novo PCA. Confira o resumo da importação: quantidade de itens, total e avisos.
3. Menu **⋯ → Exportar base de dados (JSON) para publicação**. Isso baixa um `pca.json` com todos os anos carregados.
4. Substitua o arquivo `dados/pca.json` no site (no GitHub: *Add file → Upload files*).

O PDF é lido no próprio navegador e não é enviado a nenhum servidor.

## Regras de leitura do PDF

- As colunas são localizadas pelo cabeçalho de cada arquivo, então pequenas mudanças de layout entre anos não quebram a leitura.
- Toda importação confere automaticamente: numeração sem lacunas, um valor por item, células sem texto de outra linha. Qualquer problema aparece num aviso.
- Itens com **"Receita"** no valor (outorgas, permissões de uso e leilões) aparecem como receita e não entram no total de despesa.
- Nomes de secretaria são padronizados. Um item pedido por mais de uma secretaria conta para cada uma no gráfico por secretaria; o total geral não soma o item duas vezes.
- Meses com erro de digitação ("Outrubro", "Nobembro", "set/26") são reconhecidos. Valores escritos de forma irregular, como "R$ 8.000,000,00", são lidos e aparecem num aviso.

**Limitações:** não funciona com PDF escaneado (imagem). O PDF tem que ser o modelo padrão do PCA, com as colunas Item, Registro de Preços ou Contrato, Categoria, Tipo, Produto/Serviço, Justificativa, unid., Requisitante, Valor Total, Data Desejada e Renovação.

## Personalizar

No início do script do `index.html`:
- `CONFIG`: nome do órgão e títulos.
- `SECRETARIAS`: lista de secretarias e como reconhecê-las. Se a prefeitura criar uma secretaria nova, adicione uma linha aqui.
