package com.henninghall.date_picker;

import androidx.annotation.Nullable;

import com.facebook.react.bridge.Arguments;
import com.facebook.react.bridge.WritableMap;
import com.facebook.react.uimanager.events.Event;

/** Fabric 直接事件，对应 JS onSpinnerStateChange */
public class SpinnerStateChangeEvent extends Event<SpinnerStateChangeEvent> {

    public static final String EVENT_NAME = "topSpinnerStateChange";

    private final String spinnerState;
    @Nullable private final String id;

    public SpinnerStateChangeEvent(int surfaceId, int viewTag, String spinnerState, @Nullable String id) {
        super(surfaceId, viewTag);
        this.spinnerState = spinnerState;
        this.id = id;
    }

    @Override
    public String getEventName() {
        return EVENT_NAME;
    }

    @Override
    public boolean canCoalesce() {
        return false;
    }

    @Override
    protected WritableMap getEventData() {
        WritableMap event = Arguments.createMap();
        event.putString("spinnerState", spinnerState);
        if (id != null) {
            event.putString("id", id);
        }
        return event;
    }
}
