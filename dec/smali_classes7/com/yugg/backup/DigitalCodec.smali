.class public final Lcom/yugg/backup/DigitalCodec;
.super Ljava/lang/Object;
.source "DigitalCodec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yugg/backup/DigitalCodec$El;,
        Lcom/yugg/backup/DigitalCodec$Group;,
        Lcom/yugg/backup/DigitalCodec$Roles;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static baseLum(Lcom/yugg/backup/DialCodec$Dial;Ljava/util/List;)F
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yugg/backup/DialCodec$Dial;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;)F"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 145
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 146
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lcom/yugg/backup/DialCodec$Dial;->e:[Lcom/yugg/backup/DialCodec$Entry;

    aget-object v0, v2, v0

    invoke-static {p0, v0}, Lcom/yugg/backup/DialCodec;->decodeRle(Lcom/yugg/backup/DialCodec$Dial;Lcom/yugg/backup/DialCodec$Entry;)[I

    move-result-object v5

    array-length v6, v5

    move v2, v1

    :goto_0
    if-ge v2, v6, :cond_0

    aget v0, v5, v2

    if-eqz v0, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_1

    .line 148
    :cond_3
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v2, v1

    move v3, v1

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v1, v2, :cond_5

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v0, v2

    :goto_3
    move v2, v0

    move v3, v1

    goto :goto_2

    .line 149
    :cond_4
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v3}, Lcom/yugg/backup/DigitalCodec;->lum(I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_5
    move v0, v2

    move v1, v3

    goto :goto_3
.end method

.method static blit(Lcom/yugg/backup/DialCodec$Dial;I[III)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 49
    iget-object v0, p0, Lcom/yugg/backup/DialCodec$Dial;->e:[Lcom/yugg/backup/DialCodec$Entry;

    aget-object v3, v0, p1

    .line 50
    invoke-static {p0, v3}, Lcom/yugg/backup/DialCodec;->decodeRle(Lcom/yugg/backup/DialCodec$Dial;Lcom/yugg/backup/DialCodec$Entry;)[I

    move-result-object v4

    move v0, v1

    .line 51
    :goto_0
    iget v2, v3, Lcom/yugg/backup/DialCodec$Entry;->h:I

    if-ge v0, v2, :cond_3

    move v2, v1

    :goto_1
    iget v5, v3, Lcom/yugg/backup/DialCodec$Entry;->w:I

    if-ge v2, v5, :cond_2

    .line 52
    iget v5, v3, Lcom/yugg/backup/DialCodec$Entry;->w:I

    mul-int/2addr v5, v0

    add-int/2addr v5, v2

    aget v5, v4, v5

    .line 53
    if-nez v5, :cond_1

    .line 51
    :cond_0
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 54
    :cond_1
    add-int v6, p3, v2

    add-int v7, p4, v0

    .line 55
    if-ltz v6, :cond_0

    const/16 v8, 0x80

    if-ge v6, v8, :cond_0

    if-ltz v7, :cond_0

    const/16 v8, 0xa0

    if-ge v7, v8, :cond_0

    mul-int/lit16 v7, v7, 0x80

    add-int/2addr v6, v7

    invoke-static {v5}, Lcom/yugg/backup/DialCodec;->rgbFrom565(I)I

    move-result v5

    aput v5, p2, v6

    goto :goto_2

    .line 51
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 57
    :cond_3
    return-void
.end method

.method public static elements(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yugg/backup/DialCodec$Dial;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/yugg/backup/DigitalCodec$El;",
            ">;"
        }
    .end annotation

    .prologue
    .line 19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 20
    iget-object v2, p0, Lcom/yugg/backup/DialCodec$Dial;->d:[B

    .line 21
    const/16 v0, 0x80

    :goto_0
    iget v3, p0, Lcom/yugg/backup/DialCodec$Dial;->hdr:I

    add-int/lit8 v3, v3, -0x1

    if-ge v0, v3, :cond_2

    .line 22
    invoke-static {v2, v0}, Lcom/yugg/backup/DigitalCodec;->u16([BI)I

    move-result v3

    .line 23
    const v4, 0x8000

    if-lt v3, v4, :cond_0

    const v4, 0x80ff

    if-le v3, v4, :cond_1

    .line 21
    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 24
    :cond_1
    add-int/lit8 v3, v0, -0xe

    .line 25
    const/16 v4, 0x7e

    if-lt v3, v4, :cond_0

    add-int/lit8 v4, v3, 0x50

    array-length v5, v2

    if-gt v4, v5, :cond_0

    .line 26
    new-instance v4, Lcom/yugg/backup/DigitalCodec$El;

    invoke-direct {v4}, Lcom/yugg/backup/DigitalCodec$El;-><init>()V

    .line 27
    iput v3, v4, Lcom/yugg/backup/DigitalCodec$El;->rec:I

    .line 28
    invoke-static {v2, v3}, Lcom/yugg/backup/DigitalCodec;->u16([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    iput v5, v4, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    .line 29
    add-int/lit8 v5, v3, 0x14

    invoke-static {v2, v5}, Lcom/yugg/backup/DigitalCodec;->u16([BI)I

    move-result v5

    iput v5, v4, Lcom/yugg/backup/DigitalCodec$El;->x:I

    add-int/lit8 v5, v3, 0x16

    invoke-static {v2, v5}, Lcom/yugg/backup/DigitalCodec;->u16([BI)I

    move-result v5

    iput v5, v4, Lcom/yugg/backup/DigitalCodec$El;->y:I

    add-int/lit8 v5, v3, 0x18

    invoke-static {v2, v5}, Lcom/yugg/backup/DigitalCodec;->u16([BI)I

    move-result v5

    iput v5, v4, Lcom/yugg/backup/DigitalCodec$El;->w:I

    add-int/lit8 v3, v3, 0x1a

    invoke-static {v2, v3}, Lcom/yugg/backup/DigitalCodec;->u16([BI)I

    move-result v3

    iput v3, v4, Lcom/yugg/backup/DigitalCodec$El;->h:I

    .line 30
    iget v3, v4, Lcom/yugg/backup/DigitalCodec$El;->w:I

    if-eqz v3, :cond_0

    iget v3, v4, Lcom/yugg/backup/DigitalCodec$El;->h:I

    if-eqz v3, :cond_0

    iget v3, v4, Lcom/yugg/backup/DigitalCodec$El;->x:I

    iget v5, v4, Lcom/yugg/backup/DigitalCodec$El;->w:I

    add-int/2addr v3, v5

    const/16 v5, 0x8c

    if-gt v3, v5, :cond_0

    iget v3, v4, Lcom/yugg/backup/DigitalCodec$El;->y:I

    iget v5, v4, Lcom/yugg/backup/DigitalCodec$El;->h:I

    add-int/2addr v3, v5

    const/16 v5, 0xaa

    if-gt v3, v5, :cond_0

    .line 31
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 33
    :cond_2
    invoke-static {v1}, Lcom/yugg/backup/YuggHome;->fixEls(Ljava/util/List;)V

    return-object v1
.end method

.method static get([BI)I
    .locals 2

    .prologue
    .line 161
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method public static groupBox([BI)[I
    .locals 8

    .prologue
    const/16 v4, 0x3e7

    const/4 v0, -0x1

    .line 128
    invoke-static {p0}, Lcom/yugg/backup/DialCodec;->parse([B)Lcom/yugg/backup/DialCodec$Dial;

    move-result-object v1

    .line 130
    invoke-static {v1}, Lcom/yugg/backup/DigitalCodec;->elements(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v0

    move v2, v0

    move v3, v4

    move v5, v4

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DigitalCodec$El;

    .line 131
    iget v4, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    invoke-static {v4}, Lcom/yugg/backup/DigitalCodec;->moveGroup(I)I

    move-result v4

    if-ne v4, p1, :cond_0

    .line 132
    iget v4, v0, Lcom/yugg/backup/DigitalCodec$El;->x:I

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget v5, v0, Lcom/yugg/backup/DigitalCodec$El;->y:I

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v5, v0, Lcom/yugg/backup/DigitalCodec$El;->x:I

    iget v7, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    add-int/2addr v5, v7

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v5, v0, Lcom/yugg/backup/DigitalCodec$El;->y:I

    iget v0, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I

    add-int/2addr v0, v5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v0

    move v5, v4

    .line 133
    goto :goto_0

    .line 134
    :cond_1
    if-gez v2, :cond_2

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :cond_2
    const/4 v0, 0x4

    new-array v0, v0, [I

    const/4 v4, 0x0

    aput v5, v0, v4

    const/4 v4, 0x1

    aput v3, v0, v4

    const/4 v3, 0x2

    aput v2, v0, v3

    const/4 v2, 0x3

    aput v1, v0, v2

    goto :goto_1
.end method

.method public static groups(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yugg/backup/DialCodec$Dial;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/yugg/backup/DigitalCodec$Group;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 37
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 39
    const/4 v2, 0x1

    move-object v0, v1

    :goto_0
    iget v4, p0, Lcom/yugg/backup/DialCodec$Dial;->cnt:I

    if-ge v2, v4, :cond_2

    .line 40
    iget-object v4, p0, Lcom/yugg/backup/DialCodec$Dial;->e:[Lcom/yugg/backup/DialCodec$Entry;

    aget-object v4, v4, v2

    .line 41
    iget v5, v4, Lcom/yugg/backup/DialCodec$Entry;->type:I

    const/16 v6, 0xa

    if-eq v5, v6, :cond_0

    move-object v0, v1

    .line 39
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 42
    :cond_0
    if-eqz v0, :cond_1

    iget v5, v0, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    iget v6, v4, Lcom/yugg/backup/DialCodec$Entry;->w:I

    if-ne v5, v6, :cond_1

    iget v5, v0, Lcom/yugg/backup/DigitalCodec$Group;->h:I

    iget v6, v4, Lcom/yugg/backup/DialCodec$Entry;->h:I

    if-ne v5, v6, :cond_1

    iget-object v4, v0, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 43
    :cond_1
    new-instance v0, Lcom/yugg/backup/DigitalCodec$Group;

    invoke-direct {v0}, Lcom/yugg/backup/DigitalCodec$Group;-><init>()V

    iget v5, v4, Lcom/yugg/backup/DialCodec$Entry;->w:I

    iput v5, v0, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    iget v4, v4, Lcom/yugg/backup/DialCodec$Entry;->h:I

    iput v4, v0, Lcom/yugg/backup/DigitalCodec$Group;->h:I

    iget-object v4, v0, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 45
    :cond_2
    return-object v3
.end method

.method static lum(I)F
    .locals 4

    .prologue
    .line 139
    invoke-static {p0}, Lcom/yugg/backup/DialCodec;->rgbFrom565(I)I

    move-result v0

    .line 140
    const v1, 0x3e991687    # 0.299f

    shr-int/lit8 v2, v0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const v2, 0x3f1645a2    # 0.587f

    shr-int/lit8 v3, v0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    const v2, 0x3de978d5    # 0.114f

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0
.end method

.method static map(IFI)I
    .locals 5

    .prologue
    const/16 v4, 0xff

    .line 153
    if-nez p0, :cond_1

    const/4 v0, 0x0

    .line 157
    :cond_0
    :goto_0
    return v0

    .line 154
    :cond_1
    const/high16 v0, 0x3fa00000    # 1.25f

    invoke-static {p0}, Lcom/yugg/backup/DigitalCodec;->lum(I)F

    move-result v1

    div-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 155
    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v1, v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    shr-int/lit8 v2, p2, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v2, v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    and-int/lit16 v3, p2, 0xff

    int-to-float v3, v3

    mul-float/2addr v0, v3

    float-to-int v0, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 156
    shr-int/lit8 v1, v1, 0x3

    shl-int/lit8 v1, v1, 0xb

    shr-int/lit8 v2, v2, 0x2

    shl-int/lit8 v2, v2, 0x5

    or-int/2addr v1, v2

    shr-int/lit8 v0, v0, 0x3

    or-int/2addr v0, v1

    .line 157
    if-nez v0, :cond_0

    const/16 v0, 0x20

    goto :goto_0
.end method

.method public static moveGroup(I)I
    .locals 3

    .prologue
    const/4 v1, 0x2

    const/4 v0, 0x1

    .line 97
    if-eq p0, v0, :cond_0

    if-eq p0, v1, :cond_0

    const/4 v2, 0x4

    if-ne p0, v2, :cond_2

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0

    :cond_2
    const/16 v2, 0x8

    if-eq p0, v2, :cond_1

    const/16 v0, 0x9

    if-ne p0, v0, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    const/4 v0, -0x1

    goto :goto_0
.end method

.method static put([BII)V
    .locals 2

    .prologue
    .line 160
    shr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    int-to-byte v1, p2

    aput-byte v1, p0, v0

    return-void
.end method

.method public static recolor(Lcom/yugg/backup/DialCodec$Dial;[BLjava/util/List;I)[B
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yugg/backup/DialCodec$Dial;",
            "[B",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;I)[B"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 165
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 182
    :goto_0
    return-object p1

    .line 166
    :cond_0
    invoke-static {p0, p2}, Lcom/yugg/backup/DigitalCodec;->baseLum(Lcom/yugg/backup/DialCodec$Dial;Ljava/util/List;)F

    move-result v6

    .line 167
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 168
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 169
    iget-object v3, p0, Lcom/yugg/backup/DialCodec$Dial;->e:[Lcom/yugg/backup/DialCodec$Entry;

    aget-object v4, v3, v1

    .line 170
    iget v1, p0, Lcom/yugg/backup/DialCodec$Dial;->base:I

    iget v3, v4, Lcom/yugg/backup/DialCodec$Entry;->off:I

    add-int/2addr v3, v1

    move v1, v2

    .line 171
    :goto_1
    iget v5, v4, Lcom/yugg/backup/DialCodec$Entry;->nt:I

    div-int/lit8 v5, v5, 0x2

    if-ge v1, v5, :cond_2

    mul-int/lit8 v5, v1, 0x2

    add-int/2addr v5, v3

    mul-int/lit8 v8, v1, 0x2

    add-int/2addr v8, v3

    invoke-static {v0, v8}, Lcom/yugg/backup/DigitalCodec;->get([BI)I

    move-result v8

    invoke-static {v8, v6, p3}, Lcom/yugg/backup/DigitalCodec;->map(IFI)I

    move-result v8

    invoke-static {v0, v5, v8}, Lcom/yugg/backup/DigitalCodec;->put([BII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 172
    :cond_2
    iget v1, v4, Lcom/yugg/backup/DialCodec$Entry;->nt:I

    add-int/2addr v3, v1

    .line 173
    iget v1, v4, Lcom/yugg/backup/DialCodec$Entry;->sz:I

    add-int v8, v3, v1

    iget v1, v4, Lcom/yugg/backup/DialCodec$Entry;->w:I

    iget v4, v4, Lcom/yugg/backup/DialCodec$Entry;->h:I

    mul-int v9, v1, v4

    move v4, v2

    move v5, v3

    .line 174
    :goto_2
    if-ge v5, v8, :cond_1

    if-ge v4, v9, :cond_1

    .line 175
    add-int/lit8 v3, v5, 0x1

    aget-byte v1, v0, v5

    and-int/lit16 v5, v1, 0xff

    .line 176
    const/16 v1, 0x40

    if-ge v5, v1, :cond_4

    move v1, v2

    :goto_3
    if-ge v1, v5, :cond_3

    invoke-static {v0, v3}, Lcom/yugg/backup/DigitalCodec;->get([BI)I

    move-result v10

    invoke-static {v10, v6, p3}, Lcom/yugg/backup/DigitalCodec;->map(IFI)I

    move-result v10

    invoke-static {v0, v3, v10}, Lcom/yugg/backup/DigitalCodec;->put([BII)V

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    add-int v1, v4, v5

    :goto_4
    move v4, v1

    move v5, v3

    .line 180
    goto :goto_2

    .line 177
    :cond_4
    const/16 v1, 0x80

    if-ge v5, v1, :cond_5

    and-int/lit8 v1, v5, 0xf

    add-int/2addr v1, v4

    goto :goto_4

    .line 178
    :cond_5
    const/16 v1, 0xc0

    if-ge v5, v1, :cond_6

    invoke-static {v0, v3}, Lcom/yugg/backup/DigitalCodec;->get([BI)I

    move-result v1

    invoke-static {v1, v6, p3}, Lcom/yugg/backup/DigitalCodec;->map(IFI)I

    move-result v1

    invoke-static {v0, v3, v1}, Lcom/yugg/backup/DigitalCodec;->put([BII)V

    add-int/lit8 v3, v3, 0x2

    and-int/lit8 v1, v5, 0x3f

    add-int/2addr v1, v4

    goto :goto_4

    .line 179
    :cond_6
    aget-byte v1, v0, v3

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_7
    move-object p1, v0

    .line 182
    goto/16 :goto_0
.end method

.method public static render(Lcom/yugg/backup/DialCodec$Dial;[IIIIIII)Lcom/yugg/backup/DigitalCodec$Roles;
    .locals 12

    .prologue
    .line 61
    new-instance v5, Lcom/yugg/backup/DigitalCodec$Roles;

    invoke-direct {v5}, Lcom/yugg/backup/DigitalCodec$Roles;-><init>()V

    .line 62
    invoke-static {p0}, Lcom/yugg/backup/DigitalCodec;->groups(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;

    move-result-object v6

    .line 63
    invoke-static {p0}, Lcom/yugg/backup/DigitalCodec;->elements(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yugg/backup/DigitalCodec$El;

    .line 64
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v2, 0x9

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v2, 0x19

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v2, 0x11

    if-ne v1, v2, :cond_0

    .line 65
    :cond_1
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_4

    .line 66
    const/4 v2, 0x0

    .line 67
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yugg/backup/DigitalCodec$Group;

    iget-object v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v8, 0x1

    if-ne v4, v8, :cond_2

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    if-ne v4, v8, :cond_2

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->h:I

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I

    if-ne v4, v8, :cond_2

    move-object v2, v1

    .line 68
    :cond_3
    if-eqz v2, :cond_0

    .line 69
    iget-object v1, v2, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->x:I

    iget v0, v0, Lcom/yugg/backup/DigitalCodec$El;->y:I

    invoke-static {p0, v1, p1, v3, v0}, Lcom/yugg/backup/DigitalCodec;->blit(Lcom/yugg/backup/DialCodec$Dial;I[III)V

    iget-object v1, v5, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    iget-object v0, v2, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->drawn:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->drawn:I

    goto :goto_0

    .line 72
    :cond_4
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v2, 0x9

    if-ne v1, v2, :cond_9

    .line 73
    const/4 v2, 0x0

    .line 74
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yugg/backup/DigitalCodec$Group;

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    if-ne v4, v8, :cond_5

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->h:I

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I

    if-ne v4, v8, :cond_5

    iget-object v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v8, 0x7

    if-lt v4, v8, :cond_5

    move-object v2, v1

    .line 75
    :cond_6
    if-eqz v2, :cond_0

    .line 76
    iget-object v1, v2, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    move/from16 v3, p5

    rem-int/lit8 v3, v3, 0x7

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v3, v0, Lcom/yugg/backup/DigitalCodec$El;->x:I

    iget v0, v0, Lcom/yugg/backup/DigitalCodec$El;->y:I

    invoke-static {p0, v1, p1, v3, v0}, Lcom/yugg/backup/DigitalCodec;->blit(Lcom/yugg/backup/DialCodec$Dial;I[III)V

    .line 77
    iget-object v0, v2, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, v5, Lcom/yugg/backup/DigitalCodec$Roles;->week:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    iget-object v2, v5, Lcom/yugg/backup/DigitalCodec$Roles;->week:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 78
    :cond_8
    iget v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->drawn:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->drawn:I

    goto/16 :goto_0

    .line 81
    :cond_9
    const/4 v2, 0x0

    .line 82
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yugg/backup/DigitalCodec$Group;

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->h:I

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->h:I

    if-ne v4, v8, :cond_a

    iget-object v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v8, 0xa

    if-lt v4, v8, :cond_a

    iget v4, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v8, 0x19

    if-ne v4, v8, :cond_w2

    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    mul-int/lit8 v4, v4, 0x4

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    if-gt v4, v8, :cond_a

    iget v4, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    iget v8, v1, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    mul-int/lit8 v8, v8, 0x4

    add-int/lit8 v8, v8, 0xa

    if-gt v4, v8, :cond_a

    goto :cond_wok

    :cond_w2
    iget v4, v1, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    mul-int/lit8 v4, v4, 0x2

    iget v8, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    if-gt v4, v8, :cond_a

    iget v4, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    iget v8, v1, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    mul-int/lit8 v8, v8, 0x2

    add-int/lit8 v8, v8, 0xa

    if-gt v4, v8, :cond_a

    :cond_wok

    move-object v4, v1

    .line 83
    :goto_2
    if-eqz v4, :cond_0

    .line 84
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_b

    const-string v1, "%02d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .line 85
    :goto_3
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v9, 0x19

    if-ne v1, v9, :cnt2

    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    iget v3, v4, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    mul-int/lit8 v3, v3, 0x4

    sub-int v8, v1, v3

    const/4 v11, 0x4

    goto :cntdone

    :cnt2
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->w:I

    iget v3, v4, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    mul-int/lit8 v3, v3, 0x2

    sub-int v8, v1, v3

    const/4 v11, 0x2

    :cntdone
    add-int/lit8 v9, v11, -0x1

    div-int v8, v8, v9

    .line 86
    const/4 v1, 0x0

    move v3, v1

    :goto_4
    if-ge v3, v11, :cond_d

    iget-object v1, v4, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    add-int/lit8 v9, v9, -0x30

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v9, v0, Lcom/yugg/backup/DigitalCodec$El;->x:I

    iget v10, v4, Lcom/yugg/backup/DigitalCodec$Group;->w:I

    add-int/2addr v10, v8

    mul-int/2addr v10, v3

    add-int/2addr v9, v10

    iget v10, v0, Lcom/yugg/backup/DigitalCodec$El;->y:I

    invoke-static {p0, v1, p1, v9, v10}, Lcom/yugg/backup/DigitalCodec;->blit(Lcom/yugg/backup/DialCodec$Dial;I[III)V

    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_4

    .line 84
    :cond_b
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_c

    const-string v1, "%02d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_3

    :cond_c
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v9, 0x19

    if-ne v1, v9, :cond_c_yrskip

    const-string v1, "%04d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static/range {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_3

    :cond_c_yrskip
    iget v1, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v9, 0x11

    if-ne v1, v9, :cond_c_default

    const-string v1, "%02d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static/range {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_3

    :cond_c_default
    const-string v1, "%02d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    move/from16 v9, p4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_3

    .line 87
    :cond_d
    iget v0, v0, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_d_date

    const/16 v1, 0x11

    if-eq v0, v1, :cond_d_date

    const/16 v1, 0x19

    if-ne v0, v1, :cond_f

    :cond_d_date

    iget-object v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->date:Ljava/util/List;

    move-object v1, v0

    .line 88
    :goto_5
    iget-object v0, v4, Lcom/yugg/backup/DigitalCodec$Group;->ids:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    iget-object v3, v5, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 87
    :cond_f
    iget-object v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->time:Ljava/util/List;

    move-object v1, v0

    goto :goto_5

    .line 89
    :cond_10
    iget v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->drawn:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v5, Lcom/yugg/backup/DigitalCodec$Roles;->drawn:I

    goto/16 :goto_0

    .line 91
    :cond_11
    return-object v5

    :cond_12
    move-object v4, v2

    goto/16 :goto_2
.end method

.method static u16([BI)I
    .locals 2

    .prologue
    .line 16
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method public static withMoves([B[I)[B
    .locals 11

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v10, 0x3

    .line 101
    if-nez p1, :cond_1

    .line 123
    :cond_0
    :goto_0
    return-object p0

    .line 103
    :cond_1
    array-length v4, p1

    move v3, v2

    move v0, v2

    :goto_1
    if-ge v3, v4, :cond_3

    aget v5, p1, v3

    if-eqz v5, :cond_2

    move v0, v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 104
    :cond_3
    if-eqz v0, :cond_0

    .line 105
    invoke-static {p0}, Lcom/yugg/backup/DialCodec;->parse([B)Lcom/yugg/backup/DialCodec$Dial;

    move-result-object v0

    .line 106
    invoke-static {v0}, Lcom/yugg/backup/DigitalCodec;->elements(Lcom/yugg/backup/DialCodec$Dial;)Ljava/util/List;

    move-result-object v3

    .line 107
    new-array v4, v10, [[I

    move v0, v2

    .line 108
    :goto_2
    if-ge v0, v10, :cond_4

    invoke-static {p0, v0}, Lcom/yugg/backup/DigitalCodec;->groupBox([BI)[I

    move-result-object v5

    aput-object v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 109
    :cond_4
    new-array v5, v10, [I

    new-array v6, v10, [I

    move v0, v2

    .line 110
    :goto_3
    if-ge v0, v10, :cond_6

    .line 111
    aget-object v7, v4, v0

    if-nez v7, :cond_5

    .line 110
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 112
    :cond_5
    aget-object v7, v4, v0

    aget v7, v7, v2

    neg-int v7, v7

    aget-object v8, v4, v0

    const/4 v9, 0x2

    aget v8, v8, v9

    rsub-int v8, v8, 0x80

    mul-int/lit8 v9, v0, 0x2

    aget v9, p1, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    aput v7, v5, v0

    .line 113
    aget-object v7, v4, v0

    aget v7, v7, v1

    neg-int v7, v7

    aget-object v8, v4, v0

    aget v8, v8, v10

    rsub-int v8, v8, 0xa0

    mul-int/lit8 v9, v0, 0x2

    add-int/lit8 v9, v9, 0x1

    aget v9, p1, v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    aput v7, v6, v0

    goto :goto_4

    .line 115
    :cond_6
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 116
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yugg/backup/DigitalCodec$El;

    .line 117
    iget v3, v1, Lcom/yugg/backup/DigitalCodec$El;->kind:I

    invoke-static {v3}, Lcom/yugg/backup/DigitalCodec;->moveGroup(I)I

    move-result v3

    .line 118
    if-ltz v3, :cond_7

    aget v4, v5, v3

    if-nez v4, :cond_8

    aget v4, v6, v3

    if-eqz v4, :cond_7

    .line 119
    :cond_8
    iget v4, v1, Lcom/yugg/backup/DigitalCodec$El;->x:I

    aget v7, v5, v3

    add-int/2addr v4, v7

    iget v7, v1, Lcom/yugg/backup/DigitalCodec$El;->y:I

    aget v3, v6, v3

    add-int/2addr v3, v7

    .line 120
    iget v7, v1, Lcom/yugg/backup/DigitalCodec$El;->rec:I

    add-int/lit8 v7, v7, 0x14

    int-to-byte v8, v4

    aput-byte v8, v0, v7

    iget v7, v1, Lcom/yugg/backup/DigitalCodec$El;->rec:I

    add-int/lit8 v7, v7, 0x15

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, v0, v7

    .line 121
    iget v4, v1, Lcom/yugg/backup/DigitalCodec$El;->rec:I

    add-int/lit8 v4, v4, 0x16

    int-to-byte v7, v3

    aput-byte v7, v0, v4

    iget v1, v1, Lcom/yugg/backup/DigitalCodec$El;->rec:I

    add-int/lit8 v1, v1, 0x17

    shr-int/lit8 v3, v3, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    goto :goto_5

    :cond_9
    move-object p0, v0

    .line 123
    goto/16 :goto_0
.end method
