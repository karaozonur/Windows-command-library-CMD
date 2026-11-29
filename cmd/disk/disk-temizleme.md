# Windows Disk Temizleme

## Açıklama
Windows Disk Temizleme aracını daha önce kaydedilmiş temizlik seçenekleriyle çalıştırır.

## Komut
```cmd
cleanmgr /sagerun:1
```

## Ön hazırlık
Temizlenecek alanları seçmek ve ayarları `1` kimliğiyle kaydetmek için:
```cmd
cleanmgr /sageset:1
```

## Kullanım
1. `cleanmgr /sageset:1` komutunu çalıştırın.
2. Açılan pencereden temizlenecek alanları seçin.
3. Ayarları kaydedin.
4. `cleanmgr /sagerun:1` komutunu çalıştırın.

## Gereksinimler
- Yönetici yetkisi: Seçilen alanlara bağlı olarak gerekebilir.
- İşletim sistemi: Windows 10 / Windows 11

## Dikkat
`/sagerun:1`, yalnızca daha önce `/sageset:1` ile kaydedilmiş seçimleri uygular. İlk kullanımda ön ayar yapılmalıdır.
