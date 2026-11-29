# Windows İmajını Onarma

## Açıklama
Windows bileşen deposunu kontrol eder ve bozulma varsa onarmaya çalışır.

## Komutlar
Önce hızlı durum kontrolü:
```cmd
DISM /Online /Cleanup-Image /CheckHealth
```

Ayrıntılı tarama:
```cmd
DISM /Online /Cleanup-Image /ScanHealth
```

Onarım:
```cmd
DISM /Online /Cleanup-Image /RestoreHealth
```

## Kullanım
Komutları sırasıyla yönetici CMD penceresinde çalıştırın. Onarım sırasında internet bağlantısı gerekebilir.

## Gereksinimler
- Yönetici yetkisi: Evet.
- İşletim sistemi: Windows 10 / Windows 11

## Dikkat
İşlemler uzun sürebilir. Tamamlanmadan bilgisayarı kapatmayın.
