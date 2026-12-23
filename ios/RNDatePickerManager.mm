#import <React/RCTLog.h>
#import <React/RCTUIManager.h>
#import <React/RCTViewManager.h>

#import "RNDatePickerManager.h"
#import "RCTConvert.h"
#import "DatePicker.h"
#import "RNDatePicker.h"

@implementation RCTConvert(UIDatePicker)

RCT_ENUM_CONVERTER(UIDatePickerMode, (@{
  @"time": @(UIDatePickerModeTime),
  @"date": @(UIDatePickerModeDate),
  @"datetime": @(UIDatePickerModeDateAndTime),
  @"countdown": @(UIDatePickerModeCountDownTimer), // not supported yet
}), UIDatePickerModeTime, integerValue)

@end

@implementation RNDatePickerManager

RCT_EXPORT_MODULE(RNDatePicker)

- (NSDate *)convertToNSDate:(id)input {
    if (!input) return nil;
    std::string isoString = [input UTF8String];
    NSString *nsString = [NSString stringWithUTF8String:isoString.c_str()];
    NSISO8601DateFormatter *isoFormatter = [[NSISO8601DateFormatter alloc] init];
    isoFormatter.formatOptions = NSISO8601DateFormatWithInternetDateTime | NSISO8601DateFormatWithFractionalSeconds;
    NSDate *date = [isoFormatter dateFromString:nsString];
    return date;
}

- (UIView *)view
{
  return [RNDatePicker new];
}

RCT_EXPORT_VIEW_PROPERTY(text, NSString)

RCT_CUSTOM_VIEW_PROPERTY(date, id, DatePicker)
{
    NSDate *date = [self convertToNSDate:json];
    if (date) {
        [view setDate:date];
    }
}

RCT_EXPORT_VIEW_PROPERTY(locale, NSLocale)

RCT_CUSTOM_VIEW_PROPERTY(minimumDate, id, DatePicker)
{
    NSDate *date = [self convertToNSDate:json];
    if (date) {
        [view setMinimumDate:date];
    }
}

RCT_CUSTOM_VIEW_PROPERTY(maximumDate, id, DatePicker)
{
    NSDate *date = [self convertToNSDate:json];
    if (date) {
        [view setMaximumDate:date];
    }
}

RCT_EXPORT_VIEW_PROPERTY(minuteInterval, NSInteger)
RCT_EXPORT_VIEW_PROPERTY(onChange, RCTBubblingEventBlock)
RCT_REMAP_VIEW_PROPERTY(mode, datePickerMode, UIDatePickerMode)

RCT_CUSTOM_VIEW_PROPERTY(timeZoneOffsetInMinutes, NSString, DatePicker)
{
    [view setTimeZoneOffsetInMinutes:[RCTConvert NSString:json]];
}

RCT_CUSTOM_VIEW_PROPERTY(textColor, NSString, DatePicker)
{
    [view setTextColorProp:[RCTConvert NSString:json]];
}

// 弹窗模式 openPicker / closePicker 已移至 TurboModule RNDatePickerModule

@end


