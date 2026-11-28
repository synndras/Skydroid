.class final Lcom/tj/skyrim/TouchConfig;
.super Ljava/lang/Object;
.source "TouchConfig.java"


# static fields
.field static final KEY_LAYOUT:Ljava/lang/String; = "layout_v1"

.field static final PREFS:Ljava/lang/String; = "touch"


# instance fields
.field autoSprint:Z

.field final ctls:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tj/skyrim/Ctl;",
            ">;"
        }
    .end annotation
.end field

.field edgeGuard:Z

.field fitMenus:Z

.field floatingStick:Z

.field gyroInvX:Z

.field gyroInvY:Z

.field gyroMode:I

.field gyroSens:F

.field haptics:Z

.field hideWithPad:Z

.field invertY:Z

.field lookAccel:F

.field lookMaxSpeed:F

.field lookMode:I

.field lookSens:F

.field lookSmoothMs:F

.field lookVRatio:F

.field menuStick:Z

.field opacity:F

.field palmDp:F

.field scale:F

.field showFps:Z

.field slide:Z

.field private final sp:Landroid/content/SharedPreferences;

.field sprintJump:Z

.field stickAntiDead:F

.field stickDead:F

.field stickZone:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3faa3d71    # 1.33f

    .line 17
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    const v0, 0x3f666666    # 0.9f

    .line 18
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    const/high16 v0, 0x41000000    # 8.0f

    .line 19
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    .line 20
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    .line 23
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    .line 26
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 27
    iput v1, p0, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    .line 28
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    const v2, 0x3e19999a    # 0.15f

    .line 31
    iput v2, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    .line 32
    iput v1, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    const/4 v1, 0x1

    .line 33
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    const v2, 0x3d75c28f    # 0.06f

    .line 34
    iput v2, p0, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    const v2, 0x3e4ccccd    # 0.2f

    .line 35
    iput v2, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    const v2, 0x3ed70a3d    # 0.42f

    .line 36
    iput v2, p0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    .line 37
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    .line 38
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->slide:Z

    .line 39
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    const/high16 v2, 0x430c0000    # 140.0f

    .line 40
    iput v2, p0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    .line 41
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    .line 42
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    .line 43
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    .line 44
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    .line 45
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    .line 48
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    .line 50
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    .line 55
    const-string v1, "touch"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    .line 56
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchConfig;->load()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;Z)V
    .locals 1

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const p1, 0x3faa3d71    # 1.33f

    .line 17
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    const p1, 0x3f666666    # 0.9f

    .line 18
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    const/high16 p1, 0x41000000    # 8.0f

    .line 19
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    .line 20
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    const/4 p1, 0x0

    .line 21
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    .line 23
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    .line 26
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    const/high16 p2, 0x3f800000    # 1.0f

    .line 27
    iput p2, p0, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    .line 28
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    iput-boolean p1, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    const v0, 0x3e19999a    # 0.15f

    .line 31
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    .line 32
    iput p2, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    const/4 p2, 0x1

    .line 33
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    const v0, 0x3d75c28f    # 0.06f

    .line 34
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    const v0, 0x3e4ccccd    # 0.2f

    .line 35
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    const v0, 0x3ed70a3d    # 0.42f

    .line 36
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    .line 37
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    .line 38
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchConfig;->slide:Z

    .line 39
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    const/high16 p1, 0x430c0000    # 140.0f

    .line 40
    iput p1, p0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    .line 41
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    .line 42
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    .line 43
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    .line 44
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    .line 45
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    .line 48
    iput-boolean p2, p0, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    .line 50
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 159
    iput-object p1, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    return-void
.end method

.method static clearLayout(Landroid/content/Context;)V
    .locals 2

    .line 178
    const-string v0, "touch"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "layout_v1"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private copyFrom(Lcom/tj/skyrim/TouchConfig;)V
    .locals 1

    .line 162
    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    .line 163
    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    .line 164
    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->opacity:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->scale:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    .line 165
    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    .line 166
    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->slide:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->slide:Z

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    .line 167
    iget v0, p1, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    .line 168
    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    iget-boolean v0, p1, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    iget-boolean p1, p1, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    iput-boolean p1, p0, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    return-void
