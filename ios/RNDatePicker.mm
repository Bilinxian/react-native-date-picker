#import "RNDatePicker.h"
#import "DatePicker.h"

#import "RCTConvert.h"
#import <React/RCTConversions.h>
#import <react/renderer/components/RNDatePickerSpecs/ComponentDescriptors.h>
#import <react/renderer/components/RNDatePickerSpecs/EventEmitters.h>
#import <react/renderer/components/RNDatePickerSpecs/Props.h>
#import <react/renderer/components/RNDatePickerSpecs/RCTComponentViewHelpers.h>
#import "RCTFabricComponentsPlugins.h"

using namespace facebook::react;

@interface RNDatePicker () <RCTRNDatePickerViewProtocol>
@end

@implementation RNDatePicker {
    DatePicker *_picker;
    UIView *_view;
    UILabel *_label;
    NSInteger _reactMinuteInterval;
}

+ (ComponentDescriptorProvider)componentDescriptorProvider
{
    return concreteComponentDescriptorProvider<RNDatePickerComponentDescriptor>();
}

NSDate* iso8601StringToNSDate(const std::string &iso8601String) {
    NSString *nsString = [NSString stringWithUTF8String:iso8601String.c_str()];
    NSISO8601DateFormatter *isoFormatter = [[NSISO8601DateFormatter alloc] init];
    isoFormatter.formatOptions = NSISO8601DateFormatWithInternetDateTime | NSISO8601DateFormatWithFractionalSeconds;
    NSDate *date = [isoFormatter dateFromString:nsString];
    return date;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    if ((self = [super initWithFrame:frame])) {
        static const auto defaultProps = std::make_shared<const RNDatePickerProps>();
        _props = defaultProps;

        _picker = [[DatePicker alloc] initWithFrame:_view.bounds];
        [_picker setup];

        [_picker addTarget:self action:@selector(didChange:)
          forControlEvents:UIControlEventValueChanged];

        _reactMinuteInterval = 1;

        self.contentView = _picker;
    }
    return self;
}


RCT_NOT_IMPLEMENTED(- (instancetype)initWithCoder:(NSCoder *)aDecoder)

- (void)setContentView:(UIView *)contentView
{
    [super setContentView:_picker];
}

- (void)updateProps:(Props::Shared const &)props oldProps:(Props::Shared const &)oldProps
{
    const auto &oldViewProps = *std::static_pointer_cast<RNDatePickerProps const>(oldProps ? oldProps : _props); //_props equ
    const auto &newViewProps = *std::static_pointer_cast<RNDatePickerProps const>(props);

    //  date
    if(oldViewProps.date != newViewProps.date) {
        [_picker setDate: iso8601StringToNSDate(newViewProps.date)];
    }

    //  locale
    if(oldViewProps.locale != newViewProps.locale) {
        NSString *convertedLocale = RCTNSStringFromString(newViewProps.locale);
        NSLocale *locale = [[NSLocale alloc] initWithLocaleIdentifier:convertedLocale];
        [_picker setLocale:locale];
    }

    // maximumDate
    if(oldViewProps.maximumDate != newViewProps.maximumDate) {
        [_picker setMaximumDate: iso8601StringToNSDate(newViewProps.maximumDate)];
    }

    //  minimumDate
    if(oldViewProps.minimumDate != newViewProps.minimumDate) {
        [_picker setMinimumDate: iso8601StringToNSDate(newViewProps.minimumDate)];
    }

    //  setMinuteInterval
    if (oldViewProps.minuteInterval != newViewProps.minuteInterval) {
        [_picker setMinuteInterval:newViewProps.minuteInterval];
        _reactMinuteInterval = newViewProps.minuteInterval;
    }

    // mode
    if (oldViewProps.mode != newViewProps.mode) {
        if(newViewProps.mode == RNDatePickerMode::Time) [_picker setDatePickerMode:UIDatePickerModeTime];
        if(newViewProps.mode == RNDatePickerMode::Date) [_picker setDatePickerMode:UIDatePickerModeDate];
        if(newViewProps.mode == RNDatePickerMode::Datetime) [_picker setDatePickerMode:UIDatePickerModeDateAndTime];
        // We need to set minuteInterval after setting datePickerMode, otherwise minuteInterval is invalid in time mode.
        _picker.minuteInterval = _reactMinuteInterval;
    }

    //  timeZoneOffsetInMinutes
    if (oldViewProps.timeZoneOffsetInMinutes != newViewProps.timeZoneOffsetInMinutes) {
        NSString *newString = RCTNSStringFromString(newViewProps.timeZoneOffsetInMinutes);
        [_picker setTimeZoneOffsetInMinutes:newString];
    }

    // text color
    if(oldViewProps.textColor != newViewProps.textColor){
        NSString *textColor = RCTNSStringFromString(newViewProps.textColor);
        [_picker setTextColorProp:textColor];
    }

    [super updateProps:props oldProps:oldProps];
}

-(void)didChange:(RNDatePicker *)sender
{
    std::dynamic_pointer_cast<const RNDatePickerEventEmitter>(_eventEmitter)
    ->onChange(RNDatePickerEventEmitter::OnChange{ .timestamp = _picker.date.timeIntervalSince1970 * 1000.0f });
}

@end
