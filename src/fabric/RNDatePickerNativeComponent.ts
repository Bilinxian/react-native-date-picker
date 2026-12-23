import {codegenNativeComponent, CodegenTypes, HostComponent, ViewProps} from 'react-native';

type DateEvent = {
  timestamp?: CodegenTypes.Double;
  date?: string;
  dateString?: string;
  id?: string;
};
type CancelEvent = {};
type SpinnerStateEvent = {
  spinnerState: string;
  id?: string;
};

export interface NativeProps extends ViewProps {
  locale?: string;
  date: string;
  maximumDate?: string;
  minimumDate?: string;
  minuteInterval?: CodegenTypes.Int32;
  mode?: CodegenTypes.WithDefault<'date' | 'time' | 'datetime', 'datetime'>;


  // Type has to be string to allow null/undefined as value.
  // For timezoneOffset, undefined and 0 means different things. 0 means GMT and undefined means device timezone.
  timeZoneOffsetInMinutes?: string | null;
  textColor?: string;
  dividerColor?: string;
  buttonColor?: string;
  is24hourSource?: CodegenTypes.WithDefault<'locale' | 'device', 'device'>;
  theme?: CodegenTypes.WithDefault<'light' | 'dark' | 'auto', 'auto'>;

  // Modal props
  modal?: boolean;
  open?: boolean;
  confirmText?: string;
  cancelText?: string;
  title?: string;
  onConfirm?: CodegenTypes.BubblingEventHandler<DateEvent>;
  onCancel?: CodegenTypes.BubblingEventHandler<CancelEvent>;
  onChange: CodegenTypes.BubblingEventHandler<DateEvent>;
  onSpinnerStateChange?: CodegenTypes.DirectEventHandler<SpinnerStateEvent>;
}

export default codegenNativeComponent<NativeProps>('RNDatePicker') as HostComponent<NativeProps>;
