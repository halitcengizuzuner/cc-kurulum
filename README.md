# Claude Code Hazır Kurulum Paketi

Windows'ta Claude Code'u kurup, sade bir Türkçe başlangıç yapılandırmasıyla hazır hale getiren betik. Yeni başlayanlar için hazırlandı.

## Kullanım

PowerShell'i aç (Başlat menüsüne `PowerShell` yaz), şu tek satırı yapıştırıp Enter'a bas:

```
irm https://raw.githubusercontent.com/halitcengizuzuner/cc-kurulum/main/kur.ps1 | iex
```

## Betik ne yapar?

1. **Claude Code'u kurar** (kurulu değilse; Anthropic'in resmî kurulum komutunu çağırır).
2. **`~/.claude` klasörüne** sade bir başlangıç yapılandırması yazar:
   - `CLAUDE.md`, Türkçe çalışma kuralları (düzenlenebilir)
   - `settings.json`, makul ayar (`effortLevel: high`)
   - `commands/`, 3 örnek karakter: `/yazar`, `/ogren`, `/duzenle`
3. **Masaüstünde** `claude-calisma` adında bir çalışma klasörü oluşturur.

## Otomatik olmayan tek şey

Hesap girişi. Betik bittikten sonra Claude Code'u ilk açtığında, kendi Pro hesabınla tarayıcıdan giriş yaparsın (güvenlik gereği bu adım elle yapılır).

## İçindekiler

- `kur.ps1`, kurulum betiği (yapılandırma içine gömülüdür, ek indirme gerektirmez)
- `paket/`, betiğin yazdığı dosyaların okunabilir kaynak hâli
