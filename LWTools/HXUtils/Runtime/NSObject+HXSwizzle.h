//
//  NSObject+HXSwizzle.h
//  HXUtils
//
//  Created by liwei on 2021/11/29.
//  Copyright © 2021 liwei. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <objc/message.h>

@interface NSObject (Swizzle)

+ (BOOL)hx_swizzleMethod:(SEL)originalSelector withMethod:(SEL)swizzledSelector;
+ (BOOL)hx_swizzleClassMethod:(SEL)originalSelector withClassMethod:(SEL)swizzledSelector;
+ (NSInvocation *)hx_swizzleMethod:(SEL)originalSelector withBlock:(id)block;
+ (NSInvocation *)hx_swizzleClassMethod:(SEL)originalSelector withBlock:(id)block;

@end

/**
 动态交换实例方法
 */
void swizzleInstanceSelector(Class cls, SEL originalSelector, SEL swizzledSelector);

/**
 动态交换类方法
 */
void swizzleClassSelector(Class cls, SEL originalSelector, SEL swizzledSelector);
