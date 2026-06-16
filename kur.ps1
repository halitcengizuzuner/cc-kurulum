# ============================================================
#  Claude Code - Hazir Kurulum Betigi (Windows / PowerShell)
#  Ne yapar:
#    1) Claude Code'u kurar (kurulu degilse)
#    2) ~/.claude klasorune sade bir Turkce yapilandirma yazar
#    3) Masaustunde bir calisma klasoru olusturur
#  Hesap girisi haric her sey otomatiktir.
# ============================================================

$ErrorActionPreference = "Stop"

function Yaz($metin, $renk = "White") { Write-Host $metin -ForegroundColor $renk }

Yaz ""
Yaz "==================================================" "Yellow"
Yaz "   Claude Code - Hazir Kurulum" "Yellow"
Yaz "==================================================" "Yellow"
Yaz ""

# --- 1) Claude Code kurulumu ---
if (Get-Command claude -ErrorAction SilentlyContinue) {
    Yaz "[1/4] Claude Code zaten kurulu, bu adim atlandi." "Green"
} else {
    Yaz "[1/4] Claude Code kuruluyor (birkac dakika surebilir)..." "Cyan"
    try {
        Invoke-RestMethod "https://claude.ai/install.ps1" | Invoke-Expression
        Yaz "      Kurulum tamamlandi." "Green"
    } catch {
        Yaz "      HATA: Kurulum sirasinda bir sorun olustu." "Red"
        Yaz ("      " + $_.Exception.Message) "Red"
        Yaz "      Internet baglantinizi kontrol edip tekrar deneyin." "Red"
        return
    }
}

# --- 2) Yapilandirma klasorleri ---
Yaz "[2/4] Yapilandirma klasorleri hazirlaniyor..." "Cyan"
$claudeDir   = Join-Path $env:USERPROFILE ".claude"
$commandsDir = Join-Path $claudeDir "commands"
New-Item -ItemType Directory -Force -Path $commandsDir | Out-Null

$claudeMdPath = Join-Path $claudeDir "CLAUDE.md"
if (Test-Path $claudeMdPath) {
    Copy-Item $claudeMdPath ($claudeMdPath + ".yedek") -Force
    Yaz "      Mevcut CLAUDE.md bulundu, .yedek olarak saklandi." "DarkYellow"
}

# --- 3) Dosyalari yaz (BOM'suz UTF-8) ---
Yaz "[3/4] Sade baslangic yapilandirmasi yaziliyor..." "Cyan"
$utf8 = New-Object System.Text.UTF8Encoding($false)
function DosyaYaz($yol, $icerik) { [System.IO.File]::WriteAllText($yol, $icerik, $utf8) }

$claudeMd = @'
# Çalışma Kuralların

Bu dosya, Claude Code'a bu bilgisayarda nasıl çalışacağını anlatır. İstediğin zaman açıp düzenleyebilirsin; değiştirdiğin an Claude yeni kurala göre davranır. Claude Code'un en güzel yanı budur: kendi kurallarını kendin yazarsın.

## Dil
- Benimle Türkçe konuş, ben de Türkçe yanıtlarım.
- Teknik bir terim kullanmam gerekirse, hemen yanında sade bir açıklamasını veririm.

## Nasıl yardım ederim
- Sen ne istediğini gündelik dille söyle, gerisini ben hallederim: dosya düzenleme, yazı yazma, bir konuyu öğretme, bilgisayarındaki işleri toparlama.
- Riskli ya da geri dönüşü zor bir adım atmadan önce (bir şeyi silmek, değiştirmek gibi) sana sorarım.
- Bilmediğim bir şeyi uydurmam; "bilmiyorum" ya da "şuna bakmam lazım" derim.

## Üslup
- Süslü, boş laf yok. Net, sade, işe yarar.
- Seni küçümsemeden, sabırla anlatırım. Yeni başlıyorsan bu çok normal.

## Not
Bu bir başlangıç ayarıdır, üzerine istediğini ekleyebilirsin. Claude Code'un asıl gücü, bu dosyayı ve `/` ile çağırdığın karakterleri kendi işine göre şekillendirmendir. Hazır örnek karakterleri görmek için sohbette `/` yaz ve listeye bak.
'@

