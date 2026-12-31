# HryFine handoff (V13) — 28 Dec 2026
Chat: https://lovable.dev/chats/bf505e97-732f-42fa-b8bf-e5633eb22c03

## Files (user's Google Drive, lovable/hryfine)
- HryFine V11.apk, HryFine.zip (unpacked V11), Analog clock face design.pdf (earlier handoff and backlog), Watch/ folder
- HryFine_V13.7z.001-.003: the V13 build (7-Zip split). Cleaned digital dials are inside at assets/yugg/digital/
- Signing: user's yuggwrldkeystore.p12 (password is held by the user; not stored here). V13 cert SHA-256 starts d04645964dff26ac
- No original app source exists; work is done by decompiling (jadx) and patching smali (apktool) on top of the V12 decode

## State of V13 (not run on any phone or watch)
- V12 fixes: analog preview flicker, numeral colour circle, remember only what was sent, DIY collection buttons/saves
- New Home screen with digital and analog previews; Select picture opens gallery; online wallpaper button in Dial Mall
- 46 digital dials edge-cleaned (parse and render with the app's decoder); 9437 minutes fixed in memory
- A first build had blank time on some dials (glyph relighting); relighting was removed

## Watch folder findings
- 17 numeral layers and the decoded 92CF dial are already in the app; the three numeral zips are identical
- Single-number PNG pieces are not used by the app
- 20 digital dials were missing from the working repo; their original app-cache `.bin` files were recovered from `Watch_V6.zip` (see below).

## Recovered dials from Watch_V6.zip (30 Dec 2026)
- All 20 recovered `.bin` files are preserved under `v13-dials/source-bin/`; restored `.dial` inputs are under `v13-dials/original/` and processed files are under `v13-dials/cleaned/`.
- The offline processor and integrity checks are `v13-dials/process_missing.py` and `v13-dials/test_cleaned.py`. It cleans metadata-classified time layers only and preserves other layers.
- 194 time-layer images changed; the safety check kept original pixels on heavily reduced, already-transparent layers. The test confirms all 20 files decode and all 211 non-time image payloads remain unchanged.
- The recovered dial data is not integrated into an APK yet. No phone/watch test was run.

## Still pending
- Device/watch test of V13 (Home screen, picker, Dial Mall button, dial edges, 92EA date)
- Month and year on digital dials
- Digital tab: Default style, simpler Time location page, then zoom, resize, delete
- Extra elements: date formats, battery, steps, weather, Bluetooth, notifications
- Both (digital + analog) mode
- 24-hour and raise-to-wake: the watch firmware ignores them
- Integrate the 20 recovered `.dial` files into the app assets, rebuild the APK, and test on a phone/watch.

## Source

### v13/YuggHome.java
````
package com.yugg.backup;

import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Calendar;
import java.util.List;

/** V13: Home screen (digital | analog) with a Home / Digital / Analog bar on the DIY page. */
final class YuggHome {
    static final int BG = 0xff111113;
    static final int SUB = 0xffb5b5ba;
    static final int ACCENT = 0xffe5343a;
    static final int ORIGINAL = 3;

    static char side = 'd';
    static int[] analogPic;
    static boolean analogPicChosen;
    static boolean analogDirty = true;
    static boolean digitalEdited;
    static boolean wantPaper;
    static java.lang.ref.WeakReference<Ui> live;

    static boolean isDiy(Activity a) {
        return a.getClass().getName().endsWith(".WatchFaceEditActivity");
    }

    /* ---------- lifecycle ---------- */

    static void onAttach(Activity a) {
        try {
            if (a.isFinishing()) return;
            if (isDiy(a)) install(a);
            else if (a.getClass().getName().endsWith(".OnlineDialActivity")) paperButton(a);
        } catch (Throwable t) {
        }
    }

    static void install(final Activity a) {
        final FrameLayout root = (FrameLayout) a.findViewById(android.R.id.content);
        if (root == null) return;
        View old = root.findViewWithTag("yugg_home");
        Ui ui = live == null ? null : live.get();
        if (old == null || ui == null || ui.a != a) {
            ui = new Ui(a, root);
            try {
                ui.build();
            } catch (Throwable t) {
                ui.remove();
                YuggBackup.error(a, "The new Home screen could not open: " + t);
                return;
            }
            live = new java.lang.ref.WeakReference<Ui>(ui);
        } else {
            analogDirty = true;
            ui.refresh();
        }
        if (wantPaper) {
            wantPaper = false;
            final Ui u = ui;
            YuggBackup.ui.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        u.show(ORIGINAL);
                        digitalEdited = true;
                        a.startActivityForResult(new Intent().setClassName(a,
                                "com.lianhezhuli.hyfit.function.dial.activity.OnlinePaperActivity"), 1001);
                    } catch (Throwable t) {
                        YuggBackup.error(a, "Could not open online wallpapers: " + t);
                    }
                }
            });
        }
    }

    static void paperButton(final Activity a) {
        FrameLayout root = (FrameLayout) a.findViewById(android.R.id.content);
        if (root == null || root.findViewWithTag("yugg_paper") != null) return;
        try {
            if (Class.forName("com.lianhezhuli.hyfit.ble.infoutils.BleDataUtils")
                    .getField("isSupportDiyOnlineWpaper").getBoolean(null)) return;
        } catch (Throwable t) {
        }
        TextView b = YuggBackup.button(a, "Online wallpaper", true);
        b.setTag("yugg_paper");
        b.setElevation(YuggBackup.dp(12f));
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                wantPaper = true;
                a.startActivity(new Intent().setClassName(a,
                        "com.lianhezhuli.hyfit.function.dial.activity.WatchFaceEditActivity"));
            }
        });
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.RIGHT);
        lp.rightMargin = YuggBackup.dp(18f);
        lp.bottomMargin = YuggBackup.dp(36f);
        root.addView(b, lp);
    }

    /* ---------- pictures: digital and analog are separate ---------- */

    static boolean handles(Activity a) {
        return a != null && isDiy(a);
    }

    static int[] wallpaper(Activity a) {
        try {
            if (side == 'a') {
                if (analogPicChosen) return analogPic;
                if (YuggAnalog.sp().getBoolean("awall", false)) return readPng(new File(a.getFilesDir(), "yugg_analog_picture.png"));
                return null;
            }
            Bitmap b = YuggV12.picture(a);
            return b == null ? null : pixels(b);
        } catch (Throwable t) {
            return null;
        }
    }

    static int[] pixels(Bitmap b) {
        int[] p = new int[128 * 160];
        b.getPixels(p, 0, 128, 0, 0, 128, 160);
        return p;
    }

    static int[] readPng(File f) {
        Bitmap b = BitmapFactory.decodeFile(f.getAbsolutePath());
        if (b == null) return null;
        if (b.getWidth() != 128 || b.getHeight() != 160) b = Bitmap.createScaledBitmap(b, 128, 160, true);
        return pixels(b);
    }

    static void writeAnalog(int[] p) {
        try {
            File f = new File(YuggBackup.app.getFilesDir(), "yugg_analog_picture.png");
            if (p == null) {
                f.delete();
            } else {
                FileOutputStream out = new FileOutputStream(f);
                Bitmap.createBitmap(p, 128, 160, Bitmap.Config.ARGB_8888).compress(Bitmap.CompressFormat.PNG, 100, out);
                out.close();
            }
        } catch (Throwable t) {
        }
        analogPicChosen = false;
        analogDirty = true;
    }

    /** Analog face confirmed on the watch from the panel: keep its plain picture (no numerals baked in). */
    static void analogSent(int[] wall) {
        writeAnalog(wall == null ? null : YuggAnalog.wallpaper);
    }

    /** Analog face confirmed on the watch from the collection. */
    static void analogSentSaved(int[] wall) {
        writeAnalog(wall);
    }

    static void analogPicked(int[] p) {
        analogPic = p;
        analogPicChosen = true;
        analogDirty = true;
        YuggAnalog.loadCfg();
        YuggAnalog.useWallpaper = true;
    }

    static void sentStyle() {
        last("style");
    }

    static void sentDiy() {
        last("diy");
    }

    static void last(String kind) {
        YuggBackup.app.getSharedPreferences("yugg_ui", 0).edit().putString("dlast", kind).apply();
        digitalEdited = false;
    }

    static boolean styleOnShow() {
        return !digitalEdited && "style".equals(YuggBackup.app.getSharedPreferences("yugg_ui", 0).getString("dlast", ""));
    }

    /** 9437: the minute box is declared shorter than its digits; use the hour box height. */
    static void fixEls(List<?> els) {
        try {
            DigitalCodec.El hour = null;
            for (Object o : els) {
                DigitalCodec.El e = (DigitalCodec.El) o;
                if (e.kind == 1) hour = e;
            }
            if (hour == null) return;
            for (Object o : els) {
                DigitalCodec.El e = (DigitalCodec.El) o;
                if (e.kind == 2 && e.w == hour.w && e.h < hour.h && e.h * 2 < hour.h + 4) e.h = hour.h;
            }
        } catch (Throwable t) {
        }
    }

    /* ---------- the screen ---------- */

    static final class Ui implements Runnable {
        final Activity a;
        final FrameLayout root;
        ScrollView home;
        ScrollView panel;
        LinearLayout nav;
        TextView send;
        final TextView[] tabs = new TextView[3];
        ImageView digital;
        ImageView analog;
        TextView digitalNote;
        TextView analogNote;
        int tab;
        int systemUi;

        Ui(Activity a, FrameLayout root) {
            this.a = a;
            this.root = root;
            this.systemUi = a.getWindow().getDecorView().getSystemUiVisibility();
        }

        void remove() {
            for (String tag : new String[]{"yugg_home", "yugg_panel", "yugg_nav", "yugg_send"}) {
                View v = root.findViewWithTag(tag);
                if (v != null) root.removeView(v);
            }
        }

        TextView button(String label, boolean accent, View.OnClickListener l) {
            TextView b = YuggBackup.button(a, label, accent);
            b.setTextSize(13f);
            b.setGravity(Gravity.CENTER);
            b.setMinHeight(YuggBackup.dp(42f));
            b.setOnClickListener(l);
            return b;
        }

        void add(LinearLayout col, View v, int top) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.topMargin = YuggBackup.dp(top);
            col.addView(v, lp);
        }

        LinearLayout column(String title, ImageView img, TextView note) {
            LinearLayout col = new LinearLayout(a);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setPadding(YuggBackup.dp(10f), YuggBackup.dp(12f), YuggBackup.dp(10f), YuggBackup.dp(12f));
            col.setBackground(YuggBackup.round(0xff1c1c1f, 18f));
            TextView t = YuggBackup.text(a, title, 16f, -1, true);
            t.setGravity(Gravity.CENTER);
            add(col, t, 0);
            img.setScaleType(ImageView.ScaleType.FIT_CENTER);
            img.setBackground(YuggBackup.round(0xff000000, 14f));
            int p = YuggBackup.dp(4f);
            img.setPadding(p, p, p, p);
            int h = (int) ((a.getResources().getDisplayMetrics().widthPixels / 2 - YuggBackup.dp(46f)) * 1.25f);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, h);
            lp.topMargin = YuggBackup.dp(10f);
            col.addView(img, lp);
            note.setGravity(Gravity.CENTER);
            note.setLines(1);
            add(col, note, 6);
            return col;
        }

        void build() {
            remove();
            home = new ScrollView(a);
            home.setTag("yugg_home");
            home.setBackgroundColor(BG);
            home.setFillViewport(true);
            home.setClickable(true);
            LinearLayout page = new LinearLayout(a);
            page.setOrientation(LinearLayout.VERTICAL);
            page.setPadding(YuggBackup.dp(14f), YuggBackup.dp(68f), YuggBackup.dp(14f), YuggBackup.dp(110f));
            home.addView(page, new ViewGroup.LayoutParams(-1, -2));

            LinearLayout head = new LinearLayout(a);
            head.setGravity(Gravity.CENTER_VERTICAL);
            TextView back = YuggBackup.text(a, "‹", 32f, -1, false);
            back.setPadding(YuggBackup.dp(4f), 0, YuggBackup.dp(16f), 0);
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    a.finish();
                }
            });
            head.addView(back);
            head.addView(YuggBackup.text(a, "Watch faces", 22f, -1, true));
            add(page, head, 0);

            digital = new ImageView(a);
            analog = new ImageView(a);
            digitalNote = YuggBackup.text(a, "", 11f, SUB, false);
            analogNote = YuggBackup.text(a, "", 11f, SUB, false);
            LinearLayout two = new LinearLayout(a);
            LinearLayout left = column("Digital", digital, digitalNote);
            LinearLayout right = column("Analog", analog, analogNote);

            add(left, button("Select picture", true, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    pickDigital();
                }
            }), 8);
            add(left, button("Restore default", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    click("watch_face_edit_reset_tv");
                    digitalEdited = true;
                    refresh();
                }
            }), 8);
            add(left, button("Save to collection", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    saveDigital();
                }
            }), 8);
            add(left, button("Time & send", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    digitalEdited = true;
                    show(ORIGINAL);
                }
            }), 8);

            add(right, button("Select picture", true, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    a.startActivity(new Intent(a, YuggPickActivity.class));
                }
            }), 8);
            add(right, button("Restore default", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    prepareAnalog();
                    analogPic = null;
                    analogPicChosen = true;
                    for (int i = 0; i < 3; i++) YuggAnalog.tint[i] = -1;
                    YuggAnalog.marksId = null;
                    YuggAnalog.useWallpaper = false;
                    analogDirty = true;
                    refresh();
                }
            }), 8);
            add(right, button("Save to collection", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    prepareAnalog();
                    YuggAnalog.saveToCollection(a);
                }
            }), 8);
            add(right, button("Hands & send", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    show(2);
                }
            }), 8);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -2, 1f);
            two.addView(left, lp);
            LinearLayout.LayoutParams lp2 = new LinearLayout.LayoutParams(0, -2, 1f);
            lp2.leftMargin = YuggBackup.dp(10f);
            two.addView(right, lp2);
            add(page, two, 14);

            LinearLayout center = new LinearLayout(a);
            center.setGravity(Gravity.CENTER);
            center.addView(button("Restore from collection", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    YuggAnalog.showCollection(a, false);
                }
            }), new LinearLayout.LayoutParams(YuggBackup.dp(230f), -2));
            add(page, center, 16);
            root.addView(home, new FrameLayout.LayoutParams(-1, -1));

            nav = new LinearLayout(a);
            nav.setTag("yugg_nav");
            int p = YuggBackup.dp(4f);
            nav.setPadding(p, p, p, p);
            GradientDrawable g = new GradientDrawable();
            g.setColor(0xf0151517);
            g.setCornerRadius(YuggBackup.dp(28f));
            g.setStroke(YuggBackup.dp(1f), 0x33ffffff);
            nav.setBackground(g);
            nav.setElevation(YuggBackup.dp(14f));
            String[] names = {"Home", "Digital", "Analog"};
            for (int i = 0; i < 3; i++) {
                final int n = i;
                TextView t = YuggBackup.text(a, names[i], 13f, -1, true);
                t.setGravity(Gravity.CENTER);
                t.setPadding(YuggBackup.dp(20f), YuggBackup.dp(11f), YuggBackup.dp(20f), YuggBackup.dp(11f));
                t.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        show(n);
                    }
                });
                tabs[i] = t;
                nav.addView(t);
            }
            FrameLayout.LayoutParams np = new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            np.bottomMargin = YuggBackup.dp(14f);
            root.addView(nav, np);

            send = YuggBackup.text(a, "✓", 26f, -1, true);
            send.setTag("yugg_send");
            send.setGravity(Gravity.CENTER);
            GradientDrawable c = new GradientDrawable();
            c.setShape(GradientDrawable.OVAL);
            c.setColor(ACCENT);
            send.setBackground(c);
            send.setElevation(YuggBackup.dp(16f));
            send.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (tab == 1) YuggStyles.buildAndPush(a);
                    else if (tab == 2) YuggAnalog.buildAndPush(a);
                }
            });
            FrameLayout.LayoutParams sp = new FrameLayout.LayoutParams(YuggBackup.dp(58f), YuggBackup.dp(58f), Gravity.BOTTOM | Gravity.RIGHT);
            sp.bottomMargin = YuggBackup.dp(84f);
            sp.rightMargin = YuggBackup.dp(16f);
            root.addView(send, sp);

            View select = YuggV12.byName(a, "watch_face_edit_select_tv");
            if (select != null) {
                select.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        pickDigital();
                    }
                });
            }
            View save = YuggV12.byName(a, "watch_face_edit_save_tv");
            if (save != null) {
                save.setOnTouchListener(new View.OnTouchListener() {
                    @Override
                    public boolean onTouch(View v, android.view.MotionEvent e) {
                        if (e.getActionMasked() == android.view.MotionEvent.ACTION_UP) sentDiy();
                        return false;
                    }
                });
            }
            analogDirty = true;
            show(0);
            YuggBackup.ui.postDelayed(this, 1000L);
        }

        void show(int n) {
            YuggAnalog.stopTicker();
            YuggStyles.stopTicker();
            View old = root.findViewWithTag("yugg_panel");
            if (old != null) root.removeView(old);
            panel = null;
            tab = n;
            home.setVisibility(n == 0 ? View.VISIBLE : View.GONE);
            send.setVisibility(n == 1 || n == 2 ? View.VISIBLE : View.GONE);
            for (int i = 0; i < 3; i++) {
                tabs[i].setTextColor(i == n ? -1 : SUB);
                tabs[i].setBackground(i == n ? YuggBackup.round(ACCENT, 22f) : null);
            }
            /* light status-bar icons over the dark screens */
            a.getWindow().getDecorView().setSystemUiVisibility(n == ORIGINAL ? systemUi : systemUi & ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR);
            if (n == 1 || n == 2) {
                try {
                    side = n == 2 ? 'a' : 'd';
                    if (n == 2) prepareAnalog();
                    panel = n == 1 ? YuggStyles.buildPanel(a) : YuggAnalog.buildPanel(a);
                    panel.setTag("yugg_panel");
                    panel.setClickable(true);
                    root.addView(panel, root.indexOfChild(nav), new FrameLayout.LayoutParams(-1, -1));
                    if (n == 1) YuggStyles.startTicker();
                    else YuggAnalog.startTicker(a);
                } catch (Throwable t) {
                    YuggBackup.error(a, "Could not open this tab: " + t);
                }
            }
            if (n == 0) {
                analogDirty = true;
                refresh();
            }
            View bar = root.findViewWithTag("yugg_bar");
            if (bar != null) bar.bringToFront();
        }

        void prepareAnalog() {
            side = 'a';
            YuggAnalog.ensureTemplates(a);
            YuggAnalog.ensureMarks(a);
            YuggAnalog.wallpaper = wallpaper(a);
            if (YuggAnalog.wallpaper == null) YuggAnalog.useWallpaper = false;
            YuggAnalog.refit();
        }

        void click(String name) {
            View v = YuggV12.byName(a, name);
            if (v != null) v.performClick();
        }

        /** Straight to the system picker, then the app's own crop screen. */
        void pickDigital() {
            digitalEdited = true;
            try {
                Method m = a.getClass().getDeclaredMethod(
                        "lambda$onClick$6$com-lianhezhuli-hyfit-function-dial-activity-WatchFaceEditActivity",
                        DialogInterface.class, int.class);
                m.setAccessible(true);
                Object none = Proxy.newProxyInstance(DialogInterface.class.getClassLoader(), new Class[]{DialogInterface.class},
                        new java.lang.reflect.InvocationHandler() {
                            @Override
                            public Object invoke(Object p, Method mm, Object[] args) {
                                return null;
                            }
                        });
                m.invoke(a, none, 0);
            } catch (Throwable t) {
                YuggBackup.error(a, "Could not open your pictures: " + t);
            }
        }

        void saveDigital() {
            try {
                if (styleOnShow()) {
                    side = 'd';
                    YuggStyles.ensure(a);
                    YuggStyles.wall = wallpaper(a);
                    YuggStyles.refit();
                    YuggStyles.useWall = YuggStyles.sp().getBoolean("wall", true) && YuggStyles.wall != null;
                    YuggStyles.saveStyle(a);
                } else {
                    YuggV12.saveDigital(a);
                }
            } catch (Throwable t) {
                YuggBackup.error(a, "Could not save: " + t);
            }
        }

        void drawDigital() {
            try {
                if (styleOnShow()) {
                    YuggStyles.ensure(a);
                    if (YuggStyles.sel != null) {
                        side = 'd';
                        int[] wall = YuggStyles.sp().getBoolean("wall", true) ? wallpaper(a) : null;
                        digital.setImageBitmap(YuggStyles.render(YuggStyles.sel, YuggStyles.tint, wall, Calendar.getInstance()));
                        digitalNote.setText("Style " + YuggStyles.sel);
                        return;
                    }
                }
                View v = YuggV12.byName(a, "watch_face_edit_preview_rl");
                if (v != null && v.getWidth() > 0 && v.getHeight() > 0) {
                    Bitmap b = Bitmap.createBitmap(v.getWidth(), v.getHeight(), Bitmap.Config.ARGB_8888);
                    v.draw(new Canvas(b));
                    digital.setImageBitmap(b);
                }
                digitalNote.setText("Picture and time");
            } catch (Throwable t) {
            }
        }

        void drawAnalog() {
            try {
                if (analogDirty) {
                    prepareAnalog();
                    analogDirty = false;
                }
                if (YuggAnalog.selected == null) return;
                Calendar c = Calendar.getInstance();
                analog.setImageBitmap(YuggAnalog.render(YuggAnalog.selected, true, c.get(Calendar.HOUR), c.get(Calendar.MINUTE), c.get(Calendar.SECOND)));
                analogNote.setText("Hands " + YuggAnalog.selected);
            } catch (Throwable t) {
            }
        }

        void refresh() {
            if (tab != 0) return;
            drawDigital();
            drawAnalog();
        }

        @Override
        public void run() {
            if (a.isFinishing() || a.isDestroyed() || home.getParent() == null) return;
            if (a.hasWindowFocus()) refresh();
            YuggBackup.ui.postDelayed(this, 1000L);
        }
    }
}

