.class Lcom/tj/skyrim/ApprovedLauncherView$11;
.super Ljava/lang/Object;
.source "ApprovedLauncherView.java"

# interfaces
.implements Ljava/lang/Runnable;

.field final synthetic val$go:Lcom/tj/skyrim/NordicLauncherView$Actions;

.method constructor <init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    .locals 0
    iput-object p1, p0, Lcom/tj/skyrim/ApprovedLauncherView$11;->val$go:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
    .locals 0
    iget-object p0, p0, Lcom/tj/skyrim/ApprovedLauncherView$11;->val$go:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {p0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->controls()V
    return-void
.end method
