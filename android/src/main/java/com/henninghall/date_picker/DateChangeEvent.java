package com.henninghall.date_picker;

import androidx.annotation.Nullable;

import com.facebook.react.bridge.Arguments;
import com.facebook.react.bridge.WritableMap;
import com.facebook.react.uimanager.events.Event;

/** Fabric 冒泡事件，对应 JS onChange */
public class DateChangeEvent extends Event<DateChangeEvent> {

    public static final String EVENT_NAME = "topChange";

    private final String date;
    private final String dateString;
    @Nullable private final String id;

    public DateChangeEvent(int surfaceId, int viewTag, String date, String dateString, @Nullable String id) {
        super(surfaceId, viewTag);
        this.date = date;
        this.dateString = dateString;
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
        event.putString("date", date);
        event.putString("dateString", dateString);
        if (id != null) {
            event.putString("id", id);
        }
        return event;
    }
}
