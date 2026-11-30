
## UBiX - 天璇SDK

UBiX天璇联盟/自有预算SDK - iOS

[数据和算法驱动的数字化广告交易平台](https://www.ubixai.com/product/ssp) · [关于我们](https://www.ubixai.com/company?tab=About)

### 使用CocoaPods

在使用前需要安装CocoaPods到你的电脑上，打开终端执行：

```
gem install cocoapods
```

项目中创建Podfile，添加如下内容：

```  
use_frameworks!

platform :ios, '11.0'

target 'Your_Target' do
# UBiX 天璇SDK
	pod 'UBiXMerakSDK'
end
```

更新Podfile后终端执行：

```
pod install 或者 pod update
```

### 使用 Swift Package Manager

CocoaPods 版本是 `2.12.2.11`。Swift Package Manager 使用 `2.12.2-11`。

在 Xcode 里添加 `https://github.com/ubixai/UBiXAdSDK.git`，版本锁定 `2.12.2-11`。

```swift
.package(url: "https://github.com/ubixai/UBiXAdSDK.git", exact: "2.12.2-11")
```

添加 product `UBiXMerakSDK` 后这样导入：

```objc
@import UbiXAdSDK;
```

宿主 target 的 Other Linker Flags 增加 `$(inherited) -ObjC`。

### License
MIT License

### 问题反馈
[Issues](https://github.com/ubixai/UBiXAdSDK/issues/new) · [Email](mailto:pub.dev@ubixai.com)