.end method


# virtual methods
.method find(Ljava/lang/String;)Lcom/tj/skyrim/Ctl;
    .locals 2

    .line 172
    iget-object p0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tj/skyrim/Ctl;

    iget-object v1, v0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method load()V
    .locals 4

    .line 60
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lookSens"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    .line 61
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lookVRatio"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    .line 62
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lookSmooth3"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    .line 63
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lookMax"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    .line 64
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lookAccel"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    .line 65
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "invertY"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    .line 66
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lookMode3"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    .line 67
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "gyroMode"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    .line 68
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "gyroSens"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    .line 69
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "gyroInvX"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    .line 70
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "gyroInvY"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    .line 71
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "opacity"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    .line 72
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "scale"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    .line 73
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "floatingStick"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    .line 74
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "stickDead"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    .line 75
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "stickAntiDead"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    .line 76
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "stickZone"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    .line 77
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "autoSprint"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    .line 78
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "slide"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->slide:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->slide:Z

    .line 79
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "haptics"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    .line 80
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "palmDp"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    .line 81
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "hideWithPad"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    .line 82
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "edgeGuard"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    .line 83
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "menuStick"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    .line 84
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "sprintJump"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    .line 85
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "fitMenus"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    .line 87
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 88
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-static {}, Lcom/tj/skyrim/Ctl;->defaults()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 89
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    const-string v1, "layout_v1"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 92
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 93
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 94
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 95
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/tj/skyrim/TouchConfig;->find(Ljava/lang/String;)Lcom/tj/skyrim/Ctl;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 96
    invoke-virtual {v3, v2}, Lcom/tj/skyrim/Ctl;->applyJson(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method

.method resetAll()V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 152
    new-instance v0, Lcom/tj/skyrim/TouchConfig;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/tj/skyrim/TouchConfig;-><init>(Ljava/lang/Object;Z)V

    .line 153
    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchConfig;->copyFrom(Lcom/tj/skyrim/TouchConfig;)V

    .line 154
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 155
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-static {}, Lcom/tj/skyrim/Ctl;->defaults()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 156
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchConfig;->save()V

    return-void
.end method

.method resetLayout()V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 144
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-static {}, Lcom/tj/skyrim/Ctl;->defaults()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const v0, 0x3e19999a    # 0.15f

    .line 145
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 146
    iput v0, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    .line 147
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchConfig;->save()V

    return-void
.end method

.method save()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/tj/skyrim/TouchConfig;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 106
    const-string v1, "lookSens"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookSens:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 107
    const-string v1, "lookVRatio"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookVRatio:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 108
    const-string v1, "lookSmooth3"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookSmoothMs:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 109
    const-string v1, "lookMax"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookMaxSpeed:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 110
    const-string v1, "lookAccel"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookAccel:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 111
    const-string v1, "invertY"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->invertY:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 112
    const-string v1, "lookMode3"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 113
    const-string v1, "gyroMode"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroMode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 114
    const-string v1, "gyroSens"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroSens:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 115
    const-string v1, "gyroInvX"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvX:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 116
    const-string v1, "gyroInvY"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->gyroInvY:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 117
    const-string v1, "opacity"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 118
    const-string v1, "scale"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 119
    const-string v1, "floatingStick"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 120
    const-string v1, "stickDead"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 121
    const-string v1, "stickAntiDead"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 122
    const-string v1, "stickZone"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 123
    const-string v1, "autoSprint"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 124
    const-string v1, "slide"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->slide:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 125
    const-string v1, "haptics"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 126
    const-string v1, "palmDp"

    iget v2, p0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 127
    const-string v1, "hideWithPad"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 128
    const-string v1, "edgeGuard"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 129
    const-string v1, "menuStick"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 130
    const-string v1, "sprintJump"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 131
    const-string v1, "fitMenus"

    iget-boolean v2, p0, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 133
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 134
    iget-object p0, p0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tj/skyrim/Ctl;

    invoke-virtual {v2}, Lcom/tj/skyrim/Ctl;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 135
    :cond_0
    const-string p0, "layout_v1"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :catch_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
