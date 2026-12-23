import React, {useCallback, useRef} from 'react';
import {StyleSheet} from 'react-native';

import RNDatePickerNativeComponent from './fabric/RNDatePickerNativeComponent';
import {useModal} from './modal';

/** @type {React.FC<PlatformPickerProps>} */
export const DatePickerIOS = (props) => {
  // 弹窗结果走全局事件，需用 id 区分同时挂载的多个实例（与 Android 一致）
  const thisId = useRef(Math.random().toString()).current;

  const onChange = useCallback(
    /** @param {{ nativeEvent: { timestamp: string } }} event */
    (event) => {
      const nativeTimeStamp = event.nativeEvent.timestamp;
      if (props.onDateChange) props.onDateChange(new Date(nativeTimeStamp));
    },
    [props],
  );

  /** @type {NativeProps}  */
  const modifiedProps = {
    ...props,
    onChange,
    style: [styles.datePickerIOS, props.style],
    date: props.date ? props.date.toISOString() : undefined,
    locale: props.locale ? props.locale : undefined,
    maximumDate: props.maximumDate ? props.maximumDate.toISOString() : undefined,
    minimumDate: props.minimumDate ? props.minimumDate.toISOString() : undefined,
    theme: props.theme ? props.theme : 'auto',
    id: thisId,
  };

  useModal({props: modifiedProps, id: thisId});

  if (props.modal) return null;

  return (
    <RNDatePickerNativeComponent
      {...modifiedProps}
      onStartShouldSetResponder={() => true}
      onResponderTerminationRequest={() => false}
    />
  );
};

const styles = StyleSheet.create({
  datePickerIOS: {
    height: 216,
    width: 310,
  },
});
