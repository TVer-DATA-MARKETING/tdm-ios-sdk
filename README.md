# TDMResearchSDK 配布物

この配布物の版数・最低OS・生成Xcode・ソースの状態は`build-info.json`を参照してください。
SDKの実行動作、iOS 9互換性、Privacy Manifestの申告内容が検証済みであることを示すものではありません。

## XCFrameworkを利用する場合

- `XCFramework/TDMResearchSDK.xcframework`をアプリへ追加してリンクします。静的ライブラリのため、実行時ロード用のEmbed & Signにはしません。
- `Resources/TDMResearchSDKPrivacy.bundle`をアプリのCopy Bundle Resourcesへ追加します。
- Foundation、UIKit、SystemConfigurationをリンクします。
- `#import <TDMResearchSDK/VrInteractiveData.h>`で利用します。

## .aを直接利用する場合

- 実機は`StaticLibrary/iOS/libTDMResearchSDK.a`（arm64）を使用します。
- Simulatorは`StaticLibrary/Simulator/libTDMResearchSDK.a`（arm64とx86_64）を使用します。
- ビルド対象に応じて一方だけをリンクします。両方やXCFrameworkを同時にリンクしません。
- Header Search Pathsへ`StaticLibrary/Headers`を追加します。
- Foundation、UIKit、SystemConfigurationをリンクします。
- `Resources/TDMResearchSDKPrivacy.bundle`をCopy Bundle Resourcesへ追加します。
- SDKの設定XMLはアプリ本体のリソースに置きます。

## 構成

```text
XCFramework/TDMResearchSDK.xcframework/
StaticLibrary/iOS/libTDMResearchSDK.a
StaticLibrary/Simulator/libTDMResearchSDK.a
StaticLibrary/Headers/module.modulemap
StaticLibrary/Headers/TDMResearchSDK/*.h
Resources/TDMResearchSDKPrivacy.bundle/
build-info.json
checksums.json
LICENSE
README.md
```

生成時のManifest検査結果は`build-info.json`の`privacy_issues`にあります。
`checksums.json`は配布内容の整合性確認用で、署名や改ざんに対する認証を提供するものではありません。
