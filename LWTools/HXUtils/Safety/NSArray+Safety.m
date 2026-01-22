//
//  NSArray+Safety.m
//  HYXJ
//
//  Created by liwei on 2021/8/13.
//  Copyright © 2021年 liwei. All rights reserved.
//

#import "NSArray+Safety.h"
#import "NSObject+HXSwizzle.h"

#ifdef kSafetyEnabled
#define kNSArraySafetyEnabled kSafetyEnabled
#else
#define kNSArraySafetyEnabled 1
#endif

/**
    类簇    解释
 __NSArray0    空数组，例如：array0 = [[NSArray alloc] init];
 __NSArrayI    不可变数组，例如：arrayI = @[@”a”,@”b”];
 __NSArrayM    可变数组，例如：arrayM = [arrayI mutableCopy];
 __NSSingleObjectArrayI    单元素数组，例如：soArrayI = @[@”a”];
 __NSPlaceholderArray    [NSArray alloc];
 */
@implementation NSArray (Safety)
#if kNSArraySafetyEnabled
+ (void)load {
    @autoreleasepool {
        Class cls0 = NSClassFromString(@"__NSArray0");
        
        swizzleInstanceSelector(cls0, @selector(objectAtIndex:), @selector(array0_objectAtIndex:));
        swizzleInstanceSelector(cls0, @selector(objectAtIndexedSubscript:), @selector(array0_objectAtIndexedSubscript:));
        Class clsI = NSClassFromString(@"__NSArrayI");
        swizzleInstanceSelector(clsI, @selector(objectAtIndex:), @selector(arrayI_objectAtIndex:));
        swizzleInstanceSelector(clsI, @selector(objectAtIndexedSubscript:), @selector(arrayI_objectAtIndexedSubscript:));
        Class clsS = NSClassFromString(@"__NSSingleObjectArrayI");
        swizzleInstanceSelector(clsS, @selector(objectAtIndex:), @selector(singleArrayI_objectAtIndex:));
        swizzleInstanceSelector(clsS, @selector(objectAtIndexedSubscript:), @selector(singleArrayI_objectAtIndexedSubscript:));
        Class clsP = NSClassFromString(@"__NSPlaceholderArray");
        swizzleInstanceSelector(clsP, @selector(initWithObjects:count:), @selector(_initWithObjects:count:));
        swizzleClassSelector(self, @selector(arrayWithObjects:count:), @selector(_arrayWithObjects:count:));
    }
}

#pragma mark - -(id)objectAtIndex:
- (id _Nonnull)array0_objectAtIndex:(NSUInteger)index {
    if (index < self.count) {
        return [self array0_objectAtIndex:index];
    }
    return nil;
}

- (id _Nonnull)array0_objectAtIndexedSubscript:(NSUInteger)index {
    if (index < self.count) {
        return [self array0_objectAtIndexedSubscript:index];
    }
    return nil;
}

- (id _Nonnull)arrayI_objectAtIndex:(NSUInteger)index {
    if (index < self.count) {
        return [self arrayI_objectAtIndex:index];
    }
    return nil;
}

- (id _Nonnull)arrayI_objectAtIndexedSubscript:(NSUInteger)index {
    if (index < self.count) {
        return [self arrayI_objectAtIndexedSubscript:index];
    }
    return nil;
}

- (id _Nonnull)singleArrayI_objectAtIndex:(NSUInteger)index {
    if (index < self.count) {
        return [self singleArrayI_objectAtIndex:index];
    }
    return nil;
}

- (id _Nonnull)singleArrayI_objectAtIndexedSubscript:(NSUInteger)index {
    if (index < self.count) {
        return [self singleArrayI_objectAtIndexedSubscript:index];
    }
    return nil;
}

- (instancetype _Nonnull)_initWithObjects:(id  _Nonnull const __unsafe_unretained * _Nullable)objects count:(NSUInteger)cnt {
    id __unsafe_unretained safeObjects[cnt];
    NSUInteger index = 0;
    for (NSUInteger i = 0; i < cnt; ++ i) {
        if (objects[i] != nil) {
            safeObjects[index++] = objects[i];
        }
    }
    return [self _initWithObjects:safeObjects count:index];
}

+ (instancetype _Nonnull)_arrayWithObjects:(id  _Nonnull const __unsafe_unretained * _Nonnull)objects count:(NSUInteger)cnt {
    id __unsafe_unretained safeObjects[cnt];
    NSUInteger index = 0;
    for (NSUInteger i = 0; i < cnt; ++ i) {
        if (objects[i] != nil) {
            safeObjects[index++] = objects[i];
        }
    }
    return [self _arrayWithObjects:safeObjects count:index];
}
#endif
@end

@implementation NSMutableArray (Safety)
#if kNSArraySafetyEnabled
+ (void)load {
    @autoreleasepool {
        Class clsM = NSClassFromString(@"__NSArrayM");
        swizzleInstanceSelector(clsM, @selector(objectAtIndex:), @selector(_objectAtIndex:));
        swizzleInstanceSelector(clsM, @selector(objectAtIndexedSubscript:), @selector(_objectAtIndexedSubscript:));
        swizzleInstanceSelector(clsM, @selector(addObject:), @selector(_addObject:));
        swizzleInstanceSelector(clsM, @selector(setObject:atIndexedSubscript:), @selector(_setObject:atIndexedSubscript:));
        swizzleInstanceSelector(clsM, @selector(insertObject:atIndex:), @selector(_insertObject:atIndex:));
        swizzleInstanceSelector(clsM, @selector(removeObjectAtIndex:), @selector(_removeObjectAtIndex:));
        swizzleInstanceSelector(clsM, @selector(replaceObjectAtIndex:withObject:), @selector(_replaceObjectAtIndex:withObject:));
    }
}

- (void)_addObject:(nonnull id)obj {
    if (obj) {
        [self _addObject:obj];
    }
}

- (id _Nonnull)_objectAtIndex:(NSUInteger)index {
    if (index < self.count) {
        return [self _objectAtIndex:index];
    }
    return nil;
}

- (id _Nonnull)_objectAtIndexedSubscript:(NSUInteger)index {
    if (index < self.count) {
        return [self _objectAtIndexedSubscript:index];
    }
    return nil;
}

- (void)_setObject:(nonnull id)obj atIndexedSubscript:(NSUInteger)index {
    if (obj && index <= self.count) {
        [self _setObject:obj atIndexedSubscript:index];
    }
}

- (void)_insertObject:(nonnull id)obj atIndex:(NSUInteger)index {
    if (obj && index <= self.count) {
        [self _insertObject:obj atIndex:index];
    }
}

- (void)_replaceObjectAtIndex:(NSUInteger)index withObject:(nonnull id)obj {
    if (!obj) {
        [self removeObjectAtIndex:index];
    } else if (index < self.count) {
        [self _replaceObjectAtIndex:index withObject:obj];
    }
}

- (void)_removeObjectAtIndex:(NSUInteger)index {
    if (index < self.count) {
        [self _removeObjectAtIndex:index];
    }
}
#endif
@end
