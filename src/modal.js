import {useCallback, useEffect, useRef} from 'react';
import {Platform} from 'react-native';

import NativeRNDatePicker from './fabric/NativeRNDatePicker';

/**
 * @param {ModalProps} props
 * @param {ModalProps | undefined} prevProps
 */
const shouldOpenModal = (props, prevProps) => {
  if (!props.modal) return false;
  if (!props.open) return false;
  const currentlyOpen = prevProps?.open;
  if (currentlyOpen) return false;
  return true;
};

/**
 * @param {ModalProps} props
 * @param {ModalProps | undefined} prevProps
 * @param {boolean} isClosing
 */
const shouldCloseModal = (props, prevProps, isClosing) => {
  if (!props.modal) return false;
  if (props.open) return false;
  const currentlyOpen = prevProps?.open;
  if (!currentlyOpen) return false;
  if (isClosing) return false;
  return true;
};

/**
 *
 * @template T
 * @param {T} value
 * @returns {T | undefined}
 */
const usePrevious = (value) => {
  /** @type {React.MutableRefObject<T | undefined>} */
  const ref = useRef();
  useEffect(() => {
    ref.current = value;
  });
  return ref.current;
};

/** @param {{props: ModalProps, id: string | undefined }} props */
export const useModal = ({props, id}) => {
  const closing = useRef(false);
  const previousProps = usePrevious(props);

  const onConfirm = useCallback(
    (params) => {
      if (params.id !== id) return;
      closing.current = true;
      const date = Platform.select({
        ios: params.timestamp,
        android: params.date,
      });
      if (props.onConfirm) props.onConfirm(new Date(date));
    },
    [id, props],
  );

  const onCancel = useCallback(
    (params) => {
      if (params?.id !== id) return;
      closing.current = true;
      if (props.onCancel) props.onCancel();
    },
    [id, props],
  );

  // open
  useEffect(() => {
    if (shouldOpenModal(props, previousProps)) {
      closing.current = false;
      // iOS 与 Android 均为 TurboModule：结果通过 onConfirm / onCancel 事件回传，按 id 区分实例
      NativeRNDatePicker.openPicker(props);
    }
  }, [previousProps, props]);

  // close
  useEffect(() => {
    if (shouldCloseModal(props, previousProps, closing.current)) {
      closing.current = true;
      NativeRNDatePicker.closePicker();
    }
  }, [previousProps, props]);

  useEffect(() => {
    // 新架构 TurboModule EventEmitter：直接订阅 onConfirm / onCancel，返回值可单独 remove
    const confirmSubscription = NativeRNDatePicker.onConfirm(onConfirm);
    const cancelSubscription = NativeRNDatePicker.onCancel(onCancel);
    // 只移除本实例的订阅；避免影响同时挂载的其他弹窗
    return () => {
      confirmSubscription.remove();
      cancelSubscription.remove();
    };
  }, [onCancel, onConfirm]);
};
