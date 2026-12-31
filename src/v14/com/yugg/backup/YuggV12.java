package com.yugg.backup;

import android.app.Activity;
import android.app.Application;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Calendar;
import java.util.Properties;
import java.util.WeakHashMap;
import org.json.JSONObject;

/** V12 fixes: face-aware analog preview, send-only memory, DIY collection buttons, numeral circle. */
final class YuggV12 {
    static final String APP_PREFS = "yscoco_small_shar";
    static final String FACE_KEY = "key_watch_face_setting";
    static final long ACCEPT_MS = 120000L;

    static final String FACE_ACTION = "com.lianhezhuli.hyfit.watch_face_update";
    static final long QUERY_GAP = 4000L;

    static String prePush;
    static long lastQuery;
    static SharedPreferences.OnSharedPreferenceChangeListener faceListener;
    static BroadcastReceiver faceReceiver;
    static boolean hooks;
    static final WeakHashMap<Activity, Holder> holders = new WeakHashMap<Activity, Holder>();

    /* ---------- what face is the watch on ---------- */

    static SharedPreferences appPrefs() {
        return YuggBackup.app.getSharedPreferences(APP_PREFS, 0);
    }

    static String currentCode() {
        try {
            String json = appPrefs().getString(FACE_KEY, "");
            if (json == null || json.length() == 0) return null;
            String c = new JSONObject(json).optString("currentCode", "");
            return c.length() == 0 ? null : c.toLowerCase();
        } catch (Throwable t) {
            return null;
        }
    }

    static String hex2(byte b) {
        String s = Integer.toHexString(b & 255);
        return s.length() == 1 ? "0" + s : s;
    }

    static boolean isDial(String code, String dial) {
        if (code == null || dial == null || dial.length() != 4) return false;
        return code.equals(dial) || code.equals(dial.substring(2) + dial.substring(0, 2));
    }

    /**
     * Analog is active only while the watch reports the accepted analog code.
     * No code (null) never proves analog. Nothing is accepted by time alone:
     * a new code is accepted only right after an analog push (within ACCEPT_MS).
     */
    static boolean analogOnWatch() {
        try {
            SharedPreferences sp = YuggAnalog.sp();
            if (!sp.getBoolean("act", false)) return false;
            String cur = currentCode();
            String locked = sp.getString("acode", null);
            String dial = sp.getString("adial", null);
            String pre = sp.getString("apre", null);
            long at = sp.getLong("atime", 0L);
            long age = at > 0 ? System.currentTimeMillis() - at : Long.MAX_VALUE;
            if (locked != null) {
                if (cur != null && locked.equals(cur)) return true;
                if (cur != null) YuggAnalog.deactivate();
                return false;
            }
            if (cur == null) {
                if (age > ACCEPT_MS) YuggAnalog.deactivate();
                return false;
            }
            if (isDial(cur, dial)) {
                sp.edit().putString("acode", cur).apply();
                return true;
            }
            if (pre == null) {
                /* pre-push code unknown: keep this report as the baseline, wait for a change */
                sp.edit().putString("apre", cur).putLong("atime", System.currentTimeMillis()).apply();
                return false;
            }
            if (!pre.equals(cur) && age <= ACCEPT_MS) {
                /* the watch reported a new code right after our analog push */
                sp.edit().putString("acode", cur).apply();
                return true;
            }
            YuggAnalog.deactivate();
            return false;
        } catch (Throwable t) {
            return false;
        }
    }

    static void onFaceChanged() {
        if (YuggBackup.ui == null) return;
        YuggBackup.ui.post(new Runnable() {
            @Override
            public void run() {
                analogOnWatch();
                invalidate();
                /* NewDialActivity keeps its own preview image (not the Holder override);
                   re-run its initShow() so a watch-face change shows live. */
                try {
                    java.lang.ref.WeakReference<?> ref = (java.lang.ref.WeakReference<?>) com.yugg.backup.YuggBackup.class.getField("current").get(null);
                    if (ref != null) {
                        Object a = ref.get();
                        if (a != null && a.getClass().getName().endsWith(".NewDialActivity")) {
                            java.lang.reflect.Method m = a.getClass().getDeclaredMethod("initShow");
                            m.setAccessible(true);
                            m.invoke(a);
                        }
                    }
                } catch (Throwable t) {
                }
            }
        });
    }

    static boolean isFaceScreen(Activity a) {
        if (a == null) return false;
        String c = a.getClass().getName();
        return c.endsWith(".WatchFaceEditActivity") || c.endsWith(".NewDialActivity");
    }