````

### v13/YuggPickActivity.java
````
package com.yugg.backup;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ImageDecoder;
import android.graphics.Paint;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.widget.Toast;
import java.io.File;
import java.io.InputStream;

/** Picks the analog picture, separate from the digital one. */
public class YuggPickActivity extends Activity {
    static final int PICK = 7801;
    static final int CROP = 69;
    private Uri source;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (state != null) {
            source = state.getParcelable("src");
            return;
        }
        try {
            startActivityForResult(new Intent(Intent.ACTION_GET_CONTENT).setType("image/*"), PICK);
        } catch (Throwable t) {
            fail(t);
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        out.putParcelable("src", source);
    }

    private File cropFile() {
        return new File(getCacheDir(), "yugg_analog_crop.jpg");
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        if (res != RESULT_OK) {
            if (req == CROP) Toast.makeText(this, "Picture not changed", Toast.LENGTH_SHORT).show();
            finish();
            return;
        }
        try {
            if (req == PICK) {
                source = data.getData();
                try {
                    cropFile().delete();
                    Class<?> u = Class.forName("com.yalantis.ucrop.UCrop");
                    Object o = u.getMethod("of", Uri.class, Uri.class).invoke(null, source, Uri.fromFile(cropFile()));
                    o = u.getMethod("withAspectRatio", float.class, float.class).invoke(o, 4f, 5f);
                    u.getMethod("start", Activity.class).invoke(o, this);
                    return;
                } catch (Throwable t) {
                    use(source);
                }
            } else {
                use(Uri.fromFile(cropFile()));
            }
        } catch (Throwable t) {
            fail(t);
        }
        finish();
    }

