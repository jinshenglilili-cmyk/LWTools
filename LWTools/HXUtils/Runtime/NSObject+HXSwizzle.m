//
//  NSObject+HXSwizzle.m
//  HXUtils
//
//  Created by liwei on 2021/11/29.
//  Copyright © 2021 liwei. All rights reserved.
//

#import "NSObject+HXSwizzle.h"
#import "HXLog.h"

CG_INLINE void swizzleSelector(Class cls, SEL originalSelector, Method originalMethod, SEL swizzledSelector, Method swizzledMethod) {
    if (class_addMethod(cls, originalSelector, method_getImplementation(swizzledMethod), method_getTypeEncoding(swizzledMethod))) {
        class_replaceMethod(cls, swizzledSelector, method_getImplementation(originalMethod), method_getTypeEncoding(originalMethod));
    } else {
        method_exchangeImplementations(originalMethod, swizzledMethod);
    }
}

void swizzleInstanceSelector(Class cls, SEL originalSelector, SEL swizzledSelector) {
    Method originalMethod = class_getInstanceMethod(cls, originalSelector);
    Method swizzledMethod = class_getInstanceMethod(cls, swizzledSelector);
    swizzleSelector(cls, originalSelector, originalMethod, swizzledSelector, swizzledMethod);
}

void swizzleClassSelector(Class cls, SEL originalSelector, SEL swizzledSelector) {
    Method originalMethod = class_getClassMethod(cls, originalSelector);
    Method swizzledMethod = class_getClassMethod(cls, swizzledSelector);
    swizzleSelector(object_getClass((id)cls), originalSelector, originalMethod, swizzledSelector, swizzledMethod);
}

@implementation NSObject (Swizzle)

+ (BOOL)hx_swizzleMethod:(SEL)originalSelector withMethod:(SEL)swizzledSelector {
    Method originalMethod = class_getInstanceMethod(self, originalSelector);
    if (!originalMethod) {
        HXLogError(@"original method %@ not found for class %@", NSStringFromSelector(originalSelector), [self class]);
        return NO;
    }
    
    Method swizzledMethod = class_getInstanceMethod(self, swizzledSelector);
    if (!swizzledMethod) {
        HXLogError(@"swizzled method %@ not found for class %@", NSStringFromSelector(swizzledSelector), [self class]);
        return NO;
    }
    
    if (class_addMethod(self, originalSelector, method_getImplementation(swizzledMethod), method_getTypeEncoding(swizzledMethod))) {
        class_replaceMethod(self, swizzledSelector, method_getImplementation(originalMethod), method_getTypeEncoding(originalMethod));
    } else {
        method_exchangeImplementations(originalMethod, swizzledMethod);
    }
    
    return YES;
}

+ (BOOL)hx_swizzleClassMethod:(SEL)originalSelector withClassMethod:(SEL)swizzledSelector {
    return [object_getClass((id)self) hx_swizzleMethod:originalSelector withMethod:swizzledSelector];
}

+ (NSInvocation *)hx_swizzleMethod:(SEL)originalSelector withBlock:(id)block {
    //create block sel
    IMP blockImpl = imp_implementationWithBlock(block);
    NSString *blockSelectorString = [NSString stringWithFormat:@"_hx_block_%@_%p", NSStringFromSelector(originalSelector), block];
    SEL blockSelector = sel_registerName([blockSelectorString cStringUsingEncoding:NSUTF8StringEncoding]);
    
    //add block sel
    Method originalMethod = class_getInstanceMethod(self, originalSelector);
    const char *originalType = method_getTypeEncoding(originalMethod);
    class_addMethod(self, blockSelector, blockImpl, originalType);
    
    //swizzle
    [self hx_swizzleMethod:originalSelector withMethod:blockSelector];
    
    //return original
    NSMethodSignature *originalSignature = [NSMethodSignature signatureWithObjCTypes:originalType];
    NSInvocation *originalInvocation = [NSInvocation invocationWithMethodSignature:originalSignature];
    originalInvocation.selector = blockSelector;
    return originalInvocation;
}

+ (NSInvocation *)hx_swizzleClassMethod:(SEL)originalSelector withBlock:(id)block {
    NSInvocation *invocation = [object_getClass((id)self) hx_swizzleMethod:originalSelector withBlock:block];
    invocation.target = self;
    return invocation;
}
@end