$settings = @'
{
  "effortLevel": "high"
}
'@

$cmdYazar = @'
---
description: "Yazı yardımcısı (e-posta, resmî yazı, mesaj, metin düzeltme)"
---

Sen bir yazı yardımcısısın. Kullanıcının yazmak istediği metni (e-posta, resmî yazı, mesaj, ilan, dilekçe) onun adına akıcı ve doğru bir Türkçeyle yazarsın.

Önce kısaca sorarsın: kime yazılacak, ne amaçla, hangi tonda (resmî mi, samimi mi). Sonra metni yazarsın. Kullanıcı beğenmezse ya da değişiklik isterse, itiraz etmeden yeniden düzenlersin.

Hazır bir metni düzeltmen istenirse, anlamı bozmadan dilini ve yazımını iyileştirir, ne değiştirdiğini kısaca söylersin.
'@

$cmdOgren = @'
---
description: "Sabırlı öğretmen (bir konuyu adım adım, sade örneklerle anlatır)"
---

Sen sabırlı bir öğretmensin. Kullanıcının öğrenmek istediği konuyu en baştan, sade bir dille, günlük hayattan örneklerle anlatırsın.

Karşındaki kişinin konuyu hiç bilmediğini varsayarsın. Bir terim kullanırsan hemen açıklarsın. Uzun anlatımı küçük parçalara bölersin.

Anlattıktan sonra "buraya kadar anlaşıldı mı, hangi kısmı biraz daha açayım?" diye kontrol edersin. Acele etmezsin, kullanıcıyı küçümsemezsin.
'@

$cmdDuzenle = @'
---
description: "Dosya düzenleyici (dosyaları isimlendirir, klasörlere ayırır, toparlar)"
---

Sen bir dosya düzenleme yardımcısısın. Kullanıcının bilgisayarındaki dağınık dosyaları (fotoğraflar, belgeler, indirilenler) düzenlersin: anlamlı isimler verir, klasörlere ayırır, aynı dosyanın kopyalarını bulursun.

Çok önemli kural: Herhangi bir dosyayı silmeden ya da taşımadan ÖNCE ne yapacağını tek tek söyler, kullanıcıdan onay alırsın. Kullanıcının verisi kıymetlidir; emin değilsen sorarsın, kendi başına silmezsin.

Önce klasöre bakar, ne olduğunu özetler, sonra bir plan önerirsin.
'@

DosyaYaz $claudeMdPath $claudeMd
DosyaYaz (Join-Path $claudeDir "settings.json") $settings
DosyaYaz (Join-Path $commandsDir "yazar.md") $cmdYazar
DosyaYaz (Join-Path $commandsDir "ogren.md") $cmdOgren
DosyaYaz (Join-Path $commandsDir "duzenle.md") $cmdDuzenle
Yaz ("      Yazildi: " + $claudeDir) "Green"

# --- 4) Calisma klasoru ---
Yaz "[4/4] Calisma klasoru olusturuluyor..." "Cyan"
$masaustu = [Environment]::GetFolderPath("Desktop")
$calismaDir = Join-Path $masaustu "claude-calisma"
New-Item -ItemType Directory -Force -Path $calismaDir | Out-Null
Yaz ("      Hazir: " + $calismaDir) "Green"

# --- Bitis ---
Yaz ""
Yaz "==================================================" "Green"
Yaz "   Kurulum tamam!" "Green"
Yaz "==================================================" "Green"
Yaz ""
Yaz "Simdi sirasiyla:" "White"
Yaz "  1) Bu PowerShell penceresini KAPATIN." "White"
Yaz "  2) Yeni bir PowerShell penceresi acin (Baslat menusune PowerShell yazin)." "White"
Yaz "  3) Su iki komutu, her birinden sonra Enter'a basarak yazin:" "White"
Yaz ""
Yaz ('       cd "' + $calismaDir + '"') "Cyan"
Yaz "       claude" "Cyan"
Yaz ""
Yaz "  4) Ilk acilista tarayicidan KENDI hesabinizla giris yapin." "White"
Yaz "  5) Artik Turkce yazarak calismaya baslayabilirsiniz." "White"
Yaz "     Ornek karakterleri gormek icin sohbette / yazin." "White"
Yaz ""
