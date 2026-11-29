
# Windows Disk Temizleme

## Komut

```cmd
cmd.exe /c "cleanmgr /sagerun:1"
```

## Açıklama

Windows Disk Temizleme aracını daha önce kaydedilmiş temizlik ayarlarıyla çalıştırır.

## Ön Hazırlık

Öncelikle aşağıdaki komut çalıştırılarak temizlik seçenekleri belirlenmelidir.

```cmd
cleanmgr /sageset:1
```

## Kullanım

1. CMD'yi açın.
2. Temizlenecek alanları seçin.
3. Ayarları kaydedin.
4. Temizleme komutunu çalıştırın.

## Not

`/sagerun:1` parametresi, `/sageset:1` ile kaydedilen ayarları kullanır.
