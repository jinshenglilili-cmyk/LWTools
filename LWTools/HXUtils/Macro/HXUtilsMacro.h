//
//  HXUtilsMacro.h
//  HXUtils
//
//  Created by liwei on 2021/11/30.
//  Copyright © 2021 liwei. All rights reserved.
//

#ifndef HXUtilsMacro_h
#define HXUtilsMacro_h

#define kHexColor(c) [UIColor colorWithRed:((c>>16)&0xFF)/255.0 green:((c>>8)&0xFF)/255.0 blue:((c)&0xFF)/255.0 alpha:1.0f]

//bundle id
#define kAPPIdentifier [[[NSBundle mainBundle] infoDictionary] valueForKey:@"CFBundleIdentifier"]
//app version
#define kAPPVersion  [[[NSBundle mainBundle] infoDictionary] valueForKey:@"CFBundleShortVersionString"]
//app build
#define kAPPBuild  [[[NSBundle mainBundle] infoDictionary] valueForKey:@"CFBundleVersion"]
//获取app delegate
#define kAppDelegate ([UIApplication sharedApplication].delegate)
//获取app window
#define kAppWindow (kAppDelegate.window)
//rootcontroller
#define kRootController (kAppWindow.rootViewController)
//current window
#define kCurrentWindow ([UIApplication sharedApplication].keyWindow)

//doc沙盒.
#define kDocPath         [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, \
NSUserDomainMask, YES) objectAtIndex:0]

//cache沙盒.
#define kCachPath        [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, \
NSUserDomainMask, YES) objectAtIndex:0]

//temp沙盒.
#define kTmpPath         NSTemporaryDirectory()

//获取presented最顶部的controller
#define kTopPresentedController ({ \
UIViewController *topController = kRootController; \
while (topController.presentedViewController) { \
topController = topController.presentedViewController; \
} \
topController; \
})

//trim string
#define kTrim(str)   [str stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]

//get url
#define kURL(str)  ({ \
NSURL *url = nil; \
NSString *_link = kTrim(str); \
if ([_link rangeOfString:@"%[0-9A-Fa-f]{2}" options:NSRegularExpressionSearch].location != NSNotFound) { \
url = [NSURL URLWithString:_link]; \
} else { \
url = [NSURL URLWithString:[_link stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]]]; \
} \
(url); \
})

// block safe run
#define kBlockSafeRun(block, ...)   !block ?: block(__VA_ARGS__)

// delay method
#define kDelayMethod(method, seconds)  \
{dispatch_time_t delayInNanoSeconds = dispatch_time(DISPATCH_TIME_NOW, seconds * NSEC_PER_SEC);\
dispatch_after(delayInNanoSeconds, dispatch_get_main_queue(), ^(void){\
method;\
});}


/**
 Synthsize a weak or strong reference.
 
 Example:
 @weakify(self)
 [self doSomething^{
 @strongify(self)
 if (!self) return;
 ...
 }];
 */
#ifndef weakify
#if DEBUG
#if __has_feature(objc_arc)
#define weakify(object) autoreleasepool{} __weak __typeof__(object) weak##_##object = object;
#else
#define weakify(object) autoreleasepool{} __block __typeof__(object) block##_##object = object;
#endif
#else
#if __has_feature(objc_arc)
#define weakify(object) try{} @finally{} {} __weak __typeof__(object) weak##_##object = object;
#else
#define weakify(object) try{} @finally{} {} __block __typeof__(object) block##_##object = object;
#endif
#endif
#endif

#ifndef strongify
#if DEBUG
#if __has_feature(objc_arc)
#define strongify(object) autoreleasepool{} __typeof__(object) object = weak##_##object;
#else
#define strongify(object) autoreleasepool{} __typeof__(object) object = block##_##object;
#endif
#else
#if __has_feature(objc_arc)
#define strongify(object) try{} @finally{} __typeof__(object) object = weak##_##object;
#else
#define strongify(object) try{} @finally{} __typeof__(object) object = block##_##object;
#endif
#endif
#endif

#endif /* HXUtilsMacro_h */
