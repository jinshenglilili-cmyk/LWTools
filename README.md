核心功能
LWTools 是一个通用的 iOS 基础设施库，主要包含 HXUtils 模块，分为以下几个核心部分：

🛡 Safety (防崩溃机制):

通过 Category (NSArray+Safety, NSDictionary+Safety, NSString+Safety) 对常用容器类的方法进行了安全封装。

自动处理数组越界、插入 nil 等常见 Crash 场景，提高 App 稳定性。

⚡️ Runtime (运行时工具):

NSObject+HXSwizzle: 封装了 Runtime 的 Method Swizzling（方法交换）API，简化了 Hook 系统方法的流程。

📡 Interceptor (消息拦截器):

MessageInterceptor: 一个消息转发代理类，通常用于将代理回调（Delegate）分发给多个对象，或者在消息传递过程中进行拦截处理。

📝 Log (日志系统):

HXLog: 自定义的日志打印工具，可能支持日志分级或格式化输出，便于调试。

🔧 Macro (宏定义):

HXUtilsMacro: 包含常用的简便宏（如单例宏、屏幕尺寸获取等）。

项目结构 (LWTools/ 目录)
Plaintext

LWTools/
├── HXUtils/                        # 核心工具库
│   ├── Safety/                     # 防崩溃分类 (Category)
│   │   ├── NSArray+Safety.h/.m     # 数组越界保护
│   │   ├── NSDictionary+Safety.h/.m# 字典判空保护
│   │   ├── NSString+Safety.h/.m    # 字符串操作保护
│   │   └── NSNull+Safety.h/.m      # NSNull 容错处理
│   ├── Runtime/                    # Runtime 封装
│   │   └── NSObject+HXSwizzle.h/.m # 方法交换便捷 API
│   ├── Interceptor/                # 消息转发
│   │   └── MessageInterceptor.h/.m # 代理拦截/多路分发
│   ├── Log/                        # 日志工具
│   │   └── HXLog.h/.m
│   └── Macro/                      # 常用宏定义
│       └── HXUtilsMacro.h
└── ...
3. 生成的 README.md 文件
你可以直接复制以下内容保存为 README.md 文件。

Markdown

# LWTools

![Platform](https://img.shields.io/badge/Platform-iOS-lightgrey.svg)
![Language](https://img.shields.io/badge/Language-Objective--C-orange.svg)
![License](https://img.shields.io/badge/License-MIT-blue.svg)

## 📖 Introduction | 简介

**LWTools** 是一个轻量级、高效的 iOS 开发工具箱 (`HXUtils`)。它聚合了开发中高频使用的功能模块，致力于通过 **Runtime 机制** 提升开发效率，并通过 **Safe Categories** 增强 App 的健壮性，防止因数据异常导致的崩溃。

## ✨ Features | 核心特性

* **🛡 Crash Prevention (防崩溃):**
    * `NSArray/NSMutableArray`: 自动捕获越界访问、插入 `nil` 对象。
    * `NSDictionary/NSMutableDictionary`: 自动过滤 key 或 value 为 `nil` 的操作。
    * `NSString`: 字符串截取越界保护。
    * `NSNull`: 消息转发处理，防止向 `NSNull` 发送消息导致的 Crash。
* **⚡️ Runtime Swizzling:**
    * 提供简洁的 API (`hx_swizzleInstanceMethod`) 进行方法交换，无需编写复杂的 Runtime 样板代码。
* **📡 Message Interceptor:**
    * 提供消息拦截与转发机制，支持“多播代理”或在不继承的情况下扩展对象行为。
* **📝 Enhanced Logging:**
    * `HXLog` 提供统一的日志输出管理。

## 🚀 Usage | 使用示例

### 1. Safety (防崩溃)
直接导入对应的头文件即可，通常建议在 `PrefixHeader.pch` 中全局引用，或在 App 启动时通过 Swizzling 生效（具体视实现而定，如果是 Category 覆盖则直接生效）。

```objective-c
#import "NSArray+Safety.h"

// 即使索引越界也不会崩溃，返回 nil
id obj = [myArray safe_objectAtIndex:100];

// 插入 nil 也不会崩溃
[myMutableArray safe_addObject:nil];
2. Method Swizzling (方法交换)
使用 NSObject+HXSwizzle 快速 Hook 系统方法：

Objective-C

#import "NSObject+HXSwizzle.h"

@implementation UIViewController (Tracking)

+ (void)load {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        [self hx_swizzleInstanceMethod:@selector(viewWillAppear:) 
                            withMethod:@selector(track_viewWillAppear:)];
    });
}

- (void)track_viewWillAppear:(BOOL)animated {
    [self track_viewWillAppear:animated]; // 调用原方法
    NSLog(@"[Tracking] View Appeared: %@", self);
}

@end
3. Message Interceptor (消息拦截)
用于解决“中间人”代理场景：

Objective-C

#import "MessageInterceptor.h"

self.interceptor = [[MessageInterceptor alloc] init];
self.interceptor.middleMan = self;
self.interceptor.receiver = originalDelegate;

// 将 scrollView 的代理设置为拦截器
scrollView.delegate = (id)self.interceptor;
🛠 Installation | 安装
将 HXUtils 文件夹拖入你的 Xcode 项目中，并确保勾选 "Copy items if needed"。

📝 License
本项目基于 MIT License 开源。
