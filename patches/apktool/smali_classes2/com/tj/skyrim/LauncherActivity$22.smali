.class Lcom/tj/skyrim/LauncherActivity$22;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/tj/skyrim/NordicLauncherView$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tj/skyrim/LauncherActivity;->nordicActions()Lcom/tj/skyrim/NordicLauncherView$Actions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tj/skyrim/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 927
    iput-object p1, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public controls()V
    .locals 1

    .line 938
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "GAMEPAD"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public credits()V
    .locals 1

    .line 941
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "ABOUT"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public dlc()V
    .locals 1

    .line 934
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "DLC"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public drivers()V
    .locals 1

    .line 937
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "DRIVERS"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public editControls()V
    .locals 3

    .line 943
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-class v2, Lcom/tj/skyrim/TouchEditorActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public graphics()V
    .locals 1

    .line 936
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "GRAPHICS"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public home()V
    .locals 0

    .line 929
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->access$300(Lcom/tj/skyrim/LauncherActivity;)V

    return-void
.end method

.method public installMod()V
    .locals 1

    .line 932
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-static {v0}, Lcom/tj/skyrim/LauncherActivity;->access$2600(Lcom/tj/skyrim/LauncherActivity;)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->access$2600(Lcom/tj/skyrim/LauncherActivity;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Button;->performClick()Z

    :cond_0
    return-void
.end method

.method public mods()V
    .locals 0

    .line 930
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->access$1800(Lcom/tj/skyrim/LauncherActivity;)V

    return-void
.end method

.method public performance()V
    .locals 1

    .line 939
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "PERFORMANCE"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public play()V
    .locals 0

    .line 928
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->access$2500(Lcom/tj/skyrim/LauncherActivity;)V

    return-void
.end method

.method public setup()V
    .locals 1

    .line 940
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "SETUP"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public skse()V
    .locals 1

    .line 935
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-string v0, "SKSE"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method public touchSection()V
    .locals 1
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;
    const-string v0, "TOUCH"
    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V
    return-void
.end method

.method public touchSettings()V
    .locals 3

    .line 946
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    const-class v2, Lcom/tj/skyrim/TouchEditorActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 947
    const-string v1, "open_settings"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 948
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity$22;->this$0:Lcom/tj/skyrim/LauncherActivity;

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
