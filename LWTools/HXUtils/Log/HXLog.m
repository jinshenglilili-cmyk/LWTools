//
//  HXLog.m
//  HXUtils
//
//  Created by liwei on 2021/11/29.
//  Copyright © 2021 liwei. All rights reserved.
//

#import "HXLog.h"
@import UIKit;

FOUNDATION_EXPORT void HXLog(NSString *fmt, ...) {
    va_list args;
    va_start(args, fmt);
    NSLogv(fmt, args);
    va_end(args);
}

#define HX_LOG_FUNCTION(LEVEL, NAME) \
static inline void NAME(NSString *fmt, ...) { \
NSInteger level = [[[NSProcessInfo processInfo] environment][@"HX_LOG_LEVEL"] integerValue]; \
if (level < LEVEL) return; \
va_list args; \
va_start(args, fmt); \
NSString *fmtStr = [[NSString alloc] initWithFormat:fmt arguments:args]; \
va_end(args); \
HXLog(@"%@", fmtStr); \
}

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunused-function"
HX_LOG_FUNCTION(HX_LOG_LEVEL_DEBUG, HXLogDebug_Impl)
HX_LOG_FUNCTION(HX_LOG_LEVEL_INFO, HXLogInfo_Impl)
HX_LOG_FUNCTION(HX_LOG_LEVEL_WARNING, HXLogWarning_Impl)
HX_LOG_FUNCTION(HX_LOG_LEVEL_ERROR, HXLogError_Impl)
#pragma clang diagnostic pop

FOUNDATION_EXPORT void HXLogDebug(NSString *fmt, ...) {
    va_list args;
    va_start(args, fmt);
    NSString *fmtStr = [[NSString alloc] initWithFormat:fmt arguments:args];
    va_end(args);
    HXLogDebug_Impl(@"[HeXin/Debug]: %@", fmtStr);
}
FOUNDATION_EXPORT void HXLogInfo(NSString *fmt, ...) {
    va_list args;
    va_start(args, fmt);
    NSString *fmtStr = [[NSString alloc] initWithFormat:fmt arguments:args];
    va_end(args);
    HXLogDebug_Impl(@"[HeXin/Info]: %@", fmtStr);
}
FOUNDATION_EXPORT void HXLogWarning(NSString *fmt, ...) {
    va_list args;
    va_start(args, fmt);
    NSString *fmtStr = [[NSString alloc] initWithFormat:fmt arguments:args];
    va_end(args);
    HXLogDebug_Impl(@"[HeXin/Warning]: %@", fmtStr);
}
FOUNDATION_EXPORT void HXLogError(NSString *fmt, ...) {
    va_list args;
    va_start(args, fmt);
    NSString *fmtStr = [[NSString alloc] initWithFormat:fmt arguments:args];
    va_end(args);
    HXLogDebug_Impl(@"[HeXin/Error]: %@", fmtStr);
}
