//
//  HTKLoginItem.h
//  HapticKey
//
//  Created by Yoshimasa Niwa on 1/23/18.
//  Copyright © 2018 Yoshimasa Niwa. All rights reserved.
//

@import Foundation;

NS_ASSUME_NONNULL_BEGIN

@interface HTKLoginItem : NSObject

@property (nonatomic, readonly, getter=isEnabled) BOOL enabled;

- (BOOL)setEnabled:(BOOL)enabled error:(NSError * _Nullable * _Nullable)error;

@end

NS_ASSUME_NONNULL_END
