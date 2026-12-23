package com.henninghall.date_picker;

import android.view.View;

import com.facebook.react.bridge.ReactContext;
import com.facebook.react.uimanager.UIManagerHelper;
import com.facebook.react.uimanager.events.EventDispatcher;
import com.henninghall.date_picker.ui.SpinnerState;

import java.util.Calendar;

/**
 * 内联 PickerView 的 Fabric 事件入口。
 * 弹窗里的 PickerView 不在 React 树上，这里会直接跳过。
 */
public class Emitter {

    public static void onSpinnerStateChange(SpinnerState spinnerState, String id, View view) {
        EventDispatcher dispatcher = getDispatcher(view);
        if (dispatcher == null) {
            return;
        }
        dispatcher.dispatchEvent(
                new SpinnerStateChangeEvent(
                        UIManagerHelper.getSurfaceId(view),
                        view.getId(),
                        spinnerState.toString(),
                        id));
    }

    public static void onDateChange(Calendar date, String displayValueString, String id, View view) {
        EventDispatcher dispatcher = getDispatcher(view);
        if (dispatcher == null) {
            return;
        }
        dispatcher.dispatchEvent(
                new DateChangeEvent(
                        UIManagerHelper.getSurfaceId(view),
                        view.getId(),
                        Utils.dateToIso(date),
                        displayValueString,
                        id));
    }

    private static EventDispatcher getDispatcher(View view) {
        if (view == null || view.getId() == View.NO_ID) {
            return null;
        }
        if (!(view.getContext() instanceof ReactContext)) {
            return null;
        }
        return UIManagerHelper.getEventDispatcherForReactTag(
                (ReactContext) view.getContext(), view.getId());
    }
}
