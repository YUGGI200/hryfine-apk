package com.yugg.backup;

import android.app.Activity;
import android.view.View;
import android.widget.ImageView;
import java.util.Locale;

/**
 * v21 preview policy & NewDialActivity.initShow() hook for custom analog faces.
 * Decision helpers are pure Java so they can be unit-tested directly on JVM.
 */
public final class YuggPreview {
    public static final int DECISION_FALSE_NOOP = 0;
    public static final int DECISION_TRUE_KEEP = 1;
    public static final int DECISION_TRUE_LOCK = 2;
    public static final int DECISION_FALSE_SAVE_PRE = 3;
    public static final int DECISION_FALSE_DEACTIVATE = 4;

    private YuggPreview() {}

    public static String normalizeCode(String code) {
        if (code == null) return null;
        String s = code.trim().toLowerCase(Locale.US);
        return s.length() == 0 ? null : s;
    }

    public static boolean isDial(String code, String dial) {
        String c = normalizeCode(code);
        String d = normalizeCode(dial);
        if (c == null || d == null || d.length() != 4) return false;
        return c.equals(d) || c.equals(d.substring(2) + d.substring(0, 2));
    }

    /** Custom digital slot is 0x9FA2 (LE "a29f", BE "9fa2"). */
    public static boolean isDigitalCustomSlot(String code) {
        return isDial(code, "a29f");
    }

    /**
     * Pure state-machine for whether an active custom analog face should be shown.
     * Fixes v14-v20 bug where pre.equals(cur) within ACCEPT_MS immediately called deactivate()
     * before the watch answered the post-push BLE face query.
     */
    public static int decideAnalog(
            boolean act,
            String curRaw,
            String lockedRaw,
            String dialRaw,
            String preRaw,
            long ageMs,
            long acceptMs) {
        if (!act) return DECISION_FALSE_NOOP;
        String cur = normalizeCode(curRaw);
        String locked = normalizeCode(lockedRaw);
        String dial = normalizeCode(dialRaw);
        String pre = normalizeCode(preRaw);

        if (locked != null) {
            if (cur == null) return DECISION_FALSE_NOOP;
            if (locked.equals(cur)) return DECISION_TRUE_KEEP;
            return DECISION_FALSE_DEACTIVATE;
        }
        if (cur == null) {
            return ageMs > acceptMs ? DECISION_FALSE_DEACTIVATE : DECISION_FALSE_NOOP;
        }
        if (isDial(cur, dial)) {
            return DECISION_TRUE_LOCK;
        }
        if (isDigitalCustomSlot(cur)) {
            return DECISION_FALSE_DEACTIVATE;
        }
        if (pre == null) {
            return DECISION_FALSE_SAVE_PRE;
        }
        if (!pre.equals(cur)) {
            return ageMs <= acceptMs ? DECISION_TRUE_LOCK : DECISION_FALSE_DEACTIVATE;
        }
        /* Watch still reports the pre-push face code: wait until ACCEPT_MS elapses. */
        return ageMs <= acceptMs ? DECISION_FALSE_NOOP : DECISION_FALSE_DEACTIVATE;
    }

    /**
     * Called at the start of NewDialActivity.initShow().
     * Returns true ONLY when the custom analog bitmap was actually applied to previewImg,
     * so initShow() skips getDetail() and never overwrites it with the Dial Mall template.
     */
    public static boolean applyNewDialAnalog(Activity a) {
        try {
            if (a == null || a.isFinishing()) return false;
            YuggV12.sync(a);
            if (!YuggV12.analogOnWatch()) return false;
            YuggV12.Holder h = YuggV12.holders.get(a);
            if (h != null) {
                h.key = -1L;
                h.apply();
            }
            int imgId = a.getResources().getIdentifier("new_dial_preview_img", "id", a.getPackageName());
            if (imgId == 0) return false;
            View v = a.findViewById(imgId);
            if (!(v instanceof ImageView)) return false;
            ImageView img = (ImageView) v;
            return "yugg_analog".equals(img.getTag()) && img.getDrawable() != null;
        } catch (Throwable t) {
            return false;
        }
    }
}
