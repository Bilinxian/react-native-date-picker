import {CodegenTypes, TurboModule, TurboModuleRegistry} from 'react-native';

/** 确认事件：Android 回传 date（ISO），iOS 回传 timestamp（毫秒） */
export type ConfirmEvent = {
  id?: string;
  date?: string;
  timestamp?: CodegenTypes.Double;
};

/** 取消事件 */
export type CancelEvent = {
  id?: string;
};

export interface Spec extends TurboModule {
  readonly getConstants: () => {};
  closePicker(): void;
  openPicker(props: CodegenTypes.UnsafeObject): void;

  readonly onConfirm: CodegenTypes.EventEmitter<ConfirmEvent>;
  readonly onCancel: CodegenTypes.EventEmitter<CancelEvent>;
}

export default TurboModuleRegistry.getEnforcing<Spec>('RNDatePicker');
