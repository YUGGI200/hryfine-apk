.class final Lcom/yugg/backup/YuggV12;
.super Ljava/lang/Object;
.source "YuggV12.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yugg/backup/YuggV12$Holder;
    }
.end annotation


# static fields
.field static final ACCEPT_MS:J = 0x1d4c0L

.field static final APP_PREFS:Ljava/lang/String; = "yscoco_small_shar"

.field static final FACE_ACTION:Ljava/lang/String; = "com.lianhezhuli.hyfit.watch_face_update"

.field static final FACE_KEY:Ljava/lang/String; = "key_watch_face_setting"

.field static final QUERY_GAP:J = 0x7d0L

.field static faceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field static faceReceiver:Landroid/content/BroadcastReceiver;

.field static final holders:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Landroid/app/Activity;",
            "Lcom/yugg/backup/YuggV12$Holder;",
            ">;"
        }
    .end annotation
.end field

.field static hooks:Z

.field static lastQuery:J

.field static prePush:Ljava/lang/String;

.field static stMv:[I

.field static stSel:Ljava/lang/String;

.field static stSlot:I

.field static stTint:[I

.field static stWall:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 48
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggV12;->holders:Ljava/util/WeakHashMap;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static analogOnWatch()Z
    .registers 11

    .prologue
    const/4 v9, 0x0

    :try_start_0
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->sp()Landroid/content/SharedPreferences;

    move-result-object v10

    const-string v0, "act"

    invoke-interface {v10, v0, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    return v9

    :cond_e
    invoke-static {}, Lcom/yugg/backup/YuggV12;->currentCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "acode"

    const/4 v3, 0x0

    invoke-interface {v10, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "adial"

    invoke-interface {v10, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "apre"

    const/4 v5, 0x0

    invoke-interface {v10, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "atime"

    const-wide/16 v6, 0x0

    invoke-interface {v10, v5, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-lez v7, :cond_39

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long v5, v7, v5

    goto :goto_3e

    :cond_39
    const-wide v5, 0x7fffffffffffffffL

    :goto_3e
    const-wide/32 v7, 0x1d4c0

    invoke-static/range {v0 .. v8}, Lcom/yugg/backup/YuggPreview;->decideAnalog(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_49

    return v2

    :cond_49
    const/4 v3, 0x2

    if-ne v0, v3, :cond_5a

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "acode"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2

    :cond_5a
    const/4 v2, 0x3

    if-ne v0, v2, :cond_73

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "apre"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "atime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v9

    :cond_73
    const/4 v1, 0x4

    if-ne v0, v1, :cond_79

    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->deactivate()V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_79} :catch_7a

    :cond_79
    :goto_79
    return v9

    :catch_7a
    move-exception v0

    goto :goto_79
.end method

.method static appPrefs()Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 53
    sget-object v0, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    const-string v1, "yscoco_small_shar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static beforePush()V
    .registers 1

    .prologue
    .line 344
    invoke-static {}, Lcom/yugg/backup/YuggV12;->currentCode()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yugg/backup/YuggV12;->prePush:Ljava/lang/String;

    .line 345
    return-void
.end method

.method static button(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 459
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 460
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 462
    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 463
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 464
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 465
    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v1}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 466
    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_4c

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 467
    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 469
    :cond_4c
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v1}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v1

    .line 470
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 471
    return-object v0
.end method

.method static byName(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .prologue
    .line 454
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 455
    if-eqz v0, :cond_15

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :goto_14
    return-object v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method static currentCode()Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 58
    :try_start_1
    invoke-static {}, Lcom/yugg/backup/YuggV12;->appPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "key_watch_face_setting"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 59
    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_16

    .line 63
    :cond_15
    :goto_15
    return-object v0

    .line 60
    :cond_16
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "currentCode"

    const-string v3, ""

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 61
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_15

    invoke-static {v1}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2c} :catch_2e

    move-result-object v0

    goto :goto_15

    .line 62
    :catch_2e
    move-exception v1

    goto :goto_15
.end method

.method static decorate(Landroid/widget/ScrollView;)V
    .registers 10

    .prologue
    .line 588
    :try_start_0
    const-string v0, "Numeral colour"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggV12;->find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 589
    if-nez v2, :cond_9

    .line 637
    :goto_8
    return-void

    .line 590
    :cond_9
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 591
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 592
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 593
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 594
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 595
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 596
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 597
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 599
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 600
    const v1, -0x4a4a46

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 601
    const/16 v1, 0x11

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 602
    const/4 v1, 0x0

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v5, v1, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 603
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 604
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42a80000    # 84.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    const/4 v7, -0x2

    invoke-direct {v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 605
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v6}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 606
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v6

    invoke-virtual {v0, v3, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 607
    new-instance v0, Lcom/yugg/backup/YuggV12$9;

    invoke-direct {v0, v2}, Lcom/yugg/backup/YuggV12$9;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    new-instance v0, Lcom/yugg/backup/YuggV12$10;

    invoke-direct {v0, v2}, Lcom/yugg/backup/YuggV12$10;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 620
    new-instance v0, Lcom/yugg/backup/YuggV12$11;

    invoke-direct {v0, v4, v5}, Lcom/yugg/backup/YuggV12$11;-><init>(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 634
    invoke-static {v4, v5}, Lcom/yugg/backup/YuggV12;->paintDot(Landroid/view/View;Landroid/widget/TextView;)V
    :try_end_9b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9b} :catch_9d

    goto/16 :goto_8

    .line 635
    :catch_9d
    move-exception v0

    goto/16 :goto_8
.end method

.method static faceQuery(Z)V
    .registers 7

    .prologue
    .line 209
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 210
    if-nez p0, :cond_11

    sget-wide v2, Lcom/yugg/backup/YuggV12;->lastQuery:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    .line 214
    :cond_10
    :goto_10
    return-void

    .line 211
    :cond_11
    sget-boolean v2, Lcom/yugg/backup/YuggBackup;->busy:Z

    if-nez v2, :cond_10

    .line 212
    sput-wide v0, Lcom/yugg/backup/YuggV12;->lastQuery:J

    .line 213
    const-wide/16 v0, 0x190

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    goto :goto_10
.end method

.method static find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .prologue
    .line 575
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_18

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    check-cast p0, Landroid/widget/TextView;

    .line 583
    :goto_17
    return-object p0

    .line 576
    :cond_18
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_34

    .line 577
    check-cast p0, Landroid/view/ViewGroup;

    .line 578
    const/4 v0, 0x0

    :goto_1f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_34

    .line 579
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/yugg/backup/YuggV12;->find(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 580
    if-eqz v1, :cond_31

    move-object p0, v1

    goto :goto_17

    .line 578
    :cond_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 583
    :cond_34
    const/4 p0, 0x0

    goto :goto_17
.end method

.method static hex2(B)Ljava/lang/String;
    .registers 4

    .prologue
    .line 68
    and-int/lit16 v0, p0, 0xff

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 69
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_20

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_20
    return-object v0
.end method

.method static inject(Landroid/app/Activity;)V
    .registers 12

    .prologue
    const/high16 v10, 0x41c80000    # 25.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, -0x1

    .line 475
    const-string v0, "watch_face_edit_reset_tv"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggV12;->byName(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 476
    instance-of v0, v3, Landroid/widget/TextView;

    if-eqz v0, :cond_18

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_19

    .line 522
    :cond_18
    :goto_18
    return-void

    .line 477
    :cond_19
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 478
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_18

    .line 479
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 480
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_18

    .line 481
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 482
    const-string v2, "yugg_collrow"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_18

    .line 484
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 485
    const-string v2, "yugg_collrow"

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 486
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v2, v3

    .line 487
    check-cast v2, Landroid/widget/TextView;

    const-string v5, "Save to collection"

    invoke-static {p0, v2, v5}, Lcom/yugg/backup/YuggV12;->button(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    move-object v2, v3

    .line 488
    check-cast v2, Landroid/widget/TextView;

    const-string v6, "Restore from collection"

    invoke-static {p0, v2, v6}, Lcom/yugg/backup/YuggV12;->button(Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 489
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 490
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 492
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 493
    invoke-virtual {v4, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 495
    invoke-static {v10}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 496
    invoke-static {v10}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 497
    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v7}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 498
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v4, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 500
    new-instance v0, Lcom/yugg/backup/YuggV12$6;

    invoke-direct {v0, p0}, Lcom/yugg/backup/YuggV12$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 506
    new-instance v0, Lcom/yugg/backup/YuggV12$7;

    invoke-direct {v0, p0}, Lcom/yugg/backup/YuggV12$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 512
    new-instance v0, Lcom/yugg/backup/YuggV12$8;

    invoke-direct {v0}, Lcom/yugg/backup/YuggV12$8;-><init>()V

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto/16 :goto_18
.end method

.method static invalidate()V
    .registers 4

    .prologue
    .line 334
    sget-object v0, Lcom/yugg/backup/YuggV12;->holders:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/YuggV12$Holder;

    .line 335
    const-wide/16 v2, -0x1

    iput-wide v2, v0, Lcom/yugg/backup/YuggV12$Holder;->key:J

    .line 336
    invoke-virtual {v0}, Lcom/yugg/backup/YuggV12$Holder;->apply()V

    goto :goto_a

    .line 338
    :cond_1e
    invoke-static {}, Lcom/yugg/backup/YuggHome;->onWatchCheck()V

    .line 339
    return-void
.end method

.method static isDial(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .prologue
    invoke-static {p0, p1}, Lcom/yugg/backup/YuggPreview;->isDial(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static isFaceScreen(Landroid/app/Activity;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 135
    if-nez p0, :cond_4

    .line 137
    :cond_3
    :goto_3
    return v0

    .line 136
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 137
    const-string v2, ".WatchFaceEditActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, ".NewDialActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_1c
    const/4 v0, 0x1

    goto :goto_3
.end method

.method static join([I)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 399
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move v2, v1

    .line 400
    :goto_7
    const/4 v0, 0x6

    if-ge v2, v0, :cond_21

    .line 401
    if-lez v2, :cond_11

    const/16 v0, 0x2c

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 402
    :cond_11
    if-eqz p0, :cond_1f

    array-length v0, p0

    if-ge v2, v0, :cond_1f

    aget v0, p0, v2

    :goto_18
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 400
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_7

    :cond_1f
    move v0, v1

    .line 402
    goto :goto_18

    .line 404
    :cond_21
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static listen()V
    .registers 4

    .prologue
    .line 141
    sget-object v0, Lcom/yugg/backup/YuggV12;->faceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    if-nez v0, :cond_14

    .line 142
    new-instance v0, Lcom/yugg/backup/YuggV12$2;

    invoke-direct {v0}, Lcom/yugg/backup/YuggV12$2;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggV12;->faceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 148
    invoke-static {}, Lcom/yugg/backup/YuggV12;->appPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Lcom/yugg/backup/YuggV12;->faceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 150
    :cond_14
    sget-object v0, Lcom/yugg/backup/YuggV12;->faceReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_2d

    .line 152
    :try_start_18
    new-instance v0, Lcom/yugg/backup/YuggV12$3;

    invoke-direct {v0}, Lcom/yugg/backup/YuggV12$3;-><init>()V

    sput-object v0, Lcom/yugg/backup/YuggV12;->faceReceiver:Landroid/content/BroadcastReceiver;

    .line 158
    sget-object v0, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    sget-object v1, Lcom/yugg/backup/YuggV12;->faceReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.lianhezhuli.hyfit.watch_face_update"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_2d} :catch_3f

    .line 163
    :cond_2d
    :goto_2d
    sget-boolean v0, Lcom/yugg/backup/YuggV12;->hooks:Z

    if-nez v0, :cond_3e

    .line 164
    const/4 v0, 0x1

    sput-boolean v0, Lcom/yugg/backup/YuggV12;->hooks:Z

    .line 166
    :try_start_34
    sget-object v0, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    new-instance v1, Lcom/yugg/backup/YuggV12$4;

    invoke-direct {v1}, Lcom/yugg/backup/YuggV12$4;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_3e} :catch_44

    .line 205
    :cond_3e
    :goto_3e
    return-void

    .line 159
    :catch_3f
    move-exception v0

    .line 160
    const/4 v0, 0x0

    sput-object v0, Lcom/yugg/backup/YuggV12;->faceReceiver:Landroid/content/BroadcastReceiver;

    goto :goto_2d

    .line 202
    :catch_44
    move-exception v0

    goto :goto_3e
.end method

.method static markActive(Ljava/lang/String;[I[II)V
    .registers 7

    .prologue
    .line 349
    invoke-static {p2}, Lcom/yugg/backup/YuggHome;->analogSent([I)V

    .line 350
    invoke-static {p0, p1, p2, p3}, Lcom/yugg/backup/YuggV12;->sent(Ljava/lang/String;[I[II)V

    .line 351
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "marks"

    sget-object v2, Lcom/yugg/backup/YuggAnalog;->marksId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mtint"

    sget v2, Lcom/yugg/backup/YuggAnalog;->markTint:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 352
    return-void
.end method

.method static markActiveSaved(Ljava/lang/String;[I[II)V
    .registers 4

    .prologue
    .line 356
    invoke-static {p2}, Lcom/yugg/backup/YuggHome;->analogSentSaved([I)V

    .line 357
    invoke-static {p0, p1, p2, p3}, Lcom/yugg/backup/YuggV12;->sent(Ljava/lang/String;[I[II)V

    .line 358
    return-void
.end method

.method static onFaceChanged()V
    .registers 2

    .prologue
    .line 123
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    if-nez v0, :cond_5

    .line 132
    :goto_4
    return-void

    .line 124
    :cond_5
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/yugg/backup/YuggV12$1;

    invoke-direct {v1}, Lcom/yugg/backup/YuggV12$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method static paintDot(Landroid/view/View;Landroid/widget/TextView;)V
    .registers 8

    .prologue
    const/4 v5, 0x1

    const/4 v4, -0x1

    .line 640
    sget v1, Lcom/yugg/backup/YuggAnalog;->markTint:I

    .line 641
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 642
    invoke-virtual {v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 643
    if-ne v1, v4, :cond_40

    const v0, -0xd3d3d2

    :goto_11
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 644
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0}, Lcom/yugg/backup/YuggBackup;->dp(F)I

    move-result v3

    if-ne v1, v4, :cond_44

    const v0, -0x76000001

    :goto_1f
    invoke-virtual {v2, v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 645
    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 646
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Numbers\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ne v1, v4, :cond_48

    const-string v0, "Original"

    :goto_34
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 647
    return-void

    .line 643
    :cond_40
    const/high16 v0, -0x1000000

    or-int/2addr v0, v1

    goto :goto_11

    .line 644
    :cond_44
    const v0, -0x1acbc6

    goto :goto_1f

    .line 646
    :cond_48
    const-string v0, "#%06X"

    new-array v3, v5, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v4

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_34
.end method

.method static persistStaged()V
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 440
    invoke-static {}, Lcom/yugg/backup/YuggHome;->sentStyle()V

    .line 441
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    .line 442
    sget-object v0, Lcom/yugg/backup/YuggV12;->stSel:Ljava/lang/String;

    if-nez v0, :cond_e

    .line 449
    :goto_d
    return-void

    .line 443
    :cond_e
    sget-object v0, Lcom/yugg/backup/YuggV12;->stSel:Ljava/lang/String;

    sput-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    .line 444
    sget-object v0, Lcom/yugg/backup/YuggV12;->stTint:[I

    sget-object v1, Lcom/yugg/backup/YuggStyles;->tint:[I

    const/4 v2, 0x3

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 445
    sget-boolean v0, Lcom/yugg/backup/YuggV12;->stWall:Z

    sput-boolean v0, Lcom/yugg/backup/YuggStyles;->useWall:Z

    .line 446
    sget-object v1, Lcom/yugg/backup/YuggStyles;->moves:Ljava/util/Map;

    sget-object v2, Lcom/yugg/backup/YuggV12;->stSel:Ljava/lang/String;

    sget-object v0, Lcom/yugg/backup/YuggV12;->stMv:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    check-cast v0, [I

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    sget v0, Lcom/yugg/backup/YuggV12;->stSlot:I

    sput v0, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    .line 448
    sget-object v0, Lcom/yugg/backup/YuggV12;->stSel:Ljava/lang/String;

    sget-object v1, Lcom/yugg/backup/YuggV12;->stTint:[I

    sget-object v2, Lcom/yugg/backup/YuggV12;->stMv:[I

    sget-boolean v3, Lcom/yugg/backup/YuggV12;->stWall:Z

    invoke-static {v0, v1, v2, v3}, Lcom/yugg/backup/YuggV12;->writeStyle(Ljava/lang/String;[I[IZ)V

    goto :goto_d
.end method

.method static persistStyle()V
    .registers 4

    .prologue
    .line 418
    invoke-static {}, Lcom/yugg/backup/YuggHome;->sentStyle()V

    .line 419
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    .line 420
    sget-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    if-nez v0, :cond_d

    .line 422
    :goto_c
    return-void

    .line 421
    :cond_d
    sget-object v0, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    sget-object v1, Lcom/yugg/backup/YuggStyles;->tint:[I

    sget-object v2, Lcom/yugg/backup/YuggStyles;->sel:Ljava/lang/String;

    invoke-static {v2}, Lcom/yugg/backup/YuggStyles;->mvFor(Ljava/lang/String;)[I

    move-result-object v2

    sget-boolean v3, Lcom/yugg/backup/YuggStyles;->useWall:Z

    invoke-static {v0, v1, v2, v3}, Lcom/yugg/backup/YuggV12;->writeStyle(Ljava/lang/String;[I[IZ)V

    goto :goto_c
.end method

.method static picture(Landroid/app/Activity;)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/16 v6, 0xa0

    const/16 v5, 0x80

    const/4 v4, 0x0

    .line 526
    const-string v0, "watch_face_edit_selected_img"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggV12;->byName(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 527
    instance-of v2, v0, Landroid/widget/ImageView;

    if-nez v2, :cond_12

    move-object v0, v1

    .line 540
    :goto_11
    return-object v0

    .line 528
    :cond_12
    check-cast v0, Landroid/widget/ImageView;

    .line 529
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 530
    sget-object v0, Lcom/yugg/backup/YuggV12;->holders:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/YuggV12$Holder;

    .line 531
    if-eqz v0, :cond_2d

    iget-object v3, v0, Lcom/yugg/backup/YuggV12$Holder;->ours:Landroid/graphics/drawable/Drawable;

    if-ne v2, v3, :cond_2d

    iget-object v3, v0, Lcom/yugg/backup/YuggV12$Holder;->ours:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_2d

    iget-object v0, v0, Lcom/yugg/backup/YuggV12$Holder;->original:Landroid/graphics/drawable/Drawable;

    move-object v2, v0

    .line 532
    :cond_2d
    if-nez v2, :cond_31

    move-object v0, v1

    goto :goto_11

    .line 533
    :cond_31
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 534
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 535
    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 536
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 537
    invoke-virtual {v2, v4, v4, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 538
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 539
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    goto :goto_11
.end method

.method static queryFace()V
    .registers 6

    .prologue
    .line 219
    :try_start_0
    sget-boolean v0, Lcom/yugg/backup/YuggBackup;->busy:Z

    if-eqz v0, :cond_5

    .line 226
    :goto_4
    return-void

    .line 220
    :cond_5
    const-string v0, "com.lianhezhuli.hyfit.ble.utils.IssuedUtil"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSendByte"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    .line 221
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/16 v4, 0xf

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 222
    const-string v1, "com.lianhezhuli.hyfit.ble.utils.NotifyWriteUtils"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 223
    const-string v2, "write"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, [B

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_65} :catch_66

    goto :goto_4

    .line 224
    :catch_66
    move-exception v0

    goto :goto_4
.end method

.method static queryLater(J)V
    .registers 4

    .prologue
    .line 229
    sget-object v0, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/yugg/backup/YuggV12$5;

    invoke-direct {v1}, Lcom/yugg/backup/YuggV12$5;-><init>()V

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 235
    return-void
.end method

.method static saveDigital(Landroid/app/Activity;)V
    .registers 11

    .prologue
    const/4 v0, 0x0

    .line 545
    :try_start_1
    const-string v1, "customizeBean"

    invoke-static {p0, v1}, Lcom/yugg/backup/YuggBackup;->getF(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 546
    invoke-static {p0}, Lcom/yugg/backup/YuggV12;->picture(Landroid/app/Activity;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 547
    if-eqz v1, :cond_f

    if-nez v2, :cond_15

    .line 548
    :cond_f
    const-string v0, "Nothing to save yet. Choose a picture on this page first."

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggBackup;->error(Landroid/app/Activity;Ljava/lang/String;)V

    .line 570
    :goto_14
    return-void

    .line 551
    :cond_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    .line 552
    invoke-static {p0}, Lcom/yugg/backup/YuggAnalog;->collDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v4

    .line 553
    new-instance v5, Ljava/util/Properties;

    invoke-direct {v5}, Ljava/util/Properties;-><init>()V

    .line 554
    const-string v6, "type"

    const-string v7, "digital"

    invoke-virtual {v5, v6, v7}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 555
    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "timeX"

    aput-object v8, v6, v7

    const/4 v7, 0x1

    const-string v8, "timeY"

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-string v8, "color"

    aput-object v8, v6, v7

    const/4 v7, 0x3

    const-string v8, "aboveTime"

    aput-object v8, v6, v7

    const/4 v7, 0x4

    const-string v8, "belowTime"

    aput-object v8, v6, v7

    .line 556
    array-length v7, v6

    :goto_4a
    if-ge v0, v7, :cond_5d

    aget-object v8, v6, v0

    const/4 v9, 0x0

    invoke-static {v1, v8, v9}, Lcom/yugg/backup/YuggAnalog;->geti(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4a

    .line 557
    :cond_5d
    const-string v0, "selectedColor"

    const-string v1, "selectedColor"

    const/4 v6, 0x0

    invoke-static {p0, v1, v6}, Lcom/yugg/backup/YuggAnalog;->geti(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 558
    const-string v0, "swatchSel"

    const-string v1, "swatchesSelectColor"

    const/4 v6, 0x0

    invoke-static {p0, v1, v6}, Lcom/yugg/backup/YuggAnalog;->geti(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 560
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 561
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x64

    invoke-virtual {v2, v1, v6, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 562
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 563
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".cfg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 564
    const-string v1, "yugg digital design"

    invoke-virtual {v5, v0, v1}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 565
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 566
    const-string v1, "Saved"

    const-string v2, "This digital face is now in your collection."

    const/4 v3, 0x0

    const-string v4, "OK"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/yugg/backup/YuggBackup;->card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    :try_end_d5
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_d5} :catch_d7

    goto/16 :goto_14

    .line 567
    :catch_d7
    move-exception v0

    .line 568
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

    goto/16 :goto_14
.end method

.method static sent(Ljava/lang/String;[I[II)V
    .registers 12

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 363
    if-ne p3, v1, :cond_f3

    .line 364
    :try_start_4
    const-string v0, "a19f"

    move-object v4, v0

    .line 369
    :goto_7
    if-eqz p2, :cond_2f

    .line 370
    const/16 v0, 0x80

    const/16 v3, 0xa0

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v0, v3, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 371
    new-instance v3, Ljava/io/FileOutputStream;

    new-instance v5, Ljava/io/File;

    sget-object v6, Lcom/yugg/backup/YuggBackup;->app:Landroid/app/Application;

    invoke-virtual {v6}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "yugg_active_wall.png"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 372
    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x64

    invoke-virtual {v0, v5, v6, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 373
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 375
    :cond_2f
    const/4 v0, 0x0

    sput-object v0, Lcom/yugg/backup/YuggAnalog;->activeWall:[I

    .line 376
    const/4 v0, 0x0

    sput-object v0, Lcom/yugg/backup/YuggAnalog;->activeWallKey:Ljava/lang/String;

    .line 377
    sget-object v0, Lcom/yugg/backup/YuggV12;->prePush:Ljava/lang/String;

    if-eqz v0, :cond_11f

    sget-object v0, Lcom/yugg/backup/YuggV12;->prePush:Ljava/lang/String;

    move-object v3, v0

    .line 378
    :goto_3c
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 379
    const-string v0, "act"

    const/4 v6, 0x1

    invoke-interface {v5, v0, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "asel"

    invoke-interface {v0, v6, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "a0"

    const/4 v7, 0x0

    aget v7, p1, v7

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "a1"

    const/4 v7, 0x1

    aget v7, p1, v7

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "a2"

    const/4 v7, 0x2

    aget v7, p1, v7

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "awall"

    if-eqz p2, :cond_126

    move v0, v1

    .line 380
    :goto_71
    invoke-interface {v6, v7, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "aslot"

    invoke-interface {v0, v6, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "adial"

    .line 381
    invoke-interface {v0, v6, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "apre"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "atime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v0, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "acode"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 383
    const-string v0, "sel"

    invoke-interface {v5, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "t0"

    const/4 v4, 0x0

    aget v4, p1, v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "t1"

    const/4 v4, 0x1

    aget v4, p1, v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "t2"

    const/4 v4, 0x2

    aget v4, p1, v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "wall"

    if-eqz p2, :cond_129

    move v0, v1

    .line 384
    :goto_bc
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "slot"

    invoke-interface {v0, v3, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "small"

    sget-boolean v4, Lcom/yugg/backup/YuggAnalog;->small:Z

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 385
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 386
    sput-object p0, Lcom/yugg/backup/YuggAnalog;->selected:Ljava/lang/String;

    .line 387
    const/4 v0, 0x0

    sget-object v3, Lcom/yugg/backup/YuggAnalog;->tint:[I

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-static {p1, v0, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 388
    if-eqz p2, :cond_12b

    move v0, v1

    :goto_dd
    sput-boolean v0, Lcom/yugg/backup/YuggAnalog;->useWallpaper:Z

    .line 389
    sput p3, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    .line 390
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/yugg/backup/YuggV12;->faceQuery(Z)V

    .line 391
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    .line 392
    const-wide/16 v0, 0x1f40

    invoke-static {v0, v1}, Lcom/yugg/backup/YuggV12;->queryLater(J)V

    .line 393
    invoke-static {}, Lcom/yugg/backup/YuggV12;->invalidate()V

    .line 396
    :goto_f2
    return-void

    .line 366
    :cond_f3
    sget-object v0, Lcom/yugg/backup/YuggAnalog;->templates:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DialCodec$Dial;

    iget-object v0, v0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    .line 367
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    aget-byte v4, v0, v4

    invoke-static {v4}, Lcom/yugg/backup/YuggV12;->hex2(B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget-byte v0, v0, v4

    invoke-static {v0}, Lcom/yugg/backup/YuggV12;->hex2(B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto/16 :goto_7

    .line 377
    :cond_11f
    invoke-static {}, Lcom/yugg/backup/YuggV12;->currentCode()Ljava/lang/String;
    :try_end_122
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_122} :catch_12d

    move-result-object v0

    move-object v3, v0

    goto/16 :goto_3c

    :cond_126
    move v0, v2

    .line 379
    goto/16 :goto_71

    :cond_129
    move v0, v2

    .line 383
    goto :goto_bc

    :cond_12b
    move v0, v2

    .line 388
    goto :goto_dd

    .line 394
    :catch_12d
    move-exception v0

    goto :goto_f2
.end method

.method static stage(Ljava/lang/String;[I[II[I)V
    .registers 6

    .prologue
    .line 432
    sput-object p0, Lcom/yugg/backup/YuggV12;->stSel:Ljava/lang/String;

    .line 433
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    check-cast v0, [I

    sput-object v0, Lcom/yugg/backup/YuggV12;->stTint:[I

    .line 434
    invoke-virtual {p4}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    check-cast v0, [I

    sput-object v0, Lcom/yugg/backup/YuggV12;->stMv:[I

    .line 435
    if-eqz p2, :cond_1e

    const/4 v0, 0x1

    :goto_19
    sput-boolean v0, Lcom/yugg/backup/YuggV12;->stWall:Z

    .line 436
    sput p3, Lcom/yugg/backup/YuggV12;->stSlot:I

    .line 437
    return-void

    .line 435
    :cond_1e
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static sync(Landroid/app/Activity;)V
    .registers 7

    .prologue
    const-wide/16 v4, 0x3e8

    const/4 v2, 0x1

    .line 312
    invoke-static {}, Lcom/yugg/backup/YuggV12;->listen()V

    .line 313
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/yugg/backup/YuggV12;->faceQuery(Z)V

    .line 314
    invoke-static {p0}, Lcom/yugg/backup/YuggHome;->isDiy(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 316
    invoke-static {}, Lcom/yugg/backup/YuggHome;->onWatchCheck()V

    .line 331
    :goto_13
    return-void

    .line 319
    :cond_14
    sget-object v0, Lcom/yugg/backup/YuggV12;->holders:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/YuggV12$Holder;

    .line 320
    if-nez v0, :cond_42

    .line 321
    new-instance v0, Lcom/yugg/backup/YuggV12$Holder;

    invoke-direct {v0, p0}, Lcom/yugg/backup/YuggV12$Holder;-><init>(Landroid/app/Activity;)V

    .line 322
    sget-object v1, Lcom/yugg/backup/YuggV12;->holders:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 324
    iput-boolean v2, v0, Lcom/yugg/backup/YuggV12$Holder;->running:Z

    .line 325
    sget-object v1, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    invoke-virtual {v1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 330
    :cond_3e
    :goto_3e
    invoke-virtual {v0}, Lcom/yugg/backup/YuggV12$Holder;->apply()V

    goto :goto_13

    .line 326
    :cond_42
    iget-boolean v1, v0, Lcom/yugg/backup/YuggV12$Holder;->running:Z

    if-nez v1, :cond_3e

    .line 327
    iput-boolean v2, v0, Lcom/yugg/backup/YuggV12$Holder;->running:Z

    .line 328
    sget-object v1, Lcom/yugg/backup/YuggBackup;->ui:Landroid/os/Handler;

    invoke-virtual {v1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3e
.end method

.method static writeStyle(Ljava/lang/String;[I[IZ)V
    .registers 7

    .prologue
    .line 409
    :try_start_0
    invoke-static {}, Lcom/yugg/backup/YuggStyles;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sel"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "t0"

    const/4 v2, 0x0

    aget v2, p1, v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "t1"

    const/4 v2, 0x1

    aget v2, p1, v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "t2"

    const/4 v2, 0x2

    aget v2, p1, v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wall"

    .line 410
    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mv_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Lcom/yugg/backup/YuggV12;->join([I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 411
    invoke-static {}, Lcom/yugg/backup/YuggAnalog;->sp()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "small"

    sget-boolean v2, Lcom/yugg/backup/YuggAnalog;->small:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "slot"

    sget v2, Lcom/yugg/backup/YuggAnalog;->slotMode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_68} :catch_69

    .line 414
    :goto_68
    return-void

    .line 412
    :catch_69
    move-exception v0

    goto :goto_68
.end method
