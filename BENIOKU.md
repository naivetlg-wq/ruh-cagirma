# RUH ÇAĞIRMA / THE SUMMONING – Oynanabilir Demo (v0.3)

Godot 4.7.2 ile hazırlanmış, Android telefon ve tabletler için dikey (9:16) paranormal korku demosu.
İnternet bağlantısı gerektirmez.

## Projeyi açmak
1. Godot 4.7.2'yi aç.
2. **İçe Aktar (Import)** → bu klasördeki `project.godot` dosyasını seç → **İçe Aktar ve Düzenle**.
3. İlk açılışta Godot dosyaları birkaç saniye içe aktarır. Sonra sağ üstteki **▶ (Oynat)** ya da **F5** ile demo bilgisayarda çalışır (fareyle tıklama = parmakla dokunma).

## APK oluşturmak (telefona kurmak için)
Bilgisayarda bir kez yapılacak hazırlık:
1. Godot menüsü: **Editör → Dışa Aktarma Şablonlarını Yönet → İndir ve Kur**.
2. **Java JDK 17** ve **Android SDK** kurulu olmalı (Android Studio kurmak en kolay yol). Godot'da **Editör → Editör Ayarları → Export → Android** kısmına Java ve SDK klasörlerini göster.

Sonra:
1. **Proje → Dışa Aktar…** → hazır **Android** ayarı zaten var.
2. **Projeyi Dışa Aktar** → `RuhCagirma_Demo.apk` adıyla kaydet.
3. APK'yı telefona kopyalayıp kur (telefonda "bilinmeyen kaynaklara izin ver" açık olmalı).

Hazır ayarlar: paket adı `com.ruhcagirma.demo`, dikey ekran, titreşim izni, arm64 + armv7, GL Compatibility (eski telefonlarda da çalışır).

