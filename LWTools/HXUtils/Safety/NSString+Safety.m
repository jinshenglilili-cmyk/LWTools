//
//  NSString+Safety.m
//  HXUtils
//
//  Created by liuyw on 2021/12/3.
//  Copyright © 2021年 liwei. All rights reserved.
//

#import "NSString+Safety.h"
#import "NSObject+HXSwizzle.h"

#ifdef kSafetyEnabled
#define kNSStringSafetyEnabled kSafetyEnabled
#else
#define kNSStringSafetyEnabled 1
#endif
@implementation NSString (Safety)
#if kNSStringSafetyEnabled
+ (void)load {
    @autoreleasepool {
        Class class = NSClassFromString(@"__NSCFConstantString");
        swizzleInstanceSelector(class, @selector(characterAtIndex:), @selector(hxCrashCharacterAtIndex:));
        swizzleInstanceSelector(class, @selector(substringFromIndex:), @selector(hxCrashSubstringFromIndex:));
        swizzleInstanceSelector(class, @selector(substringToIndex:), @selector(hxCrashSubstringToIndex:));
        swizzleInstanceSelector(class, @selector(substringWithRange:), @selector(hxCrashSubstringWithRange:));
        swizzleInstanceSelector(class, @selector(stringByReplacingOccurrencesOfString:withString:options:range:), @selector(hxCrashStringByReplacingOccurrencesOfString:withString:options:range:));
        swizzleInstanceSelector(class, @selector(stringByReplacingCharactersInRange:withString:), @selector(hxCrashStringByReplacingCharactersInRange:withString:));
    }
}

- (unichar)hxCrashCharacterAtIndex:(NSUInteger)index {
    unichar characteristic = '\0';
    if (index < self.length) {
        characteristic = [self hxCrashCharacterAtIndex:index];
    }
    return characteristic;
}

- (NSString *)hxCrashSubstringFromIndex:(NSUInteger)from {
    NSString *subString = nil;
    if (from <= self.length) {
        subString = [self hxCrashSubstringFromIndex:from];
    }
    return subString;
}

- (NSString *)hxCrashSubstringToIndex:(NSUInteger)to {
    NSString *subString = nil;
    if (to <= self.length) {
        subString = [self hxCrashSubstringToIndex:to];
    }
    return subString;
}

- (NSString *)hxCrashSubstringWithRange:(NSRange)range {
    NSString *subString = nil;
    if (range.location <= self.length
        && range.length <= self.length
        && range.location + range.length <= self.length) {
            subString = [self hxCrashSubstringWithRange:range];
    }
    return subString;
}

- (NSString *)hxCrashStringByReplacingOccurrencesOfString:(NSString *)target withString:(NSString *)replacement options:(NSStringCompareOptions)options range:(NSRange)range {
    NSString *newString = nil;
    if (range.location <= self.length
        && range.length <= self.length
        && range.location + range.length <= self.length) {
        newString = [self hxCrashStringByReplacingOccurrencesOfString:target withString:replacement options:options range:range];
    }
    return newString;
}

- (NSString *)hxCrashStringByReplacingCharactersInRange:(NSRange)range withString:(NSString *)replacement {
    NSString *newString = nil;
    if (range.location <= self.length
        && range.length <= self.length
        && range.location + range.length <= self.length) {
        newString = [self hxCrashStringByReplacingCharactersInRange:range withString:replacement];
    }
    return newString;
}
#endif
@end
