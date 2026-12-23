package com.henninghall.date_picker;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import com.facebook.react.bridge.Arguments;
import com.facebook.react.bridge.ReactApplicationContext;
import com.facebook.react.bridge.ReadableMap;
import com.facebook.react.bridge.WritableMap;

import net.time4j.android.ApplicationStarter;

public class DatePickerModule extends NativeRNDatePickerSpec {

    private final DatePickerModuleImpl module;

    DatePickerModule(ReactApplicationContext context) {
        super(context);
        ApplicationStarter.initialize(context, false); // false = no need to prefetch on time data background tread
        module = new DatePickerModuleImpl(context, this);
    }

    @Override
    public void openPicker(ReadableMap props){
        module.openPicker(props);
    }

    @Override
    public void closePicker(){
        module.closePicker();
    }

    /** 通过 TurboModule EventEmitter 向 JS 发送确认结果 */
    void emitConfirmEvent(String date, @Nullable String id) {
        WritableMap event = Arguments.createMap();
        event.putString("date", date);
        if (id != null) {
            event.putString("id", id);
        }
        emitOnConfirm(event);
    }

    /** 通过 TurboModule EventEmitter 向 JS 发送取消结果 */
    void emitCancelEvent(@Nullable String id) {
        WritableMap event = Arguments.createMap();
        if (id != null) {
            event.putString("id", id);
        }
        emitOnCancel(event);
    }

    @Override
    @NonNull
    public String getName() {
        return DatePickerModuleImpl.NAME;
    }
}