    static void listen() {
        if (faceListener == null) {
            faceListener = new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override
                public void onSharedPreferenceChanged(SharedPreferences s, String key) {
                    if (FACE_KEY.equals(key)) onFaceChanged();
                }
            };
            appPrefs().registerOnSharedPreferenceChangeListener(faceListener);
        }
        if (faceReceiver == null) {
            try {
                faceReceiver = new BroadcastReceiver() {
                    @Override
                    public void onReceive(Context c, Intent i) {
                        onFaceChanged();
                    }
                };
                YuggBackup.app.registerReceiver(faceReceiver, new IntentFilter(FACE_ACTION));
            } catch (Throwable t) {
                faceReceiver = null;
            }
        }
        if (!hooks) {
            hooks = true;
            try {
                YuggBackup.app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                    @Override
                    public void onActivityCreated(Activity a, android.os.Bundle b) {
                    }

                    @Override
                    public void onActivityStarted(Activity a) {
                    }

                    @Override
                    public void onActivityResumed(Activity a) {
                        try {
                            if (isFaceScreen(a) && !a.isFinishing()) {
                                onFaceChanged();
                                faceQuery(true);
                            }
                        } catch (Throwable t) {
                        }
                    }

                    @Override
                    public void onActivityPaused(Activity a) {
                    }

                    @Override
                    public void onActivityStopped(Activity a) {
                    }

                    @Override
                    public void onActivitySaveInstanceState(Activity a, android.os.Bundle b) {
                    }

                    @Override
                    public void onActivityDestroyed(Activity a) {
                    }
                });
            } catch (Throwable t) {
            }
        }
    }

    /** Ask the watch for its face at most every QUERY_GAP ms (or now when forced). */
    static void faceQuery(boolean force) {
        long now = System.currentTimeMillis();
        if (!force && now - lastQuery < QUERY_GAP) return;
        if (YuggBackup.busy) return;
        lastQuery = now;
        queryLater(400L);
    }

    /** Ask the watch which face it shows (group 0x0F, command 1); the app stores the reply itself. */
    static void queryFace() {
        try {
            if (YuggBackup.busy) return;
            Object frame = Class.forName("com.lianhezhuli.hyfit.ble.utils.IssuedUtil")
                    .getMethod("getSendByte", Byte.TYPE, Byte.TYPE).invoke(null, (byte) 15, (byte) 1);
            Class<?> w = Class.forName("com.lianhezhuli.hyfit.ble.utils.NotifyWriteUtils");
            w.getMethod("write", byte[].class).invoke(w.getMethod("getInstance").invoke(null), frame);
        } catch (Throwable t) {
        }
    }

    static void queryLater(long ms) {
        YuggBackup.ui.postDelayed(new Runnable() {
            @Override
            public void run() {
                queryFace();
            }
        }, ms);
    }

    /* ---------- preview override (no flicker) ---------- */

    static final class Holder implements ViewTreeObserver.OnPreDrawListener, Runnable {
        final java.lang.ref.WeakReference<Activity> act;
        final int imgId;
        final int areaId;
        Drawable original;
        Drawable ours;
        int areaVis = View.VISIBLE;
        long key = -1;

        Holder(Activity a) {
            act = new java.lang.ref.WeakReference<Activity>(a);
            boolean diy = a.getClass().getName().endsWith("WatchFaceEditActivity");
            imgId = a.getResources().getIdentifier(diy ? "watch_face_edit_selected_img" : "new_dial_preview_img", "id", a.getPackageName());
            areaId = a.getResources().getIdentifier(diy ? "watch_face_edit_time_area_ll" : "new_dial_time_area_ll", "id", a.getPackageName());
        }

        @Override
        public boolean onPreDraw() {
            apply();
            return true;
        }

        @Override
        public void run() {
            Activity a = act.get();
            if (a == null || a.isFinishing() || a.isDestroyed()) return;
            apply();
            faceQuery(false);
            YuggBackup.ui.postDelayed(this, 1000L);
        }

        void apply() {
            try {
                Activity a = act.get();
                if (a == null || imgId == 0) return;
                View v = a.findViewById(imgId);
                if (!(v instanceof ImageView)) return;
                ImageView img = (ImageView) v;
                View area = areaId != 0 ? a.findViewById(areaId) : null;
                if (analogOnWatch()) {
                    Calendar c = Calendar.getInstance();
                    long k = c.getTimeInMillis() / 1000L;
                    if (ours == null || k != key) {
                        Bitmap b = YuggAnalog.activeBitmap(a, c.get(Calendar.HOUR), c.get(Calendar.MINUTE), c.get(Calendar.SECOND));
                        if (b == null) return;
                        key = k;
                        Drawable old = ours;
                        ours = new BitmapDrawable(a.getResources(), b);
                        if (old != null && img.getDrawable() == old) img.setImageDrawable(ours);
                    }
                    if (img.getDrawable() != ours) {
                        original = img.getDrawable();
                        img.setImageDrawable(ours);
                    }
                    img.setTag("yugg_analog");
                    if (area != null && area.getVisibility() == View.VISIBLE) {
                        areaVis = View.VISIBLE;
                        area.setVisibility(View.GONE);
                    }
                } else if ("yugg_analog".equals(img.getTag())) {
                    img.setTag(null);
                    if (img.getDrawable() == ours) img.setImageDrawable(original);
                    if (area != null) area.setVisibility(areaVis);
                    ours = null;
                }
            } catch (Throwable t) {
            }
        }
    }

    static void sync(Activity a) {
        listen();
        faceQuery(false);
        if (YuggHome.isDiy(a)) {
            /* Home page: YuggHome draws its own previews; no preview override here */
            YuggHome.onWatchCheck();
            return;
        }
        Holder h = holders.get(a);
        if (h == null) {
            h = new Holder(a);
            holders.put(a, h);
            a.getWindow().getDecorView().getViewTreeObserver().addOnPreDrawListener(h);
            YuggBackup.ui.postDelayed(h, 1000L);
        }
        h.apply();
    }

    static void invalidate() {
        for (Holder h : holders.values()) {
            h.key = -1;
            h.apply();
        }
        YuggHome.onWatchCheck();
    }

    /* ---------- remember only what was sent ---------- */

    static void beforePush() {
        prePush = currentCode();
    }

    /** Analog face sent from the Analog panel. */
    static void markActive(String style, int[] t, int[] wall, int slot) {
        YuggHome.analogSent(wall);
        sent(style, t, wall, slot);
        YuggAnalog.sp().edit().putString("marks", YuggAnalog.marksId).putInt("mtint", YuggAnalog.markTint).apply();
    }

    /** Analog face sent from the collection (its numerals are already part of the picture). */
    static void markActiveSaved(String style, int[] t, int[] wall, int slot) {
        YuggHome.analogSentSaved(wall);
        sent(style, t, wall, slot);
    }

    static void sent(String style, int[] t, int[] wall, int slot) {
        try {
            String dial;
            if (slot == 1) {
                dial = "a19f";
            } else {
                byte[] d = YuggAnalog.templates.get(style).d;
                dial = hex2(d[0]) + hex2(d[1]);
            }
            if (wall != null) {
                Bitmap b = Bitmap.createBitmap(wall, 128, 160, Bitmap.Config.ARGB_8888);
                FileOutputStream out = new FileOutputStream(new File(YuggBackup.app.getFilesDir(), "yugg_active_wall.png"));
                b.compress(Bitmap.CompressFormat.PNG, 100, out);
                out.close();
            }
            YuggAnalog.activeWall = null;
            YuggAnalog.activeWallKey = null;
            String pre = prePush != null ? prePush : currentCode();
            SharedPreferences.Editor e = YuggAnalog.sp().edit();
            e.putBoolean("act", true).putString("asel", style).putInt("a0", t[0]).putInt("a1", t[1]).putInt("a2", t[2])
                    .putBoolean("awall", wall != null).putInt("aslot", slot)
                    .putString("adial", dial).putString("apre", pre).putLong("atime", System.currentTimeMillis()).remove("acode");
            /* panel choices: these are exactly what the watch now has */
            e.putString("sel", style).putInt("t0", t[0]).putInt("t1", t[1]).putInt("t2", t[2])
                    .putBoolean("wall", wall != null).putInt("slot", slot).putBoolean("small", YuggAnalog.small);
            e.apply();
            YuggAnalog.selected = style;
            System.arraycopy(t, 0, YuggAnalog.tint, 0, 3);
            YuggAnalog.useWallpaper = wall != null;
            YuggAnalog.slotMode = slot;
            faceQuery(true);
            queryLater(2000L);
            queryLater(8000L);
            invalidate();
        } catch (Throwable th) {
        }
    }

    static String join(int[] v) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 6; i++) {
            if (i > 0) sb.append(',');
            sb.append(v != null && i < v.length ? v[i] : 0);
        }
        return sb.toString();
    }

    static void writeStyle(String sel, int[] t, int[] mv, boolean wall) {
        try {
            YuggStyles.sp().edit().putString("sel", sel).putInt("t0", t[0]).putInt("t1", t[1]).putInt("t2", t[2])
                    .putBoolean("wall", wall).putString("mv_" + sel, join(mv)).apply();
            YuggAnalog.sp().edit().putBoolean("small", YuggAnalog.small).putInt("slot", YuggAnalog.slotMode).apply();
        } catch (Throwable th) {
        }
    }

    /** Digital style sent from the Styles panel. */
    static void persistStyle() {
        YuggHome.sentStyle();
        queryLater(2000L);
        if (YuggStyles.sel == null) return;
        writeStyle(YuggStyles.sel, YuggStyles.tint, YuggStyles.mvFor(YuggStyles.sel), YuggStyles.useWall);
    }

    static String stSel;
    static int[] stTint;
    static int[] stMv;
    static boolean stWall;
    static int stSlot;

    /** A collection style is being built for sending; keep it aside until the watch has it. */
    static void stage(String sel, int[] t, int[] wall, int slot, int[] mv) {
        stSel = sel;
        stTint = (int[]) t.clone();
        stMv = (int[]) mv.clone();
        stWall = wall != null;
        stSlot = slot;
    }

    static void persistStaged() {
        YuggHome.sentStyle();
        queryLater(2000L);
        if (stSel == null) return;
        YuggStyles.sel = stSel;
        System.arraycopy(stTint, 0, YuggStyles.tint, 0, 3);
        YuggStyles.useWall = stWall;
        YuggStyles.moves.put(stSel, (int[]) stMv.clone());
        YuggAnalog.slotMode = stSlot;
        writeStyle(stSel, stTint, stMv, stWall);
    }

    /* ---------- DIY page: collection buttons ---------- */

    static View byName(Activity a, String name) {
        int id = a.getResources().getIdentifier(name, "id", a.getPackageName());
        return id != 0 ? a.findViewById(id) : null;
    }

    static TextView button(Activity a, TextView like, String label) {
        TextView b = new TextView(a);
        b.setText(label);
        b.setTextColor(like.getTextColors());
        b.setTextSize(0, like.getTextSize());
        b.setGravity(Gravity.CENTER);
        b.setMaxLines(2);
        b.setMinHeight(YuggBackup.dp(40f));
        if (like.getBackground() != null && like.getBackground().getConstantState() != null) {
            b.setBackground(like.getBackground().getConstantState().newDrawable().mutate());
        }
        int p = YuggBackup.dp(8f);
        b.setPadding(p, p, p, p);
        return b;
    }

    static void inject(final Activity a) {
        View r = byName(a, "watch_face_edit_reset_tv");
        if (!(r instanceof TextView) || !(r.getParent() instanceof LinearLayout)) return;
        LinearLayout column = (LinearLayout) r.getParent();
        if (!(column.getParent() instanceof LinearLayout)) return;
        LinearLayout previewRow = (LinearLayout) column.getParent();
        if (!(previewRow.getParent() instanceof LinearLayout)) return;
        LinearLayout page = (LinearLayout) previewRow.getParent();
        if (page.findViewWithTag("yugg_collrow") != null) return;

        LinearLayout row = new LinearLayout(a);
        row.setTag("yugg_collrow");
        row.setOrientation(LinearLayout.HORIZONTAL);
        TextView save = button(a, (TextView) r, "Save to collection");
        TextView restore = button(a, (TextView) r, "Restore from collection");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        row.addView(save, lp);
        LinearLayout.LayoutParams lp2 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f);
        lp2.leftMargin = YuggBackup.dp(14f);
        row.addView(restore, lp2);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rp.leftMargin = YuggBackup.dp(25f);
        rp.rightMargin = YuggBackup.dp(25f);
        rp.topMargin = YuggBackup.dp(18f);
        page.addView(row, page.indexOfChild(previewRow) + 1, rp);

        save.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                saveDigital(a);
            }
        });
        restore.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                YuggAnalog.showCollection(a, analogOnWatch());
            }
        });
        r.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent e) {
                if (e.getActionMasked() == MotionEvent.ACTION_UP) {
                    YuggAnalog.deactivate();
                    invalidate();
                }
                return false;
            }
        });
    }

    /** The DIY page's own digital picture, even while the analog preview is covering it. */
    static Bitmap picture(Activity a) {
        View v = byName(a, "watch_face_edit_selected_img");
        if (!(v instanceof ImageView)) return null;
        ImageView img = (ImageView) v;
        Drawable d = img.getDrawable();
        Holder h = holders.get(a);
        if (h != null && d == h.ours && h.ours != null) d = h.original;
        if (d == null) return null;
        Bitmap b = Bitmap.createBitmap(128, 160, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        c.drawColor(0xff000000);
        Rect old = d.copyBounds();
        d.setBounds(0, 0, 128, 160);
        d.draw(c);
        d.setBounds(old);
        return b;
    }

    static void saveDigital(Activity a) {
        try {
            Object bean = YuggBackup.getF(a, "customizeBean");
            Bitmap pic = picture(a);
            if (bean == null || pic == null) {
                YuggBackup.error(a, "Nothing to save yet. Choose a picture on this page first.");
                return;
            }
            String name = String.valueOf(System.currentTimeMillis());
            File dir = YuggAnalog.collDir(a);
            Properties p = new Properties();
            p.setProperty("type", "digital");
            String[] keys = {"timeX", "timeY", "color", "aboveTime", "belowTime"};
            for (String k : keys) p.setProperty(k, String.valueOf(YuggAnalog.geti(bean, k, 0)));
            p.setProperty("selectedColor", String.valueOf(YuggAnalog.geti(a, "selectedColor", 0)));
            p.setProperty("swatchSel", String.valueOf(YuggAnalog.geti(a, "swatchesSelectColor", 0)));
            /* picture first: a .cfg without its .png is never listed */
            FileOutputStream png = new FileOutputStream(new File(dir, name + ".png"));
            pic.compress(Bitmap.CompressFormat.PNG, 100, png);
            png.close();
            FileOutputStream cfg = new FileOutputStream(new File(dir, name + ".cfg"));
            p.store(cfg, "yugg digital design");
            cfg.close();
            YuggBackup.card(a, "Saved", "This digital face is now in your collection.", null, "OK", null);
        } catch (Throwable t) {
            YuggBackup.error(a, "Could not save: " + t);
        }
    }

    /* ---------- numeral colour as a circle ---------- */

    static TextView find(View v, String prefix) {
        if (v instanceof TextView && String.valueOf(((TextView) v).getText()).startsWith(prefix)) return (TextView) v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                TextView t = find(g.getChildAt(i), prefix);
                if (t != null) return t;
            }
        }
        return null;
    }

    static void decorate(ScrollView panel) {
        try {
            final TextView chip = find(panel, "Numeral colour");
            if (chip == null) return;
            LinearLayout parent = (LinearLayout) chip.getParent();
            Activity a = (Activity) chip.getContext();
            chip.setVisibility(View.GONE);
            LinearLayout col = new LinearLayout(a);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setGravity(Gravity.CENTER);
            final View dot = new View(a);
            col.addView(dot, new LinearLayout.LayoutParams(YuggBackup.dp(44f), YuggBackup.dp(44f)));
            final TextView label = new TextView(a);
            label.setTextSize(11f);
            label.setTextColor(0xffb5b5ba);
            label.setGravity(Gravity.CENTER);
            label.setPadding(0, YuggBackup.dp(6f), 0, 0);
            col.addView(label);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(YuggBackup.dp(84f), ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = YuggBackup.dp(10f);
            parent.addView(col, parent.indexOfChild(chip), lp);
            col.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    chip.performClick();
                }
            });
            col.setOnLongClickListener(new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View v) {
                    chip.performLongClick();
                    return true;
                }
            });
            chip.addTextChangedListener(new TextWatcher() {
                @Override
                public void beforeTextChanged(CharSequence s, int i, int j, int k) {
                }

                @Override
                public void onTextChanged(CharSequence s, int i, int j, int k) {
                }

                @Override
                public void afterTextChanged(Editable s) {
                    paintDot(dot, label);
                }
            });
            paintDot(dot, label);
        } catch (Throwable t) {
        }
    }

    static void paintDot(View dot, TextView label) {
        int c = YuggAnalog.markTint;
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(c == -1 ? 0xff2c2c2e : 0xff000000 | c);
        g.setStroke(YuggBackup.dp(2f), c == -1 ? 0x89ffffff : 0xffe5343a);
        dot.setBackground(g);
        label.setText("Numbers\n" + (c == -1 ? "Original" : String.format("#%06X", c)));
    }
}
