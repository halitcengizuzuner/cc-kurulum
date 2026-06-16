# ============================================================
#  Hukuk Araclari Kurulumu (yargi-mcp + mevzuat-mcp)
#  Avukatlar / hukukcular icin EK adim. Claude Code zaten kurulu olmali.
#  Bu araclar kurulunca /hukuk karakteri mahkeme kararlarina ve
#  mevzuata dogrudan erisir.
#
#  NOT: Komutlar resmi kaynaktan dogrulandi (astral.sh/uv, code.claude.com).
#       Uctan uca canli Windows testi henuz yapilmadi.
# ============================================================

$ErrorActionPreference = "Stop"
function Yaz($metin, $renk = "White") { Write-Host $metin -ForegroundColor $renk }

Yaz ""
Yaz "==================================================" "Yellow"
Yaz "   Hukuk Araclari Kurulumu" "Yellow"
Yaz "==================================================" "Yellow"
Yaz ""

# --- 0) Claude Code kurulu mu ---
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Yaz "Once Claude Code kurulmali. Ana kurulum betigini calistirin:" "Red"
    Yaz "  irm https://raw.githubusercontent.com/halitcengizuzuner/cc-kurulum/main/kur.ps1 | iex" "White"
    return
}

# --- 1) uv (arac yoneticisi) ---
if (Get-Command uvx -ErrorAction SilentlyContinue) {
    Yaz "[1/3] uv zaten kurulu." "Green"
} else {
    Yaz "[1/3] uv kuruluyor (arac yoneticisi)..." "Cyan"
    try {
        Invoke-RestMethod "https://astral.sh/uv/install.ps1" | Invoke-Expression
    } catch {
        Yaz "      HATA: uv kurulamadi. Internet baglantisini kontrol edin." "Red"
        Yaz ("      " + $_.Exception.Message) "Red"
        return
    }
    # Ayni oturumda uvx erisilebilsin diye PATH'i guncelle
    $uvBin = Join-Path $env:USERPROFILE ".local\bin"
    if (Test-Path $uvBin) { $env:Path = "$uvBin;$env:Path" }
}

# --- 2) uvx erisilebilir mi ---
if (-not (Get-Command uvx -ErrorAction SilentlyContinue)) {
    Yaz "[2/3] uvx henuz bu pencerede taninmiyor." "DarkYellow"
    Yaz "      Bu PowerShell penceresini KAPATIP yeni bir pencere acin," "White"
    Yaz "      sonra bu betigi tekrar calistirin. uv kuruldu; sadece yeni" "White"
    Yaz "      pencere onu taniyacak." "White"
    return
}
Yaz "[2/3] uvx hazir." "Green"

# --- 3) MCP sunucularini Claude Code'a ekle (kullanici kapsami: her klasorde acik) ---
Yaz "[3/3] Hukuk araclari Claude Code'a ekleniyor..." "Cyan"
Yaz "      Ilk seferde Python indirilecegi icin 1-2 dakika surebilir." "DarkGray"
claude mcp add --transport stdio --scope user yargi-mcp -- uvx yargi-mcp
claude mcp add --transport stdio --scope user mevzuat-mcp -- uvx --python 3.13 --with "fastmcp==2.12.0" mevzuat-mcp

Yaz ""
Yaz "Kurulu araclar:" "White"
claude mcp list

Yaz ""
Yaz "==================================================" "Green"
Yaz "   Hukuk araclari hazir!" "Green"
Yaz "==================================================" "Green"
Yaz ""
Yaz "Claude Code'u acip  /hukuk  yazarak baslayabilirsiniz." "White"
Yaz "Takildiginiz yerde Claude'a  /egitmen  ile sorun." "White"
Yaz ""
