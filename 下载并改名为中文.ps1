# 一键下载六本并改回中文文件名
# 用法：右键「使用 PowerShell 运行」，或在 PowerShell 里执行  .\下载并改名为中文.ps1
# GitHub 的附件名不支持中文（会被过滤成 default.pdf），所以下载名是拼音，这个脚本负责改回中文。

$ErrorActionPreference = "Stop"
$base = "https://github.com/woll-lood/mlm-classics-ocr/releases/download/v1.0"
$outDir = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }

$map = [ordered]@{
    "gongchandangxuanyan-2018-ocr.pdf"           = "马克思恩格斯《共产党宣言》(2018年版·可复制文字层).pdf"
    "kongxiangdao-kexue-defazhan-2018-ocr.pdf"   = "恩格斯《社会主义从空想到科学的发展》(2018年版·可复制文字层).pdf"
    "jiating-siyouzhi-guojiadeqiyuan-2018-ocr.pdf" = "恩格斯《家庭、私有制和国家的起源》(2018年版·可复制文字层).pdf"
    "diguozhuyi-zuigaofazhan-2020-ocr.pdf"       = "列宁《帝国主义是资本主义的最高阶段》(2020年版·可复制文字层).pdf"
    "guojia-yu-geming-2020-ocr.pdf"              = "列宁《国家与革命》(2020年版·可复制文字层).pdf"
    "zenmeban-2018-ocr.pdf"                      = "列宁《怎么办？》(2018年版·可复制文字层).pdf"
}

foreach ($k in $map.Keys) {
    $target = Join-Path $outDir $map[$k]
    if (Test-Path $target) { Write-Host "跳过（已存在）：$($map[$k])"; continue }
    $url = "$base/$k"
    Write-Host "下载：$k"
    if (Get-Command curl.exe -ErrorAction SilentlyContinue) {
        & curl.exe -L --fail --retry 3 -o $target $url
    } else {
        Invoke-WebRequest -Uri $url -OutFile $target -UseBasicParsing
    }
    if (Test-Path $target) { Write-Host "  完成：$($map[$k])" }
}

Write-Host ""
Write-Host "全部完成，文件在：$outDir"
Write-Host "校验 SHA-256：Get-FileHash *.pdf -Algorithm SHA256  （对照 CHECKSUMS.txt）"
