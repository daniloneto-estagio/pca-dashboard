# Servidor local simples para o Dashboard do PCA (somente leitura, apenas neste computador).
# Uso: clique duas vezes em "Iniciar-Dashboard.bat" ou rode:  powershell -File servidor.ps1
param([int]$Porta = 8080, [switch]$SemNavegador)

$raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
$tipos = @{
  '.html' = 'text/html; charset=utf-8'; '.js' = 'application/javascript'; '.mjs' = 'application/javascript'
  '.json' = 'application/json; charset=utf-8'; '.css' = 'text/css'; '.pdf' = 'application/pdf'
  '.png' = 'image/png'; '.svg' = 'image/svg+xml'; '.ico' = 'image/x-icon'
}

# procura uma porta livre a partir da escolhida
$listener = $null
for ($p = $Porta; $p -lt $Porta + 20; $p++) {
  try {
    $l = New-Object System.Net.HttpListener
    $l.Prefixes.Add("http://localhost:$p/")
    $l.Start(); $listener = $l; $Porta = $p; break
  } catch { }
}
if (-not $listener) { Write-Host "Nao foi possivel abrir uma porta local." -ForegroundColor Red; Read-Host "Enter para sair"; exit 1 }

$url = "http://localhost:$Porta/"
Write-Host ""
Write-Host "  Dashboard do PCA rodando em $url" -ForegroundColor Green
Write-Host "  Feche esta janela para encerrar."
Write-Host ""
if (-not $SemNavegador) { Start-Process $url }

$raizCheia = [IO.Path]::GetFullPath($raiz)
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $res = $ctx.Response
  try {
    $rel = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
    if ($rel -eq '') { $rel = 'index.html' }
    $arq = [IO.Path]::GetFullPath((Join-Path $raiz $rel))
    if ($ctx.Request.HttpMethod -ne 'GET' -or -not $arq.StartsWith($raizCheia)) {
      $res.StatusCode = 403
    } elseif (Test-Path $arq -PathType Leaf) {
      $ext = [IO.Path]::GetExtension($arq).ToLower()
      $res.ContentType = $(if ($tipos.ContainsKey($ext)) { $tipos[$ext] } else { 'application/octet-stream' })
      $res.Headers.Add('Cache-Control', 'no-cache')
      $bytes = [IO.File]::ReadAllBytes($arq)
      $res.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
      $res.StatusCode = 404
    }
  } catch { $res.StatusCode = 500 }
  $res.Close()
}
