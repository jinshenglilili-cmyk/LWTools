//
//  HXMessageInterceptor.h
//  HXUtils
//
//  Created by liwei on 2021/11/30.
//  Copyright © 2021 liwei. All rights reserved.
//

//  From http://stackoverflow.com/questions/3498158/intercept-obj-c-delegate-messages-within-a-subclass
#import <Foundation/Foundation.h>

@interface MessageInterceptor : NSObject

@property (nonatomic, weak) id receiver;
@property (nonatomic, weak) id middleMan;

@end
