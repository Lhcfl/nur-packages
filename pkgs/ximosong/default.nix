{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ximosong";
  version = "1.0";

  # 桌面 OTF 不随 git 仓库分发，只放在 Releases 里（每个字重约 11 MB）。
  desktopSrc = fetchurl {
    url = "https://github.com/okko10086/ximosong/releases/download/v${finalAttrs.version}/XimoSongSC-Desktop-4Weights-OTF.zip";
    hash = "sha256-wmuIXcfxUBHBLZM4Gv9JiXX+J/1jEZ+0hx+quozE2pw=";
  };

  inkSrc = fetchurl {
    url = "https://github.com/okko10086/ximosong/releases/download/v${finalAttrs.version}/XimoSongInkSC-Display-2Weights-OTF.zip";
    hash = "sha256-GuKULdW28C77N0OIdwmlRzXJqndLMsOjH+xLUw5uNVY=";
  };

  nativeBuildInputs = [ unzip ];

  unpackPhase = ''
    runHook preUnpack
    unzip -oq "$desktopSrc" '*.otf'
    unzip -oq "$inkSrc" '*.otf'
    runHook postUnpack
  '';

  dontBuild = true;
  dontConfigure = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 -t "$out/share/fonts/opentype/ximosong" \
      XiMoSongSC-*.otf \
      XiMoSongInkSC-*.otf
    runHook postInstall
  '';

  meta = {
    description = "戏墨宋 SC —— 基于思源宋体改造的宋体，四字重 + 水墨标题体两字重";
    longDescription = ''
      戏墨宋 SC (Xi Mo Song SC) 基于思源宋体 CN 改造：中宫收紧 k = 0.09、
      字面缩放 sx = 1.055 / sy = 1.045，不接笔画对比。含 Regular / Medium /
      SemiBold / Heavy 四字重，以及轮廓带水渍边缘的水墨标题体
      XiMoSongInkSC SemiBold / Heavy。
      覆盖 31,058 字形 / 20,992 个基本区汉字，保留 GPOS/GSUB 与竖排 vhea/vmtx 支持。
    '';
    homepage = "https://github.com/okko10086/ximosong";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
