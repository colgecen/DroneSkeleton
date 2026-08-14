# DroneSkeleton — F450 + 1050 Pervane Kafesi

OpenSCAD ile modüler olarak modellenmiş F450 quadcopter gövdesi ve 1050
pervane için 135° kubbe formlu güvenlik kafesi.

## Klasör Yapısı

```
scad/
├── config.scad        # tüm ölçü ve görselleştirme parametreleri
├── f450_frame.scad    # F450 merkez plakaları (üst + alt)
├── f450_arms.scad     # çift kat truss kollar + motor yuvaları
├── landing_gear.scad  # S-eğrili zarif iniş takımı + kayak ayak
├── prop_cage.scad     # 135° kubbe pervane kafesi (8 parmaklık)
└── drone.scad         # ana montaj (tüm modüllerin birleşimi)

build/                # OpenSCAD çıktıları (STL / AST / PNG)
```

## Özellikler

- **F450 standardına sadık**: 450mm motor eksen mesafesi, 50mm kare merkez
  plaka, M3 kolonlar, 16×19 motor vida deseni, X-desen (45-135-225-315°).
- **Çift katmanlı truss kollar**: her kol, motor yuvasından gövdeye iki
  paralel çubuk olarak uzanır; aralarında zig-zag diyagonal üçgen çubuklar
  (Pratt truss) ile güçlendirilir.
- **135° pervane kafesi**: alt tam halka + orta halka + üstte 135° yay
  ile yükselen kubbe; 8 parmaklık, her parmak yataydan 135° (45° yukarı)
  açıyla eğik.
- **Şekilli iniş takımı**: kol kelepçesi + mafsal topuzu + S-eğrili karbon
  görünümlü bacak + uçlarda yukarı kıvrılan kayak ayak + alt kaydırıcı çubuk.

## Render Doğrulaması

`build/` klasöründe her modülün STL export'ü bulunur ve OpenSCAD 2021.01
ile **manifold** (Simple: yes) olarak doğrulanmıştır:

| Modül          | Süre    | Vertex | Volumes | Simple |
|----------------|--------:|-------:|--------:|--------|
| f450_frame.scad|  0:11   |  4 656 |   3     | yes    |
| f450_arms.scad |  1:19   | 11 780 |   5     | yes    |
| landing_gear   |  0:55   | 17 876 |   5     | yes    |
| prop_cage      |  1:45   | 21 985 |  50     | yes    |

Tüm modüller `--export-format=asciistl` ile sorunsuz üretildi.

## Hızlı Kullanım

```bash
# Tek modülü görmek için
openscad scad/f450_frame.scad

# Tam montajı görmek için
openscad scad/drone.scad

# STL export
openscad --export-format=asciistl -o build/drone.stl scad/drone.scad
```

## Özelleştirme

Tüm ölçüler `scad/config.scad` içindedir. Önemli parametreler:

- `cage_top_angle_deg = 135` — kubbe yay açısı (istenen 135°)
- `cage_spoke_angle   = 135` — parmaklık eğim açısı (yataydan 45° yukarı)
- `arm_double_layer_gap = 5` — kol katları arası boşluk (mm)
- `arm_truss_radius  = 1.4` — truss çubuk yarıçapı (mm)
- `arm_truss_segments = 6`  — kol boyunca truss bölme sayısı

`show_props = true` iken pervaneler yarı saydam gri diskler olarak görünür
(yazdırılabilir değildir, sadece görselleştirme).
