.class public Lcom/tj/skyrim/SkyrimActivity;
.super Lorg/libsdl/app/SDLActivity;
.source "SkyrimActivity.java"

# interfaces
.implements Lcom/tj/skyrim/TouchOverlay$Host;
.implements Lcom/tj/skyrim/SettingsPanel$Listener;
.implements Lcom/tj/skyrim/EditBar$Listener;


# static fields
.field static volatile sLoadedDriver:Ljava/lang/String;


# instance fields
.field private autoFrames:J

.field private final autoHandler:Landroid/os/Handler;

.field private autoKey:Ljava/lang/String;

.field private autoMeasured:Z

.field private autoMs:J

.field private final autoTick:Ljava/lang/Runnable;

.field private cfg:Lcom/tj/skyrim/TouchConfig;

.field private coolSince:J

.field private displays:Landroid/hardware/display/DisplayManager;

.field private editBar:Lcom/tj/skyrim/EditBar;

.field private focusNotes:I

.field private gamepad:Lcom/tj/skyrim/GamepadInput;

.field private heatCap:I

.field private final heatHandler:Landroid/os/Handler;

.field private heatRunning:Z

.field private heatSmart:Z

.field private final heatTick:Ljava/lang/Runnable;

.field private hudScreen:Landroid/app/Presentation;

.field private inputActive:Z

.field private inputs:Landroid/hardware/input/InputManager;

.field private launcher:Landroid/content/SharedPreferences;

.field private look:Lcom/tj/skyrim/LookEngine;

.field private modeChecked:Z

.field private modeHz:F

.field private overlay:Lcom/tj/skyrim/TouchOverlay;

.field private pendingIconId:Ljava/lang/String;

.field private pacing:[I

.field private panel:Lcom/tj/skyrim/SettingsPanel;

.field private resumedNow:Z

.field private surfaceOk:Z

.field private thermal:Landroid/os/PowerManager$OnThermalStatusChangedListener;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Lorg/libsdl/app/SDLActivity;-><init>()V

    .line 383
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatHandler:Landroid/os/Handler;

    .line 387
    new-instance v0, Lcom/tj/skyrim/SkyrimActivity$2;

    invoke-direct {v0, p0}, Lcom/tj/skyrim/SkyrimActivity$2;-><init>(Lcom/tj/skyrim/SkyrimActivity;)V

    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatTick:Ljava/lang/Runnable;

    const/4 v0, 0x1

    .line 530
    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->resumedNow:Z

    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->surfaceOk:Z

    .line 638
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoHandler:Landroid/os/Handler;

    .line 639
    new-instance v0, Lcom/tj/skyrim/SkyrimActivity$6;

    invoke-direct {v0, p0}, Lcom/tj/skyrim/SkyrimActivity$6;-><init>(Lcom/tj/skyrim/SkyrimActivity;)V

    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoTick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/tj/skyrim/SkyrimActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->updateHeat()V

    return-void
.end method

.method static synthetic access$100(Lcom/tj/skyrim/SkyrimActivity;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatRunning:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/tj/skyrim/SkyrimActivity;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputActive:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/tj/skyrim/SkyrimActivity;)Landroid/os/Handler;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/tj/skyrim/SkyrimActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->showHudScreen()V

    return-void
.end method

.method static synthetic access$1300(Lcom/tj/skyrim/SkyrimActivity;)Landroid/app/Presentation;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/tj/skyrim/SkyrimActivity;Landroid/app/Presentation;)Landroid/app/Presentation;
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    return-object p1
.end method

