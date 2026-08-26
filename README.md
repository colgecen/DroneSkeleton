# DroneSkeleton — S500 Quadcopter Frame (OpenSCAD)

Modüler, OpenSCAD ile modellenmiş **S500** quadcopter (4 kollu X-frame) gövde
ve batarya yuvası. Tüm parçalar tek bir montaj dosyasında (`drone.scad`)
birleştirilir.

## Dosya Yapısı

| Dosya                    | Açıklama                                                        |
|--------------------------|----------------------------------------------------------------|
| `drone.scad`             | Ana montaj — tüm parçaların birleşimi                           |
| `arm.scad`               | 4 kol (tek dosya, 4-kat simetrik, hazır set)                    |
| `leg.scad`               | 4 iniş takımı / ayak (tek dosya, 4-kat simetrik, hazır set)    |
| `top-plate.scad`         | Üst merkez plaka                                               |
| `bottom-plate.scad`      | Alt merkez plaka                                               |
| `battery-plate.scad`     | Batarya tablası                                                |
| `battery-support.scad`   | Batarya taşıyıcı destek                                        |
| `rail.scad`              | Yan ray (tek parça; montajda 2 adet kullanılır)                |
| `rail-support.scad`      | Titreşim damperi (dosya zaten 4 adet içerir)                   |
| `rail-support-grommet.scad` | Damper lastiği / grommet (dosya zaten 4 adet içerir)        |

## Önemli Not — Geometri Biçimi

Her `*.scad` parça dosyası, dışarı aktarılmış **tek bir `polyhedron`**
içerir ve parça, nihai konumunda (X/Y merkezde, doğru Z yüksekliğinde)
yerleştirilmiş olarak gelir. Yani montajda yeniden konumlandırmaya gerek
yoktur; parçalar olduğu gibi `union` ile birleştirilir.

Simetri analizi (montajı kurarken yapıldı):

- `arm.scad` ve `leg.scad` **4-kat simetriktir** → bir dosya = tüm 4 kol / 4 ayak.
- `rail-support.scad` ve `rail-support-grommet.scad` dosyalarının **her biri
  zaten 4 damper** içerir (4 köşede, yarıçap ~38) → montajda birer kez çağrılır.
- `rail.scad` simetrik değildir → tek bir çubuktur, montajda 2 adet kullanılır.

## Render / Export

```bash
# Tüm montajı görmek için
openscad drone.scad

# STL export (tek parça ya da tam montaj)
openscad --export-format=asciistl -o build/drone.stl drone.scad
```

OpenSCAD 2021.01 veya daha yeni bir sürüm önerilir.

## Montaj Parametreleri (`drone.scad`)

Dosyanın başındaki yapılandırma değişkenleriyle hızlıca ayarlanabilir:

- `rail_offset` — iki yan rayın X eksenindeki konumu (varsayılan `45`).
- `battery_center` — batarya alt-montajının merkeze kaydırma vektörü
  (varsayılan `[-44.17, 0, 0]`; batarya parçaları dosyada merkezden
  kaymış geldiği için tam ortaya alınır).

## Lisans

MIT — see [LICENSE](LICENSE).
