# Windows Command Library

Windows işletim sisteminde sistem yönetimi, bakım, sorun giderme ve günlük IT işlemlerini kolaylaştırmak için hazırlanmış CMD komutları, BAT betikleri ve PowerShell örnekleri.

Bu depo; Windows bilgisayarlarda sık kullanılan işlemleri tek bir yerde toplamak, komutların ne işe yaradığını açıklamak ve tekrar kullanılabilir küçük araçlar sunmak amacıyla oluşturulmuştur.

## İçindekiler

- [Proje Hakkında](#proje-hakkında)
- [Klasör Yapısı](#klasör-yapısı)
- [CMD Komutları](#cmd-komutları)
- [BAT Dosyaları](#bat-dosyaları)
- [PowerShell](#powershell)
- [Nasıl Kullanılır?](#nasıl-kullanılır)
- [Yönetici İzni Gerektiren İşlemler](#yönetici-izni-gerektiren-işlemler)
- [Güvenlik ve Dikkat Edilmesi Gerekenler](#güvenlik-ve-dikkat-edilmesi-gerekenler)
- [Katkıda Bulunma](#katkıda-bulunma)

## Proje Hakkında

Windows Command Library, sistem yöneticileri, IT destek personelleri ve Windows komut satırını kullanmak isteyen kullanıcılar için hazırlanmış bir komut arşividir.

Depoda bulunan komutlar şu amaçlarla kullanılabilir:

- Disk ve geçici dosya temizliği
- Windows sistem dosyalarının kontrolü ve onarımı
- Ağ ve IP yapılandırmasının yönetimi
- DNS ve TCP/IP sorunlarının giderilmesi
- Bilgisayar ve sistem bilgilerinin görüntülenmesi
- Windows yönetim işlemlerinin gerçekleştirilmesi
- Olay günlüklerinin temizlenmesi
- Kullanıcı parola süresi ayarlarının değiştirilmesi

Her komutun amacı ve kullanım şekli ilgili dokümanda açıklanır.

## Klasör Yapısı

```text
Windows-Command-Library/
│
├── README.md
│
├── cmd/
│   ├── disk/
│   ├── system/
│   ├── network/
│   ├── performance/
│   └── management/
│
├── bat/
│
└── powershell/
```

**cmd/**  
CMD üzerinden doğrudan çalıştırılabilen komutların açıklamalarını içerir.

**bat/**  
Bir veya birden fazla Windows komutunu otomatik olarak çalıştıran BAT dosyalarını içerir.

**powershell/**  
PowerShell kullanılarak gerçekleştirilen sistem yönetimi ve otomasyon örneklerini içerir.

## CMD Komutları

### Disk ve Depolama

Disk yönetimi ve bakım işlemlerinde kullanılan komutlardır.

| Komut | Açıklama |
|---|---|
| `cleanmgr /sagerun:1` | Önceden kaydedilmiş Disk Temizleme ayarlarını çalıştırır. |
| `chkdsk` | Disk dosya sistemi ve disk hatalarını kontrol eder. |
| `chkdsk C: /f` | C sürücüsündeki dosya sistemi hatalarını düzeltmeye çalışır. |

`cleanmgr /sagerun:1` komutunun çalışabilmesi için önceden `cleanmgr /sageset:1` ile temizleme seçeneklerinin belirlenmiş olması gerekir.

### Sistem Bakımı

Windows sistem dosyalarının kontrolü ve onarımı için kullanılan komutlardır.

| Komut | Açıklama |
|---|---|
| `sfc /scannow` | Windows sistem dosyalarını tarar ve bozuk dosyaları onarmaya çalışır. |
| `DISM /Online /Cleanup-Image /CheckHealth` | Windows imajındaki bilinen bozulmaları kontrol eder. |
| `DISM /Online /Cleanup-Image /RestoreHealth` | Windows imajını onarmaya çalışır. |
| `systeminfo` | İşletim sistemi ve bilgisayar hakkında ayrıntılı bilgi gösterir. |

### Ağ Yönetimi

Ağ bağlantısı, IP yapılandırması ve DNS işlemlerinde kullanılır.

| Komut | Açıklama |
|---|---|
| `ipconfig /all` | Ağ bağdaştırıcılarının ayrıntılı IP bilgilerini gösterir. |
| `ipconfig /flushdns` | DNS çözümleme önbelleğini temizler. |
| `ipconfig /release` | DHCP üzerinden alınan IPv4 adresini bırakır. |
| `ipconfig /renew` | DHCP sunucusundan yeni IP adresi ister. |
| `netsh int ip reset` | TCP/IP yapılandırmasını sıfırlar. |
| `netsh winsock reset` | Winsock katalog ayarlarını sıfırlar. |
| `net use` | Ağ bağlantılarını ve paylaşımları görüntüler. |

Ağ sıfırlama işlemlerinden sonra bilgisayarın yeniden başlatılması gerekebilir.

### Sistem Yönetimi

Windows yönetim işlemlerinde kullanılan komutlardır.

| Komut | Açıklama |
|---|---|
| `hostname` | Bilgisayar adını gösterir. |
| `whoami` | Oturum açmış kullanıcıyı gösterir. |
| `tasklist` | Çalışan işlemleri listeler. |
| `taskkill /PID <PID> /F` | Belirtilen işlem kimliğine sahip işlemi zorla sonlandırır. |
| `powercfg /batteryreport` | Desteklenen sistemlerde pil raporu oluşturur. |

### Windows Olay Günlükleri

Windows Event Log kayıtları, sistemde meydana gelen olayların incelenmesinde kullanılır.

`wevtutil el` kayıtlı olay günlüklerini listeler.

`wevtutil cl <LogName>` belirtilen olay günlüğünü temizler.

Örnek:

```cmd
wevtutil cl Application
```

**Dikkat:** Olay günlüklerini temizlemek geçmiş hata ve olay kayıtlarını incelemeyi zorlaştırır. İşlem öncesinde gerekli kayıtların yedeklenmesi önerilir.

### Parola Süresi Ayarları

Yerel kullanıcı hesaplarının parola süresi politikalarını yönetmek için kullanılabilir.

Örnek:

```cmd
wmic UserAccount set PasswordExpires=False
```

Bu işlem, desteklenen sistemlerde yerel kullanıcı hesaplarının parola süresi zorunluluğunu kaldırır.

**Dikkat:** Parolanın süresiz olması güvenlik politikasını zayıflatabilir. Kurumsal güvenlik politikaları ve parola yenileme gereksinimleri dikkate alınmalıdır.

## BAT Dosyaları

BAT dosyaları, Windows komutlarının bir dosya üzerinden sıralı şekilde çalıştırılmasını sağlar.

Bir BAT dosyasını çalıştırmak için:

1. Dosyayı bilgisayarınıza indirin.
2. İçeriğini Not Defteri veya bir kod editörüyle inceleyin.
3. Gerekli izinleri kontrol edin.
4. Dosyaya çift tıklayarak çalıştırın veya CMD üzerinden başlatın.

Örnek:

```bat
@echo off
ipconfig /all
pause
```

Bu betik ağ yapılandırmasını görüntüler ve pencerenin hemen kapanmasını engeller.

### BAT Dosyalarında Dikkat Edilmesi Gerekenler

- Yönetici izni gerektiren betikler yönetici olarak çalıştırılmalıdır.
- Sistem ayarlarını değiştiren betikler çalıştırılmadan önce incelenmelidir.
- Dosyaların içeriği anlaşılmadan çalıştırılması önerilmez.
- İşlem sonucunda bilgisayarın yeniden başlatılması gerekebilir.

## PowerShell

PowerShell, Windows üzerinde gelişmiş yönetim ve otomasyon işlemleri gerçekleştirmek için kullanılan komut satırı ortamıdır.

Bu klasörde PowerShell komutları ve örnek betikler bulunur.

PowerShell betiklerini çalıştırmadan önce içeriklerini inceleyin. Kurumunuzun yürürlükteki betik çalıştırma politikalarına uygun hareket edin.

## Nasıl Kullanılır?

Depoyu bilgisayarınıza indirmek için:

```bash
git clone <repository-url>
```

Alternatif olarak GitHub sayfasındaki **Code > Download ZIP** seçeneğini kullanabilirsiniz.

İndirdiğiniz klasör içerisinden ihtiyacınız olan komutu veya betiği seçebilirsiniz.

CMD komutlarını çalıştırmak için:

1. Başlat menüsünü açın.
2. `cmd` yazın.
3. Gerekliyse Yönetici olarak çalıştırın.
4. İlgili komutu girin.

## Yönetici İzni Gerektiren İşlemler

Bazı komutlar Windows üzerinde yönetici yetkisi gerektirir.

Özellikle aşağıdaki işlemlerde yönetici izni gerekebilir:

- Disk hata düzeltme işlemleri
- Sistem dosyası onarımı
- TCP/IP ve Winsock sıfırlama
- Windows olay günlüklerini temizleme
- Sistem ve kullanıcı politikalarını değiştirme

Yetki gerektiren işlemler normal kullanıcı oturumunda çalıştırıldığında erişim hatası alınabilir.

## Güvenlik ve Dikkat Edilmesi Gerekenler

Bu depodaki komutlar Windows sisteminde değişiklik yapabilir.

Özellikle:

- Olay günlüklerini temizleyen komutlar geçmiş kayıtları siler.
- Parola süresi ayarları güvenlik seviyesini etkiler.
- Ağ sıfırlama komutları mevcut bağlantı yapılandırmasını değiştirebilir.
- Disk onarım komutları dosya sistemi üzerinde değişiklik yapabilir.
- Sistem onarım komutları uzun sürebilir.

Komutları kullanmadan önce açıklamalarını okuyun ve önemli verilerinizi yedekleyin.

## Katkıda Bulunma

Projeye yeni komutlar, BAT dosyaları veya PowerShell betikleri ekleyebilirsiniz.

Katkı sağlarken:

1. Komutun ne işe yaradığını açıklayın.
2. Kullanım örneği ekleyin.
3. Yönetici izni gerekip gerekmediğini belirtin.
4. Olası riskleri ve yan etkileri açıklayın.
5. Aynı işi yapan mevcut bir komut varsa gereksiz tekrar oluşturmayın.

## Lisans

Bu depodaki dosyaların kullanım ve dağıtım koşulları, depoda belirtilen lisans kapsamında değerlendirilir.
