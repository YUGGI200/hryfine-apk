.class public final Lcom/yugg/backup/YuggHome;
.super Ljava/lang/Object;
.source "YuggHome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yugg/backup/YuggHome$Ui;
    }
.end annotation


# static fields
.field static final ACCENT:I = -0x1acbc6

.field static final BG:I = -0xeeeeed

.field static final ORIGINAL:I = 0x3

.field static final SUB:I = -0x4a4a46

.field static analogBgBefore:I

.field static analogDirty:Z

.field static analogPaperBefore:I

.field static analogPic:[I

.field static analogPicChosen:Z

.field static analogPicking:Z

.field static digitalEdited:Z

.field static live:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/yugg/backup/YuggHome$Ui;",
            ">;"
        }
    .end annotation
.end field

.field static side:C

.field static wantPaper:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    const/16 v0, 0x64

    sput-char v0, Lcom/yugg/backup/YuggHome;->side:C

    .line 41
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogDirty:Z

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static analogPicked([I)V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 188
    sput-object p0, Lcom/yugg/backup/YuggHome;->analogPic:[I

    .line 189
    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogPicChosen:Z

    .line 190
    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogDirty:Z

    .line 191
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->loadCfg()V

    .line 192
    sput-boolean v0, Lcom/yugg/backup/YuggAnalog;->useWallpaper:Z

    .line 193
    return-void
.end method

.method static analogSent([I)V
    .locals 1

    .prologue
    .line 179
    if-nez p0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/yugg/backup/YuggHome;->writeAnalog([I)V

    .line 180
    return-void

    .line 179
    :cond_0
    sget-object v0, Lcom/yugg/backup/YuggAnalog;->wallpaper:[I

    goto :goto_0
.end method

.method static analogSentSaved([I)V
    .locals 0

    .prologue
    .line 184
    invoke-static {p0}, Lcom/yugg/backup/YuggHome;->writeAnalog([I)V

    .line 185
    return-void
.end method

.method public static captureAnalogPick(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 11

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 225
    sget-boolean v2, Lcom/yugg/backup/YuggHome;->analogPicking:Z

    if-nez v2, :cond_0

    .line 248
    :goto_0
    return v0

    .line 226
    :cond_0
    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogPicking:Z

    .line 228
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "paperCode"

    invoke-static {v0, v2}, Lcom/yugg/backup/YuggHome;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 229
    if-eqz v0, :cond_1

    sget v2, Lcom/yugg/backup/YuggHome;->analogPaperBefore:I

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 230
    :cond_1
    const-string v0, "customizeBean"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggBackup;->getF(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 231
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setBgUpdate"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    sget v5, Lcom/yugg/backup/YuggHome;->analogBgBefore:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 235
    :cond_2
    :goto_1
    if-nez p1, :cond_4

    const/4 v0, 0x0

    .line 236
    :goto_2
    if-eqz v0, :cond_3

    .line 237
    :try_start_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 238
    mul-int/lit8 v4, v3, 0x4

    div-int/lit8 v4, v4, 0x5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    mul-int/lit8 v5, v2, 0x5

    div-int/lit8 v5, v5, 0x4

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 239
    const/16 v6, 0x80

    const/16 v7, 0xa0

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 240
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 241
    const/high16 v8, -0x1000000

    invoke-virtual {v7, v8}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 242
    new-instance v8, Landroid/graphics/Rect;

    sub-int v9, v2, v4

    div-int/lit8 v9, v9, 0x2

    sub-int v10, v3, v5

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v2, v4

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v3, v5

    div-int/lit8 v3, v3, 0x2

    invoke-direct {v8, v9, v10, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x80

    const/16 v9, 0xa0

    invoke-direct {v2, v3, v4, v5, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v7, v0, v8, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 243
    invoke-static {v6}, Lcom/yugg/backup/YuggHome;->pixels(Landroid/graphics/Bitmap;)[I

    move-result-object v0

    invoke-static {v0}, Lcom/yugg/backup/YuggHome;->analogPicked([I)V

    .line 244
    invoke-static {}, Lcom/yugg/backup/YuggHome;->onWatchCheck()V

    :cond_3
    :goto_3
    move v0, v1

    .line 248
    goto/16 :goto_0

    .line 235
    :cond_4
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_2

    .line 246
    :catch_0
    move-exception v0

    goto :goto_3

    .line 232
    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method static digitalSent()V
    .locals 2

    .prologue
    .line 277
    :try_start_0
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->deactivate()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    :goto_0
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/yugg/backup/YuggV12;->faceQuery(Z)V

    .line 281
    const-wide/16 v0, 0x708

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    .line 282
    const-wide/16 v0, 0x1770

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    .line 283
    invoke-static {}, Lcom/yugg/backup/YuggHome;->onWatchCheck()V

    .line 284
    return-void

    .line 278
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .prologue
    .line 252
    :goto_0
    if-eqz p0, :cond_0

    .line 254
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 255
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    :goto_1
    return-object v0

    .line 257
    :catch_0
    move-exception v0

    .line 258
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 261
    :cond_0
    const/4 v0, 0x0

    goto :goto_1
.end method

.method static fixEls(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 311
    const/4 v1, 0x0

    .line 312
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 313
    check-cast v0, Lcom/yugg/backup/DigitalCodec$El;

    .line 314
    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4

    :goto_1
    move-object v1, v0

    .line 315
    goto :goto_0

    .line 316
    :cond_0
    if-nez v1, :cond_2

    .line 323
    :cond_1
    :goto_2
    return-void

    .line 317
    :cond_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 318
    check-cast v0, Lcom/yugg/backup/DigitalCodec$El;

    .line 319
    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$El;->w:I

    if-ne v3, v4, :cond_3

    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$El;->h:I

    if-ge v3, v4, :cond_3

    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I

    mul-int/lit8 v3, v3, 0x2

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$El;->h:I

    add-int/lit8 v4, v4, 0x4

    if-ge v3, v4, :cond_3

    iget v3, v1, Lcom/yugg/backup/DigitalCodec$El;->h:I

    iput v3, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 321
    :catch_0
    move-exception v0

    goto :goto_2

    :cond_4
    move-object v0, v1

    goto :goto_1
.end method

.method static handles(Landroid/app/Activity;)Z
    .locals 1

    .prologue
    .line 131
    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/yugg/backup/YuggHome;->isDiy(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static install(Landroid/app/Activity;)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 62
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 63
    if-nez v0, :cond_1

    .line 101
    :cond_0
    :goto_0
    return-void

    .line 64
    :cond_1
    const-string v1, "yugg_home"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 65
    sget-object v1, Lcom/yugg/backup/YuggHome;->live:Ljava/lang/ref/WeakReference;

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 66
    :goto_1
    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    iget-object v2, v1, Lcom/yugg/backup/YuggHome$Ui;->a:Landroid/app/Activity;

    if-eq v2, p0, :cond_4

    .line 67
    :cond_2
    new-instance v1, Lcom/yugg/backup/YuggHome$Ui;

    invoke-direct {v1, p0, v0}, Lcom/yugg/backup/YuggHome$Ui;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    .line 69
    :try_start_0
    invoke-virtual {v1}, Lcom/yugg/backup/YuggHome$Ui;->build()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/yugg/backup/YuggHome;->live:Ljava/lang/ref/WeakReference;

    move-object v0, v1

    .line 84
    :goto_2
    sget-boolean v1, Lcom/yugg/backup/YuggHome;->wantPaper:Z

    if-eqz v1, :cond_0

    .line 85
    const/4 v1, 0x0

    sput-boolean v1, Lcom/yugg/backup/YuggHome;->wantPaper:Z

    .line 87
    sget-object v1, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/yugg/backup/YuggHome$1;

    invoke-direct {v2, v0, p0}, Lcom/yugg/backup/YuggHome$1;-><init>(Lcom/yugg/backup/YuggHome$Ui;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 65
    :cond_3
    sget-object v1, Lcom/yugg/backup/YuggHome;->live:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yugg/backup/YuggHome$Ui;

    goto :goto_1

    .line 70
    :catch_0
    move-exception v0

    .line 71
    invoke-virtual {v1}, Lcom/yugg/backup/YuggHome$Ui;->remove()V

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The new Home screen could not open: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggBackup;->error(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 77
    :cond_4
    sput-boolean v3, Lcom/yugg/backup/YuggHome;->analogDirty:Z

    .line 78
    iget-boolean v0, v1, Lcom/yugg/backup/YuggHome$Ui;->running:Z

    if-nez v0, :cond_5

    .line 79
    iput-boolean v3, v1, Lcom/yugg/backup/YuggHome$Ui;->running:Z

    .line 80
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 82
    :cond_5
    invoke-virtual {v1}, Lcom/yugg/backup/YuggHome$Ui;->refresh()V

    move-object v0, v1

    goto :goto_2
.end method

.method static isDiy(Landroid/app/Activity;)Z
    .locals 2

    .prologue
    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".WatchFaceEditActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static last(Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 287
    sget-object v0, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    const-string v1, "yugg_ui"

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dlast"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 288
    sput-boolean v2, Lcom/yugg/backup/YuggHome;->digitalEdited:Z

    .line 289
    return-void
.end method

.method public static nativeResult(II)V
    .locals 1

    .prologue
    .line 220
    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogPicking:Z

    .line 221
    :cond_0
    return-void
.end method

.method static onAttach(Landroid/app/Activity;)V
    .locals 2

    .prologue
    .line 54
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 59
    :cond_0
    :goto_0
    return-void

    .line 55
    :cond_1
    invoke-static {p0}, Lcom/yugg/backup/YuggHome;->isDiy(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/yugg/backup/YuggHome;->install(Landroid/app/Activity;)V

    goto :goto_0

    .line 57
    :catch_0
    move-exception v0

    goto :goto_0

    .line 56
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".OnlineDialActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/yugg/backup/YuggHome;->paperButton(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method static onWatchCheck()V
    .locals 2

    .prologue
    .line 293
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogDirty:Z

    .line 294
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 302
    :goto_0
    return-void

    .line 295
    :cond_0
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/yugg/backup/YuggHome$3;

    invoke-direct {v1}, Lcom/yugg/backup/YuggHome$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method static paperButton(Landroid/app/Activity;)V
    .locals 5

    .prologue
    const/4 v4, -0x2

    .line 104
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 105
    if-eqz v0, :cond_0

    const-string v1, "yugg_paper"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 126
    :cond_0
    :goto_0
    return-void

    .line 107
    :cond_1
    :try_start_0
    const-string v1, "com.lianhezhuli.hyfit.ble.infoutils.BleDataUtils"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "isSupportDiyOnlineWpaper"

    .line 108
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-nez v1, :cond_0

    .line 111
    :goto_1
    const-string v1, "Online wallpaper"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lcom/yugg/backup/YuggBackup;->button(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 112
    const-string v2, "yugg_paper"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 113
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v2}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setElevation(F)V

    .line 114
    new-instance v2, Lcom/yugg/backup/YuggHome$2;

    invoke-direct {v2, p0}, Lcom/yugg/backup/YuggHome$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x55

    invoke-direct {v2, v4, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 123
    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v3}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 124
    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {v3}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 125
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 109
    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method public static pickerResult(Landroid/net/Uri;)V
    .locals 1

    .prologue
    .line 215
    if-nez p0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogPicking:Z

    .line 216
    :cond_0
    return-void
.end method

.method static pixels(Landroid/graphics/Bitmap;)[I
    .locals 8

    .prologue
    const/16 v3, 0x80

    const/4 v2, 0x0

    .line 149
    const/16 v0, 0x5000

    new-array v1, v0, [I

    .line 150
    const/16 v7, 0xa0

    move-object v0, p0

    move v4, v2

    move v5, v2

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 151
    return-object v1
.end method

.method static readPng(Ljava/io/File;)[I
    .locals 4

    .prologue
    const/16 v3, 0xa0

    const/16 v2, 0x80

    .line 155
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 156
    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 158
    :goto_0
    return-object v0

    .line 157
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, v3, :cond_2

    :cond_1
    const/4 v1, 0x1

    invoke-static {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 158
    :cond_2
    invoke-static {v0}, Lcom/yugg/backup/YuggHome;->pixels(Landroid/graphics/Bitmap;)[I

    move-result-object v0

    goto :goto_0
.end method

.method static sentDiy()V
    .locals 1

    .prologue
    .line 270
    const-string v0, "diy"

    invoke-static {v0}, Lcom/yugg/backup/YuggHome;->last(Ljava/lang/String;)V

    .line 271
    invoke-static {}, Lcom/yugg/backup/YuggHome;->digitalSent()V

    .line 272
    return-void
.end method

.method static sentStyle()V
    .locals 1

    .prologue
    .line 265
    const-string v0, "style"

    invoke-static {v0}, Lcom/yugg/backup/YuggHome;->last(Ljava/lang/String;)V

    .line 266
    invoke-static {}, Lcom/yugg/backup/YuggHome;->digitalSent()V

    .line 267
    return-void
.end method

.method static startAnalogPick(Landroid/app/Activity;)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 198
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogPicking:Z

    .line 199
    sput v1, Lcom/yugg/backup/YuggHome;->analogPaperBefore:I

    .line 200
    sput v1, Lcom/yugg/backup/YuggHome;->analogBgBefore:I

    .line 202
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "paperCode"

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggHome;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 203
    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sput v0, Lcom/yugg/backup/YuggHome;->analogPaperBefore:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 207
    :cond_0
    :goto_0
    :try_start_1
    const-string v0, "customizeBean"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggBackup;->getF(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 208
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getBgUpdate"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/yugg/backup/YuggHome;->analogBgBefore:I
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 211
    :cond_1
    :goto_1
    return-void

    .line 209
    :catch_0
    move-exception v0

    goto :goto_1

    .line 204
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method static styleOnShow()Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 305
    sget-boolean v1, Lcom/yugg/backup/YuggHome;->digitalEdited:Z

    if-nez v1, :cond_0

    const-string v1, "style"

    sget-object v2, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    const-string v3, "yugg_ui"

    invoke-virtual {v2, v3, v0}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "dlast"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method static wallpaper(Landroid/app/Activity;)[I
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 136
    :try_start_0
    sget-char v1, Lcom/yugg/backup/YuggHome;->side:C

    const/16 v2, 0x61

    if-ne v1, v2, :cond_2

    .line 137
    sget-boolean v1, Lcom/yugg/backup/YuggHome;->analogPicChosen:Z

    if-eqz v1, :cond_1

    sget-object v0, Lcom/yugg/backup/YuggHome;->analogPic:[I

    .line 144
    :cond_0
    :goto_0
    return-object v0

    .line 138
    :cond_1
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "awall"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "yugg_analog_picture.png"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/yugg/backup/YuggHome;->readPng(Ljava/io/File;)[I

    move-result-object v0

    goto :goto_0

    .line 141
    :cond_2
    invoke-static {p0}, Lcom/yugg/backup/YuggV12;->picture(Landroid/app/Activity;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 142
    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/yugg/backup/YuggHome;->pixels(Landroid/graphics/Bitmap;)[I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 143
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method static writeAnalog([I)V
    .locals 4

    .prologue
    .line 163
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "yugg_analog_picture.png"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 164
    if-nez p0, :cond_0

    .line 165
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :goto_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogPicChosen:Z

    .line 174
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggHome;->analogDirty:Z

    .line 175
    return-void

    .line 167
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 168
    const/16 v0, 0x80

    const/16 v2, 0xa0

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 169
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 171
    :catch_0
    move-exception v0

    goto :goto_0
.end method
