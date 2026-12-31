.class public final Lcom/yugg/backup/YuggPreview;
.super Ljava/lang/Object;
.source "YuggPreview.java"


# static fields
.field public static final DECISION_FALSE_DEACTIVATE:I = 0x4

.field public static final DECISION_FALSE_NOOP:I = 0x0

.field public static final DECISION_FALSE_SAVE_PRE:I = 0x3

.field public static final DECISION_TRUE_KEEP:I = 0x1

.field public static final DECISION_TRUE_LOCK:I = 0x2


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyNewDialAnalog(Landroid/app/Activity;)Z
    .registers 6

    .line 89
    const/4 v0, 0x0

    if-eqz p0, :cond_59

    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_59

    .line 90
    :cond_a
    invoke-static {p0}, Lcom/yugg/backup/YuggV12;->sync(Landroid/app/Activity;)V

    .line 91
    invoke-static {}, Lcom/yugg/backup/YuggV12;->analogOnWatch()Z

    move-result v1

    if-nez v1, :cond_14

    return v0

    .line 92
    :cond_14
    sget-object v1, Lcom/yugg/backup/YuggV12;->holders:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yugg/backup/YuggV12$Holder;

    .line 93
    if-eqz v1, :cond_25

    .line 94
    const-wide/16 v2, -0x1

    iput-wide v2, v1, Lcom/yugg/backup/YuggV12$Holder;->key:J

    .line 95
    invoke-virtual {v1}, Lcom/yugg/backup/YuggV12$Holder;->apply()V

    .line 97
    :cond_25
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "new_dial_preview_img"

    const-string v3, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 98
    if-nez v1, :cond_38

    return v0

    .line 99
    :cond_38
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 100
    instance-of v1, p0, Landroid/widget/ImageView;

    if-nez v1, :cond_41

    return v0

    .line 101
    :cond_41
    check-cast p0, Landroid/widget/ImageView;

    .line 102
    const-string v1, "yugg_analog"

    invoke-virtual {p0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_53
    .catchall {:try_start_3 .. :try_end_53} :catchall_57

    if-eqz p0, :cond_56

    const/4 v0, 0x1

    :cond_56
    return v0

    .line 103
    :catchall_57
    move-exception p0

    .line 104
    return v0

    .line 89
    :cond_59
    :goto_59
    return v0
.end method

.method public static decideAnalog(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)I
    .registers 10

    .line 52
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 53
    :cond_4
    invoke-static {p1}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 54
    invoke-static {p2}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 55
    invoke-static {p3}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 56
    invoke-static {p4}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 58
    const/4 p4, 0x4

    if-eqz p1, :cond_23

    .line 59
    if-nez p0, :cond_1a

    return v0

    .line 60
    :cond_1a
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    return p0

    .line 61
    :cond_22
    return p4

    .line 63
    :cond_23
    if-nez p0, :cond_2b

    .line 64
    cmp-long p0, p5, p7

    if-lez p0, :cond_2a

    move v0, p4

    :cond_2a
    return v0

    .line 66
    :cond_2b
    invoke-static {p0, p2}, Lcom/yugg/backup/YuggPreview;->isDial(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x2

    if-eqz p1, :cond_33

    .line 67
    return p2

    .line 69
    :cond_33
    invoke-static {p0}, Lcom/yugg/backup/YuggPreview;->isDigitalCustomSlot(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 70
    return p4

    .line 72
    :cond_3a
    if-nez p3, :cond_3e

    .line 73
    const/4 p0, 0x3

    return p0

    .line 75
    :cond_3e
    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4a

    .line 76
    cmp-long p0, p5, p7

    if-gtz p0, :cond_49

    move p4, p2

    :cond_49
    return p4

    .line 79
    :cond_4a
    cmp-long p0, p5, p7

    if-gtz p0, :cond_4f

    goto :goto_50

    :cond_4f
    move v0, p4

    :goto_50
    return v0
.end method

.method public static isDial(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 28
    invoke-static {p0}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 29
    invoke-static {p1}, Lcom/yugg/backup/YuggPreview;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 30
    const/4 v0, 0x0

    if-eqz p0, :cond_3d

    if-eqz p1, :cond_3d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_15

    goto :goto_3d

    .line 31
    :cond_15
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    :cond_3b
    const/4 v0, 0x1

    :cond_3c
    return v0

    .line 30
    :cond_3d
    :goto_3d
    return v0
.end method

.method public static isDigitalCustomSlot(Ljava/lang/String;)Z
    .registers 2

    .line 36
    const-string v0, "a29f"

    invoke-static {p0, v0}, Lcom/yugg/backup/YuggPreview;->isDial(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static normalizeCode(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 22
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 23
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    goto :goto_16

    :cond_15
    move-object v0, p0

    :goto_16
    return-object v0
.end method
