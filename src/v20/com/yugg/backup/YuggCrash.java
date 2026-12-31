package com.yugg.backup;

import android.app.Application;
import android.os.Build;
import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Passive uncaught-exception stack-trace logger.
 * Writes the full crash trace to Android/data/com.lianhezhuli.hyfit/files/yugg_crash.txt
 * (and internal files/yugg_crash.txt as fallback), then delegates to the previous handler.
 */
public final class YuggCrash {
    private static volatile boolean installed;

    private YuggCrash() {}

    public static void install(final Application app) {
        if (installed || app == null) return;
        installed = true;
        try {
            final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                @Override
                public void uncaughtException(Thread thread, Throwable ex) {
                    writeTrace(app, thread, ex);
                    if (prev != null) {
                        prev.uncaughtException(thread, ex);
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    static void writeTrace(Application app, Thread thread, Throwable ex) {
        try {
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            pw.println("HryFine YUGGWRLD v20 crash report");
            pw.println("Time: " + new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS Z", Locale.US).format(new Date()));
            pw.println("Device: " + Build.MANUFACTURER + " " + Build.MODEL + " (Android " + Build.VERSION.RELEASE + ", SDK " + Build.VERSION.SDK_INT + ")");
            pw.println("Thread: " + (thread != null ? thread.getName() : "unknown"));
            try {
                java.lang.ref.WeakReference<?> ref = YuggBackup.current;
                Object cur = ref != null ? ref.get() : null;
                pw.println("CurrentActivity: " + (cur != null ? cur.getClass().getName() : "null"));
            } catch (Throwable t) {
                pw.println("CurrentActivity: unavailable (" + t + ")");
            }
            pw.println();
            if (ex != null) {
                ex.printStackTrace(pw);
            } else {
                pw.println("(null Throwable)");
            }
            pw.flush();
            byte[] data = sw.toString().getBytes("UTF-8");
            tryWrite(app.getExternalFilesDir(null), data);
            tryWrite(app.getFilesDir(), data);
        } catch (Throwable ignored) {
        }
    }

    private static void tryWrite(File dir, byte[] data) {
        if (dir == null) return;
        FileOutputStream out = null;
        try {
            if (!dir.exists()) dir.mkdirs();
            out = new FileOutputStream(new File(dir, "yugg_crash.txt"), false);
            out.write(data);
            out.flush();
        } catch (Throwable ignored) {
        } finally {
            if (out != null) {
                try {
                    out.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }
}
