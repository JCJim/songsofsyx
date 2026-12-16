$cultura = [System.Globalization.CultureInfo]::InvariantCulture
$arquivos = Get-ChildItem -Path "*.txt"

foreach ($arquivo in $arquivos) {
    $conteudo = Get-Content $arquivo.FullName -Raw

    # 1. Produção geral e Refinarias (Fazendas, Oficinas) -> Multiplica por 2x
    $conteudo = [regex]::Replace($conteudo, '(?<=OUT:\s*\{\s*[A-Z_]+:\s*)([\d.]+)', { 
        param($match) 
        $valor = [double]::Parse($match.Groups[1].Value, $cultura)
        return ($valor * 2).ToString($cultura)
    })

    # 2. Rendimento direto das Minas (YEILD_WORKER_DAILY) -> Multiplica por 4x
    $conteudo = [regex]::Replace($conteudo, '(?<=YEILD_WORKER_DAILY:\s*)([\d.]+)', { 
        param($match) 
        $valor = [double]::Parse($match.Groups[1].Value, $cultura)
        return ($valor * 4).ToString($cultura)
    })

    # 3. Sub-tags de jogador (Pastos, Ferreiros, Alfaiates) -> Multiplica por 2x
    $conteudo = [regex]::Replace($conteudo, '(?<=PLAYER:\s*)([\d.]+)', { 
        param($match) 
        $valor = [double]::Parse($match.Groups[1].Value, $cultura)
        return ($valor * 2).ToString($cultura)
    })

    Set-Content -Path $arquivo.FullName -Value $conteudo
}

Write-Host "Rebalanceamento concluido: Minas 4x, Industria e Agricultura 2x."