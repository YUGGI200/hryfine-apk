.class public final Lcom/yugg/backup/YuggCrash;
.super Ljava/lang/Object;
.source "YuggCrash.java"


# static fields
.field private static volatile installed:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Landroid/app/Application;)V
    .registers 3

    .line 24
    sget-boolean v0, Lcom/yugg/backup/YuggCrash;->installed:Z

    if-nez v0, :cond_19

    if-nez p0, :cond_7

    goto :goto_19

    .line 25
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggCrash;->installed:Z

    .line 27
    :try_start_a
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 28
    new-instance v1, Lcom/yugg/backup/YuggCrash$1;

    invoke-direct {v1, p0, v0}, Lcom/yugg/backup/YuggCrash$1;-><init>(Landroid/app/Application;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_17

    .line 38
    goto :goto_18

    .line 37
    :catchall_17
    move-exception p0

    .line 39
    :goto_18
    return-void

    .line 24
    :cond_19
    :goto_19
    return-void
.end method

.method private static tryWrite(Ljava/io/File;[B)V
    .registers 6

    .line 71
    if-nez p0, :cond_3

    return-void

    .line 72
    :cond_3
    nop

    .line 74
    const/4 v0, 0x0

    :try_start_5
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 75
    :cond_e
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "yugg_crash.txt"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-direct {v1, v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_29

    .line 76
    :try_start_1b
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 77
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_21
    .catchall {:try_start_1b .. :try_end_21} :catchall_26

    .line 80
    nop

    .line 82
    :try_start_22
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_2f

    .line 78
    :catchall_26
    move-exception p0

    move-object v0, v1

    goto :goto_2a

    :catchall_29
    move-exception p0

    .line 80
    :goto_2a
    if-eqz v0, :cond_32

    .line 82
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2f
    .catchall {:try_start_22 .. :try_end_2f} :catchall_30

    .line 84
    :goto_2f
    goto :goto_32

    .line 83
    :catchall_30
    move-exception p0

    goto :goto_2f

    .line 87
    :cond_32
    :goto_32
    return-void
.end method

.method static writeTrace(Landroid/app/Application;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 10

    .line 43
    const-string v0, ")"

    :try_start_2
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 44
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 45
    const-string v3, "HryFine YUGGWRLD v20 crash report"

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 46
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Time: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "yyyy-MM-dd HH:mm:ss.SSS Z"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 47
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Device: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (Android "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", SDK "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 48
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Thread: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p1, :cond_8b

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    :cond_8b
    const-string p1, "unknown"

    :goto_8d
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_98
    .catchall {:try_start_2 .. :try_end_98} :catchall_10c

    .line 50
    const/4 p1, 0x0

    :try_start_99
    sget-object v3, Lcom/yugg/backup/YuggBackup;->current:Ljava/lang/ref/WeakReference;

    .line 51
    if-eqz v3, :cond_a2

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    goto :goto_a3

    :cond_a2
    move-object v3, p1

    .line 52
    :goto_a3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CurrentActivity: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_b9

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_bb

    :cond_b9
    const-string v3, "null"

    :goto_bb
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_c6
    .catchall {:try_start_99 .. :try_end_c6} :catchall_c7

    .line 55
    goto :goto_e2

    .line 53
    :catchall_c7
    move-exception v3

    .line 54
    :try_start_c8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CurrentActivity: unavailable ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 56
    :goto_e2
    invoke-virtual {v2}, Ljava/io/PrintWriter;->println()V

    .line 57
    if-eqz p2, :cond_eb

    .line 58
    invoke-virtual {p2, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    goto :goto_f0

    .line 60
    :cond_eb
    const-string p2, "(null Throwable)"

    invoke-virtual {v2, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 62
    :goto_f0
    invoke-virtual {v2}, Ljava/io/PrintWriter;->flush()V

    .line 63
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 64
    invoke-virtual {p0, p1}, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yugg/backup/YuggCrash;->tryWrite(Ljava/io/File;[B)V

    .line 65
    invoke-virtual {p0}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/yugg/backup/YuggCrash;->tryWrite(Ljava/io/File;[B)V
    :try_end_10b
    .catchall {:try_start_c8 .. :try_end_10b} :catchall_10c

    .line 67
    goto :goto_10d

    .line 66
    :catchall_10c
    move-exception p0

    .line 68
    :goto_10d
    return-void
.end method
