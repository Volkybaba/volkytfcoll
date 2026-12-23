**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

![Screenshot](screenshot.png)

## Türkçe

### Notlar

Bu portun üzerine kurulduğu, Star Wars: TIE Fighter oyununun açık kaynak yeniden uygulaması OpenTIE ve kullandığı aeron çatısı için [elyosh](https://github.com/elyosh)'a teşekkürler.

Bu port, TIE Fighter'ın 1995 Collector's CD-ROM veya 1998 Windows sürümünü aarch64 üzerinde yerel olarak çalıştırır (SDL2 arka uçlu GLES shim'i, Vulkan yok). Oyun verisi dahil DEĞİLDİR — yasal olarak sahip olduğunuz kopyayı kendiniz sağlamalısınız (kurulum talimatları için port.json'a bakın). 105 görevin tamamı oynanabilir: özgün savaşlar B1–B7, Defender of the Empire (B8–B10), Enemies of the Empire (B11–B13), tarihî görevler ve eğitim.

El konsolunda oynamak için eklenen özellikler:
- Her sahneyi aydınlatan parlaklık kaydırıcısı (Video ayarları, %50–300)
- Fn (guide) düğmesi ekran görüntüsü alır (conf/TotallyOpen/OpenTIE/ içinde frontscreen / moviescreen / flightscreen BMP'leri)
- Uçuş içi ayarlar menüsünden Abort Mission (Game sayfası, üstte)
- Start duraklatır, Select ayarlar menüsünü açar

### Kontroller

| Düğme | Eylem |
|--|--|
| Left / Right analog | Fare imleci |
| A | Sol tık / ateş |
| B | Sağ tık |
| X | Space |
| Y | Enter |
| Start | Enter / duraklat |
| Select | Escape / ayarlar menüsü |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Ok tuşları |
| Fn (guide) | Ekran görüntüsü |

### Derleme

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2

## English

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenTIE, the open-source
reimplementation of Star Wars: TIE Fighter that this port is built on, and
for the aeron framework it uses.

This port runs the 1995 Collector's CD-ROM or the 1998 Windows edition of
TIE Fighter, natively on aarch64 (SDL2-backend GLES shim, no Vulkan). Game data is NOT included —
you must provide your own legally owned copy (see the install instructions
in port.json). All 105 missions are playable: the original battles B1–B7,
Defender of the Empire (B8–B10), Enemies of the Empire (B11–B13), the
historical missions, and training.

Features added for handheld play:
- Brightness slider (Video settings, 50–300%) that brightens every scene
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenTIE/)
- Abort Mission from the in-flight settings menu (Game page, top)
- Start pauses, Select opens the settings menu

## Controls

| Button | Action |
|--|--|
| Left / Right analog | Mouse cursor |
| A | Left click / fire |
| B | Right click |
| X | Space |
| Y | Enter |
| Start | Enter / pause |
| Select | Escape / settings menu |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Arrow keys |
| Fn (guide) | Screenshot |

## Compile

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2

## Español

### Notas

Gracias a [elyosh](https://github.com/elyosh) por OpenTIE, la reimplementación de código abierto de Star Wars: TIE Fighter en la que se basa este port, y por el framework aeron que utiliza.

Este port ejecuta la edición Collector's CD-ROM de 1995 o la edición Windows de 1998 de TIE Fighter de forma nativa en aarch64 (shim GLES con backend SDL2, sin Vulkan). Los datos del juego NO están incluidos: debes proporcionar tu propia copia legal (consulta las instrucciones de instalación en port.json). Las 105 misiones son jugables: las batallas originales B1–B7, Defender of the Empire (B8–B10), Enemies of the Empire (B11–B13), las misiones históricas y el entrenamiento.

Características añadidas para jugar en portátil:
- Control de brillo (ajustes de Video, 50–300%) que ilumina cada escena
- El botón Fn (guide) toma capturas (BMP frontscreen / moviescreen / flightscreen en conf/TotallyOpen/OpenTIE/)
- Abort Mission desde el menú de ajustes en vuelo (página Game, arriba)
- Start pausa, Select abre el menú de ajustes

### Controles

| Botón | Acción |
|--|--|
| Left / Right analog | Cursor del ratón |
| A | Clic izquierdo / disparar |
| B | Clic derecho |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menú de ajustes |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de flecha |
| Fn (guide) | Captura de pantalla |

### Compilación

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2

## Português (BR)

### Notas

Obrigado a [elyosh](https://github.com/elyosh) por OpenTIE, a reimplementação de código aberto de Star Wars: TIE Fighter na qual este port se baseia, e pelo framework aeron que ele usa.

Este port executa a edição Collector's CD-ROM de 1995 ou a edição Windows de 1998 de TIE Fighter nativamente em aarch64 (shim GLES com backend SDL2, sem Vulkan). Os dados do jogo NÃO estão incluídos — você deve fornecer sua própria cópia legal (veja as instruções de instalação em port.json). Todas as 105 missões são jogáveis: as batalhas originais B1–B7, Defender of the Empire (B8–B10), Enemies of the Empire (B11–B13), as missões históricas e o treinamento.

Recursos adicionados para jogar no portátil:
- Controle de brilho (configurações de Video, 50–300%) que ilumina cada cena
- O botão Fn (guide) tira capturas (BMPs frontscreen / moviescreen / flightscreen em conf/TotallyOpen/OpenTIE/)
- Abort Mission no menu de configurações em voo (página Game, no topo)
- Start pausa, Select abre o menu de configurações

### Controles

| Botão | Ação |
|--|--|
| Left / Right analog | Cursor do mouse |
| A | Clique esquerdo / atirar |
| B | Clique direito |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menu de configurações |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de seta |
| Fn (guide) | Captura de tela |

### Compilação

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2

## 中文

### 说明

感谢 [elyosh](https://github.com/elyosh) 提供 OpenTIE——本移植所基于的 Star Wars: TIE Fighter 开源重新实现——以及它使用的 aeron 框架。

本移植在 aarch64 上原生运行 TIE Fighter 的 1995 Collector's CD-ROM 或 1998 Windows 版（SDL2 后端 GLES shim，无 Vulkan）。 游戏数据不包含在内——你必须提供自己合法拥有的副本（安装说明见 port.json）。 全部 105 个任务均可游玩：原版战役 B1–B7、Defender of the Empire (B8–B10)、Enemies of the Empire (B11–B13)、历史任务和训练。

为掌机游玩添加的功能：
- 亮度滑块（Video 设置，50–300%），可提亮每个场景
- Fn (guide) 按钮可截图（conf/TotallyOpen/OpenTIE/ 中的 frontscreen / moviescreen / flightscreen BMP）
- 从飞行中设置菜单 Abort Mission（Game 页面顶部）
- Start 暂停，Select 打开设置菜单

### 操作

| 按钮 | 动作 |
|--|--|
| Left / Right analog | 鼠标光标 |
| A | 左键点击 / 开火 |
| B | 右键点击 |
| X | Space |
| Y | Enter |
| Start | Enter / 暂停 |
| Select | Escape / 设置菜单 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 方向键 |
| Fn (guide) | 截图 |

### 编译

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2

## 日本語

### ノート

このポートの基盤である Star Wars: TIE Fighter のオープンソース再実装 OpenTIE と、それが使用する aeron フレームワークについて [elyosh](https://github.com/elyosh) に感謝します。

このポートは TIE Fighter の1995年 Collector's CD-ROM 版または1998年 Windows 版を aarch64 でネイティブ実行します（SDL2 バックエンドの GLES シム、Vulkan なし）。 ゲームデータは含まれていません — 合法的に所有するコピーを自分で用意してください（インストール手順は port.json を参照）。 全105ミッションがプレイ可能です：オリジナルの戦い B1–B7、Defender of the Empire (B8–B10)、Enemies of the Empire (B11–B13)、歴史ミッション、訓練。

携帯機でのプレイ用に追加された機能：
- すべてのシーンを明るくする明るさスライダー（Video 設定、50–300%）
- Fn (guide) ボタンでスクリーンショットを撮ります（conf/TotallyOpen/OpenTIE/ 内の frontscreen / moviescreen / flightscreen BMP）
- 飛行中の設定メニューから Abort Mission（Game ページ上部）
- Start で一時停止、Select で設定メニューを開きます

### 操作

| ボタン | アクション |
|--|--|
| Left / Right analog | マウスカーソル |
| A | 左クリック / 発射 |
| B | 右クリック |
| X | Space |
| Y | Enter |
| Start | Enter / 一時停止 |
| Select | Escape / 設定メニュー |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 矢印キー |
| Fn (guide) | スクリーンショット |

### コンパイル

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2

## 한국어

### 참고 사항

이 포트의 기반인 Star Wars: TIE Fighter의 오픈 소스 재구현 OpenTIE과 그것이 사용하는 aeron 프레임워크에 대해 [elyosh](https://github.com/elyosh)에게 감사드립니다.

이 포트는 TIE Fighter의 1995 Collector's CD-ROM 또는 1998 Windows 에디션을 aarch64에서 네이티브로 실행합니다(SDL2 백엔드 GLES shim, Vulkan 없음). 게임 데이터는 포함되어 있지 않습니다 — 합법적으로 소유한 복사본을 직접 제공해야 합니다(설치 안내는 port.json 참조). 105개 임무 모두 플레이할 수 있습니다: 오리지널 전투 B1–B7, Defender of the Empire (B8–B10), Enemies of the Empire (B11–B13), 역사 임무, 훈련.

휴대용 플레이를 위해 추가된 기능:
- 모든 장면을 밝게 하는 밝기 슬라이더(Video 설정, 50–300%)
- Fn (guide) 버튼으로 스크린샷을 찍습니다(conf/TotallyOpen/OpenTIE/ 안의 frontscreen / moviescreen / flightscreen BMP)
- 비행 중 설정 메뉴에서 Abort Mission(Game 페이지 상단)
- Start는 일시 정지, Select는 설정 메뉴를 엽니다

### 조작

| 버튼 | 동작 |
|--|--|
| Left / Right analog | 마우스 커서 |
| A | 왼쪽 클릭 / 발사 |
| B | 오른쪽 클릭 |
| X | Space |
| Y | Enter |
| Start | Enter / 일시 정지 |
| Select | Escape / 설정 메뉴 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 방향키 |
| Fn (guide) | 스크린샷 |

### 컴파일

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2
