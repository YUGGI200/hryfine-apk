.class final Lcom/yugg/backup/YuggStyles;
.super Ljava/lang/Object;
.source "YuggStyles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yugg/backup/YuggStyles$Editor;
    }
.end annotation


# static fields
.field static final DIR:Ljava/lang/String; = "yugg/digital"

.field static final STYLE_ID:I = 0x9fa2

.field static final cells:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field

.field static final ids:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static loaded:Z

.field static final moves:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field static preview:Landroid/widget/ImageView;

.field static final rolesCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/yugg/backup/DigitalCodec$Roles;",
            ">;"
        }
    .end annotation
.end field

.field static sel:Ljava/lang/String;

.field static volatile thumbGen:I

.field static ticker:Ljava/lang/Runnable;

.field static ticking:Z

.field static final tint:[I

.field static final tmpl:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/yugg/backup/DialCodec$Dial;",
            ">;"
        }
    .end annotation
.end field

.field static useWall:Z

.field static wall:[I

.field static wallLevel:I

.field static wallQ:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggStyles;->rolesCache:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    .line 47
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/yugg/backup/YuggStyles;->tint:[I

    .line 48
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggStyles;->moves:Ljava/util/Map;

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggStyles;->cells:Ljava/util/List;

    return-void

    .line 47
    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static buildAndPush(Landroid/app/Activity;)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/4 v8, 0x1

    .line 372
    :try_start_0
    sget-object v0, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    sget-object v1, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DialCodec$Dial;

    .line 373
    iget-object v1, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    .line 374
    sget-boolean v2, Lcom/yugg/backup/YuggStyles;->useWall:Z

    if-eqz v2, :cond_4

    sget-object v2, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    .line 375
    :goto_0
    if-eqz v2, :cond_0

    const/16 v1, 0x80

    const/16 v3, 0xa0

    invoke-static {v2, v1, v3}, Lcom/yugg/backup/DialCodec;->encodeRle([III)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yugg/backup/DialCodec;->withBackground(Lcom/yugg/backup/DialCodec$Dial;[B)[B

    move-result-object v1

    .line 376
    :cond_0
    invoke-static {v1}, Lcom/yugg/backup/DialCodec;->parse([B)Lcom/yugg/backup/DialCodec$Dial;

    move-result-object v3

    .line 377
    sget-object v4, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-static {v4}, Lcom/yugg/backup/YuggStyles;->rolesFor(Ljava/lang/String;)Lcom/yugg/backup/DigitalCodec$Roles;

    move-result-object v4

    .line 378
    sget-object v5, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v6, 0x0

    aget v5, v5, v6

    if-eq v5, v9, :cond_1

    iget-object v5, v4, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    sget-object v6, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    invoke-static {v3, v1, v5, v6}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 379
    :cond_1
    sget-object v5, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    if-eq v5, v9, :cond_2

    iget-object v5, v4, Lcom/yugg/backup/DigitalCodec$Roles;->date:Ljava/util/List;

    sget-object v6, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v7, 0x1

    aget v6, v6, v7

    invoke-static {v3, v1, v5, v6}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 380
    :cond_2
    sget-object v5, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    if-eq v5, v9, :cond_3

    iget-object v4, v4, Lcom/yugg/backup/DigitalCodec$Roles;->week:Ljava/util/List;

    sget-object v5, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-static {v3, v1, v4, v5}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 381
    :cond_3
    sget-object v3, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-static {v3}, Lcom/yugg/backup/YuggStyles;->mvFor(Ljava/lang/String;)[I

    move-result-object v3

    invoke-static {v1, v3}, Lcom/yugg/backup/DigitalCodec;->withMoves([B[I)[B

    move-result-object v1

    .line 382
    sget v3, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    if-ne v3, v8, :cond_9

    .line 383
    iget-object v0, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    if-ne v1, v0, :cond_8

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 384
    :goto_1
    const/4 v1, 0x0

    const/16 v3, -0x5e

    aput-byte v3, v0, v1

    const/4 v1, 0x1

    const/16 v3, -0x61

    aput-byte v3, v0, v1

    move-object v6, v0

    .line 387
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "style_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".dial"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 388
    const-string v1, "Send digital style?"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Style "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 389
    if-eqz v2, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "your wallpaper"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v0, Lcom/yugg/backup/YuggStyles;->wallLevel:I

    if-lez v0, :cond_5

    const-string v0, " (simplified)"

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v2, v6

    int-to-long v2, v2

    .line 390
    invoke-static {v2, v3}, Lcom/yugg/backup/YuggBackup;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " MB, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v0, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    if-ne v0, v8, :cond_7

    const-string v0, "custom slot"

    :goto_5
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ". Keep the watch close and connected."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Cancel"

    const-string v4, "Send"

    new-instance v5, Lcom/yugg/backup/YuggStyles$12;

    invoke-direct {v5, p0, v7, v6}, Lcom/yugg/backup/YuggStyles$12;-><init>(Landroid/app/Activity;Ljava/lang/String;[B)V

    move-object v0, p0

    .line 388
    invoke-static/range {v0 .. v5}, Lcom/yugg/backup/YuggBackup;->card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 398
    :goto_6
    return-void

    .line 374
    :cond_4
    const/4 v2, 0x0

    goto/16 :goto_0

    .line 389
    :cond_5
    const-string v0, ""

    goto :goto_3

    :cond_6
    const-string v0, "the dial\'s own art"

    goto :goto_4

    .line 390
    :cond_7
    const-string v0, "dial\'s own slot"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    .line 395
    :catch_0
    move-exception v0

    .line 396
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not build the dial: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggBackup;->error(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_6

    :cond_8
    move-object v0, v1

    goto/16 :goto_1

    :cond_9
    move-object v6, v1

    goto/16 :goto_2
.end method

.method static buildData(Ljava/lang/String;[I[II[I)[B
    .locals 10

    invoke-static/range {p0 .. p4}, Lcom/yugg/backup/YuggV12;->stage(Ljava/lang/String;[I[II[I)V

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x0

    const/4 v7, -0x1

    const/4 v6, 0x1

    .line 405
    sget-object v0, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DialCodec$Dial;

    .line 406
    iget-object v1, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    .line 407
    if-eqz p2, :cond_0

    const/16 v1, 0x80

    const/16 v2, 0xa0

    invoke-static {p2, v1, v2}, Lcom/yugg/backup/DialCodec;->encodeRle([III)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yugg/backup/DialCodec;->withBackground(Lcom/yugg/backup/DialCodec$Dial;[B)[B

    move-result-object v1

    .line 408
    :cond_0
    invoke-static {v1}, Lcom/yugg/backup/DialCodec;->parse([B)Lcom/yugg/backup/DialCodec$Dial;

    move-result-object v2

    .line 409
    invoke-static {p0}, Lcom/yugg/backup/YuggStyles;->rolesFor(Ljava/lang/String;)Lcom/yugg/backup/DigitalCodec$Roles;

    move-result-object v3

    .line 410
    aget v4, p1, v8

    if-eq v4, v7, :cond_1

    iget-object v4, v3, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    aget v5, p1, v8

    invoke-static {v2, v1, v4, v5}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 411
    :cond_1
    aget v4, p1, v6

    if-eq v4, v7, :cond_2

    iget-object v4, v3, Lcom/yugg/backup/DigitalCodec$Roles;->date:Ljava/util/List;

    aget v5, p1, v6

    invoke-static {v2, v1, v4, v5}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 412
    :cond_2
    aget v4, p1, v9

    if-eq v4, v7, :cond_3

    iget-object v3, v3, Lcom/yugg/backup/DigitalCodec$Roles;->week:Ljava/util/List;

    aget v4, p1, v9

    invoke-static {v2, v1, v3, v4}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 413
    :cond_3
    invoke-static {v1, p4}, Lcom/yugg/backup/DigitalCodec;->withMoves([B[I)[B

    move-result-object v1

    .line 414
    if-ne p3, v6, :cond_5

    .line 415
    iget-object v0, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    if-ne v1, v0, :cond_4

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 416
    :goto_0
    const/16 v1, -0x5e

    aput-byte v1, v0, v8

    const/16 v1, -0x61

    aput-byte v1, v0, v6

    .line 418
    :goto_1
    return-object v0

    :cond_4
    move-object v0, v1

    goto :goto_0

    :cond_5
    move-object v0, v1

    goto :goto_1
.end method

.method static buildPanel(Landroid/app/Activity;)Landroid/widget/ScrollView;
    .locals 12

    .prologue
    const/high16 v9, 0x40400000    # 3.0f

    const/high16 v11, 0x41900000    # 18.0f

    const/4 v10, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 174
    invoke-static {p0}, Lcom/yugg/backup/YuggStyles;->ensure(Landroid/app/Activity;)V

    .line 175
    invoke-static {p0}, Lcom/yugg/backup/YuggAnalog;->loadWallpaper(Landroid/app/Activity;)[I

    move-result-object v0

    sput-object v0, Lcom/yugg/backup/YuggStyles;->wall:[I

    .line 176
    invoke-static {}, Lcom/yugg/backup/YuggStyles;->refit()V

    .line 177
    sget-object v0, Lcom/yugg/backup/YuggStyles;->wall:[I

    if-nez v0, :cond_0

    sput-boolean v2, Lcom/yugg/backup/YuggStyles;->useWall:Z

    .line 178
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 180
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 181
    const v4, -0xeeeeed

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 182
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 183
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 184
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 185
    invoke-static {v11}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v5

    const/high16 v6, 0x428c0000    # 70.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    invoke-static {v11}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    const/high16 v8, 0x43020000    # 130.0f

    invoke-static {v8}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v10, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    const-string v5, "Digital styles"

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-static {p0, v5, v6, v10, v1}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    const-string v5, "A real dial from the library with your picture behind it."

    const/high16 v6, 0x41500000    # 13.0f

    const v7, -0x4a4a46

    invoke-static {p0, v5, v6, v7, v2}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 190
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    invoke-virtual {v5, v2, v6, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 191
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    sget-object v5, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v0, "No digital styles were found in this build."

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {p0, v0, v1, v10, v2}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v0, v3

    .line 287
    :goto_0
    return-object v0

    .line 193
    :cond_1
    sget-object v5, Lcom/yugg/backup/YuggStyles;->wall:[I

    if-nez v5, :cond_2

    .line 194
    const-string v5, "No picture found yet. Pick one on the DIY page first, or use each dial\'s own art."

    const/high16 v6, 0x41500000    # 13.0f

    const/16 v7, -0x4cb9

    invoke-static {p0, v5, v6, v7, v2}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 195
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    invoke-virtual {v5, v2, v2, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    :cond_2
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sput-object v5, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    .line 199
    int-to-float v0, v0

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v0, v5

    float-to-int v0, v0

    .line 200
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    mul-int/lit16 v6, v0, 0xa0

    div-int/lit16 v6, v6, 0x80

    invoke-direct {v5, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 201
    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 202
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 203
    const/high16 v6, -0x1000000

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    const v7, -0xc5c5c4

    invoke-virtual {v0, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 204
    sget-object v6, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    sget-object v0, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    invoke-static {v9}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    invoke-static {v9}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    invoke-static {v9}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    invoke-static {v9}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v9

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 206
    sget-object v0, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x11

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 209
    const-string v0, "My wallpaper"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const-string v0, "Dial\'s own art"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 210
    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    invoke-static {v6, v0}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    if-nez v0, :cond_3

    move v0, v1

    :goto_1
    invoke-static {v7, v0}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    .line 211
    new-instance v0, Lcom/yugg/backup/YuggStyles$2;

    invoke-direct {v0, v6, v7, p0}, Lcom/yugg/backup/YuggStyles$2;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;)V

    .line 216
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v0, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 220
    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x11

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 223
    const-string v0, "Best quality"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const-string v0, "Small file"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 224
    sget-boolean v0, Lcom/yugg/backup/YuggAnalog;->small:Z

    if-nez v0, :cond_4

    move v0, v1

    :goto_2
    invoke-static {v6, v0}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    sget-boolean v0, Lcom/yugg/backup/YuggAnalog;->small:Z

    invoke-static {v7, v0}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    .line 225
    new-instance v0, Lcom/yugg/backup/YuggStyles$3;

    invoke-direct {v0, v7, v6, p0}, Lcom/yugg/backup/YuggStyles$3;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;)V

    .line 230
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {v6, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 233
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v0}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v0

    iput v0, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 234
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x11

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 237
    const-string v0, "Dial\'s own slot"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const-string v0, "Custom slot"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    .line 238
    sget v0, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    if-nez v0, :cond_5

    move v0, v1

    :goto_3
    invoke-static {v7, v0}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    sget v0, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    if-ne v0, v1, :cond_6

    move v0, v1

    :goto_4
    invoke-static {v8, v0}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    .line 239
    new-instance v0, Lcom/yugg/backup/YuggStyles$4;

    invoke-direct {v0, v8, v7}, Lcom/yugg/backup/YuggStyles$4;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 243
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    const-string v0, "Style"

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {p0, v0, v5, v10, v1}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 248
    invoke-static {v11}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 249
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 251
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 252
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    const-string v6, "yugg_sstrip"

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 254
    invoke-virtual {v0, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 255
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    const-string v0, "Element colours"

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {p0, v0, v5, v10, v1}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 258
    invoke-static {v11}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 259
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 261
    const-string v5, "yugg_scolors"

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 262
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 263
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x11

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 264
    const-string v5, "Move elements"

    invoke-static {p0, v5}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "Reset positions"

    invoke-static {p0, v6}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 265
    invoke-static {v5, v1}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    invoke-static {v6, v2}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    .line 266
    new-instance v1, Lcom/yugg/backup/YuggStyles$5;

    invoke-direct {v1, p0}, Lcom/yugg/backup/YuggStyles$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    new-instance v1, Lcom/yugg/backup/YuggStyles$6;

    invoke-direct {v1, p0}, Lcom/yugg/backup/YuggStyles$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 268
    const-string v1, "Save to collection"

    invoke-static {p0, v1}, Lcom/yugg/backup/YuggAnalog;->chip(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 269
    invoke-static {v1, v2}, Lcom/yugg/backup/YuggAnalog;->chipState(Landroid/widget/TextView;Z)V

    .line 270
    new-instance v7, Lcom/yugg/backup/YuggStyles$7;

    invoke-direct {v7, p0}, Lcom/yugg/backup/YuggStyles$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 273
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v5}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 274
    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    const-string v0, "Tap to choose a colour, long-press to go back to the original. Time covers hours, minutes and the colon."

    const/high16 v1, 0x41400000    # 12.0f

    const v5, -0x4a4a46

    invoke-static {p0, v0, v1, v5, v2}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 276
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 277
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Tap the \u2713 button to build this dial and send it to the watch."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 279
    sget v0, Lcom/yugg/backup/YuggStyles;->wallLevel:I

    if-lez v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\n\nYour picture is very detailed, so its colours were simplified a little to fit the watch (level "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v5, Lcom/yugg/backup/YuggStyles;->wallLevel:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ")."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    const v5, -0x4a4a46

    .line 278
    invoke-static {p0, v0, v1, v5, v2}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 281
    invoke-static {v11}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 282
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    invoke-static {p0}, Lcom/yugg/backup/YuggStyles;->rebuildThumbs(Landroid/app/Activity;)V

    .line 285
    invoke-static {p0}, Lcom/yugg/backup/YuggStyles;->rebuildColors(Landroid/app/Activity;)V

    .line 286
    invoke-static {}, Lcom/yugg/backup/YuggStyles;->refresh()V

    move-object v0, v3

    .line 287
    goto/16 :goto_0

    :cond_3
    move v0, v2

    .line 210
    goto/16 :goto_1

    :cond_4
    move v0, v2

    .line 224
    goto/16 :goto_2

    :cond_5
    move v0, v2

    .line 238
    goto/16 :goto_3

    :cond_6
    move v0, v2

    goto/16 :goto_4

    .line 279
    :cond_7
    const-string v0, ""

    goto :goto_5
.end method

.method static ensure(Landroid/app/Activity;)V
    .locals 11

    .prologue
    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 78
    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->loaded:Z

    if-nez v0, :cond_1

    .line 79
    sput-boolean v6, Lcom/yugg/backup/YuggStyles;->loaded:Z

    .line 80
    invoke-static {}, Lcom/yugg/backup/YuggStyles;->sp()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 81
    const-string v0, "sel"

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    move v0, v1

    .line 82
    :goto_0
    const/4 v3, 0x3

    if-ge v0, v3, :cond_0

    sget-object v3, Lcom/yugg/backup/YuggStyles;->tint:[I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "t"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 83
    :cond_0
    const-string v0, "wall"

    invoke-interface {v2, v0, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    .line 85
    :cond_1
    sget-object v0, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 102
    :cond_2
    :goto_1
    return-void

    .line 87
    :cond_3
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    .line 88
    const-string v0, "yugg/digital"

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 89
    invoke-static {v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 90
    array-length v4, v3

    move v0, v1

    :goto_2
    if-ge v0, v4, :cond_5

    aget-object v5, v3, v0

    .line 91
    const-string v6, ".dial"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 90
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 92
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "yugg/digital/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    .line 93
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 94
    const v8, 0x8000

    new-array v8, v8, [B

    .line 95
    :goto_4
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_7

    const/4 v10, 0x0

    invoke-virtual {v7, v8, v10, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 100
    :catch_0
    move-exception v0

    .line 101
    :cond_5
    sget-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    if-eqz v0, :cond_6

    sget-object v0, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    sget-object v2, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_6
    sget-object v0, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    const-string v2, "9294"

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "9294"

    :goto_5
    sput-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    goto :goto_1

    .line 96
    :cond_7
    :try_start_1
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 97
    const/4 v6, 0x0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x5

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 98
    sget-object v6, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    invoke-static {v7}, Lcom/yugg/backup/DialCodec;->parse([B)Lcom/yugg/backup/DialCodec$Dial;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v6, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 101
    :cond_8
    sget-object v0, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_5
.end method

.method static mvFor(Ljava/lang/String;)[I
    .locals 5

    .prologue
    const/4 v4, 0x6

    .line 56
    sget-object v0, Lcom/yugg/backup/YuggStyles;->moves:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 57
    if-eqz v0, :cond_0

    .line 65
    :goto_0
    return-object v0

    .line 58
    :cond_0
    new-array v0, v4, [I

    .line 59
    invoke-static {}, Lcom/yugg/backup/YuggStyles;->sp()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mv_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 60
    if-eqz v1, :cond_1

    .line 61
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 62
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v4, :cond_1

    array-length v3, v2

    if-ge v1, v3, :cond_1

    :try_start_0
    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 64
    :cond_1
    sget-object v1, Lcom/yugg/backup/YuggStyles;->moves:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 62
    :catch_0
    move-exception v3

    goto :goto_2
.end method

.method static openEditor(Landroid/app/Activity;)V
    .locals 12

    .prologue
    const/4 v11, -0x1

    const/4 v10, -0x2

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 531
    sget-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 560
    :goto_0
    return-void

    .line 532
    :cond_0
    sget-object v1, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    .line 533
    invoke-static {v1}, Lcom/yugg/backup/YuggStyles;->mvFor(Ljava/lang/String;)[I

    move-result-object v0

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 534
    new-instance v2, Landroid/app/Dialog;

    const v3, 0x103000a

    invoke-direct {v2, p0, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 535
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 536
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 537
    const v4, -0xf1f1f0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 538
    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v4

    const/high16 v5, 0x42200000    # 40.0f

    invoke-static {v5}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v5

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 539
    const-string v4, "Move elements"

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {p0, v4, v5, v11, v9}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    const-string v4, "Drag the Time, Date or Weekday boxes to where you want them. Time moves as one block."

    const/high16 v5, 0x41400000    # 12.0f

    const v6, -0x4a4a46

    invoke-static {p0, v4, v5, v6, v8}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 541
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v5}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    invoke-virtual {v4, v8, v5, v8, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 542
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 543
    new-instance v4, Lcom/yugg/backup/YuggStyles$Editor;

    invoke-direct {v4, p0, v1, v0}, Lcom/yugg/backup/YuggStyles$Editor;-><init>(Landroid/content/Context;Ljava/lang/String;[I)V

    .line 544
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v11, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 546
    const v6, 0x800005

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 547
    const-string v6, "Reset"

    invoke-static {p0, v6, v8}, Lcom/yugg/backup/YuggBackup;->button(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    const-string v7, "Cancel"

    invoke-static {p0, v7, v8}, Lcom/yugg/backup/YuggBackup;->button(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    const-string v8, "Done"

    invoke-static {p0, v8, v9}, Lcom/yugg/backup/YuggBackup;->button(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    .line 548
    new-instance v9, Lcom/yugg/backup/YuggStyles$13;

    invoke-direct {v9, v0, v4}, Lcom/yugg/backup/YuggStyles$13;-><init>([ILcom/yugg/backup/YuggStyles$Editor;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 549
    new-instance v4, Lcom/yugg/backup/YuggStyles$14;

    invoke-direct {v4, v2}, Lcom/yugg/backup/YuggStyles$14;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 550
    new-instance v4, Lcom/yugg/backup/YuggStyles$15;

    invoke-direct {v4, v1, v0, v2}, Lcom/yugg/backup/YuggStyles$15;-><init>(Ljava/lang/String;[ILandroid/app/Dialog;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 554
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 555
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 556
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 558
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 559
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    goto/16 :goto_0
.end method

.method static parseMv(Ljava/lang/String;)[I
    .locals 5

    .prologue
    const/4 v4, 0x6

    .line 446
    new-array v1, v4, [I

    .line 447
    if-eqz p0, :cond_0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v4, :cond_0

    array-length v3, v2

    if-ge v0, v3, :cond_0

    :try_start_0
    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 448
    :cond_0
    return-object v1

    .line 447
    :catch_0
    move-exception v3

    goto :goto_1
.end method

.method static rebuildColors(Landroid/app/Activity;)V
    .locals 14

    .prologue
    const/high16 v13, 0x42300000    # 44.0f

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v11, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 333
    sget-object v0, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const-string v1, "yugg_scolors"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 334
    if-eqz v0, :cond_0

    sget-object v1, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 367
    :cond_0
    return-void

    .line 335
    :cond_1
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 336
    sget-object v1, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-static {v1}, Lcom/yugg/backup/YuggStyles;->rolesFor(Ljava/lang/String;)Lcom/yugg/backup/DigitalCodec$Roles;

    move-result-object v4

    .line 337
    new-array v5, v11, [Ljava/lang/String;

    const-string v1, "Time"

    aput-object v1, v5, v3

    const-string v1, "Date"

    aput-object v1, v5, v2

    const/4 v1, 0x2

    const-string v6, "Weekday"

    aput-object v6, v5, v1

    .line 338
    new-array v6, v11, [Z

    iget-object v1, v4, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    move v1, v2

    :goto_0
    aput-boolean v1, v6, v3

    iget-object v1, v4, Lcom/yugg/backup/DigitalCodec$Roles;->date:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    move v1, v2

    :goto_1
    aput-boolean v1, v6, v2

    const/4 v7, 0x2

    iget-object v1, v4, Lcom/yugg/backup/DigitalCodec$Roles;->week:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    move v1, v2

    :goto_2
    aput-boolean v1, v6, v7

    move v4, v3

    .line 339
    :goto_3
    if-ge v4, v11, :cond_0

    .line 340
    aget-boolean v1, v6, v4

    if-nez v1, :cond_5

    .line 339
    :goto_4
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_3

    :cond_2
    move v1, v3

    .line 338
    goto :goto_0

    :cond_3
    move v1, v3

    goto :goto_1

    :cond_4
    move v1, v3

    goto :goto_2

    .line 342
    :cond_5
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 343
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 344
    const/16 v1, 0x11

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 345
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42a80000    # 84.0f

    invoke-static {v8}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 346
    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v8}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    iput v8, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 347
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 349
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 350
    sget-object v9, Lcom/yugg/backup/YuggStyles;->tint:[I

    aget v9, v9, v4

    const/4 v10, -0x1

    if-ne v9, v10, :cond_6

    const v9, -0xd3d3d2

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {v12}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v9

    const v10, -0x77000001

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 352
    :goto_5
    invoke-virtual {v1, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 353
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v13}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v9

    invoke-static {v13}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, v5, v4

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v1, Lcom/yugg/backup/YuggStyles;->tint:[I

    aget v1, v1, v4

    const/4 v9, -0x1

    if-ne v1, v9, :cond_7

    const-string v1, "\nOriginal"

    :goto_6
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v8, 0x41300000    # 11.0f

    const v9, -0x4a4a46

    invoke-static {p0, v1, v8, v9, v3}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 355
    const/16 v8, 0x11

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v8}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    invoke-virtual {v1, v3, v8, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 356
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 357
    new-instance v1, Lcom/yugg/backup/YuggStyles$10;

    invoke-direct {v1, p0, v4}, Lcom/yugg/backup/YuggStyles$10;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 362
    new-instance v1, Lcom/yugg/backup/YuggStyles$11;

    invoke-direct {v1, v4, p0}, Lcom/yugg/backup/YuggStyles$11;-><init>(ILandroid/app/Activity;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 365
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_4

    .line 351
    :cond_6
    const/high16 v9, -0x1000000

    sget-object v10, Lcom/yugg/backup/YuggStyles;->tint:[I

    aget v10, v10, v4

    or-int/2addr v9, v10

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {v12}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v9

    const v10, -0x1acbc6

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_5

    .line 354
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\n"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v9, Lcom/yugg/backup/YuggStyles;->tint:[I

    aget v9, v9, v4

    invoke-static {v9}, Lcom/yugg/backup/YuggBackup;->hex(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6
.end method

.method static rebuildThumbs(Landroid/app/Activity;)V
    .locals 12

    .prologue
    const/4 v11, -0x1

    .line 291
    sget-object v0, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const-string v1, "yugg_sstrip"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 292
    if-nez v0, :cond_0

    .line 330
    :goto_0
    return-void

    .line 293
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    sget-object v1, Lcom/yugg/backup/YuggStyles;->cells:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 294
    sget v1, Lcom/yugg/backup/YuggStyles;->thumbGen:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lcom/yugg/backup/YuggStyles;->thumbGen:I

    .line 295
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 296
    sget-object v1, Lcom/yugg/backup/YuggStyles;->ids:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 297
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 298
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x429c0000    # 78.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    const/high16 v8, 0x42d00000    # 104.0f

    invoke-static {v8}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 300
    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 302
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 303
    const v7, -0xd9d9d6    # -2.2085E38f

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 304
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42b40000    # 90.0f

    invoke-static {v8}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v8

    invoke-direct {v7, v11, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    const/high16 v7, 0x41200000    # 10.0f

    const v8, -0x4a4a46

    const/4 v9, 0x0

    invoke-static {p0, v1, v7, v8, v9}, Lcom/yugg/backup/YuggBackup;->text(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 306
    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 307
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    const/16 v10, 0x50

    invoke-direct {v8, v11, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 309
    sget-object v7, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    invoke-static {v5, v7}, Lcom/yugg/backup/YuggAnalog;->thumbState(Landroid/widget/FrameLayout;Z)V

    .line 310
    new-instance v7, Lcom/yugg/backup/YuggStyles$8;

    invoke-direct {v7, v1, p0}, Lcom/yugg/backup/YuggStyles$8;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v1, Lcom/yugg/backup/YuggStyles;->cells:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 317
    :cond_1
    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    .line 318
    :goto_2
    new-instance v1, Ljava/lang/Thread;

    new-instance v4, Lcom/yugg/backup/YuggStyles$9;

    invoke-direct {v4, v2, v0, v3}, Lcom/yugg/backup/YuggStyles$9;-><init>(I[ILjava/util/List;)V

    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 329
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_0

    .line 317
    :cond_2
    const/4 v0, 0x0

    goto :goto_2
.end method

.method static refit()V
    .locals 4

    .prologue
    .line 109
    const/4 v0, 0x0

    sput-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    const/4 v0, 0x0

    sput v0, Lcom/yugg/backup/YuggStyles;->wallLevel:I

    .line 110
    sget-object v0, Lcom/yugg/backup/YuggStyles;->wall:[I

    if-nez v0, :cond_0

    .line 113
    :goto_0
    return-void

    .line 111
    :cond_0
    sget-object v1, Lcom/yugg/backup/YuggStyles;->wall:[I

    const/16 v2, 0x80

    const/16 v3, 0xa0

    sget-boolean v0, Lcom/yugg/backup/YuggAnalog;->small:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x36b0

    :goto_1
    invoke-static {v1, v2, v3, v0}, Lcom/yugg/backup/DialCodec;->fitLevel([IIII)I

    move-result v0

    sput v0, Lcom/yugg/backup/YuggStyles;->wallLevel:I

    .line 112
    sget-object v0, Lcom/yugg/backup/YuggStyles;->wall:[I

    sget v1, Lcom/yugg/backup/YuggStyles;->wallLevel:I

    invoke-static {v0, v1}, Lcom/yugg/backup/DialCodec;->quantize([II)[I

    move-result-object v0

    sput-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    goto :goto_0

    .line 111
    :cond_1
    const/16 v0, 0x7918

    goto :goto_1
.end method

.method static refresh()V
    .locals 5

    .prologue
    .line 169
    :try_start_0
    sget-object v0, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/yugg/backup/YuggStyles;->preview:Landroid/widget/ImageView;

    sget-object v2, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    sget-object v3, Lcom/yugg/backup/YuggStyles;->tint:[I

    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    :goto_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-static {v2, v3, v0, v4}, Lcom/yugg/backup/YuggStyles;->render(Ljava/lang/String;[I[ILjava/util/Calendar;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    :cond_0
    :goto_1
    return-void

    .line 169
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 170
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method static render(Ljava/lang/String;[I[ILjava/util/Calendar;)Landroid/graphics/Bitmap;
    .locals 2

    .prologue
    .line 132
    invoke-static {p0, p1}, Lcom/yugg/backup/YuggStyles;->styled(Ljava/lang/String;[I)[B

    move-result-object v0

    invoke-static {p0}, Lcom/yugg/backup/YuggStyles;->mvFor(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yugg/backup/DigitalCodec;->withMoves([B[I)[B

    move-result-object v0

    invoke-static {p0, v0, p2, p3}, Lcom/yugg/backup/YuggStyles;->renderCont(Ljava/lang/String;[B[ILjava/util/Calendar;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static renderCont(Ljava/lang/String;[B[ILjava/util/Calendar;)Landroid/graphics/Bitmap;
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 136
    sget-object v0, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DialCodec$Dial;

    .line 137
    iget-object v1, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    if-ne p1, v1, :cond_1

    .line 138
    :goto_0
    const/16 v1, 0x5000

    new-array v1, v1, [I

    .line 139
    if-eqz p2, :cond_2

    array-length v3, v1

    invoke-static {p2, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 144
    :cond_0
    const/16 v2, 0xb

    invoke-virtual {p3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-virtual {p3, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x5

    invoke-virtual {p3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x7

    invoke-virtual {p3, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    const/4 v6, 0x2

    invoke-virtual {p3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x1

    invoke-virtual {p3, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-static/range {v0 .. v7}, Lcom/yugg/backup/DigitalCodec;->render(Lcom/yugg/backup/DialCodec$Dial;[IIIIIII)Lcom/yugg/backup/DigitalCodec$Roles;

    .line 145
    const/16 v0, 0x80

    const/16 v2, 0xa0

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 137
    :cond_1
    invoke-static {p1}, Lcom/yugg/backup/DialCodec;->parse([B)Lcom/yugg/backup/DialCodec$Dial;

    move-result-object v0

    goto :goto_0

    .line 141
    :cond_2
    iget-object v3, v0, Lcom/yugg/backup/DialCodec$Dial;->e:[Lcom/yugg/backup/DialCodec$Entry;

    aget-object v3, v3, v2

    invoke-static {v0, v3}, Lcom/yugg/backup/DialCodec;->decodeRle(Lcom/yugg/backup/DialCodec$Dial;Lcom/yugg/backup/DialCodec$Entry;)[I

    move-result-object v3

    .line 142
    :goto_1
    array-length v4, v3

    if-ge v2, v4, :cond_0

    aget v4, v3, v2

    invoke-static {v4}, Lcom/yugg/backup/DialCodec;->rgbFrom565(I)I

    move-result v4

    aput v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method static renderWith(Ljava/lang/String;[I[I[ILjava/util/Calendar;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 401
    invoke-static {p0, p1}, Lcom/yugg/backup/YuggStyles;->styled(Ljava/lang/String;[I)[B

    move-result-object v0

    invoke-static {v0, p3}, Lcom/yugg/backup/DigitalCodec;->withMoves([B[I)[B

    move-result-object v0

    invoke-static {p0, v0, p2, p4}, Lcom/yugg/backup/YuggStyles;->renderCont(Ljava/lang/String;[B[ILjava/util/Calendar;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static rolesFor(Ljava/lang/String;)Lcom/yugg/backup/DigitalCodec$Roles;
    .locals 8

    .prologue
    .line 116
    sget-object v0, Lcom/yugg/backup/YuggStyles;->rolesCache:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DigitalCodec$Roles;

    .line 117
    if-nez v0, :cond_0

    sget-object v0, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DialCodec$Dial;

    const/16 v1, 0x5000

    new-array v1, v1, [I

    const/16 v2, 0x9

    const/16 v3, 0x1e

    const/16 v4, 0x19

    const/4 v5, 0x5

    const/4 v6, 0x1

    const/16 v7, 0x7e8

    invoke-static/range {v0 .. v7}, Lcom/yugg/backup/DigitalCodec;->render(Lcom/yugg/backup/DialCodec$Dial;[IIIIIII)Lcom/yugg/backup/DigitalCodec$Roles;

    move-result-object v0

    sget-object v1, Lcom/yugg/backup/YuggStyles;->rolesCache:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    :cond_0
    return-object v0
.end method

.method static save()V
    .locals 0

    return-void
.end method

.method static saveMv(Ljava/lang/String;[I)V
    .locals 1

    sget-object v0, Lcom/yugg/backup/YuggStyles;->moves:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static saveStyle(Landroid/app/Activity;)V
    .locals 7

    .prologue
    const/4 v0, 0x0

    .line 423
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 424
    invoke-static {p0}, Lcom/yugg/backup/YuggAnalog;->collDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v3

    .line 425
    new-instance v4, Ljava/util/Properties;

    invoke-direct {v4}, Ljava/util/Properties;-><init>()V

    .line 426
    const-string v1, "type"

    const-string v5, "style"

    invoke-virtual {v4, v1, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "sid"

    sget-object v5, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-virtual {v4, v1, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move v1, v0

    .line 427
    :goto_0
    const/4 v5, 0x3

    if-ge v1, v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "t"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/yugg/backup/YuggStyles;->tint:[I

    aget v6, v6, v1

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 428
    :cond_0
    sget-object v1, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-static {v1}, Lcom/yugg/backup/YuggStyles;->mvFor(Ljava/lang/String;)[I

    move-result-object v1

    .line 429
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 430
    :goto_1
    const/4 v6, 0x6

    if-ge v0, v6, :cond_2

    if-lez v0, :cond_1

    const/16 v6, 0x2c

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    aget v6, v1, v0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 431
    :cond_2
    const-string v0, "mv"

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 432
    const-string v0, "slot"

    sget v1, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 433
    const-string v1, "wall"

    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    if-eqz v0, :cond_4

    const-string v0, "1"

    :goto_2
    invoke-virtual {v4, v1, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 434
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".cfg"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 435
    const-string v1, "yugg digital style"

    invoke-virtual {v4, v0, v1}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 436
    sget-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    if-eqz v0, :cond_3

    .line 437
    sget-object v0, Lcom/yugg/backup/YuggStyles;->wallQ:[I

    const/16 v1, 0x80

    const/16 v4, 0xa0

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 438
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ".png"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 439
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 441
    :cond_3
    const-string v1, "Saved"

    const-string v2, "This digital style is now in your collection (Digital tab)."

    const/4 v3, 0x0

    const-string v4, "OK"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/yugg/backup/YuggBackup;->card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 443
    :goto_3
    return-void

    .line 433
    :cond_4
    const-string v0, "0"
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 442
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not save: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggBackup;->error(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_3
.end method

.method static sp()Landroid/content/SharedPreferences;
    .locals 3

    .prologue
    .line 75
    sget-object v0, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    const-string v1, "yugg_styles"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static startTicker()V
    .locals 2

    .prologue
    .line 156
    invoke-static {}, Lcom/yugg/backup/YuggStyles;->stopTicker()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggStyles;->ticking:Z

    .line 157
    new-instance v0, Lcom/yugg/backup/YuggStyles$1;

    invoke-direct {v0}, Lcom/yugg/backup/YuggStyles$1;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggStyles;->ticker:Ljava/lang/Runnable;

    .line 163
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    sget-object v1, Lcom/yugg/backup/YuggStyles;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 164
    return-void
.end method

.method static stopTicker()V
    .locals 2

    .prologue
    .line 166
    const/4 v0, 0x0

    sput-boolean v0, Lcom/yugg/backup/YuggStyles;->ticking:Z

    sget-object v0, Lcom/yugg/backup/YuggStyles;->ticker:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    sget-object v1, Lcom/yugg/backup/YuggStyles;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method static styled(Ljava/lang/String;[I)[B
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    .line 122
    sget-object v0, Lcom/yugg/backup/YuggStyles;->tmpl:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DialCodec$Dial;

    .line 123
    iget-object v1, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    .line 124
    invoke-static {p0}, Lcom/yugg/backup/YuggStyles;->rolesFor(Ljava/lang/String;)Lcom/yugg/backup/DigitalCodec$Roles;

    move-result-object v2

    .line 125
    aget v3, p1, v4

    if-eq v3, v5, :cond_0

    iget-object v3, v2, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    aget v4, p1, v4

    invoke-static {v0, v1, v3, v4}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 126
    :cond_0
    aget v3, p1, v6

    if-eq v3, v5, :cond_1

    iget-object v3, v2, Lcom/yugg/backup/DigitalCodec$Roles;->date:Ljava/util/List;

    aget v4, p1, v6

    invoke-static {v0, v1, v3, v4}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 127
    :cond_1
    aget v3, p1, v7

    if-eq v3, v5, :cond_2

    iget-object v2, v2, Lcom/yugg/backup/DigitalCodec$Roles;->week:Ljava/util/List;

    aget v3, p1, v7

    invoke-static {v0, v1, v2, v3}, Lcom/yugg/backup/DigitalCodec;->recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B

    move-result-object v1

    .line 128
    :cond_2
    return-object v1
.end method
