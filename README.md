# Claude Code Hazır Kurulum Paketi

Windows'ta Claude Code'u kurup, Türkçe ve öğretmen ruhlu bir başlangıç yapılandırmasıyla hazır hale getiren paket. Yeni başlayanlar için; özellikle hukukçular ve avukatlar düşünülerek hazırlandı.

Bu sistem donmuş bir kopya değil; başlangıçta hazır bir yöntemle gelir, sonra kullanıcının kendi tarzına göre değişir, ona ait bir dünyaya dönüşür.

## 1. Temel kurulum (herkes için)

PowerShell'i aç (Başlat menüsüne `PowerShell` yaz), şu tek satırı yapıştırıp Enter'a bas:

```
irm https://raw.githubusercontent.com/halitcengizuzuner/cc-kurulum/main/kur.ps1 | iex
```

Ne yapar?

1. **Claude Code'u kurar** (kurulu değilse; Anthropic'in resmî kurulum komutunu çağırır).
2. **`~/.claude` klasörüne** yazar:
   - `CLAUDE.md`, Türkçe çalışma kuralları (öğretmen + adaptasyon ruhu; düzenlenebilir)
   - `settings.json`, makul ayar (`effortLevel: high`)
   - `commands/`, 6 karakter:
     - `/egitmen` neyi nasıl kullanacağını adım adım öğretir
     - `/evrim` sistemi sana göre evriltir, yeni karakter ekler
     - `/hukuk` mevzuat, içtihat ve dilekçe işleri
     - `/yazar` yazı, resmî yazı, dilekçe metni
     - `/ogren` bir konuyu sıfırdan öğrenme
     - `/duzenle` dağınık dosyaları toparlama
3. **Masaüstünde** `claude-calisma` adında bir çalışma klasörü oluşturur.

İlk açılışta Claude'a `/egitmen` yazarak başla.

## 2. Hukuk araçları (avukatlar için ek adım)

`/hukuk` karakterinin mahkeme kararlarına ve mevzuata doğrudan erişmesi için:

```
irm https://raw.githubusercontent.com/halitcengizuzuner/cc-kurulum/main/hukuk-araclari-kur.ps1 | iex
```

Ne yapar? `uv` (araç yöneticisi) kurar, ardından `yargi-mcp` ve `mevzuat-mcp` sunucularını Claude Code'a ekler. İlk seferde Python indirileceği için birkaç dakika sürebilir.

## Otomatik olmayan tek şey

Hesap girişi. Betik bittikten sonra Claude Code'u ilk açtığında, kendi Pro hesabınla tarayıcıdan giriş yaparsın (güvenlik gereği bu adım elle yapılır).

## İçindekiler

- `kur.ps1`, temel kurulum betiği (içerik base64 gömülü, ek indirme gerektirmez)
- `hukuk-araclari-kur.ps1`, hukuk araçları (uv + MCP sunucuları)
- `paket/`, betiğin yazdığı dosyaların okunabilir kaynak hâli
- `uret.py`, `paket/` içeriğinden `kur.ps1` üretici

## Geliştirme notu

İçerik `paket/` klasöründe düzenlenir. Değişiklikten sonra:

```
python3 uret.py
```

`kur.ps1`'i yeniden üretir ve base64 round-trip doğrular. `kur.ps1` elle düzenlenmez.
