.class Lcom/yugg/backup/YuggCrash$1;
.super Ljava/lang/Object;
.source "YuggCrash.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yugg/backup/YuggCrash;->install(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/app/Application;

.field final synthetic val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Landroid/app/Application;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lcom/yugg/backup/YuggCrash$1;->val$app:Landroid/app/Application;

    iput-object p2, p0, Lcom/yugg/backup/YuggCrash$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 31
    iget-object v0, p0, Lcom/yugg/backup/YuggCrash$1;->val$app:Landroid/app/Application;

    invoke-static {v0, p1, p2}, Lcom/yugg/backup/YuggCrash;->writeTrace(Landroid/app/Application;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 32
    iget-object v0, p0, Lcom/yugg/backup/YuggCrash$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_e

    .line 33
    iget-object v0, p0, Lcom/yugg/backup/YuggCrash$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 35
    :cond_e
    return-void
.end method
