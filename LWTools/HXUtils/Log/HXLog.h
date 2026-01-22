//
//  HXLog.h
//  HXUtils
//
//  Created by liwei on 2021/11/29.
//  Copyright © 2021 liwei. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, HX_LOG_LEVEL) {
    HX_LOG_LEVEL_ERROR = 1,
    HX_LOG_LEVEL_WARNING,
    HX_LOG_LEVEL_INFO,
    HX_LOG_LEVEL_DEBUG
};

FOUNDATION_EXPORT void HXLog(NSString *fmt, ...) NS_FORMAT_FUNCTION(1,2);
FOUNDATION_EXPORT void HXLogDebug(NSString *fmt, ...) NS_FORMAT_FUNCTION(1,2);
FOUNDATION_EXPORT void HXLogInfo(NSString *fmt, ...) NS_FORMAT_FUNCTION(1,2);
FOUNDATION_EXPORT void HXLogWarning(NSString *fmt, ...) NS_FORMAT_FUNCTION(1,2);
FOUNDATION_EXPORT void HXLogError(NSString *fmt, ...) NS_FORMAT_FUNCTION(1,2);

#define DLog(fmt, ...) HXLogDebug((@"File: %s, Function: %s, [Line: %d]\n" fmt), \
[[[NSString stringWithUTF8String:__FILE__] lastPathComponent] UTF8String], \
__PRETTY_FUNCTION__, __LINE__, ##__VA_ARGS__)