    private void use(Uri uri) throws Exception {
        Bitmap b;
        if (Build.VERSION.SDK_INT >= 28) {
            b = ImageDecoder.decodeBitmap(ImageDecoder.createSource(getContentResolver(), uri), new ImageDecoder.OnHeaderDecodedListener() {
                @Override
                public void onHeaderDecoded(ImageDecoder d, ImageDecoder.ImageInfo i, ImageDecoder.Source s) {
                    d.setAllocator(ImageDecoder.ALLOCATOR_SOFTWARE);
                    int w = i.getSize().getWidth(), h = i.getSize().getHeight();
                    int k = Math.max(1, Math.min(w / 256, h / 320));
                    d.setTargetSize(w / k, h / k);
                }
            });
        } else {
            InputStream in = getContentResolver().openInputStream(uri);
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inSampleSize = 2;
            b = BitmapFactory.decodeStream(in, null, o);
            in.close();
        }
        int w = b.getWidth(), h = b.getHeight();
        int cw = Math.min(w, h * 4 / 5), ch = Math.min(h, w * 5 / 4);
        Bitmap out = Bitmap.createBitmap(128, 160, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        c.drawColor(0xff000000);
        c.drawBitmap(b, new Rect((w - cw) / 2, (h - ch) / 2, (w + cw) / 2, (h + ch) / 2), new Rect(0, 0, 128, 160), new Paint(Paint.FILTER_BITMAP_FLAG));
        YuggHome.analogPicked(YuggHome.pixels(out));
    }

    private void fail(Throwable t) {
        Toast.makeText(this, "Could not open that picture: " + t, Toast.LENGTH_LONG).show();
        finish();
    }
}

````

### v13/patch.py
````
import re
R='/tmp/b/dec13/'; D=R+'smali_classes7/com/yugg/backup/'; H='Lcom/yugg/backup/YuggHome;->'; A='Landroid/app/Activity;'
def method(fn,sig):
    s=open(D+fn).read()
    m=list(re.finditer(r'^\.method [^\n]*? '+re.escape(sig)+r'[^\n]*\n.*?^\.end method\n',s,re.M|re.S))
    assert len(m)==1,(fn,sig,len(m)); return s,m[0]
def put(fn,s,m,body): open(D+fn,'w').write(s[:m.start()]+body+s[m.end():])
def prepend(fn,sig,code):
    s,m=method(fn,sig)
    b,n=re.subn(r'(\n    \.(?:locals|registers) (\d+)\n)',lambda x:x.group(1)+'\n'+code+'\n',m.group(0),count=1); assert n==1
    put(fn,s,m,b)
def empty(fn,sig):
    s,m=method(fn,sig); put(fn,s,m,m.group(0).split('\n')[0]+'\n    .locals 0\n\n    return-void\n.end method\n')
for f,sig in [('YuggAnalog.smali','injectCollectionButton(Landroid/app/Activity;)V'),('YuggAnalog.smali','install(Landroid/app/Activity;)V')]: empty(f,sig)
prepend('YuggBackup.smali','attach(Landroid/app/Activity;)V',f'    invoke-static/range {{p0 .. p0}}, {H}onAttach({A})V')
s,m=method('YuggAnalog.smali','loadWallpaper(Landroid/app/Activity;)[I'); print('locals',re.search(r'\.locals (\d+)',m.group(0)).group(1))
prepend('YuggAnalog.smali','loadWallpaper(Landroid/app/Activity;)[I',f'''    invoke-static/range {{p0 .. p0}}, {H}handles({A})Z
    move-result v0
    if-eqz v0, :yugg_orig
    invoke-static/range {{p0 .. p0}}, {H}wallpaper({A})[I
    move-result-object v0
    return-object v0
    :yugg_orig''')
s,m=method('YuggV12.smali','sync(Landroid/app/Activity;)V')
prepend('YuggV12.smali','sync(Landroid/app/Activity;)V',f'''    invoke-static/range {{p0 .. p0}}, {H}isDiy({A})Z
    move-result v0
    if-eqz v0, :yugg_sync
    return-void
    :yugg_sync''')
prepend('YuggV12.smali','persistStyle()V',f'    invoke-static {{}}, {H}sentStyle()V')
prepend('YuggV12.smali','persistStaged()V',f'    invoke-static {{}}, {H}sentStyle()V')
prepend('YuggV12.smali','markActive(Ljava/lang/String;[I[II)V',f'    invoke-static/range {{p2 .. p2}}, {H}analogSent([I)V')
prepend('YuggV12.smali','markActiveSaved(Ljava/lang/String;[I[II)V',f'    invoke-static/range {{p2 .. p2}}, {H}analogSentSaved([I)V')
prepend('YuggAnalog.smali','applyDigitalSettings(Landroid/app/Activity;Ljava/util/Properties;Ljava/lang/Object;Z)V',f'    invoke-static {{}}, {H}sentDiy()V')
s,m=method('DigitalCodec.smali','elements(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;')
b=m.group(0); assert b.count('return-object v1')==1
put('DigitalCodec.smali',s,m,b.replace('return-object v1',f'invoke-static {{v1}}, {H}fixEls(Ljava/util/List;)V\n\n    return-object v1'))
p=D+'YuggAnalog.smali'; s=open(p).read(); assert 'on the DIY page first' in s
open(p,'w').write(s.replace('Pick a picture on the DIY page first','Pick a picture on the Home tab first'))
p=R+'AndroidManifest.xml'; s=open(p).read(); k='<activity android:excludeFromRecents="true" android:exported="false" android:name="com.yugg.backup.YuggHelperActivity"'
assert k in s
open(p,'w').write(s.replace(k,'<activity android:excludeFromRecents="true" android:exported="false" android:name="com.yugg.backup.YuggPickActivity" android:theme="@android:style/Theme.Translucent.NoTitleBar"/>\n        '+k))
print('patched')

````

### v13-dials/clean.py
````
from dial import *; import struct, os
from PIL import Image
SRC='/tmp/b/v12x/assets/yugg/digital/'; OUT='/tmp/b/w/digital/'; os.makedirs(OUT,exist_ok=True)
ALL='9274 9275 9292 9293 9295 9297 9299 929A 929B 929E 92A1 92A2 92A4 92BA'.split()
ROLE={}
def add(n,r): 
    for x in n.split(): ROLE[x]=set(r.split())
add('92BB','week'); add('92D9 92DA 92DC 92DD 92DE 92DF','week time'); add('92E0 9306 942B 942C 942D 942E 944E','date time')
add('92E1 92ED 9308 9431 9434 943B 944B 944F 9454 9455 9457','time'); add('92EA 92EB','week date'); add('942F 9450 9433 9436','time week'); add('9430','time week date')
def dist(a,b): return sum((p-q)**2 for p,q in zip(a,b))**.5
def to565(c):
    r,g,b=c; return (r>>3)<<11|(g>>2)<<5|(b>>3)
def encode(px,w,h):
    runs=[]
    i=0
    while i<len(px):
        j=i+1
        while j<len(px) and px[j]==px[i]: j+=1
        runs.append((px[i],j-i)); i=j
    save={}
    for v,n in runs: save[v]=save.get(v,0)+(3 if n>=2 else 2)
    tab=[v for v,s in sorted(save.items(),key=lambda t:(-t[1],t[0])) if s>4][:64]
    ix={v:i for i,v in enumerate(tab)}
    out=bytearray(); lit=[]
    def flush():
        if lit:
            out.append(len(lit))
            for v in lit: out.extend((v>>8,v&255))
            lit.clear()
    for v,n in runs:
        k=ix.get(v)
        if k is not None and (k<4 or n>=2) or (k is None and n>=2):
            flush()
            while n>0:
                if k is None: m=min(n,63); out.extend((128|m,v>>8,v&255))
                elif k<4 and n<=15: m=n; out.append(64|k<<4|n)
                else: m=min(n,255); out.extend((192|k,m))
                n-=m
        else:
            for _ in range(n):
                lit.append(v)
                if len(lit)==63: flush()
    flush()
    t=bytearray()
    for v in tab: t.extend((v>>8,v&255))
    return len(t),bytes(t),bytes(out)

def roles_of(d,hdr,es):
    """map group index -> (role, candidate positions)"""
    G=groups(es); R=elements(d,hdr); res=[]
    for (gw,gh),ids in G:
        role=None; pos=[]
        for rec,k,x,y,w,h in R:
            r={1:'time',2:'time',4:'time',8:'date',9:'week'}.get(k,'other')
            if len(ids)>=10 and w and gw*2<=w and (h==gh or (k==2 and h<gh and (gw,gh)==G[0][0] or k==2 and h<gh)):
                n=max(2,round(w/gw))
                if n>4 or not (n*gw<=w<=n*gw+10): continue
                if k in (1,2,8) and n!=2: continue
                step=gw+(w-n*gw)//(n-1)
                pos+=[(x+step*i,y) for i in range(n)]; role=role if role in('time','date') and r=='other' else r
            elif k==4 and len(ids)==1 and (w,h)==(gw,gh): pos.append((x,y)); role='time'
            elif len(ids)!=1 and k!=4 and len(ids)<10 and (w,h)==(gw,gh): pos.append((x,y)); role=r
            elif len(ids)==1 and (w,h)==(gw,gh): pos.append((x,y)); role=role or r
        res.append((role,pos,(gw,gh),ids))
    return res

T=26
def clean_image(cols,w,h,art,pos,outline=False,key=None):
    # pick background: the original dial art at the position that explains the most pixels
    best=None
    for x,y in pos:
        bg=[art[min(159,y+j)*128+min(127,x+i)] for j in range(h) for i in range(w)]
        sc=sum(dist(c,b)<T for c,b in zip(cols,bg) if c is not None)
        if best is None or sc>best[0]: best=(sc,bg)
    border=[cols[j*w+i] for j in range(h) for i in range(w) if (i in(0,w-1) or j in(0,h-1)) and cols[j*w+i] is not None]
    if border:
        mode=max(set(border),key=lambda c:sum(dist(c,o)<T for o in border))
        msc=sum(dist(c,mode)<T for c in cols if c is not None)
        if best is None or msc>best[0]*1.15: 
            if sum(dist(mode,o)<T for o in border)>len(border)*.25: best=(msc,[mode]*(w*h))
    if key is not None: best=(0,[key]*(w*h))
    if best is None: return cols,0,[]
    bg=best[1]
    clear=[c is None or dist(c,bg[i])<(17 if min(bg[i])>215 else T) for i,c in enumerate(cols)]
    # near-background patches sealed inside a glyph (e.g. white fill on a pale card) are glyph, not background
    seen=set()
    for s0 in range(w*h):
        if not clear[s0] or s0 in seen: continue
        comp=[s0]; seen.add(s0); k=0; edge=False
        while k<len(comp):
            x,y=comp[k]%w,comp[k]//w; k+=1
            edge=edge or x in(0,w-1) or y in(0,h-1)
            for p,q in((x+1,y),(x-1,y),(x,y+1),(x,y-1)):
                j=q*w+p
                if 0<=p<w and 0<=q<h and clear[j] and j not in seen: seen.add(j); comp.append(j)
        ds=[dist(cols[j],bg[j]) for j in comp if cols[j] is not None]
        if not edge and ds and min(bg[comp[0]])>215 and sum(ds)/len(ds)>13:
            for j in comp: clear[j]=False
    if outline:
        # white digits with a coloured outline on a pale card: split by the outline
        soft=[c is None or dist(c,bg[i])<55 for i,c in enumerate(cols)]
        clear=[False]*(w*h); seen=set(); lim=max(8,.45*dist(bg[0],(255,255,255)))
        for s0 in range(w*h):
            if not soft[s0] or s0 in seen: continue
            comp=[s0]; seen.add(s0); k=0; edge=False
            while k<len(comp):
                x,y=comp[k]%w,comp[k]//w; k+=1
                edge=edge or x in(0,w-1) or y in(0,h-1)
                for p,q in((x+1,y),(x-1,y),(x,y+1),(x,y-1)):
                    j=q*w+p
                    if 0<=p<w and 0<=q<h and soft[j] and j not in seen: seen.add(j); comp.append(j)
            ds=sorted(dist(cols[j],bg[j]) for j in comp if cols[j] is not None)
            if edge or not ds or ds[len(ds)//2]<lim:
                for j in comp: clear[j]=True
    share=sum(clear)/len(clear)
    out=list(cols)
    for i,c in enumerate(cols):
        if clear[i]: out[i]=None
    # defringe: edge pixels that are a blend of the old background and the glyph
    for i,c in enumerate(cols):
        if clear[i] or w<=10 or (outline and dist(c,bg[i])<55): continue
        x,y=i%w,i//w
        near=[(x+a,y+b) for a in(-1,0,1) for b in(-1,0,1) if (a or b) and 0<=x+a<w and 0<=y+b<h]
        if not any(clear[q*w+p] for p,q in near): continue
        wide=[cols[q*w+p] for p in range(x-2,x+3) for q in range(y-2,y+3) if 0<=p<w and 0<=q<h and not clear[q*w+p]]
        F=max(wide,key=lambda f:dist(f,bg[i]))
        v=[F[k]-bg[i][k] for k in range(3)]; u=[c[k]-bg[i][k] for k in range(3)]
        L=sum(t*t for t in v)
        if not L: continue
        a=sum(p*q for p,q in zip(u,v))/L
        off=dist(u,[a*t for t in v])
        if off<40 and a<0.5: out[i]=None
        elif off<40 and a<0.92: out[i]=F
    tile=[bg[i] for i in range(w*h) if clear[i]]
    return out,share,tile

lum=lambda c:.3*c[0]+.59*c[1]+.11*c[2]
# no relighting: glyphs keep their own colours so they stay visible on the dial art
LIGHTEN={}
def relight(done):
    """Dark lettering on a bright block vanishes once the block is gone: give every glyph of that
    role the block's colour (decided per role so digits stay consistent)."""
    swapped=[]
    for role in {r for r,*_ in done.values()}:
        ids=[i for i,v in done.items() if v[0]==role and v[4]]
        ink=sorted(lum(c) for i in ids if done[i][3]>3 for c in done[i][1] if c is not None)
        tile=[t for i in ids for t in done[i][2]]
        if not ink or not tile: continue
        med=tuple(sorted(t[k] for t in tile)[len(tile)//2] for k in range(3))
        if role and role in LIGHTEN.get(process.name,'').split():
            swapped.append(role)
            for i in ids:
                r,out,*rest=done[i]; done[i]=(r,[None if c is None else med for c in out],*rest)
    return swapped

def rebuild(d,new):
    hdr,cnt,base,es=parse(d)
    order=sorted(range(cnt),key=lambda i:es[i].off)
    def blen(e): return 2+4*d[base+e.off+1]+e.nt+e.sz if e.type==11 else e.nt+e.sz
    out=bytearray(d[:base]); data=bytearray(); prev=0; done={}
    for i in order:
        e=es[i]
        if e.off in done: off=done[e.off]
        else:
            assert e.off>=prev,(i,e.off,prev)
            data+=d[base+prev:base+e.off]
            off=len(data); done[e.off]=off; prev=e.off+blen(e)
            data+= new[i][1]+new[i][2] if i in new else d[base+e.off:base+prev]
        p=hdr+i*16
        if i in new:
            nt,tab,pay=new[i]; out[p+1]=nt; struct.pack_into('<I',out,p+8,len(pay))
        struct.pack_into('<I',out,p+12,off)
    return bytes(out)+bytes(data)+d[base+prev:]

def process(n):
    d=open(SRC+n+'.dial','rb').read(); hdr,cnt,base,es=parse(d)
    art=[rgb(v) for v in decode(d,base,es[0])]
    new={}; stats=[]; done={}
    for role,pos,(gw,gh),ids in roles_of(d,hdr,es):
        if n not in ALL and role not in ROLE[n]: continue
        for i in ids:
            e=es[i]; raw=decode(d,base,e)
            inverted = n=='92EA' and role=='date'
            cols=[None if v==0 and not inverted else rgb(v) for v in raw]
            outline=n in('92D9','92DA','929E') and role=='time' and gw>15
            out,share,tile=clean_image(cols,e.w,e.h,art,pos,outline,(255,255,255) if n in('9308','943B') and role=='time' else None)
            done[i]=(role,out,tile,e.w,not outline); stats.append((role,(gw,gh),share,len(pos)))
    process.name=n; process.swapped=relight(done)
    for i,(role,out,*_) in done.items():
        e=es[i]; px=[0 if c is None else (to565(c) or 0x20) for c in out]
        new[i]=encode(px,e.w,e.h)
    nd=rebuild(d,new)
    h2,c2,b2,es2=parse(nd)
    for i in range(c2):
        if es2[i].type!=10: assert nd[b2+es2[i].off:b2+es2[i].off+es2[i].nt+es2[i].sz]==d[base+es[i].off:base+es[i].off+es[i].nt+es[i].sz]; continue
        a=decode(nd,b2,es2[i])
        if i in new:
            nt,tab,pay=new[i]; assert len(a)==es2[i].w*es2[i].h
        else: assert a==decode(d,base,es[i])
    open(OUT+n+'.dial','wb').write(nd)
    return new,stats,len(d),len(nd)

if __name__=='__main__':
    names=sorted(set(ALL)|set(ROLE))
    miss=[n for n in names if not os.path.exists(SRC+n+'.dial')]
    print('not bundled',miss)
    for n in names:
        if n in miss: continue
        new,stats,a,b=process(n)
        seen={}
        for r,s,sh,np_ in stats: seen.setdefault((r,s,np_),[]).append(sh)
        print(n,a,b,process.swapped,' '.join('%s%s:p%d:%.2f'%(r,s,np_,sum(v)/len(v)) for (r,s,np_),v in seen.items()))

````

### v13-dials/dial.py
````
import struct
class E: pass
def parse(d):
    hdr,cnt=struct.unpack_from('<II',d,8); base=hdr+cnt*16; es=[]
    for i in range(cnt):
        p=hdr+i*16; e=E(); e.i=i; e.type=d[p]; e.nt=d[p+1]; e.w,e.h=struct.unpack_from('<HH',d,p+4); e.sz,e.off=struct.unpack_from('<II',d,p+8); es.append(e)
    return hdr,cnt,base,es
def decode(d,base,e):
    i=e.off+base; tab=[d[i+2*k]<<8|d[i+2*k+1] for k in range(e.nt//2)]
    i+=e.nt; end=i+e.sz; n=e.w*e.h; o=[]
    while i<end and len(o)<n:
        c=d[i]; i+=1
        if c<64:
            for k in range(c): o.append(d[i]<<8|d[i+1]); i+=2
        elif c<128: o+= [tab[(c>>4)&3]]*(c&15)
        elif c<192:
            v=d[i]<<8|d[i+1]; i+=2; o+=[v]*(c&63)
        else: o+=[tab[c&63]]*d[i]; i+=1
    o=o[:n]; o+=[0]*(n-len(o)); return o
def rgb(v):
    r=v>>11&31; g=v>>5&63; b=v&31
    return (r<<3|r>>2, g<<2|g>>4, b<<3|b>>2)
def elements(d,hdr):
    r=[]
    for i2 in range(128,hdr-1,2):
        v=d[i2]|d[i2+1]<<8
        rec=i2-14
        if 32768<=v<=33023 and rec>=126 and rec+80<=len(d):
            k=d[rec]; x,y,w,h=struct.unpack_from('<HHHH',d,rec+20)
            r.append((rec,k,x,y,w,h))
    return r
def groups(es):
    g=[];cur=None
    for e in es[1:]:
        if e.type!=10: cur=None; continue
        if cur and cur[0]==(e.w,e.h): cur[1].append(e.i)
        else: cur=((e.w,e.h),[e.i]); g.append(cur)
    return g

````

### v12/YuggV12.java
````
package com.yugg.backup;

import android.app.Activity;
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

    static String prePush;
    static long lastQuery;
    static SharedPreferences.OnSharedPreferenceChangeListener faceListener;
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

    static boolean analogOnWatch() {
        try {
            SharedPreferences sp = YuggAnalog.sp();
            if (!sp.getBoolean("act", false)) return false;
            String cur = currentCode();
            if (cur == null) return true;
            String locked = sp.getString("acode", null);
            if (locked != null) {
                if (locked.equals(cur)) return true;
                YuggAnalog.deactivate();
                return false;
            }
            String dial = sp.getString("adial", null);
            String pre = sp.getString("apre", null);
            if (isDial(cur, dial)) {
                sp.edit().putString("acode", cur).apply();
                return true;
            }
            if (dial != null && (pre == null || pre.equals(cur))) return true; /* watch has not reported a change yet */
            if (dial != null && System.currentTimeMillis() - sp.getLong("atime", 0L) < ACCEPT_MS) {
                sp.edit().putString("acode", cur).apply();
                return true;
            }
            YuggAnalog.deactivate();
            return false;
        } catch (Throwable t) {
            return false;
        }
    }

    static void listen() {
        if (faceListener != null) return;
        faceListener = new SharedPreferences.OnSharedPreferenceChangeListener() {
            @Override
            public void onSharedPreferenceChanged(SharedPreferences s, String key) {
                if (FACE_KEY.equals(key)) {
                    YuggBackup.ui.post(new Runnable() {
                        @Override
                        public void run() {
                            analogOnWatch();
                            invalidate();
                        }
                    });
                }
            }
        };
        appPrefs().registerOnSharedPreferenceChangeListener(faceListener);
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
        Holder h = holders.get(a);
        if (h == null) {
            h = new Holder(a);
            holders.put(a, h);
            a.getWindow().getDecorView().getViewTreeObserver().addOnPreDrawListener(h);
            YuggBackup.ui.postDelayed(h, 1000L);
        }
        h.apply();
        long now = System.currentTimeMillis();
        if (now - lastQuery > 5000L && YuggAnalog.sp().getBoolean("act", false)) {
            lastQuery = now;
            queryLater(600L);
        }
    }

    static void invalidate() {
        for (Holder h : holders.values()) {
            h.key = -1;
            h.apply();
        }
    }

    /* ---------- remember only what was sent ---------- */

    static void beforePush() {
        prePush = currentCode();
    }

    /** Analog face sent from the Analog panel. */
    static void markActive(String style, int[] t, int[] wall, int slot) {
        sent(style, t, wall, slot);
        YuggAnalog.sp().edit().putString("marks", YuggAnalog.marksId).putInt("mtint", YuggAnalog.markTint).apply();
    }

    /** Analog face sent from the collection (its numerals are already part of the picture). */
    static void markActiveSaved(String style, int[] t, int[] wall, int slot) {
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
            SharedPreferences.Editor e = YuggAnalog.sp().edit();
            e.putBoolean("act", true).putString("asel", style).putInt("a0", t[0]).putInt("a1", t[1]).putInt("a2", t[2])
                    .putBoolean("awall", wall != null).putInt("aslot", slot)
                    .putString("adial", dial).putString("apre", prePush).putLong("atime", System.currentTimeMillis()).remove("acode");
            /* panel choices: these are exactly what the watch now has */
            e.putString("sel", style).putInt("t0", t[0]).putInt("t1", t[1]).putInt("t2", t[2])
                    .putBoolean("wall", wall != null).putInt("slot", slot).putBoolean("small", YuggAnalog.small);
            e.apply();
            YuggAnalog.selected = style;
            System.arraycopy(t, 0, YuggAnalog.tint, 0, 3);
            YuggAnalog.useWallpaper = wall != null;
            YuggAnalog.slotMode = slot;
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

````

### v12/patch.py
````
import re,sys
D='/tmp/hf/smali7/smali/com/yugg/backup/'
V='Lcom/yugg/backup/YuggV12;->'
def method(fn, sig):
    s=open(D+fn).read()
    m=re.search(r'^\.method [^\n]*?'+re.escape(sig)+r'\n.*?^\.end method\n', s, re.M|re.S)
    assert m, (fn,sig)
    return s,m
def replace_body(fn, sig, body, locals_=0):
    s,m=method(fn,sig)
    head=m.group(0).split('\n')[0]
    new=head+'\n    .locals %d\n\n%s\n    return-void\n.end method\n'%(locals_,body)
    open(D+fn,'w').write(s[:m.start()]+new+s[m.end():])
def prepend(fn, sig, code):
    s,m=method(fn,sig)
    b=m.group(0)
    b2,n=re.subn(r'(\n    \.(?:locals|registers) \d+\n)', lambda x:x.group(1)+'\n'+code+'\n', b, count=1)
    assert n==1
    open(D+fn,'w').write(s[:m.start()]+b2+s[m.end():])

replace_body('YuggAnalog.smali','saveCfg()V','')
replace_body('YuggStyles.smali','save()V','')
replace_body('YuggStyles.smali','saveMv(Ljava/lang/String;[I)V','')
replace_body('YuggAnalog.smali','markActive(Ljava/lang/String;[I[II)V','    invoke-static {p0, p1, p2, p3}, '+V+'markActive(Ljava/lang/String;[I[II)V')
replace_body('YuggAnalog.smali','syncScreen(Landroid/app/Activity;)V','    invoke-static {p0}, '+V+'sync(Landroid/app/Activity;)V')
replace_body('YuggAnalog.smali','injectCollectionButton(Landroid/app/Activity;)V','    invoke-static {p0}, '+V+'inject(Landroid/app/Activity;)V')

# numeral circle: decorate the finished analog panel
s,m=method('YuggAnalog.smali','buildPanel(Landroid/app/Activity;)Landroid/widget/ScrollView;')
b,n=re.subn(r'\n(    return-object ([vp]\d+))\n', lambda x:'\n    invoke-static/range {%s .. %s}, %sdecorate(Landroid/widget/ScrollView;)V\n\n%s\n'%(x.group(2),x.group(2),V,x.group(1)), m.group(0))
print('buildPanel returns patched',n)
open(D+'YuggAnalog.smali','w').write(s[:m.start()]+b+s[m.end():])

# collection analog send
p=D+'YuggAnalog$22$2$1$1.smali'; s=open(p).read()
s,n=re.subn(r'Lcom/yugg/backup/YuggAnalog;->markActive\(', V+'markActiveSaved(', s); assert n==1; open(p,'w').write(s)

prepend('YuggStyles.smali','buildData(Ljava/lang/String;[I[II[I)[B','    invoke-static/range {p0 .. p4}, '+V+'stage(Ljava/lang/String;[I[II[I)V')
prepend('YuggStyles$12$1.smali','run()V','    invoke-static {}, '+V+'persistStyle()V')
prepend('YuggAnalog$19$1$1.smali','run()V','    invoke-static {}, '+V+'persistStaged()V')
prepend('YuggBackup.smali','doPush(Landroid/app/Activity;Ljava/lang/String;[BLjava/lang/Runnable;)V','    invoke-static {}, '+V+'beforePush()V')
prepend('YuggBackup$13$1.smali','run()V','    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->deactivate()V')

````
