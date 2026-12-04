//
//  HTKLoginItem.m
//  HapticKey
//
//  Created by Yoshimasa Niwa on 1/23/18.
//  Copyright © 2018 Yoshimasa Niwa. All rights reserved.
//

#import "HTKLoginItem.h"

@import ServiceManagement;
@import os.log;

NS_ASSUME_NONNULL_BEGIN

static BOOL IsRegisteredLoginItemStatus(SMAppServiceStatus status)
{
    switch (status) {
        case SMAppServiceStatusEnabled:
        case SMAppServiceStatusRequiresApproval:
            return YES;
        case SMAppServiceStatusNotRegistered:
        case SMAppServiceStatusNotFound:
            return NO;
        default:
            return NO;
    }
}

@interface HTKLoginItem ()

@property (nonatomic, readonly) SMAppService *service;

@end

@implementation HTKLoginItem

- (instancetype)init
{
    if (self = [super init]) {
        _service = SMAppService.mainAppService;
    }
    return self;
}

- (BOOL)isEnabled
{
    return IsRegisteredLoginItemStatus(self.service.status);
}

- (BOOL)setEnabled:(BOOL)enabled error:(NSError * _Nullable * _Nullable)outError
{
    if (self.enabled == enabled) {
        return YES;
    }

    NSError *error = nil;
    BOOL succeeded;
    if (enabled) {
        succeeded = [self.service registerAndReturnError:&error];
        if (!succeeded && error.code == kSMErrorAlreadyRegistered) {
            succeeded = YES;
        }
    } else {
        succeeded = [self.service unregisterAndReturnError:&error];
        if (!succeeded && error.code == kSMErrorJobNotFound) {
            succeeded = YES;
        }
    }

    if (!succeeded) {
        os_log_error(OS_LOG_DEFAULT, "Fail to %{public}@ login item: %{public}@", enabled ? @"register" : @"unregister", error);
        if (outError) {
            *outError = error;
        }
        return NO;
    }

    os_log_info(OS_LOG_DEFAULT, "%{public}@ login item", enabled ? @"Registered" : @"Unregistered");
    return YES;
}

@end

NS_ASSUME_NONNULL_END
