# Kullanıcı Geçici Dosyalarını Temizleme

## Açıklama
Kullanıcının TEMP klasöründeki dosya ve klasörleri silmeyi dener.

## Komut
```cmd
del /q /f /s "%TEMP%\*"
```

## Kullanım
CMD penceresine komutu girin. Kullanımda olan veya erişim izni bulunmayan dosyalar silinmeyebilir.

## Gereksinimler
- Yönetici yetkisi: Genellikle hayır.
- İşletim sistemi: Windows 10 / Windows 11

## Dikkat
Bu komut yalnızca geçici dosyaları hedefler; yine de açık uygulamaları kapatın ve komutun hedef yolunu kontrol edin. Geri dönüşüm kutusuna taşımaz.
