# Como publicar o Dashboard do PCA

Há dois caminhos, e eles se complementam:

- **A. GitHub Pages:** grátis e sem instalar nada. Bom para testar e mostrar à equipe, e pode até ser o endereço definitivo.
- **B. Servidor do site da prefeitura:** a equipe de TI copia a pasta para o servidor, ou encaixa o painel numa página por iframe.

---

## A. GitHub Pages, passo a passo (só pelo navegador)

### 1. Criar o repositório
1. Entre em https://github.com e faça login. Se for a primeira vez, crie a conta.
   *Dica:* se a prefeitura tiver uma organização no GitHub, crie o repositório lá, e não na conta pessoal.
2. Clique no **+** (canto superior direito) → **New repository**.
3. Preencha:
   - **Repository name:** `pca-dashboard`
   - Marque **Public**. O GitHub Pages gratuito exige repositório público, e os dados do PCA já são públicos.
   - Deixe as outras opções como estão.
4. Clique em **Create repository**.

### 2. Enviar os arquivos
1. Na página do repositório recém-criado, clique no link **uploading an existing file**, ou em **Add file → Upload files**.
2. Abra a pasta `pca-dashboard` no Windows Explorer, selecione **tudo o que está dentro dela** (Ctrl+A) e arraste para a página do GitHub.
   - Confira se as pastas `dados` e `vendor` aparecem na lista. O Chrome e o Edge enviam pastas ao arrastar.
3. Embaixo, em *Commit changes*, escreva algo como "Primeira versão do dashboard" e clique em **Commit changes**.

### 3. Ligar o GitHub Pages
1. No repositório, vá em **Settings** → menu lateral **Pages**.
2. Em **Build and deployment → Source**, escolha **Deploy from a branch**.
3. Em **Branch**, escolha **main** e a pasta **/ (root)** → **Save**.
4. Espere de 1 a 2 minutos e recarregue a página. Aparece o endereço do site:
   `https://SEU-USUARIO.github.io/pca-dashboard/`

Pronto: quem abrir esse endereço já vê o PCA 2026 e 2027.

### 4. Atualizar depois
- **Dados novos:** gere o `pca.json` (veja "Atualizar os dados" no README). No GitHub, abra a pasta `dados` → **Add file → Upload files** → arraste o `pca.json` novo → **Commit changes**. O site atualiza em 1 a 2 minutos.
- **Painel novo** (outra versão do `index.html`): mesmo processo, na raiz do repositório.

---

## B. No site da prefeitura

### Opção B1: copiar a pasta para o servidor (recomendado para o endereço oficial)
Entregue à TI a pasta `pca-dashboard` inteira, ou o arquivo `.zip`. Ela deve ser publicada como está, por exemplo em:
`https://patobranco.pr.gov.br/transparencia/pca/`

Requisitos do servidor: **nenhum**, além de servir arquivos estáticos (Apache, Nginx, IIS ou outro). Os arquivos `.mjs` precisam ir com o tipo `application/javascript`. A maioria dos servidores já faz isso; se o painel não carregar PDFs, é o primeiro ponto a verificar.

### Opção B2: encaixar numa página existente (iframe)
Se o site usa um gerenciador de conteúdo e só permite colar HTML numa página, use um iframe apontando para onde o painel estiver publicado: no GitHub Pages ou no servidor (B1). O arquivo `exemplo-iframe.html` mostra o resultado:

```html
<iframe src="https://SEU-USUARIO.github.io/pca-dashboard/?embed=1"
  title="Painel do Plano de Contratações Anual"
  style="width:100%;height:90vh;min-height:600px;border:1px solid #ddd;border-radius:8px"
  allow="clipboard-write" loading="lazy"></iframe>
<p><a href="https://SEU-USUARIO.github.io/pca-dashboard/" target="_blank">Abrir o painel em tela cheia</a></p>
```

- O `?embed=1` esconde o cabeçalho do painel (a página da prefeitura já tem o seu) e usa o tema claro.
- O painel rola por dentro do quadro. O código não usa `<script>`, então funciona mesmo em gerenciadores de conteúdo que removem scripts.

### Opção B3: só um link
O mais simples: um botão ou link no Portal da Transparência apontando para o endereço do painel.

---

## Checklist antes de divulgar
- [ ] Abrir o endereço publicado e conferir se aparecem os anos certos, com os totais iguais aos do PDF.
- [ ] Testar no celular.
- [ ] Conferir com o setor responsável os pontos que a importação apontou no PCA 2026: item 347 ausente, item 137 com valor "R$ 8.000,000,00" e item 119 com valor em formato irregular.
- [ ] Combinar quem atualiza o `dados/pca.json` quando sair um PCA novo ou uma revisão.
