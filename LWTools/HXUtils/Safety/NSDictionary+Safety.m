//
//  NSDictionary+Safety.m
//  HYXJ
//
//  Created by liwei on 2021/8/13.
//  Copyright © 2021年 liwei. All rights reserved.
//

#import "NSDictionary+Safety.h"
#import "NSObject+HXSwizzle.h"

#ifdef kSafetyEnabled
#define kNSDictionarySafetyEnabled kSafetyEnabled
#else
#define kNSDictionarySafetyEnabled 1
#endif
@implementation NSDictionary (Safety)
#if kNSDictionarySafetyEnabled
+ (void)load {
    @autoreleasepool {
        swizzleInstanceSelector(self, @selector(initWithObjects:forKeys:count:), @selector(_initWithObjects:forKeys:count:));
        swizzleClassSelector(self, @selector(dictionaryWithObjects:forKeys:count:), @selector(_dictionaryWithObjects:forKeys:count:));
    }
}

+ (instancetype _Nonnull)_dictionaryWithObjects:(id  _Nonnull const __unsafe_unretained * _Nullable)objects forKeys:(id<NSCopying>  _Nonnull const __unsafe_unretained * _Nullable)keys count:(NSUInteger)cnt {
    id __unsafe_unretained safeObjects[cnt];
    id __unsafe_unretained safeKeys[cnt];
    NSUInteger j = 0;
    for (NSUInteger i = 0; i < cnt; i++) {
        id key = keys[i];
        id obj = objects[i];
        if (!key || !obj) {
            continue;
        }
        safeKeys[j] = key;
        safeObjects[j] = obj;
        j++;
    }
    return [self _dictionaryWithObjects:safeObjects forKeys:safeKeys count:j];
}

- (instancetype _Nonnull)_initWithObjects:(id  _Nonnull const __unsafe_unretained * _Nullable)objects forKeys:(id<NSCopying>  _Nonnull const __unsafe_unretained * _Nullable)keys count:(NSUInteger)cnt {
    id __unsafe_unretained safeObjects[cnt];
    id __unsafe_unretained safeKeys[cnt];
    NSUInteger j = 0;
    for (NSUInteger i = 0; i < cnt; i++) {
        id key = keys[i];
        id obj = objects[i];
        if (!key || !obj) {
            continue;
        }
        safeKeys[j] = key;
        safeObjects[j] = obj;
        j++;
    }
    return [self _initWithObjects:safeObjects forKeys:safeKeys count:j];
}
#endif
@end

@implementation NSMutableDictionary (Safety)
#if kNSDictionarySafetyEnabled
+ (void)load {
    @autoreleasepool {
        Class class = NSClassFromString(@"__NSDictionaryM");
        swizzleInstanceSelector(class, @selector(setObject:forKey:), @selector(_setObject:forKey:));
        swizzleInstanceSelector(class, @selector(setObject:forKeyedSubscript:), @selector(_setObject:forKeyedSubscript:));
        swizzleInstanceSelector(class, @selector(setValue:forKey:), @selector(_setValue:forKey:));
    }
}

- (void)_setObject:(nonnull id)anObject forKey:(nonnull id<NSCopying>)aKey {
    if (!aKey || !anObject) {
        return;
    }
    [self _setObject:anObject forKey:aKey];
}

- (void)_setValue:(nullable id)value forKey:(nonnull NSString *)key {
    if (!key || !value) {
        return;
    }
    [self _setValue:value forKey:key];
}

- (void)_setObject:(nullable id)obj forKeyedSubscript:(nonnull id<NSCopying>)key {
    if (!key || !obj) {
        return;
    }
    [self _setObject:obj forKeyedSubscript:key];
}
#endif
@end