.method static synthetic access$200(Lcom/tj/skyrim/SkyrimActivity;)Landroid/os/Handler;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(I)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-static {p0}, Lcom/tj/skyrim/SkyrimActivity;->thermalName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$402(Lcom/tj/skyrim/SkyrimActivity;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/tj/skyrim/SkyrimActivity;->surfaceOk:Z

    return p1
.end method

.method static synthetic access$500(Lcom/tj/skyrim/SkyrimActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->windowState()V

    return-void
.end method

.method static synthetic access$600(Landroid/view/SurfaceHolder;F)V
    .locals 0

    .line 41
    invoke-static {p0, p1}, Lcom/tj/skyrim/SkyrimActivity;->vote(Landroid/view/SurfaceHolder;F)V

    return-void
.end method

.method static synthetic access$700(Lcom/tj/skyrim/SkyrimActivity;)[I
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->pacing:[I

    return-object p0
.end method

.method static synthetic access$800(Lcom/tj/skyrim/SkyrimActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->driverFlush()V

    return-void
.end method

.method static synthetic access$900(Lcom/tj/skyrim/SkyrimActivity;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    return-object p0
.end method

.method private disablePortProfiler()V
    .locals 2

    .line 301
    :try_start_0
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "game"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 302
    new-instance p0, Ljava/io/File;

    const-string v1, "port/save"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/tj/skyrim/SkyrimActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "save"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    .line 303
    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 304
    new-instance v0, Ljava/io/File;

    const-string v1, "noprof.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 305
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private driverFlush()V
    .locals 19

    move-object/from16 v0, p0

    const-string v1, "driver: automatic choice measured "

    const-string v2, "drvstat:"

    .line 648
    iget-object v3, v0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 650
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/tj/skyrim/Native;->gameplayStats()[J

    move-result-object v3

    const/4 v4, 0x0

    .line 651
    aget-wide v5, v3, v4

    iget-wide v7, v0, Lcom/tj/skyrim/SkyrimActivity;->autoFrames:J

    sub-long v10, v5, v7

    const/4 v5, 0x1

    aget-wide v6, v3, v5

    iget-wide v8, v0, Lcom/tj/skyrim/SkyrimActivity;->autoMs:J

    sub-long v12, v6, v8

    const-wide/16 v15, 0x0

    cmp-long v8, v10, v15

    if-ltz v8, :cond_6

    cmp-long v9, v12, v15

    if-gez v9, :cond_1

    goto/16 :goto_3

    .line 653
    :cond_1
    iget-boolean v9, v0, Lcom/tj/skyrim/SkyrimActivity;->autoMeasured:Z

    if-nez v9, :cond_2

    const-wide/32 v17, 0x2bf20

    cmp-long v6, v6, v17

    if-ltz v6, :cond_2

    move v14, v5

    goto :goto_0

    :cond_2
    move v14, v4

    :goto_0
    if-nez v8, :cond_3

    if-nez v14, :cond_3

    goto/16 :goto_3

    .line 655
    :cond_3
    iget-object v6, v0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/tj/skyrim/DriverPick$Stat;->decode(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object v9

    .line 656
    invoke-static/range {v9 .. v14}, Lcom/tj/skyrim/DriverPick;->addGameplay(Lcom/tj/skyrim/DriverPick$Stat;JJZ)V

    .line 657
    iget-object v6, v0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9}, Lcom/tj/skyrim/DriverPick$Stat;->encode()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 658
    aget-wide v6, v3, v4

    iput-wide v6, v0, Lcom/tj/skyrim/SkyrimActivity;->autoFrames:J

    .line 659
    aget-wide v2, v3, v5

    iput-wide v2, v0, Lcom/tj/skyrim/SkyrimActivity;->autoMs:J

    if-eqz v14, :cond_6

    .line 661
    iput-boolean v5, v0, Lcom/tj/skyrim/SkyrimActivity;->autoMeasured:Z

    .line 662
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "the phone\'s driver"

    goto :goto_1

    :cond_4
    iget-object v0, v0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 663
    iget-wide v0, v9, Lcom/tj/skyrim/DriverPick$Stat;->frames:J

    cmp-long v0, v0, v15

    if-lez v0, :cond_5

    iget-wide v0, v9, Lcom/tj/skyrim/DriverPick$Stat;->ms:J

    long-to-double v0, v0

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    mul-double/2addr v0, v3

    iget-wide v5, v9, Lcom/tj/skyrim/DriverPick$Stat;->frames:J

    long-to-double v5, v5

    div-double/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v3

    goto :goto_2

    :cond_5
    const-wide/16 v0, 0x0

    :goto_2
    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " ms per gameplay frame over "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v9, Lcom/tj/skyrim/DriverPick$Stat;->sessions:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " session(s)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 662
    invoke-static {v0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    :goto_3
    return-void
.end method

.method private driverSessionPause()V
    .locals 2

    .line 680
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 681
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->autoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 682
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->driverFlush()V

    .line 683
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "drvRunning"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private driverSessionResume()V
    .locals 3

    .line 672
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "driver_auto_key"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    .line 673
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    if-nez v0, :cond_1

    return-void

    .line 674
    :cond_1
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "drvRunning"

    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->autoKey:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 675
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->autoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 676
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static heatCapFor(IFI)I
    .locals 0

    .line 398
    invoke-static {p0, p1, p2}, Lcom/tj/skyrim/HeatStep;->capFor(IFI)I

    move-result p0

    return p0
.end method

.method private static heatLevel(I)I
    .locals 0

    .line 395
    invoke-static {p0}, Lcom/tj/skyrim/HeatStep;->level(I)I

    move-result p0

    return p0
.end method

.method private logDisplay()V
    .locals 8

    const-string v0, ", thermal "

    const-string v1, "phone: power saving "

    const-string v2, "display: fps cap "

    .line 313
    :try_start_0
    sget-object v3, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    array-length v3, v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    iget-object v5, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v6, "fpscap"

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 314
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    .line 315
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    aget v2, v2, v3

    if-nez v2, :cond_0

    const-string v2, "off (vsync)"

    goto :goto_1

    .line 316
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    aget v3, v7, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " chosen, running "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->pacing:[I

    if-eqz v3, :cond_1

    aget v3, v3, v4

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " fps at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/tj/skyrim/SkyrimActivity;->modeHz:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Hz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (screen now "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    invoke-virtual {v5}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Hz, highest offered "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->maxHz(Landroid/app/Activity;)I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Hz), "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    invoke-virtual {v5}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 315
    invoke-static {v2}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    .line 319
    const-string v2, "power"

    invoke-virtual {p0, v2}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    if-eqz p0, :cond_4

    .line 321
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "ON"

    goto :goto_2

    :cond_2
    const-string v1, "off"

    :goto_2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v1, v3, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result p0

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->thermalName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_3
    const-string p0, ""

    :goto_3
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", Android "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 321
    invoke-static {p0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method private static logPlugins(Ljava/io/File;)V
    .locals 4

    .line 141
    :try_start_0
    invoke-static {p0}, Lcom/tj/skyrim/Plugins;->file(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 142
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    .line 143
    const-string p0, "plugins: no Plugins.txt (base game only)"

    invoke-static {p0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    return-void

    .line 146
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "plugins: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-static {p0}, Lcom/tj/skyrim/Plugins;->managed(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "launcher list"

    goto :goto_0

    :cond_1
    const-string v1, "your own list"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 148
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 p0, 0x0

    .line 152
    :cond_2
    :goto_1
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    const/16 v3, 0x28

    if-ge p0, v3, :cond_4

    .line 153
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 154
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const/16 v3, 0x20

    .line 155
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 159
    :cond_4
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 161
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 159
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 160
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method private logSettings()V
    .locals 25

    move-object/from16 v0, p0

    .line 333
    const-string v1, "launcher"

    :try_start_0
    invoke-virtual {v0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "game"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 335
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "port/save"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/tj/skyrim/SkyrimActivity;->logPlugins(Ljava/io/File;)V

    .line 336
    new-instance v3, Ljava/io/File;

    const-string v4, "port/save/Documents/My Games/Skyrim/SkyrimPrefs.ini"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 338
    :cond_1
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 339
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 341
    :try_start_1
    const-string v3, ""

    .line 342
    :cond_2
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x3d

    const/4 v7, 0x0

    if-eqz v5, :cond_4

    .line 343
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 344
    const-string v8, "["

    invoke-virtual {v5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 345
    :cond_3
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_2

    .line 346
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 349
    :cond_4
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 351
    const-string v8, "[display]isize w"

    const-string v9, "[display]isize h"

    const-string v10, "[display]imultisample"

    const-string v11, "[display]bfxaaenabled"

    const-string v12, "[display]imaxanisotropy"

    const-string v13, "[display]itexmipmapskip"

    const-string v14, "[display]ishadowmapresolution"

    const-string v15, "[display]fshadowdistance"

    const-string v16, "[display]ishadowfilter"

    const-string v17, "[display]iblurdeferredshadowmask"

    const-string v18, "[imagespace]bdodepthoffield"

    const-string v19, "[imagespace]iradialblurlevel"

    const-string v20, "[water]iwaterreflectwidth"

    const-string v21, "[water]busewaterreflections"

    const-string v22, "[grass]fgrassstartfadedistance"

    const-string v23, "[lod]flodfadeoutmultobjects"

    const-string v24, "[decals]umaxdecals"

    filled-new-array/range {v8 .. v24}, [Ljava/lang/String;

    move-result-object v3

    .line 357
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "settings: preset "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 358
    const-string v5, "Low"

    const-string v8, "Medium"

    const-string v9, "High"

    const-string v10, "Ultra"

    const-string v11, "Optimised Ultra"

    filled-new-array {v5, v8, v9, v10, v11}, [Ljava/lang/String;

    move-result-object v5

    .line 359
    invoke-virtual {v0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    const-string v9, "driver_dir"

    invoke-virtual {v8, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 360
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "gpu driver: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_6

    :cond_5
    const-string v8, "system"

    :cond_6
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    .line 361
    invoke-virtual {v0, v1, v7}, Lcom/tj/skyrim/SkyrimActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v9, "preset"

    const/4 v10, 0x4

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 362
    const-string v9, "?"

    if-ltz v8, :cond_7

    const/4 v10, 0x5

    if-ge v8, v10, :cond_7

    :try_start_3
    aget-object v5, v5, v8

    goto :goto_1

    :cond_7
    move-object v5, v9

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    invoke-virtual {v0, v1, v7}, Lcom/tj/skyrim/SkyrimActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 364
    const-string v1, ", render scale "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "rscale"

    const/16 v5, 0x64

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x25

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 365
    const-string v1, "framegen"

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 366
    const-string v1, ", frame generation "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ltz v0, :cond_8

    sget-object v1, Lcom/tj/skyrim/LauncherActivity;->FRAMEGEN_OPTS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_8

    sget-object v1, Lcom/tj/skyrim/LauncherActivity;->FRAMEGEN_OPTS:[Ljava/lang/String;

    aget-object v9, v1, v0

    :cond_8
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    const/16 v0, 0x11

    if-ge v7, v0, :cond_a

    .line 367
    aget-object v0, v3, v7

    .line 368
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 369
    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x5d

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 371
    :cond_a
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    .line 349
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 350
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :goto_3
    return-void
.end method

.method static native nativeHudSurface(Landroid/view/Surface;)V
.end method

.method private static reasonName(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x9

    if-eq p0, v0, :cond_2

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 926
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "code "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 922
    :pswitch_0
    const-string p0, "ANR"

    return-object p0

    .line 921
    :pswitch_1
    const-string p0, "CRASH_NATIVE"

    return-object p0

    .line 920
    :pswitch_2
    const-string p0, "CRASH_JAVA"

    return-object p0

    .line 919
    :pswitch_3
    const-string p0, "LOW_MEMORY"

    return-object p0

    .line 918
    :pswitch_4
    const-string p0, "SIGNALED"

    return-object p0

    .line 917
    :pswitch_5
    const-string p0, "EXIT_SELF"

    return-object p0

    .line 925
    :cond_0
    const-string p0, "OTHER"

    return-object p0

    .line 924
    :cond_1
    const-string p0, "USER_REQUESTED"

    return-object p0

    .line 923
    :cond_2
    const-string p0, "EXCESSIVE_RESOURCE_USAGE"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private saveLastExit()V
    .locals 8

    .line 885
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    goto/16 :goto_1

    .line 887
    :cond_0
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    .line 888
    invoke-virtual {v0, v3, v1, v2}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    .line 889
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v2, "game"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 890
    new-instance v3, Ljava/io/File;

    const-string v2, "port"

    invoke-direct {v3, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz v3, :cond_2

    .line 891
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 892
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    if-eqz v3, :cond_4

    .line 893
    new-instance p0, Ljava/io/FileWriter;

    new-instance v2, Ljava/io/File;

    const-string v4, "last_exit.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 895
    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ApplicationExitInfo;

    .line 896
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/util/Date;

    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ": reason "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4

    invoke-static {v4}, Lcom/tj/skyrim/SkyrimActivity;->reasonName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " status "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 897
    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " importance "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " pss "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 898
    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v4

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "MB rss "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getRss()J

    move-result-wide v4

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "MB desc "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 899
    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 896
    invoke-virtual {p0, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 901
    :cond_3
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 902
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 903
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "device RAM "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v4, 0x100000

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "MB, available now "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "MB, low-memory threshold "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v1, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    div-long/2addr v1, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "MB\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 907
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileWriter;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Ljava/io/FileWriter;->close()V

    .line 908
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_4
    :goto_1
    return-void
.end method

.method private secondDisplay()Landroid/view/Display;
    .locals 6

    .line 841
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->displays:Landroid/hardware/display/DisplayManager;

    const-string v1, "android.hardware.display.category.PRESENTATION"

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object v0

    .line 842
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 843
    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 845
    :cond_1
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->displays:Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object p0

    array-length v0, p0

    :goto_1
    if-ge v2, v0, :cond_3

    aget-object v1, p0, v2

    .line 846
    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    if-eqz v3, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private setDriverEnv()V
    .locals 6

    .line 216
    const-string v0, "/"

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "driver_dir"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 217
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "driver_lib"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 218
    sget-object v3, Lcom/tj/skyrim/SkyrimActivity;->sLoadedDriver:Ljava/lang/String;

    const-string v4, ""

    if-nez v3, :cond_1

    if-nez v1, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    sput-object v3, Lcom/tj/skyrim/SkyrimActivity;->sLoadedDriver:Ljava/lang/String;

    :cond_1
    const/4 v3, 0x1

    .line 220
    :try_start_0
    const-string v5, "LB_DRIVER_DIR"

    if-nez v1, :cond_2

    move-object v1, v4

    :cond_2
    invoke-static {v5, v1, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 221
    const-string v1, "LB_DRIVER_LIB"

    if-nez v2, :cond_3

    move-object v2, v4

    :cond_3
    invoke-static {v1, v2, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 227
    const-string v1, "SDL_AUDIODRIVER"

    invoke-static {v1}, Landroid/system/Os;->unsetenv(Ljava/lang/String;)V

    .line 228
    const-string v1, "LB_HOOK_DIR"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 229
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v4, "driver_tmp"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 230
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 231
    const-string v2, "LB_DRIVER_TMP"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 241
    :catch_0
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mesa_shader_cache"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 242
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 243
    const-string v1, "MESA_SHADER_CACHE_DIR"

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 244
    const-string v0, "MESA_SHADER_CACHE_MAX_SIZE"

    const-string v1, "512M"

    invoke-static {v0, v1, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 245
    const-string v0, "XDG_CACHE_HOME"

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v3}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method private setupEnv()V
    .locals 4

    .line 468
    const-string v0, "fps"

    :try_start_0
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "game"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 470
    new-instance v2, Ljava/io/File;

    const-string v3, "port/dxvk.conf"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "DXVK_CONFIG_FILE"

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/tj/skyrim/SkyrimActivity;->nativeSetenv(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    :cond_0
    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v1, "touch"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "DXVK_HUD"

    invoke-static {p0, v0}, Lcom/tj/skyrim/SkyrimActivity;->nativeSetenv(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    :cond_1
    const-string p0, "DXVK_LOG_LEVEL"

    const-string v0, "warn"

    invoke-static {p0, v0}, Lcom/tj/skyrim/SkyrimActivity;->nativeSetenv(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private setupTouch()V
    .locals 5

    .line 484
    invoke-static {}, Lcom/tj/skyrim/Pad;->load()Z

    move-result v0

    .line 485
    new-instance v1, Lcom/tj/skyrim/TouchConfig;

    invoke-direct {v1, p0}, Lcom/tj/skyrim/TouchConfig;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    .line 486
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "fps"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v1, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    .line 487
    new-instance v1, Lcom/tj/skyrim/LookEngine;

    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-direct {v1, p0, v2}, Lcom/tj/skyrim/LookEngine;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;)V

    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    .line 488
    new-instance v1, Lcom/tj/skyrim/TouchOverlay;

    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    invoke-direct {v1, p0, v2, v3, p0}, Lcom/tj/skyrim/TouchOverlay;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/LookEngine;Lcom/tj/skyrim/TouchOverlay$Host;)V

    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    .line 489
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v2, v2, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    invoke-virtual {v1, v2}, Lcom/tj/skyrim/TouchOverlay;->setShowFps(Z)V

    .line 490
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const v2, 0x1030128

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 491
    new-instance v2, Lcom/tj/skyrim/SettingsPanel;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-direct {v2, v1, v3, p0}, Lcom/tj/skyrim/SettingsPanel;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/SettingsPanel$Listener;)V

    iput-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->panel:Lcom/tj/skyrim/SettingsPanel;

    .line 492
    new-instance v2, Lcom/tj/skyrim/EditBar;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-direct {v2, v1, v3, p0}, Lcom/tj/skyrim/EditBar;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/EditBar$Listener;)V

    iput-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->editBar:Lcom/tj/skyrim/EditBar;

    .line 493
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 495
    sget-object v2, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    sget-object v2, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->panel:Lcom/tj/skyrim/SettingsPanel;

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/widget/RelativeLayout$LayoutParams;)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    sget-object v2, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->editBar:Lcom/tj/skyrim/EditBar;

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/widget/RelativeLayout$LayoutParams;)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v1}, Lcom/tj/skyrim/LookEngine;->applyConfig()V

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 500
    const-string v0, "Touch buttons unavailable (pad bridge failed to load)."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 501
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 502
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v0, v0, Lcom/tj/skyrim/TouchConfig;->lookMode:I

    if-nez v0, :cond_1

    invoke-static {}, Lcom/tj/skyrim/Native;->lookHookOk()Z

    move-result v0

    if-nez v0, :cond_1

    .line 503
    const-string v0, "Direct look unavailable on this build; using right-stick look."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 504
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

.method private setupVersionLabel()V
    .locals 7

    .line 177
    :try_start_0
    invoke-static {}, Lcom/tj/skyrim/Native;->lookHookOk()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 178
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x5

    .line 180
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x2

    .line 181
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v1, 0xdc

    const/16 v3, 0xc6

    const/16 v4, 0xe1

    const/16 v5, 0xe4

    .line 182
    invoke-static {v4, v5, v1, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0xd2

    const/4 v3, 0x0

    .line 183
    invoke-static {v1, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/high16 v4, 0x40800000    # 4.0f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v0, v4, v5, v6, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 184
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 185
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setLongClickable(Z)V

    .line 186
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 187
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    const/16 v1, 0x8

    .line 188
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 189
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 190
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xb

    .line 192
    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v4, 0xc

    .line 193
    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v4, v1

    .line 194
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v3, v3, v4, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 195
    sget-object v1, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 197
    new-instance v2, Lcom/tj/skyrim/SkyrimActivity$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/tj/skyrim/SkyrimActivity$1;-><init>(Lcom/tj/skyrim/SkyrimActivity;Landroid/widget/TextView;Landroid/os/Handler;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private showHudScreen()V
    .locals 3

    .line 853
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->secondDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 855
    :try_start_0
    new-instance v1, Landroid/app/Presentation;

    invoke-direct {v1, p0, v0}, Landroid/app/Presentation;-><init>(Landroid/content/Context;Landroid/view/Display;)V

    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    .line 856
    new-instance v0, Landroid/view/SurfaceView;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    invoke-virtual {v1}, Landroid/app/Presentation;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 857
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setBackgroundColor(I)V

    .line 858
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    new-instance v2, Lcom/tj/skyrim/SkyrimActivity$8;

    invoke-direct {v2, p0}, Lcom/tj/skyrim/SkyrimActivity$8;-><init>(Lcom/tj/skyrim/SkyrimActivity;)V

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 875
    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    invoke-virtual {v1, v0}, Landroid/app/Presentation;->setContentView(Landroid/view/View;)V

    .line 876
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    invoke-virtual {v0}, Landroid/app/Presentation;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x98

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 877
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    invoke-virtual {v0}, Landroid/app/Presentation;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x0

    .line 879
    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    :cond_0
    return-void
.end method

.method private startHudScreen()V
    .locals 4

    .line 817
    const-string v0, "display"

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 818
    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->displays:Landroid/hardware/display/DisplayManager;

    .line 819
    new-instance v1, Lcom/tj/skyrim/SkyrimActivity$7;

    invoke-direct {v1, p0}, Lcom/tj/skyrim/SkyrimActivity$7;-><init>(Lcom/tj/skyrim/SkyrimActivity;)V

    new-instance v2, Landroid/os/Handler;

    .line 836
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 819
    invoke-virtual {v0, v1, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 837
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->showHudScreen()V

    return-void
.end method

.method private static thermalName(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 462
    const-string p0, "?"

    return-object p0

    .line 461
    :pswitch_0
    const-string p0, "shutdown"

    return-object p0

    .line 460
    :pswitch_1
    const-string p0, "emergency"

    return-object p0

    .line 459
    :pswitch_2
    const-string p0, "critical"

    return-object p0

    .line 458
    :pswitch_3
    const-string p0, "severe"

    return-object p0

    .line 457
    :pswitch_4
    const-string p0, "moderate"

    return-object p0

    .line 456
    :pswitch_5
    const-string p0, "light"

    return-object p0

    .line 455
    :pswitch_6
    const-string p0, "none"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateHeat()V
    .locals 12

    const-string v0, "thermal: cooled down, cap "

    const-string v1, "thermal: stepping down to "

    .line 402
    :try_start_0
    const-string v2, "power"

    invoke-virtual {p0, v2}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 404
    :cond_0
    invoke-virtual {v2}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v3

    .line 405
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    if-lt v4, v5, :cond_1

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Landroid/os/PowerManager;->getThermalHeadroom(I)F

    move-result v2

    goto :goto_0

    :cond_1
    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 406
    :goto_0
    iget-boolean v4, p0, Lcom/tj/skyrim/SkyrimActivity;->heatSmart:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget v5, p0, Lcom/tj/skyrim/SkyrimActivity;->heatCap:I

    if-eqz v4, :cond_2

    :try_start_1
    invoke-static {v3, v2, v5}, Lcom/tj/skyrim/SkyrimActivity;->heatCapFor(IFI)I

    move-result v4

    goto :goto_1

    :cond_2
    invoke-static {v3, v5}, Lcom/tj/skyrim/HeatStep;->capForFixed(II)I

    move-result v4

    .line 407
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 408
    invoke-static {v4}, Lcom/tj/skyrim/SkyrimActivity;->heatLevel(I)I

    move-result v7

    iget v8, p0, Lcom/tj/skyrim/SkyrimActivity;->heatCap:I

    invoke-static {v8}, Lcom/tj/skyrim/SkyrimActivity;->heatLevel(I)I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v9, ")"

    const-wide/16 v10, 0x0

    if-le v7, v8, :cond_3

    .line 409
    :try_start_2
    iput v4, p0, Lcom/tj/skyrim/SkyrimActivity;->heatCap:I

    .line 410
    iput-wide v10, p0, Lcom/tj/skyrim/SkyrimActivity;->coolSince:J

    .line 411
    invoke-static {v4}, Lcom/tj/skyrim/Native;->thermalCap(I)V

    .line 412
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fps (status "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/tj/skyrim/SkyrimActivity;->thermalName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", headroom "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    return-void

    .line 413
    :cond_3
    invoke-static {v4}, Lcom/tj/skyrim/SkyrimActivity;->heatLevel(I)I

    move-result v1

    iget v3, p0, Lcom/tj/skyrim/SkyrimActivity;->heatCap:I

    invoke-static {v3}, Lcom/tj/skyrim/SkyrimActivity;->heatLevel(I)I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 414
    iget-wide v7, p0, Lcom/tj/skyrim/SkyrimActivity;->coolSince:J

    cmp-long v1, v7, v10

    if-nez v1, :cond_4

    iput-wide v5, p0, Lcom/tj/skyrim/SkyrimActivity;->coolSince:J

    return-void

    :cond_4
    sub-long/2addr v5, v7

    const-wide/32 v7, 0xea60

    cmp-long v1, v5, v7

    if-ltz v1, :cond_7

    .line 416
    iput v4, p0, Lcom/tj/skyrim/SkyrimActivity;->heatCap:I

    .line 417
    iput-wide v10, p0, Lcom/tj/skyrim/SkyrimActivity;->coolSince:J

    .line 418
    invoke-static {v4}, Lcom/tj/skyrim/Native;->thermalCap(I)V

    .line 419
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v4, :cond_5

    const-string v0, "lifted"

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fps"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (headroom "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    return-void

    .line 422
    :cond_6
    iput-wide v10, p0, Lcom/tj/skyrim/SkyrimActivity;->coolSince:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_7
    :goto_3
    return-void
.end method

.method private static vote(Landroid/view/SurfaceHolder;F)V
    .locals 3

    .line 538
    :try_start_0
    invoke-interface {p0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 539
    invoke-virtual {p0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 540
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    .line 541
    invoke-virtual {p0, p1, v2, v2}, Landroid/view/Surface;->setFrameRate(FII)V

    return-void

    .line 543
    :cond_1
    invoke-virtual {p0, p1, v2}, Landroid/view/Surface;->setFrameRate(FI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private voteFrameRate()V
    .locals 5

    .line 512
    sget-object v0, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_3

    .line 513
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->pacing:[I

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/tj/skyrim/SkyrimActivity;->modeHz:F

    cmpl-float v2, v1, v2

    if-lez v2, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    aget v0, v0, v1

    int-to-float v2, v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    .line 514
    :goto_1
    sget-object v1, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 515
    sget-object v1, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 516
    instance-of v3, v1, Landroid/view/SurfaceView;

    if-eqz v3, :cond_4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SDLSurface"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_2

    .line 517
    :cond_3
    check-cast v1, Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 518
    new-instance v1, Lcom/tj/skyrim/SkyrimActivity$4;

    invoke-direct {v1, p0, v2}, Lcom/tj/skyrim/SkyrimActivity$4;-><init>(Lcom/tj/skyrim/SkyrimActivity;F)V

    .line 523
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    const/high16 p0, 0x41f00000    # 30.0f

    cmpl-float p0, v2, p0

    if-ltz p0, :cond_5

    .line 524
    invoke-static {v0, v2}, Lcom/tj/skyrim/SkyrimActivity;->vote(Landroid/view/SurfaceHolder;F)V

    return-void

    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    return-void
.end method

.method private watchThermal()V
    .locals 4

    .line 431
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 433
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v1, "fpscap"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x4

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    move v2, v3

    :cond_1
    iput-boolean v2, p0, Lcom/tj/skyrim/SkyrimActivity;->heatSmart:Z

    .line 434
    iget-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatRunning:Z

    if-nez v0, :cond_2

    .line 435
    iput-boolean v3, p0, Lcom/tj/skyrim/SkyrimActivity;->heatRunning:Z

    .line 436
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->heatTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 439
    :cond_2
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_3

    :goto_0
    return-void

    .line 441
    :cond_3
    new-instance v1, Lcom/tj/skyrim/SkyrimActivity$3;

    invoke-direct {v1, p0}, Lcom/tj/skyrim/SkyrimActivity$3;-><init>(Lcom/tj/skyrim/SkyrimActivity;)V

    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->thermal:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    .line 447
    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->addThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const/4 v0, 0x0

    .line 449
    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->thermal:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    return-void
.end method

.method private windowState()V
    .locals 1

    .line 533
    iget-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->resumedNow:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/tj/skyrim/SkyrimActivity;->surfaceOk:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lcom/tj/skyrim/Native;->surfaceReady(Z)V

    return-void
.end method

.method private windowTweaks()V
    .locals 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 259
    :try_start_0
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 261
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_0

    const/4 v3, 0x3

    goto :goto_0

    :cond_0
    move v3, v0

    .line 263
    :goto_0
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 265
    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v4, "fpscap"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iget-object v4, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v5, "framegen"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_1

    move v4, v0

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    invoke-static {p0, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->pacing(Landroid/app/Activity;IZ)[I

    move-result-object v3

    iput-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->pacing:[I

    .line 266
    aget v3, v3, v1

    if-eqz v3, :cond_2

    .line 267
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 268
    :cond_2
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_2
    if-ge v6, v5, :cond_4

    aget-object v7, v4, v6

    .line 269
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getModeId()I

    move-result v8

    if-ne v8, v3, :cond_3

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    iput v7, p0, Lcom/tj/skyrim/SkyrimActivity;->modeHz:F

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 271
    :cond_4
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 272
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    .line 274
    iget v2, p0, Lcom/tj/skyrim/SkyrimActivity;->modeHz:F

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    :goto_3
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 275
    const-string v3, "SKYPLUS_HZ"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v0}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 279
    :catchall_0
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "sustained"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 281
    :try_start_1
    const-string v1, "power"

    invoke-virtual {p0, v1}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-eqz v1, :cond_6

    .line 282
    invoke-virtual {v1}, Landroid/os/PowerManager;->isSustainedPerformanceModeSupported()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 283
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setSustainedPerformanceMode(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_6
    return-void
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 701
    iget-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputActive:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/tj/skyrim/GamepadInput;->motion(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 702
    :cond_0
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 688
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->panel:Lcom/tj/skyrim/SettingsPanel;

    .line 689
    invoke-virtual {v0}, Lcom/tj/skyrim/SettingsPanel;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 690
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_2

    .line 691
    iget-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p1}, Lcom/tj/skyrim/TouchOverlay;->isEditMode()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->onEditDone()V

    goto :goto_0

    .line 692
    :cond_1
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->panel:Lcom/tj/skyrim/SettingsPanel;

    invoke-virtual {p0}, Lcom/tj/skyrim/SettingsPanel;->close()V

    :cond_2
    :goto_0
    return v2

    .line 696
    :cond_3
    iget-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputActive:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Lcom/tj/skyrim/GamepadInput;->key(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v2

    .line 697
    :cond_4
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method protected getArguments()[Ljava/lang/String;
    .locals 2

    .line 92
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v0, "game"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 93
    new-array p0, v0, [Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    aput-object p0, v1, v0

    return-object v1
.end method

.method protected getLibraries()[Ljava/lang/String;
    .locals 2

    .line 67
    const-string p0, "dxvk_d3d9"

    const-string v0, "main"

    const-string v1, "SDL2"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getMainSharedObject()Ljava/lang/String;
    .locals 0

    .line 87
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->path(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public loadLibraries()V
    .locals 1

    .line 73
    const-string v0, "SDL2"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 74
    const-string v0, "dxvk_d3d9"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 75
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->bundled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    const-string p0, "main"

    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void

    .line 79
    :cond_0
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->ready(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->path(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/System;->load(Ljava/lang/String;)V

    return-void

    .line 80
    :cond_1
    new-instance p0, Ljava/lang/UnsatisfiedLinkError;

    const-string v0, "Skyrim+ Remastered - [Ghost Edition] game engine not imported yet. Open Skyrim+ Remastered - [Ghost Edition] from the launcher."

    invoke-direct {p0, v0}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public onClosed()V
    .locals 0

    .line 773
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 98
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->saveLastExit()V

    .line 99
    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/tj/skyrim/SkyrimActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    .line 100
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->disablePortProfiler()V

    .line 101
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->setDriverEnv()V

    .line 102
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->windowTweaks()V

    .line 103
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onCreate(Landroid/os/Bundle;)V

    .line 104
    sget-boolean p1, Lcom/tj/skyrim/SkyrimActivity;->mBrokenLibraries:Z

    if-nez p1, :cond_8

    sget-object p1, Lcom/tj/skyrim/SkyrimActivity;->mLayout:Landroid/view/ViewGroup;

    if-nez p1, :cond_0

    goto/16 :goto_6

    .line 106
    :cond_0
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "game"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "diag"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 107
    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v4, "mapfix"

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_0
    or-int/2addr v2, v3

    .line 108
    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v6, "sharpen3"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v6, 0x4

    if-eqz v3, :cond_2

    move v3, v1

    goto :goto_1

    :cond_2
    move v3, v6

    :goto_1
    or-int/2addr v2, v3

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v7, "grade"

    .line 109
    invoke-interface {v3, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v7, 0x3

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    shl-int/lit8 v3, v3, 0x11

    or-int/2addr v2, v3

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v7, "framegen"

    .line 110
    invoke-interface {v3, v7, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    shl-int/lit8 v3, v3, 0x15

    or-int/2addr v2, v3

    .line 111
    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v7, "ground"

    invoke-interface {v3, v7, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    const/high16 v3, 0x1000000

    :goto_2
    or-int/2addr v2, v3

    .line 113
    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v7, "skse"

    .line 112
    invoke-interface {v3, v7, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/io/File;

    .line 113
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/tj/skyrim/Skse;->installed(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/high16 v0, 0x10000

    goto :goto_3

    :cond_4
    move v0, v1

    :goto_3
    or-int/2addr v0, v2

    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    sget-object v3, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    array-length v3, v3

    sub-int/2addr v3, v5

    iget-object v7, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    .line 114
    const-string v8, "fpscap"

    invoke-interface {v7, v8, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget v2, v2, v3

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    .line 115
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {v2, v8, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_5

    const/high16 v2, 0x80000

    goto :goto_4

    :cond_5
    move v2, v1

    :goto_4
    or-int/2addr v0, v2

    .line 117
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->pacing:[I

    if-eqz v2, :cond_6

    aget v2, v2, v4

    const/16 v3, 0x73

    if-lt v2, v3, :cond_6

    const/high16 v2, 0x100000

    goto :goto_5

    :cond_6
    move v2, v1

    :goto_5
    or-int/2addr v0, v2

    .line 106
    invoke-static {p1, v0}, Lcom/tj/skyrim/Native;->init(Ljava/lang/String;I)I

    .line 119
    iget-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v0, "rsW"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v2, "rsH"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p1, v0}, Lcom/tj/skyrim/Native;->renderSize(II)V

    .line 120
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->voteFrameRate()V

    .line 121
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "shadercache"

    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 123
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/tj/skyrim/Native;->setCacheDir(Ljava/lang/String;)V

    .line 124
    iget-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v0, "bbW"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v2, "bbH"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 125
    const-string v2, "touch"

    invoke-virtual {p0, v2, v1}, Lcom/tj/skyrim/SkyrimActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "fitMenus"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 124
    invoke-static {p1, v0, v3}, Lcom/tj/skyrim/Native;->menuFit(IIZ)V

    .line 126
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->logDisplay()V

    .line 127
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->logSettings()V

    .line 128
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->watchThermal()V

    .line 129
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->setupEnv()V

    .line 130
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->setupVersionLabel()V

    .line 131
    iget-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {p1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->setupTouch()V

    .line 132
    :cond_7
    invoke-static {}, Lcom/tj/skyrim/Pad;->load()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 133
    new-instance p1, Lcom/tj/skyrim/GamepadInput;

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v2, "nintendo"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-direct {p1, v0}, Lcom/tj/skyrim/GamepadInput;-><init>(Z)V

    iput-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    .line 134
    const-string p1, "input"

    invoke-virtual {p0, p1}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/input/InputManager;

    iput-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->inputs:Landroid/hardware/input/InputManager;

    :cond_8
    :goto_6
    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 795
    invoke-static {}, Lcom/tj/skyrim/Native;->surfaceClosing()V

    const/4 v0, 0x0

    .line 796
    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatRunning:Z

    .line 797
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->heatHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->heatTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 798
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->autoHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->autoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 799
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->thermal:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_0

    .line 801
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/SkyrimActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->thermal:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->removeThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 805
    :catchall_0
    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->thermal:Landroid/os/PowerManager$OnThermalStatusChangedListener;

    .line 807
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    if-eqz v0, :cond_1

    .line 809
    invoke-virtual {v0}, Landroid/app/Presentation;->dismiss()V

    .line 810
    iput-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->hudScreen:Landroid/app/Presentation;

    .line 812
    :cond_1
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onDestroy()V

    return-void
.end method

.method public onEditChanged()V
    .locals 0

    .line 779
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method public onChooseIcon(Lcom/tj/skyrim/Ctl;)V
    .locals 4
    iget-object v0, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;
    iput-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->pendingIconId:Ljava/lang/String;
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V
    const-string v2, "android.intent.action.OPEN_DOCUMENT"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "image/*"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "android.intent.category.OPENABLE"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v2, 0x41
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v2, 0x58
    invoke-virtual {p0, v1, v2}, Lcom/tj/skyrim/SkyrimActivity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method public onResetIcon(Lcom/tj/skyrim/Ctl;)V
    .locals 4
    iget-object v0, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "custom_icon_"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "touch"
    const/4 v2, 0x0
    invoke-virtual {p0, v1, v2}, Lcom/tj/skyrim/SkyrimActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;
    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->refreshCustomIcons()V
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8
    invoke-super {p0, p1, p2, p3}, Lorg/libsdl/app/SDLActivity;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x58
    if-ne p1, v0, :custom_icon_result_done
    const/4 v0, -0x1
    if-ne p2, v0, :custom_icon_result_done
    if-eqz p3, :custom_icon_result_done
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :custom_icon_result_done
    :try_start_sdl_icon_permission
    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I
    move-result v1
    and-int/lit8 v1, v1, 0x1
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_sdl_icon_permission
    .catch Ljava/lang/Exception; {:try_start_sdl_icon_permission .. :try_end_sdl_icon_permission} :sdl_icon_permission_failed
    goto :sdl_icon_permission_done
    :sdl_icon_permission_failed
    move-exception v1
    :sdl_icon_permission_done
    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->pendingIconId:Ljava/lang/String;
    if-eqz v1, :custom_icon_result_done
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "custom_icon_"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "touch"
    const/4 v5, 0x0
    invoke-virtual {p0, v4, v5}, Lcom/tj/skyrim/SkyrimActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v4, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;
    invoke-virtual {v4}, Lcom/tj/skyrim/TouchOverlay;->refreshCustomIcons()V
    :custom_icon_result_done
    return-void
.end method

.method public onEditDone()V
    .locals 2

    .line 784
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {v0}, Lcom/tj/skyrim/EditBar;->hide()V

    .line 785
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 786
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchConfig;->save()V

    return-void
.end method

.method public onEditLayout()V
    .locals 2

    .line 755
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 756
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {p0}, Lcom/tj/skyrim/EditBar;->show()V

    return-void
.end method

.method public onEditSelection(Lcom/tj/skyrim/Ctl;)V
    .locals 0

    .line 736
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->editBar:Lcom/tj/skyrim/EditBar;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/tj/skyrim/EditBar;->bind(Lcom/tj/skyrim/Ctl;)V

    :cond_0
    return-void
.end method

.method public onKeyboard()V
    .locals 0

    .line 768
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->toggleKeyboard()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    const/4 v0, 0x0

    .line 608
    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->resumedNow:Z

    .line 609
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->windowState()V

    .line 610
    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputActive:Z

    .line 611
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputs:Landroid/hardware/input/InputManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 612
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/tj/skyrim/GamepadInput;->reset()V

    .line 613
    :cond_1
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    if-eqz v0, :cond_2

    .line 614
    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->logStats()V

    .line 615
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setSuspended(Z)V

    .line 616
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->detachListeners()V

    .line 617
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v0}, Lcom/tj/skyrim/LookEngine;->stop()V

    .line 618
    invoke-static {}, Lcom/tj/skyrim/Pad;->release()V

    .line 619
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->save()V

    .line 621
    :cond_2
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onPause()V

    .line 622
    invoke-static {}, Lcom/tj/skyrim/Native;->pipeCacheSave()V

    .line 623
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->driverSessionPause()V

    return-void
.end method

.method public onResetLayout()V
    .locals 1

    .line 761
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->resetLayout()V

    .line 762
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->refreshControls()V

    .line 763
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->clearLatches()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 592
    invoke-static {}, Lcom/tj/skyrim/Native;->pipeCacheResume()V

    const/4 v0, 0x1

    .line 593
    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->resumedNow:Z

    .line 594
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->windowState()V

    .line 595
    invoke-super {p0}, Lorg/libsdl/app/SDLActivity;->onResume()V

    .line 596
    iput-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputActive:Z

    .line 597
    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->driverSessionResume()V

    .line 598
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->inputs:Landroid/hardware/input/InputManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 599
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 600
    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setSuspended(Z)V

    .line 601
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->attachListeners()V

    .line 602
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {p0}, Lcom/tj/skyrim/LookEngine;->start()V

    :cond_1
    return-void
.end method

.method public onSettingsChanged()V
    .locals 4

    .line 742
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    if-nez v0, :cond_0

    return-void

    .line 743
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v1, "fps"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v3, v3, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v3, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v3, v3, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 744
    :cond_1
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v1, v1, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setShowFps(Z)V

    .line 745
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v1, "bbW"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "bbH"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v2, v2, Lcom/tj/skyrim/TouchConfig;->fitMenus:Z

    invoke-static {v0, v1, v2}, Lcom/tj/skyrim/Native;->menuFit(IIZ)V

    .line 746
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->refreshControls()V

    .line 747
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->requestLayout()V

    .line 748
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v0}, Lcom/tj/skyrim/LookEngine;->updateGyro()V

    .line 749
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v0}, Lcom/tj/skyrim/LookEngine;->applyConfig()V

    .line 750
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->pushPad()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 4

    const-string v0, "window: focus "

    if-nez p1, :cond_0

    .line 555
    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->gamepad:Lcom/tj/skyrim/GamepadInput;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/tj/skyrim/GamepadInput;->reset()V

    .line 558
    :cond_0
    iget v1, p0, Lcom/tj/skyrim/SkyrimActivity;->focusNotes:I

    const/16 v2, 0x28

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    add-int/2addr v1, v3

    .line 559
    iput v1, p0, Lcom/tj/skyrim/SkyrimActivity;->focusNotes:I

    if-eqz p1, :cond_1

    .line 561
    :try_start_0
    const-string v1, "back"

    goto :goto_0

    :cond_1
    const-string v1, "lost (a system panel or another app is on top)"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    :catchall_0
    :cond_2
    invoke-super {p0, p1}, Lorg/libsdl/app/SDLActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_4

    .line 568
    iget-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->surfaceOk:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/tj/skyrim/SkyrimActivity;->resumedNow:Z

    if-nez v0, :cond_4

    :cond_3
    iput-boolean v3, p0, Lcom/tj/skyrim/SkyrimActivity;->surfaceOk:Z

    iput-boolean v3, p0, Lcom/tj/skyrim/SkyrimActivity;->resumedNow:Z

    invoke-direct {p0}, Lcom/tj/skyrim/SkyrimActivity;->windowState()V

    :cond_4
    if-eqz p1, :cond_6

    .line 569
    iget-object p1, p0, Lcom/tj/skyrim/SkyrimActivity;->pacing:[I

    if-nez p1, :cond_5

    goto :goto_1

    .line 570
    :cond_5
    iget-boolean p1, p0, Lcom/tj/skyrim/SkyrimActivity;->modeChecked:Z

    xor-int/2addr p1, v3

    .line 571
    iput-boolean v3, p0, Lcom/tj/skyrim/SkyrimActivity;->modeChecked:Z

    .line 573
    :try_start_1
    invoke-virtual {p0}, Lcom/tj/skyrim/SkyrimActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 574
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/tj/skyrim/SkyrimActivity$5;

    invoke-direct {v2, p0, v0, p1}, Lcom/tj/skyrim/SkyrimActivity$5;-><init>(Lcom/tj/skyrim/SkyrimActivity;Landroid/view/Display;Z)V

    const-wide/16 p0, 0x5dc

    invoke-virtual {v1, v2, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_6
    :goto_1
    return-void
.end method

.method public openSettings()V
    .locals 0

    .line 708
    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->panel:Lcom/tj/skyrim/SettingsPanel;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/tj/skyrim/SettingsPanel;->open()V

    :cond_0
    return-void
.end method

.method public toggleKeyboard()V
    .locals 12

    .line 715
    :try_start_0
    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->getWidth()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 716
    :goto_0
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result v2

    if-lez v2, :cond_1

    iget-object v1, p0, Lcom/tj/skyrim/SkyrimActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v1}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 717
    :cond_1
    iget-object v2, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "bbW"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    iget-object p0, p0, Lcom/tj/skyrim/SkyrimActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "bbH"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    if-lez v4, :cond_3

    cmpl-float v3, p0, v3

    if-lez v3, :cond_3

    mul-float v3, v2, v1

    mul-float v4, v0, p0

    cmpl-float v5, v3, v4

    if-lez v5, :cond_2

    div-float/2addr v4, v2

    move v3, v0

    goto :goto_1

    :cond_2
    div-float/2addr v3, p0

    move v4, v1

    :goto_1
    sub-float p0, v0, v3

    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float p0, p0, v2

    if-gtz p0, :cond_4

    sub-float p0, v1, v4

    cmpg-float p0, p0, v2

    if-gtz p0, :cond_4

    :cond_3
    move v3, v0

    move v4, v1

    :cond_4
    sub-float p0, v0, v3

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p0, v2

    sub-float v5, v1, v4

    mul-float/2addr v5, v2

    mul-float/2addr v3, v2

    add-float/2addr p0, v3

    div-float v9, p0, v0

    const p0, 0x3d8f5c29    # 0.07f

    mul-float/2addr v4, p0

    add-float/2addr v5, v4

    div-float v10, v5, v1

    const/4 v8, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/16 v6, 0x1092

    const/16 v7, 0x4d

    .line 727
    invoke-static/range {v6 .. v11}, Lcom/tj/skyrim/SkyrimActivity;->onNativeTouch(IIIFFF)V

    const/4 v8, 0x1

    const/4 v11, 0x0

    const/16 v6, 0x1092

    const/16 v7, 0x4d

    .line 728
    invoke-static/range {v6 .. v11}, Lcom/tj/skyrim/SkyrimActivity;->onNativeTouch(IIIFFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