## TikTok Canlı Yayın Sistemi (canli-yayin dalı)
Oyun, TikTok LIVE'da izleyicilerin hediyeleriyle yönetilen, yapay zekâ sunuculu bir yayına dönüştürülebilir.
Telefon sürümü etkilenmez: canlı mod yalnız bilgisayarda `--canli` ile (ya da exe'nin yanında `canli_mod.txt` varken) açılır.

Mimari: TikTok LIVE → TikFinity (masaüstü) → `canli_yayin/kontrol.py` (hediye analizi, Gemini cümle + Türkçe ses, konuşma kuyruğu, izleyici hafızası, yönetim paneli http://127.0.0.1:8765) → WebSocket `ws://127.0.0.1:8765/oyun` → Godot (`LiveBridge` autoload + `scripts/live/live_director.gd`) → TikTok LIVE Studio / OBS.

- Hediye → olay eşleştirmesi panelden değişir; tabloda olmayan hediyeler değerine göre olay başlatır. Seri hediyeler seri bitince toplam sayılır.
- Olaylar mevcut odanın efektleriyle oynar: mum titremesi, fısıltı, fincanın gönderenin adını yazması, kapı (ekran dışı: gıcırtı, soğuk ışık, çarpma), muska (altın ışık, 30 sn koruma), mumların sönmesi, cin (kızıl ışıkta gölge siluet), en büyük saldırı.
- Yapay zekâ konuşurken müzik ve efektler kısılır; konuşmalar önem sırasıyla kuyruğa girer; yayın sessizleşince sunucu kendiliğinden konuşur.
- Gemini yoksa / kota dolarsa hazır cümleler ve Microsoft Ahmet sesiyle devam eder.
- Windows paketi GitHub Actions ile (`.github/workflows/canli_yayin.yml`) derlenir; kurulum: `canli_yayin/paket/KURULUM_REHBERI.txt`.
- Geliştirici çalıştırma: `pip install -r canli_yayin/requirements.txt`, `python canli_yayin/kontrol.py`, Godot'da ana sahneyi `--canli` argümanıyla çalıştır.

## Sürüm 0.3.1 – Doğal Türkçe seslendirme
- Bütün Türkçe konuşmalar (308 dosya) Türkçe'yi ana dili olarak konuşan Microsoft nöral sesleriyle yeniden üretildi: **tr-TR-AhmetNeural** (erkek) ve **tr-TR-EmelNeural** (kadın). İstanbul Türkçesi, Ç Ğ İ Ö Ş Ü doğru telaffuz, İngilizce aksan yok.
- Kara Ruh: Ahmet, yavaş, kalınlaştırılmış, boğuk; Kayıp Ruh: Emel, hüzünlü, titrek, yankılı (varsayılan artık kadın sesi); Bilinmeyen: Emel'den fısıltı, kulak dibinde; Gizli Varlık: Ahmet, çok derin, katmanlı; Anlatıcı: Ahmet.
- Konuşmalar artık yarıda kesilmez: yeni konuşma, önceki bitmeden başlamaz; aynı anda 3 ses kanalı vardır.
- Diğer diller değişmedi.

## Sürüm 0.3 – Uluslararası sürüm
- **5 dil:** Türkçe, İngilizce, İspanyolca, Brezilya Portekizcesi, Endonezce. Telefonun dili otomatik algılanır; desteklenmeyen dillerde İngilizce açılır. Ayarlar → **DİL** butonuyla istenildiği an değişir.
- **Her şey çevrildi:** açılış yazıları ve seslendirmesi, menüler, soru kategorileri, 36 hazır soru, yazılan soruların anlaşılması (her dil için ayrı anahtar kelimeler), ruhların bütün cevapları ve hikâyeleri, korku olayı yazıları.
- **Harf tahtası dile göre kurulur:** Türkçe'de Ç Ğ İ Ö Ş Ü; İspanyolca'da Ñ; İngilizce/Portekizce/Endonezce'de A-Z. EVET/HAYIR/VEDA alanları YES/NO/GOODBYE, SÍ/NO/ADIÓS, SIM/NÃO/ADEUS, YA/TIDAK/SELAMAT TINGGAL olur. Fincan her dilde doğru harflere gider.
- **Yeni seslendirmeler:** robotik espeak sesi kaldırıldı. Tüm ruh sesleri ve anlatıcı, çevrimdışı çalışan nöral ses modeli (Kokoro-82M, Apache 2.0 lisanslı) ile 5 dilde yeniden üretildi (1540 dosya) ve her karaktere özel işlendi:
  - Kara Ruh: kalınlaştırılmış, sert, boğuk, alttan gelen ikinci ses katmanı
  - Kayıp Ruh: üzgün, titrek, fısıltı karışımlı, uzaktan yankılı (kadın/erkek)
  - Bilinmeyen: sakin, fısıltıya çevrilmiş, kulağın dibinden (iki kulak arası fark)
  - Gizli Varlık: insan dışı, çok katmanlı (alçak + çok alçak + ince + ters fısıltı)
- **Yeni korku ses havuzları:** kadın fısıltıları, ters fısıltılar, kulak dibi fısıltıları, insan dışı erkek sesleri, uzak çığlıklar, derin nefesler, aniden yükselen efektler, karanlık uğultu. Rastgele zamanlarda, farklı şiddetlerde çalar; son 6 ses tekrar etmez, seans ilerledikçe yoğunluk artar.
- **Ülkeye göre uygulama adı:** Türkçe telefonlarda "Ruh Çağırma", İngilizce ve diğer dillerde "The Summoning", İspanyolca "La Invocación", Portekizce "Invocação", Endonezce "Pemanggilan Arwah". Paket adı sabit: com.ruhcagirma.demo
- **Google Play metinleri:** `google_play/` klasöründe her dil için başlık, kısa/uzun açıklama, anahtar kelimeler ve tanıtım görselleri.

## Sürüm 0.2 – Yenilikler
- **Tahta yazıları düzeltildi:** Harfler (Türkçe Ç Ğ İ Ö Ş Ü dahil), 0-9 rakamlar, EVET, HAYIR ve VEDA artık dokuya basılı değil, tahtanın üstünde gerçek 3D yazı. Her cihazda net okunur. Fincan bir harfe gelince o harf parlar ve büyür; parmakla sürüklerken altından geçtiği harfler hafifçe belirginleşir.
- **Üç ruh + gizli dördüncü:** KARA RUH (öfkeli, boğuk erkek sesi, sık sık reddeder), KAYIP RUH (üzgün; sesi Ayarlar'dan kadın/erkek), BİLİNMEYEN (sakin, kişisel sorulara cevap verir, kimliğini açıklamaz). GİZLİ VARLIK 3 seans tamamlanınca açılır.
- **Ortak hikâye:** Yayladaki taş yıkıntının altındaki oda, mavi alev, saç-diş-kemik dolu sandık, yedi muska ve yedi kabile. Her ruh hikâyeyi kendi gözünden, oyunlar boyunca parça parça anlatır (örn. Kayıp Ruh önce adını hatırlamaz, sonraki seanslarda bir harf, sonra tam adını söyler).
- **Kişisel sorular:** AŞK, GELECEK, PARA, SIRLAR ve RUH sekmeleri + **KENDİ SORUN** (yazarak soru). Yazılan soru anahtar kelimelerle anlaşılıp uygun kategoriden cevaplanır.
- **Akıllı cevap:** Doğrudan cevap, kaçamak cevap, cevap vermeyi reddetme, şaşırtma, oyuncuya soru sorma (EVET/HAYIR butonlarıyla), hatırlama ("Yine onu soruyorsun...") ve korku olayı başlatma.
- **Ruhun hafızası:** Her ruhun hafızası ayrıdır ve oyunlar arasında saklanır: kaç kez çağrıldığı, adının öğrenilip öğrenilmediği, verdiği cevaplar (çelişmez), oyuncunun cevapları. Ayarlar'dan "RUHLARIN HAFIZASINI SİL" ile sıfırlanır.
- **Türk cin korkusu sesleri (özgün, sentezlenmiş):** boğuk cin hırlamaları, ağır nefes, anlaşılmaz cin mırıltıları, alçak kahkaha, çığlık, uzaktan 9/8 aksak tef, köpek uluması, zincir, kapı çarpması ve hicaz makamında ney + dem ambiyans müziği. 304 yeni seslendirme dosyası (her ruha özel ses işlemesi). Yeni korku olayı: "Cin hırlıyor" (kızıl ışık, gölge, kahkaha).

## Oyun akışı
1. Açılış ekranı → 2. Korkutucu giriş animasyonu ("Bu gece yalnız değilsin...") → 3. Ana menü (OYUNA BAŞLA, SES AÇ/KAPAT, AYARLAR, OYUNDAN ÇIK) → Ruh seçimi
4. Odaya geçiş, mumlar tek tek yanar → 5. Parmağını fincana koyup basılı tut: ruh çağrılır ("Aramızda kim var?")
6. Ruh EVET'e gider ("Seni duyabiliyorum...") → 7. Mikrofona dokun, soruyu seç, fincan cevabı harf harf yazar
8. Rastgele korku olayları (demo boyunca en az 3 farklı olay garanti) → 9. En az 5 cevaptan sonra soru listesindeki VEDA ET ile vedalaş → final → DEMO SONU (Tekrar Oyna / Ana Menü)

- 36 hazır soru + yazılı soru, 4 ruh. Aynı soruyu üst üste sorarsan ruh sinirlenir.
- Korku olayları: mumların sönmesi, fincanın çıldırması, odanın sarsılması (gök gürültüsü + vurma), arkadan fısıltı, tahtada kendiliğinden kelime oluşması, ışığın buz mavisine dönmesi + gölge figür.
- Fincan parmakla sürüklenebilir; hızına göre cam sürtünme sesi; durduğu harfte tık sesi, ışık ve titreşim.

## Klasörler
- `scenes/` sahneler (açılış, menü, oda, demo sonu)
- `scripts/autoload/` ayarlar, ses yöneticisi, sahne geçişleri
- `scripts/game/` oda kurulumu, mum, fincan, ruh beyni (soru-cevap), korku yöneticisi, arayüz
- `scripts/data/spirit_content.gd` → ruhlar, hikâyeler, sorular ve cevaplar
- `scripts/autoload/spirit_memory.gd` → ruhların kalıcı hafızası
- `assets/audio/voice/<dil>/` her dil için ruh + anlatıcı seslendirmeleri (tr, en, es, pt, id)
- `assets/audio/sfx/pool/` yeni korku ses havuzları
- `scripts/autoload/loc.gd` menü çevirileri ve her dilin harf tahtası
- `google_play/` mağaza metinleri ve görselleri · `assets/audio/sfx` 19 efekt · `assets/audio/music` 2 müzik
- `assets/textures` tahta, masa, duvar dokuları · `assets/fonts` Cinzel + Cormorant Garamond (SIL OFL lisanslı, ücretsiz)

Tüm ses ve görseller bu proje için sıfırdan üretilmiştir; telif sorunu yoktur.

## Bilinen sınırlar (demo)
- Mikrofon gerçek konuşma tanımıyor: dokununca "Dinliyorum..." görünür, ardından soru listeden seçilir (çevrimdışı demo).
- Seslendirmeler insan oyuncu değil, nöral ses modeliyle üretildi. Türkçe ve Endonezce için ana dili bu diller olmayan sesler kullanıldığından hafif yabancı aksan duyulabilir. İstenirse aynı dosya adlarıyla (`assets/audio/voice/<dil>/`) gerçek seslendirme konabilir, kod değişmez.
