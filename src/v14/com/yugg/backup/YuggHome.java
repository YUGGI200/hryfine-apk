package com.yugg.backup;

import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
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
public final class YuggHome {
    static final int BG = 0xff111113;
    static final int SUB = 0xffb5b5ba;
    static final int ACCENT = 0xffe5343a;
    static final int ORIGINAL = 3;

    static char side = 'd';
    static int[] analogPic;
    static boolean analogPicChosen;
    static boolean analogPicking;
    static int analogPaperBefore;
    static int analogBgBefore;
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

    /* ---------- analog Select picture: same picker and crop screen as digital ---------- */

    static void startAnalogPick(Activity a) {
        analogPicking = true;
        analogPaperBefore = 0;
        analogBgBefore = 0;
        try {
            java.lang.reflect.Field f = field(a.getClass(), "paperCode");
            if (f != null) analogPaperBefore = f.getInt(a);
        } catch (Throwable t) {
        }
        try {
            Object bean = YuggBackup.getF(a, "customizeBean");
            if (bean != null) analogBgBefore = ((Integer) bean.getClass().getMethod("getBgUpdate").invoke(bean)).intValue();
        } catch (Throwable t) {
        }
    }

    /** The native photo picker closed without a picture. */
    public static void pickerResult(Uri uri) {
        if (uri == null) analogPicking = false;
    }

    /** The native picker or crop screen closed; a cancel ends the analog pick. */
    public static void nativeResult(int req, int res) {
        if (res != -1) analogPicking = false;
    }

    /** The native picker and crop screen gave a picture: take it for Analog and keep Digital unchanged. */
    public static boolean captureAnalogPick(Activity a, String path) {
        if (!analogPicking) return false;
        analogPicking = false;
        try {
            java.lang.reflect.Field f = field(a.getClass(), "paperCode");
            if (f != null) f.setInt(a, analogPaperBefore);
            Object bean = YuggBackup.getF(a, "customizeBean");
            if (bean != null) bean.getClass().getMethod("setBgUpdate", int.class).invoke(bean, analogBgBefore);
        } catch (Throwable t) {
        }
        try {
            Bitmap b = path == null ? null : BitmapFactory.decodeFile(path);
            if (b != null) {
                int w = b.getWidth(), h = b.getHeight();
                int cw = Math.min(w, h * 4 / 5), ch = Math.min(h, w * 5 / 4);
                Bitmap out = Bitmap.createBitmap(128, 160, Bitmap.Config.ARGB_8888);
                Canvas c = new Canvas(out);
                c.drawColor(0xff000000);
                c.drawBitmap(b, new Rect((w - cw) / 2, (h - ch) / 2, (w + cw) / 2, (h + ch) / 2), new Rect(0, 0, 128, 160), new Paint(Paint.FILTER_BITMAP_FLAG));
                analogPicked(pixels(out));
                onWatchCheck();
            }
        } catch (Throwable t) {
        }
        return true;
    }

    static java.lang.reflect.Field field(Class<?> c, String name) {
        while (c != null) {
            try {
                java.lang.reflect.Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (Throwable t) {
                c = c.getSuperclass();
            }
        }
        return null;
    }

    static void sentStyle() {
        last("style");
        digitalSent();
    }

    static void sentDiy() {
        last("diy");
        digitalSent();
    }

    /** A digital face was sent: digital family is now current, analog tracking is off. */
    static void digitalSent() {
        try {
            YuggAnalog.deactivate();
        } catch (Throwable t) {
        }
        YuggV12.faceQuery(true);
        YuggV12.queryLater(1800L);
        YuggV12.queryLater(6000L);
        onWatchCheck();
    }

    static void last(String kind) {
        YuggBackup.app.getSharedPreferences("yugg_ui", 0).edit().putString("dlast", kind).apply();
        digitalEdited = false;
    }

    /** The watch face state may have changed: redraw the Home previews now. */
    static void onWatchCheck() {
        analogDirty = true;
        if (YuggBackup.ui == null) return;
        YuggBackup.ui.post(new Runnable() {
            @Override
            public void run() {
                Ui u = live == null ? null : live.get();
                if (u != null) u.force();
            }
        });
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
                    pickAnalog();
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

        /** Same photo picker and crop screen as the digital face; the result goes only to the analog picture. */
        void pickAnalog() {
            try {
                startAnalogPick(a);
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
                analogPicking = false;
                YuggBackup.error(a, "Could not open your pictures: " + t);
            }
        }

        /** Straight to the system picker, then the app's own crop screen. */
        void pickDigital() {
            analogPicking = false;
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

        void force() {
            if (home == null || home.getParent() == null) return;
            if (tab == 0) refresh();
        }

        void refresh() {
            if (tab != 0) return;
            drawDigital();
            drawAnalog();
        }

        @Override
        public void run() {
            if (a.isFinishing() || a.isDestroyed() || home.getParent() == null) return;
            refresh();
            if (a.hasWindowFocus()) YuggV12.faceQuery(false);
            YuggBackup.ui.postDelayed(this, 1000L);
        }
    }
}
