.class public Lcom/tj/skyrim/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# static fields
.field private static final AA:[Ljava/lang/String;

.field private static final AA_V:[I

.field private static final ANISO:[Ljava/lang/String;

.field private static final ANISO_V:[I

.field private static final ASPECTS:[Ljava/lang/String;

.field private static final ASPECT_V:[[I

.field static final AUTOSAVE:[Ljava/lang/String;

.field static final AUTOSAVE_V:[Ljava/lang/String;

.field private static final AUTO_TAG:Ljava/lang/String; = "\u0000auto"

.field private static final BLUR:[Ljava/lang/String;

.field private static final DECALS:[Ljava/lang/String;

.field private static final DECALS_V:[I

.field private static final FADE:[Ljava/lang/String;

.field private static final FADE_V:[Ljava/lang/String;

.field static final FPS:[Ljava/lang/String;

.field static final FPS_SMART:I = 0x4

.field static final FPS_V:[I

.field static final FRAMEGEN_AUTO:I = 0x4

.field static final FRAMEGEN_OPTS:[Ljava/lang/String;

.field private static final GRADES:[Ljava/lang/String;

.field private static final MODE_HEIGHTS:[I

.field private static final NON_GRAPHICS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PRESETS:[Ljava/lang/String;

.field private static final PRESET_FILES:[Ljava/lang/String;

.field static final PRESET_OPT:I = 0x4

.field static final PRODUCT:Ljava/lang/String; = "TESV LE"

.field static final PROJECT:Ljava/lang/String; = ""

.field private static final REQ_APK:I = 0x3

.field private static final REQ_DRIVER:I = 0x4

.field private static final REQ_FOLDER:I = 0x1

.field private static final REQ_MOD:I = 0x5

.field private static final REQ_PERM:I = 0x2

.field private static final REQ_SKSE:I = 0x6

.field static final RSCALE_MIN:I = 0x32

.field private static final SETTINGS_VERSION:I = 0xc

.field private static final SHADOW:[Ljava/lang/String;

.field private static final SHADOW_V:[I

.field private static final SHA_TESV_STEAM:Ljava/lang/String; = "f39aecebf6e332616c4c518617073f6e8250e0f8"

.field private static final TEXQ:[Ljava/lang/String;

.field private static final TEXQ_V:[I


# instance fields
.field private allFilesButton:Landroid/widget/Button;

.field private askedAllFiles:Z

.field private final checks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/CheckBox;",
            ">;"
        }
    .end annotation
.end field

.field private contentSection:Landroid/view/View;

.field private controlsSection:Landroid/view/View;

.field private currentNordicPage:Ljava/lang/String;

.field private driverGroup:Landroid/widget/RadioGroup;

.field private driverSection:Landroid/view/View;

.field private driverStatus:Landroid/widget/TextView;

.field private engineStatus:Landroid/widget/TextView;

.field private fgNote:Landroid/widget/TextView;

.field private folderStatus:Landroid/widget/TextView;

.field private folderText:Landroid/widget/TextView;

.field private graphicsSection:Landroid/view/View;

.field private volatile importing:Z

.field private installModButton:Landroid/widget/Button;

.field private legacySettingsView:Landroid/widget/ScrollView;

.field private modsSummary:Landroid/widget/TextView;

.field private final nordicSettings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private pacingNote:Landroid/widget/TextView;

.field private pendingPick:Z

.field private pendingPlay:Z

.field private phoneStatus:Landroid/widget/TextView;

.field private playButton:Landroid/widget/Button;

.field private prefs:Landroid/content/SharedPreferences;

.field private presetNote:Landroid/widget/TextView;

.field private rscaleLabel:Landroid/widget/TextView;

.field private skseSection:Landroid/view/View;

.field private skseStatus:Landroid/widget/TextView;

.field private final spinners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/Spinner;",
            ">;"
        }
    .end annotation
.end field

.field private final touchQuickChecks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/CheckBox;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 70
    const-string v0, "Auto (recommended)"

    const-string v1, "Off"

    const-string v2, "2x"

    const-string v3, "3x"

    const-string v4, "4x"

    filled-new-array {v1, v2, v3, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->FRAMEGEN_OPTS:[Ljava/lang/String;

    .line 79
    const-string v0, "Optimised Ultra (recommended)"

    const-string v3, "Low"

    const-string v5, "Medium"

    const-string v6, "High"

    const-string v7, "Ultra"

    filled-new-array {v3, v5, v6, v7, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->PRESETS:[Ljava/lang/String;

    .line 80
    const-string v0, "high.ini"

    const-string v8, "VeryHigh.ini"

    const-string v9, "low.ini"

    const-string v10, "medium.ini"

    filled-new-array {v9, v10, v0, v8, v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->PRESET_FILES:[Ljava/lang/String;

    const/16 v0, 0x11

    .line 82
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->MODE_HEIGHTS:[I

    .line 83
    const-string v0, "21:9"

    const-string v8, "Full screen (match display)"

    const-string v9, "16:9"

    const-string v10, "16:10"

    const-string v11, "4:3"

    filled-new-array {v9, v10, v11, v0, v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->ASPECTS:[Ljava/lang/String;

    const/16 v0, 0x10

    const/16 v8, 0x9

    .line 84
    filled-new-array {v0, v8}, [I

    move-result-object v9

    const/16 v10, 0xa

    filled-new-array {v0, v10}, [I

    move-result-object v10

    const/4 v11, 0x3

    const/4 v12, 0x4

    filled-new-array {v12, v11}, [I

    move-result-object v11

    const/16 v13, 0x15

    filled-new-array {v13, v8}, [I

    move-result-object v8

    const/4 v13, 0x0

    filled-new-array {v13, v13}, [I

    move-result-object v14

    filled-new-array {v9, v10, v11, v8, v14}, [[I

    move-result-object v8

    sput-object v8, Lcom/tj/skyrim/LauncherActivity;->ASPECT_V:[[I

    .line 85
    const-string v8, "8x"

    filled-new-array {v1, v2, v4, v8}, [Ljava/lang/String;

    move-result-object v9

    sput-object v9, Lcom/tj/skyrim/LauncherActivity;->AA:[Ljava/lang/String;

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/16 v11, 0x8

    .line 86
    filled-new-array {v9, v10, v12, v11}, [I

    move-result-object v14

    sput-object v14, Lcom/tj/skyrim/LauncherActivity;->AA_V:[I

    .line 87
    const-string v14, "16x"

    filled-new-array {v1, v2, v4, v8, v14}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/tj/skyrim/LauncherActivity;->ANISO:[Ljava/lang/String;

    .line 88
    filled-new-array {v9, v10, v12, v11, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->ANISO_V:[I

    .line 89
    filled-new-array {v3, v5, v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->TEXQ:[Ljava/lang/String;

    .line 90
    filled-new-array {v10, v9, v13}, [I

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->TEXQ_V:[I

    .line 91
    filled-new-array {v3, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->SHADOW:[Ljava/lang/String;

    const/16 v0, 0x800

    const/16 v2, 0x1000

    const/16 v4, 0x200

    const/16 v7, 0x400

    .line 92
    filled-new-array {v4, v7, v0, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->SHADOW_V:[I

    .line 93
    const-string v0, "None"

    filled-new-array {v0, v3, v5, v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->DECALS:[Ljava/lang/String;

    const/16 v0, 0xfa

    const/16 v2, 0x3e8

    const/16 v4, 0x64

    .line 94
    filled-new-array {v13, v4, v0, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->DECALS_V:[I

    .line 95
    filled-new-array {v3, v5, v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->BLUR:[Ljava/lang/String;

    .line 96
    const-string v0, "Far"

    const-string v2, "Very far"

    const-string v3, "Short"

    filled-new-array {v3, v5, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->FADE:[Ljava/lang/String;

    .line 97
    const-string v0, "Cinematic (recommended)"

    const-string v2, "Vivid"

    const-string v3, "Natural"

    filled-new-array {v1, v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->GRADES:[Ljava/lang/String;

    .line 98
    const-string v0, "6.5"

    const-string v1, "9.0"

    const-string v2, "2.5"

    const-string v3, "4.5"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->FADE_V:[Ljava/lang/String;

    .line 100
    const-string v0, "Every 5 minutes"

    const-string v1, "Every 3 minutes"

    const-string v2, "Every 15 minutes (the game\'s default)"

    const-string v3, "Every 10 minutes"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->AUTOSAVE:[Ljava/lang/String;

    .line 101
    const-string v0, "5.0000"

    const-string v1, "3.0000"

    const-string v2, "15.0000"

    const-string v3, "10.0000"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->AUTOSAVE_V:[Ljava/lang/String;

    .line 102
    const-string v0, "60 fps (recommended): up to 60, never held lower"

    const-string v1, "Smart: 60, else an even 40 or 30 (smoothest pacing, but often shows 30); steps down before the phone gets hot"

    const-string v2, "Off: vsync only, like the original port"

    const-string v3, "30 fps (coolest)"

    const-string v4, "40 fps (cooler)"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->FPS:[Ljava/lang/String;

    const/16 v0, 0x28

    const/16 v1, 0x3c

    const/16 v2, 0x1e

    .line 105
    filled-new-array {v13, v2, v0, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    .line 2600
    new-instance v0, Ljava/util/HashSet;

    const-string v10, "bethesda.net"

    const-string v11, "audio"

    const-string v1, "interface"

    const-string v2, "controls"

    const-string v3, "gameplay"

    const-string v4, "audiomenu"

    const-string v5, "general"

    const-string v6, "launcher"

    const-string v7, "main"

    const-string v8, "savegame"

    const-string v9, "papyrus"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/tj/skyrim/LauncherActivity;->NON_GRAPHICS:Ljava/util/Set;

    return-void

    :array_0
    .array-data 4
        0x5a0
        0x4ec
        0x438
        0x384
        0x2d0
        0x288
        0x240
        0x21c
        0x1e0
        0x1b0
        0x168
        0x120
        0x10e
        0xd8
        0xb4
        0x90
        0x6c
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 122
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    .line 123
    const-string v0, "HOME"

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->currentNordicPage:Ljava/lang/String;

    .line 129
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    .line 130
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    .line 131
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->touchQuickChecks:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/tj/skyrim/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->engineStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->engineMsg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/tj/skyrim/LauncherActivity;)Ljava/io/File;
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Ljava/io/File;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshDrivers()V

    return-void
.end method

.method static synthetic access$1300(Lcom/tj/skyrim/LauncherActivity;I)[[I
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->modes(I)[[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400([[I)[Ljava/lang/String;
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->modeNames([[I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/tj/skyrim/LauncherActivity;[[I)I
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->defaultMode([[I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshRscaleLabel()V

    return-void
.end method

.method static synthetic access$1700(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshFgNote()V

    return-void
.end method

.method static synthetic access$1800(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->showMods()V

    return-void
.end method

.method static synthetic access$1900(Lcom/tj/skyrim/LauncherActivity;)Ljava/io/File;
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2000(Lcom/tj/skyrim/LauncherActivity;)Z
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasAllFiles()Z

    move-result p0

    return p0
.end method

.method static synthetic access$202(Lcom/tj/skyrim/LauncherActivity;Z)Z
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->importing:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/tj/skyrim/LauncherActivity;I)I
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshPacingNote()V

    return-void
.end method

.method static synthetic access$2300(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->shareLogs()V

    return-void
.end method

.method static synthetic access$2400(Lcom/tj/skyrim/LauncherActivity;I)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->applyPreset(I)V

    return-void
.end method

.method static synthetic access$2500(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->play()V

    return-void
.end method

.method static synthetic access$2600(Lcom/tj/skyrim/LauncherActivity;)Landroid/widget/Button;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->installModButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->showNordicSection(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/tj/skyrim/LauncherActivity;->removeModRun(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/tj/skyrim/LauncherActivity;Ljava/util/Set;)Ljava/util/List;
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->modOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->showNordicHome()V

    return-void
.end method

.method static synthetic access$3000(Lcom/tj/skyrim/LauncherActivity;Ljava/util/List;Ljava/util/Set;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/tj/skyrim/LauncherActivity;->saveMods(Ljava/util/List;Ljava/util/Set;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshModsSummary()V

    return-void
.end method

.method static synthetic access$3200(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->removeModPick(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/tj/skyrim/LauncherActivity;)Ljava/util/List;
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->modsOn()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3400(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Ljava/util/List;Z)V
    .locals 0

    .line 58
    invoke-direct/range {p0 .. p6}, Lcom/tj/skyrim/LauncherActivity;->runModInstall(Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Ljava/util/List;Z)V

    return-void
.end method

.method static synthetic access$3500(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->ruleHint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Lcom/tj/skyrim/ModInstaller$Choices;ILjava/util/ArrayList;Ljava/util/Set;)V
    .locals 0

    .line 58
    invoke-direct/range {p0 .. p8}, Lcom/tj/skyrim/LauncherActivity;->showModStep(Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Lcom/tj/skyrim/ModInstaller$Choices;ILjava/util/ArrayList;Ljava/util/Set;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/tj/skyrim/ModInstaller$Choices;I)I
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->nextVisibleStep(Lcom/tj/skyrim/ModInstaller$Choices;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$3800(Lcom/tj/skyrim/LauncherActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->tickInstalledPlugins(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3900(Ljava/util/List;)Ljava/lang/String;
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/tj/skyrim/LauncherActivity;)Z
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasStorage()Z

    move-result p0

    return p0
.end method

.method static synthetic access$4000(Lcom/tj/skyrim/LauncherActivity;)Ljava/util/Map;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$4100(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshDriverStatus()V

    return-void
.end method

.method static synthetic access$4300(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->requestAllFiles()V

    return-void
.end method

.method static synthetic access$502(Lcom/tj/skyrim/LauncherActivity;Z)Z
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->pendingPick:Z

    return p1
.end method

.method static synthetic access$600(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->requestStorage()V

    return-void
.end method

.method static synthetic access$700(Lcom/tj/skyrim/LauncherActivity;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->openPicker()V

    return-void
.end method

.method static synthetic access$800(Lcom/tj/skyrim/LauncherActivity;Z)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->promptAllFiles(Z)V

    return-void
.end method

.method static synthetic access$900(Lcom/tj/skyrim/LauncherActivity;)Landroid/content/SharedPreferences;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private applyImmersive()V
    .locals 1

    .line 968
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private applyPreset(I)V
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 1005
    filled-new-array {v0, v0, v1, v1, v1}, [I

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x3

    .line 1006
    filled-new-array {v3, v0, v1, v4, v1}, [I

    move-result-object v5

    .line 1007
    filled-new-array {v3, v0, v1, v4, v4}, [I

    move-result-object v6

    .line 1008
    filled-new-array {v3, v0, v1, v1, v1}, [I

    move-result-object v7

    .line 1009
    filled-new-array {v3, v0, v1, v4, v1}, [I

    move-result-object v8

    .line 1010
    filled-new-array {v3, v3, v1, v4, v3}, [I

    move-result-object v9

    const/4 v10, 0x4

    .line 1011
    filled-new-array {v3, v1, v4, v10, v4}, [I

    move-result-object v1

    const/4 v4, 0x5

    .line 1012
    new-array v4, v4, [Z

    fill-array-data v4, :array_0

    .line 1013
    iget-object v10, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v11, "texq"

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/widget/Spinner;

    aget v2, v2, p1

    invoke-virtual {v10, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1014
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v10, "shadow"

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    aget v5, v5, p1

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1015
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v5, "decals"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    aget v5, v6, p1

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1016
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v5, "blur"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    aget v5, v7, p1

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1017
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v5, "fade"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    aget v5, v8, p1

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1018
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v5, "aa"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    aget v5, v9, p1

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1019
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v5, "aniso"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    aget v1, v1, p1

    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1020
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v2, "fxaa"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    aget-boolean v2, v4, p1

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/16 v1, 0x384

    const/16 v2, 0x438

    const/16 v4, 0x21c

    const/16 v5, 0x2d0

    .line 1022
    filled-new-array {v4, v5, v1, v2, v2}, [I

    move-result-object v1

    .line 1023
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v4, "res"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    if-eqz v2, :cond_2

    .line 1025
    const-string v4, "aspect"

    invoke-direct {p0, v4}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/tj/skyrim/LauncherActivity;->modes(I)[[I

    move-result-object p0

    .line 1026
    array-length v4, p0

    sub-int/2addr v4, v0

    .line 1027
    :goto_0
    array-length v5, p0

    if-ge v3, v5, :cond_1

    .line 1028
    aget-object v5, p0, v3

    aget v5, v5, v0

    aget v6, v1, p1

    if-gt v5, v6, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1030
    :cond_1
    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_2
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method private autoDriver(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 2113
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->settleLastSession(Ljava/io/File;)V

    .line 2114
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driverCandidates()Ljava/util/List;

    move-result-object p1

    .line 2115
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->driverStats(Ljava/util/List;)Ljava/util/Map;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/tj/skyrim/DriverPick;->choose(Ljava/util/List;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2117
    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method private buildUi()V
    .locals 14

    .line 541
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x18

    const/16 v2, 0x16

    const/16 v3, 0x14

    .line 542
    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 543
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 544
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 545
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v5

    const/16 v11, 0x10

    invoke-direct {p0, v11}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v1

    invoke-virtual {v6, v5, v7, v8, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 546
    invoke-virtual {v0, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 547
    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->legacySettingsView:Landroid/widget/ScrollView;

    .line 548
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 549
    const-string v5, "\u2190  Return to TESV LE"

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 550
    new-instance v5, Lcom/tj/skyrim/LauncherActivity$4;

    invoke-direct {v5, p0}, Lcom/tj/skyrim/LauncherActivity$4;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 553
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 554
    const-string v1, "TESV LE"

    invoke-direct {p0, v6, v1, v2, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 555
    const-string v1, ""

    const/16 v2, 0xe

    const/4 v12, 0x0

    invoke-direct {p0, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 556
    const-string v1, ""

    invoke-direct {p0, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->phoneStatus:Landroid/widget/TextView;

    const/16 v7, 0xaa

    const/16 v8, 0x5a

    const/16 v9, 0xf0

    .line 557
    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshPhoneStatus()V

    .line 559
    const-string v5, "Game folder"

    invoke-direct {p0, v6, v5, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 560
    invoke-direct {p0, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->folderText:Landroid/widget/TextView;

    .line 561
    invoke-direct {p0, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->folderStatus:Landroid/widget/TextView;

    .line 562
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 563
    const-string v7, "Choose Skyrim folder"

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 564
    new-instance v7, Lcom/tj/skyrim/LauncherActivity$5;

    invoke-direct {v7, p0}, Lcom/tj/skyrim/LauncherActivity$5;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 575
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 577
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 578
    iput-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->allFilesButton:Landroid/widget/Button;

    .line 579
    const-string v7, "Allow full file access (SD card / external storage)"

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 580
    new-instance v7, Lcom/tj/skyrim/LauncherActivity$6;

    invoke-direct {v7, p0}, Lcom/tj/skyrim/LauncherActivity$6;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 586
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasAllFiles()Z

    move-result v7

    const/16 v13, 0x8

    if-eqz v7, :cond_0

    move v7, v13

    goto :goto_0

    :cond_0
    move v7, v12

    :goto_0
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 587
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 589
    const-string v5, "Game engine"

    invoke-direct {p0, v6, v5, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 590
    invoke-direct {p0, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->engineStatus:Landroid/widget/TextView;

    .line 591
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 592
    const-string v5, "Select original APK"

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 593
    new-instance v5, Lcom/tj/skyrim/LauncherActivity$7;

    invoke-direct {v5, p0}, Lcom/tj/skyrim/LauncherActivity$7;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 602
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->bundled(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 604
    :cond_1
    const-string v2, "GPU driver"

    invoke-direct {p0, v6, v2, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->driverSection:Landroid/view/View;

    .line 605
    new-instance v2, Landroid/widget/RadioGroup;

    invoke-direct {v2, p0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    .line 606
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0xd

    .line 607
    invoke-direct {p0, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->driverStatus:Landroid/widget/TextView;

    .line 608
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 609
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 610
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 611
    const-string v8, "Install driver zip"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 612
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$8;

    invoke-direct {v8, p0}, Lcom/tj/skyrim/LauncherActivity$8;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 622
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 623
    const-string v9, "Remove selected"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 624
    new-instance v9, Lcom/tj/skyrim/LauncherActivity$9;

    invoke-direct {v9, p0}, Lcom/tj/skyrim/LauncherActivity$9;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 634
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 635
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 636
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 637
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshDrivers()V

    .line 639
    const-string v5, "Graphics"

    invoke-direct {p0, v6, v5, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->graphicsSection:Landroid/view/View;

    .line 640
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->PRESETS:[Ljava/lang/String;

    const/4 v10, 0x1

    const-string v7, "preset"

    const-string v8, "Detail preset"

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object p0

    .line 641
    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v5, Lcom/tj/skyrim/LauncherActivity;->presetNote:Landroid/widget/TextView;

    .line 642
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 643
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->ASPECTS:[Ljava/lang/String;

    const/4 v10, 0x4

    const-string v7, "aspect"

    const-string v8, "Aspect ratio"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object v13

    .line 644
    invoke-virtual {v13}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v7

    invoke-direct {v5, v7}, Lcom/tj/skyrim/LauncherActivity;->modes(I)[[I

    move-result-object v7

    .line 645
    invoke-static {v7}, Lcom/tj/skyrim/LauncherActivity;->modeNames([[I)[Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v7}, Lcom/tj/skyrim/LauncherActivity;->defaultMode([[I)I

    move-result v10

    const-string v7, "res"

    const-string v8, "Render resolution"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object v7

    .line 646
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$10;

    invoke-direct {v8, v5, v7}, Lcom/tj/skyrim/LauncherActivity$10;-><init>(Lcom/tj/skyrim/LauncherActivity;Landroid/widget/Spinner;)V

    invoke-virtual {v13, v8}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 672
    iget-object v8, v5, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v9, "aspectShown"

    invoke-virtual {v13}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v10

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 673
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$11;

    invoke-direct {v8, v5}, Lcom/tj/skyrim/LauncherActivity$11;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 683
    invoke-direct {v5, v6}, Lcom/tj/skyrim/LauncherActivity;->renderScaleRow(Landroid/widget/LinearLayout;)V

    .line 684
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->AA:[Ljava/lang/String;

    const/4 v10, 0x0

    const-string v7, "aa"

    const-string v8, "Antialiasing (MSAA)"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 685
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->ANISO:[Ljava/lang/String;

    const/4 v10, 0x2

    const-string v7, "aniso"

    const-string v8, "Anisotropic filtering"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 686
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->TEXQ:[Ljava/lang/String;

    const/4 v10, 0x1

    const-string v7, "texq"

    const-string v8, "Texture quality"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 687
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->SHADOW:[Ljava/lang/String;

    const-string v7, "shadow"

    const-string v8, "Shadow detail"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 688
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->DECALS:[Ljava/lang/String;

    const-string v7, "decals"

    const-string v8, "Decal quantity"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 689
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->BLUR:[Ljava/lang/String;

    const-string v7, "blur"

    const-string v8, "Radial blur quality"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 690
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->FADE:[Ljava/lang/String;

    const-string v7, "fade"

    const-string v8, "Object fade distance"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 691
    const-string v7, "fxaa"

    const-string v8, "FXAA (cheap edge smoothing)"

    invoke-direct {v5, v6, v7, v8, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 692
    const-string v7, "dof"

    const-string v8, "Depth of field (off by default: with it on, deep water turns into a solid green screen on phones)"

    invoke-direct {v5, v6, v7, v8, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 693
    const-string v7, "cpusaver"

    const-string v8, "CPU saver: fewer distant objects, shorter shadows and grass, fewer particles (big FPS gain when the phone is CPU-limited or hot; off by default)"

    invoke-direct {v5, v6, v7, v8, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 694
    const-string v7, "sharpen3"

    const-string v8, "Sharp upscaling (AMD CAS sharpening on the final image: crisper picture at the same FPS, so a lower render resolution looks as sharp; on by default)"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 695
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->GRADES:[Ljava/lang/String;

    const/4 v10, 0x2

    const-string v7, "grade"

    const-string v8, "Cinematic colour (ENB-style look on the final image: vibrance, filmic contrast, warm highlights and cool shadows; blacks, whites and mid-grey untouched; no FPS cost)"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 696
    const-string v7, "smartscale2"

    const-string v8, "Smart render scale (with Sharp upscaling on: renders at the next lower resolution from this list when it keeps at least 80% of the lines; sharpening restores the detail, less GPU heat; off by default)"

    invoke-direct {v5, v6, v7, v8, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 697
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->FRAMEGEN_OPTS:[Ljava/lang/String;

    .line 698
    invoke-direct {v5}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v7

    invoke-static {v7}, Lcom/tj/skyrim/LauncherActivity;->findLosslessDll(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_2

    const/4 v7, 0x4

    move v10, v7

    goto :goto_1

    :cond_2
    move v10, v12

    .line 697
    :goto_1
    const-string v7, "framegen"

    const-string v8, "Frame generation (Lossless Scaling, your own Lossless.dll - the same file as Witcher 3 Native). The game is held at a steady rate the GPU can keep and every frame lands on an even refresh: Auto at 120 Hz shows 40 fps x3, 30 x4, 24 x5 or 20 x6 = 120; the FPS counter shows real + generated frames. Adds a little input lag"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object v7

    .line 699
    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v5, Lcom/tj/skyrim/LauncherActivity;->fgNote:Landroid/widget/TextView;

    .line 700
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$12;

    invoke-direct {v8, v5}, Lcom/tj/skyrim/LauncherActivity$12;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 710
    const-string v7, "mapfix"

    const-string v8, "Black world map fix (on by default: shaders use D3D\'s NaN rules, so the world map can\'t turn black; every other pixel is unchanged)"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 711
    const-string v7, "ground"

    const-string v8, "Faster ground (on by default, Turnip driver: the ground\'s texture layers whose blend weight is 0 are not sampled - most ground uses 1-3 of its 6 layers; the same picture, less GPU work. Untick if the ground ever looks wrong)"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 712
    const-string v7, "noshadows"

    const-string v8, "No shadows (big GPU saving, flatter look; off by default; unticking brings your shadows back)"

    invoke-direct {v5, v6, v7, v8, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 714
    const-string v7, "Content"

    invoke-direct {v5, v6, v7, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v5, Lcom/tj/skyrim/LauncherActivity;->contentSection:Landroid/view/View;

    .line 715
    const-string v7, "dlc"

    const-string v8, "DLC: load Dawnguard, Hearthfire and Dragonborn when their files are in Data (keep it the same for a whole playthrough: saves made with DLC need it)"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 716
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 717
    const-string v8, "Mods (.esp / .esm plugins)"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 718
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$13;

    invoke-direct {v8, v5}, Lcom/tj/skyrim/LauncherActivity$13;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 724
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 725
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 726
    iput-object v7, v5, Lcom/tj/skyrim/LauncherActivity;->installModButton:Landroid/widget/Button;

    .line 727
    const-string v8, "Install a mod (pick its extracted folder)"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 728
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$14;

    invoke-direct {v8, v5}, Lcom/tj/skyrim/LauncherActivity$14;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 743
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 744
    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v5, Lcom/tj/skyrim/LauncherActivity;->modsSummary:Landroid/widget/TextView;

    .line 745
    const-string v7, "Texture and mesh mods need no list: copy their textures and meshes folders into Data. Plugins (.esp/.esm) are turned on here. Mods that need SKSE (SkyUI, RaceMenu...) work once SKSE is installed: Mods > SKSE."

    invoke-direct {v5, v6, v7, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 747
    const-string v7, "SKSE (Skyrim Script Extender)"

    invoke-direct {v5, v6, v7, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v5, Lcom/tj/skyrim/LauncherActivity;->skseSection:Landroid/view/View;

    .line 748
    const-string v7, "skse"

    const-string v8, "Run SKSE and its plugins (Data/SKSE/Plugins) when SKSE is installed"

    invoke-direct {v5, v6, v7, v8, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 749
    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v5, Lcom/tj/skyrim/LauncherActivity;->skseStatus:Landroid/widget/TextView;

    .line 750
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 751
    const-string v8, "Install SKSE (pick the extracted skse_1_07_03 folder)"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 752
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$15;

    invoke-direct {v8, v5}, Lcom/tj/skyrim/LauncherActivity$15;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 763
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 765
    const-string v8, "SKSE plugins and log"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 766
    new-instance v8, Lcom/tj/skyrim/LauncherActivity$16;

    invoke-direct {v8, v5}, Lcom/tj/skyrim/LauncherActivity$16;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 786
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    const-string v7, "SKSE runs your own unmodified SKSE 1.7.3 files (as on PC). SKSE plugins must be the 32-bit Skyrim LE (Oldrim) versions; Special Edition plugins cannot work. Game functions SKSE or a plugin changes run in Skyrim+ Remastered - [Ghost Edition]\'s x86 interpreter; everything else keeps full recompiled speed."

    invoke-direct {v5, v6, v7, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 788
    invoke-direct {v5}, Lcom/tj/skyrim/LauncherActivity;->refreshSkse()V

    .line 790
    const-string v7, "Performance"

    invoke-direct {v5, v6, v7, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 791
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->FPS:[Ljava/lang/String;

    invoke-static {v5}, Lcom/tj/skyrim/LauncherActivity;->defaultFps(Landroid/content/Context;)I

    move-result v10

    const-string v7, "fpscap"

    const-string v8, "Frame rate cap"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object v7

    .line 792
    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v5, Lcom/tj/skyrim/LauncherActivity;->pacingNote:Landroid/widget/TextView;

    .line 793
    new-instance v1, Lcom/tj/skyrim/LauncherActivity$17;

    invoke-direct {v1, v5}, Lcom/tj/skyrim/LauncherActivity$17;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v7, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 803
    const-string v1, "fps"

    const-string v7, "Show FPS counter (move or resize it in game: gear, Edit layout)"

    invoke-direct {v5, v6, v1, v7, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 804
    const-string v1, "sustained"

    const-string v7, "Sustained performance mode (caps CPU/GPU clocks on phones that support it: steadier when hot, lower peak fps)"

    invoke-direct {v5, v6, v1, v7, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 805
    const-string v1, "diag"

    const-string v7, "Detailed performance log (times every buffer lock; small overhead, for bug reports only)"

    invoke-direct {v5, v6, v1, v7, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 808
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 809
    const-string v7, "Share logs (one zip in Download, ready to attach on Discord)"

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 810
    new-instance v7, Lcom/tj/skyrim/LauncherActivity$18;

    invoke-direct {v7, v5}, Lcom/tj/skyrim/LauncherActivity$18;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 814
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 816
    const-string v1, "Controls"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v5, Lcom/tj/skyrim/LauncherActivity;->controlsSection:Landroid/view/View;

    .line 817
    const-string v1, "touch"

    const-string v3, "Touch controls (swipe to look, customisable buttons)"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 818
    const-string v1, "nintendo"

    const-string v3, "Nintendo button layout for real controllers (A/B, X/Y swapped)"

    invoke-direct {v5, v6, v1, v3, v12}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 819
    const-string v1, "subs"

    const-string v3, "Dialogue subtitles"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 820
    const-string v1, "subsgen"

    const-string v3, "General subtitles (NPC chatter)"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    .line 822
    sget-object v9, Lcom/tj/skyrim/LauncherActivity;->AUTOSAVE:[Ljava/lang/String;

    const/4 v10, 0x0

    const-string v7, "autosave"

    const-string v8, "Timed autosave (Skyrim\'s own autosave timer, fAutosaveEveryXMins: a shorter time loses less progress if the phone closes the game; autosaves take the game\'s 3 autosave slots in turn)"

    invoke-direct/range {v5 .. v10}, Lcom/tj/skyrim/LauncherActivity;->spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    .line 826
    const-string v1, "Gameplay & touch behaviour"

    invoke-direct {v5, v6, v1, v11, v4}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 827
    const-string v1, "sprintJump"

    const-string v3, "Jump while sprinting (sprint pauses for the jump, then carries on)"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 828
    const-string v1, "autoSprint"

    const-string v3, "Auto-sprint when pushing past the floating stick edge"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 829
    const-string v1, "menuStick"

    const-string v3, "Menu joystick for lockpicking and item rotation"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 830
    const-string v1, "fitMenus"

    const-string v3, "Fit inventory, skills and dialogue menus to widescreen"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 831
    const-string v1, "floatingStick"

    const-string v3, "Floating joystick (appears under your left thumb)"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 832
    const-string v1, "haptics"

    const-string v3, "Vibrate when pressing touch buttons"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 833
    const-string v1, "hideWithPad"

    const-string v3, "Hide touch controls when a real controller is connected"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 834
    const-string v1, "edgeGuard"

    const-string v3, "Block Android\'s back gesture at the bottom corners"

    invoke-direct {v5, v6, v1, v3, v4}, Lcom/tj/skyrim/LauncherActivity;->touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 835
    const-string v1, "For all original settings\u2014look sensitivity, gyro, opacity, button size, layout and more\u2014tap All Touch & Look Settings above."

    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 837
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 838
    const-string v3, "Reset touch layout"

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 839
    new-instance v3, Lcom/tj/skyrim/LauncherActivity$19;

    invoke-direct {v3, v5}, Lcom/tj/skyrim/LauncherActivity$19;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 846
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 847
    const-string v1, "In game, tap the gear (top right) for look sensitivity, gyro, opacity, size and layout editing."

    invoke-direct {v5, v6, v1, v2, v12}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 849
    new-instance v1, Lcom/tj/skyrim/LauncherActivity$20;

    invoke-direct {v1, v5}, Lcom/tj/skyrim/LauncherActivity$20;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {p0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 865
    new-instance p0, Landroid/widget/Button;

    invoke-direct {p0, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 866
    iput-object p0, v5, Lcom/tj/skyrim/LauncherActivity;->playButton:Landroid/widget/Button;

    .line 867
    const-string v1, "Play"

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 868
    iget-object p0, v5, Lcom/tj/skyrim/LauncherActivity;->playButton:Landroid/widget/Button;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 869
    iget-object p0, v5, Lcom/tj/skyrim/LauncherActivity;->playButton:Landroid/widget/Button;

    new-instance v1, Lcom/tj/skyrim/LauncherActivity$21;

    invoke-direct {v1, v5}, Lcom/tj/skyrim/LauncherActivity$21;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 875
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x40

    invoke-direct {v5, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 876
    invoke-direct {v5, v11}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v1

    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 877
    iget-object v1, v5, Lcom/tj/skyrim/LauncherActivity;->playButton:Landroid/widget/Button;

    invoke-virtual {v6, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 878
    invoke-virtual {v5, v0}, Lcom/tj/skyrim/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 879
    invoke-direct {v5, v6}, Lcom/tj/skyrim/LauncherActivity;->captureSettingsSections(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private captureSettingsSections(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 886
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 887
    const-string v6, "PERFORMANCE"

    const-string v7, "GAMEPAD"

    const-string v8, "TOUCH"

    const-string v1, "SETUP"

    const-string v2, "DRIVERS"

    const-string v3, "GRAPHICS"

    const-string v4, "DLC"

    const-string v5, "SKSE"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    .line 888
    iget-object v4, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 889
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 890
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x6

    .line 891
    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x3

    invoke-direct {p0, v5}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_1

    .line 893
    :cond_1
    const-string v0, "SETUP"

    move-object v2, v0

    .line 894
    :cond_2
    :goto_2
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    const-string v5, ""

    const-string v6, "TESV LE"

    if-lez v4, :cond_e

    .line 895
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 896
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 897
    iget-object v7, p0, Lcom/tj/skyrim/LauncherActivity;->playButton:Landroid/widget/Button;

    if-eq v4, v7, :cond_2

    if-nez v4, :cond_3

    goto :goto_2

    .line 898
    :cond_3
    iget-object v7, p0, Lcom/tj/skyrim/LauncherActivity;->driverSection:Landroid/view/View;

    if-ne v4, v7, :cond_4

    const-string v2, "DRIVERS"

    goto :goto_3

    .line 899
    :cond_4
    iget-object v7, p0, Lcom/tj/skyrim/LauncherActivity;->graphicsSection:Landroid/view/View;

    if-ne v4, v7, :cond_5

    const-string v2, "GRAPHICS"

    goto :goto_3

    .line 900
    :cond_5
    iget-object v7, p0, Lcom/tj/skyrim/LauncherActivity;->contentSection:Landroid/view/View;

    if-ne v4, v7, :cond_6

    const-string v2, "DLC"

    goto :goto_3

    .line 901
    :cond_6
    iget-object v7, p0, Lcom/tj/skyrim/LauncherActivity;->skseSection:Landroid/view/View;

    if-ne v4, v7, :cond_7

    const-string v2, "SKSE"

    goto :goto_3

    .line 902
    :cond_7
    iget-object v7, p0, Lcom/tj/skyrim/LauncherActivity;->controlsSection:Landroid/view/View;

    if-ne v4, v7, :cond_8

    const-string v2, "GAMEPAD"

    goto :goto_3

    .line 903
    :cond_8
    instance-of v7, v4, Landroid/widget/TextView;

    if-eqz v7, :cond_9

    move-object v7, v4

    check-cast v7, Landroid/widget/TextView;

    .line 904
    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    const-string v8, "Performance"

    invoke-virtual {v8, v7}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_9

    const-string v2, "PERFORMANCE"

    .line 906
    :cond_9
    :goto_3
    # Split the existing Controls settings by their real function. The Nintendo
    # layout switch is the only supported gamepad mapping; touch rows stay apart.
    instance-of v7, v4, Landroid/widget/TextView;
    if-eqz v7, :capture_controls_checkbox
    move-object v9, v4
    check-cast v9, Landroid/widget/TextView;
    invoke-virtual {v9}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v9
    const-string v10, "Gameplay & touch behaviour"
    invoke-virtual {v10, v9}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v10
    if-eqz v10, :capture_controls_checkbox
    const-string v2, "TOUCH"
    goto :capture_controls_routed

    :capture_controls_checkbox
    instance-of v7, v4, Landroid/widget/CheckBox;
    if-eqz v7, :capture_controls_routed
    move-object v9, v4
    check-cast v9, Landroid/widget/CheckBox;
    invoke-virtual {v9}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;
    move-result-object v9
    const-string v10, "Touch controls (swipe to look, customisable buttons)"
    invoke-virtual {v10, v9}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v10
    if-eqz v10, :capture_not_touch_toggle
    const-string v2, "TOUCH"
    goto :capture_controls_routed

    :capture_not_touch_toggle
    const-string v10, "Nintendo button layout for real controllers (A/B, X/Y swapped)"
    invoke-virtual {v10, v9}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v10
    if-eqz v10, :capture_not_gamepad_toggle
    const-string v2, "GAMEPAD"
    goto :capture_controls_routed

    :capture_not_gamepad_toggle
    const-string v10, "Dialogue subtitles"
    invoke-virtual {v10, v9}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result v10
    if-eqz v10, :capture_controls_routed
    const-string v2, "SETUP"

    :capture_controls_routed
    instance-of v7, v4, Landroid/widget/Button;

    if-eqz v7, :cond_a

    move-object v7, v4

    check-cast v7, Landroid/widget/Button;

    .line 907
    invoke-virtual {v7}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u2190  Return"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_2

    .line 908
    :cond_a
    instance-of v7, v4, Landroid/widget/TextView;

    if-eqz v7, :cond_b

    move-object v7, v4

    check-cast v7, Landroid/widget/TextView;

    .line 909
    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_b

    goto/16 :goto_2

    .line 910
    :cond_b
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-nez v5, :cond_c

    goto/16 :goto_2

    .line 912
    :cond_c
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_d

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2

    .line 913
    :cond_d
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    .line 915
    :cond_e
    iget-object p1, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, v2, v4, v7, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 916
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 917
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0xa

    .line 918
    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v2

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v4}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v4

    invoke-virtual {p1, v2, v7, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v0, 0x16

    .line 919
    invoke-direct {p0, p1, v6, v0, v3}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    const/16 v0, 0xf

    .line 920
    invoke-direct {p0, p1, v5, v0, v1}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 921
    const-string v0, "Native Android adaptation based on ttom795\'s Skyrim port. Original game and assets remain property of their respective owners."

    const/16 v2, 0xe

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 922
    const-string v0, "Existing Skyrim game data, saves, drivers, DLCs and mods are not replaced by the launcher."

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 923
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    const-string v0, "ABOUT"

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private check(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    .locals 3

    .line 530
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 531
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41800000    # 16.0f

    .line 532
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setTextSize(F)V

    const/16 p3, 0xe1

    const/16 v1, 0xd2

    const/16 v2, 0xe6

    .line 533
    invoke-static {v2, p3, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 534
    iget-object p3, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3, p2, p4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 535
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 536
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    invoke-interface {p0, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private checkDeviceLost()V
    .locals 7

    const-string v0, "The GPU driver \u201c"

    const-string v1, "drvstat:"

    .line 2065
    :try_start_0
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "folder"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 2067
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v5, "port/device_lost.txt"

    invoke-direct {v3, v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2068
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_2

    .line 2070
    :cond_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2071
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v6, ""

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    move-object v5, v6

    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 2072
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 2073
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "lastDriver"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2075
    const-string v3, "custom"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 2076
    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->driverStat(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object v3

    .line 2077
    iget v5, v3, Lcom/tj/skyrim/DriverPick$Stat;->fails:I

    const/4 v6, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v3, Lcom/tj/skyrim/DriverPick$Stat;->fails:I

    .line 2078
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/tj/skyrim/DriverPick$Stat;->encode()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "driverAuto"

    const/4 v5, 0x1

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2079
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u201d stopped the GPU during play (Vulkan: device lost), so the game could not draw any more and was closed. That driver is now switched off: the GPU driver choice is back on Automatic, which starts with your phone\'s own driver. The zip stays installed. Drivers made for a different Adreno generation often do this."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 2084
    :cond_3
    const-string v0, "The GPU stopped during play (Vulkan: device lost) on your phone\'s own driver, so the game could not draw any more and was closed. If it happens again: a lower preset or Render scale 80-90%, and send port/log.txt and port/plus_log.txt (launcher: Share logs) on Discord."

    .line 2088
    :goto_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "The GPU stopped"

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "OK"

    invoke-virtual {p0, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :catchall_0
    move-exception p0

    .line 2071
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_2
    return-void
.end method

.method private checkFolder(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_0

    .line 1199
    const-string p0, "no folder chosen"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 1202
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1203
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1204
    const-string p0, "folder not found"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 1207
    :cond_1
    const-string p1, "Data"

    invoke-static {v1, p1}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1208
    const-string v2, "Skyrim.esm"

    invoke-static {p1, v2}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-nez p1, :cond_3

    .line 1210
    const-string p1, "Data folder missing"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    if-nez v2, :cond_5

    .line 1212
    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "Data/Skyrim.esm missing"

    goto :goto_1

    :cond_4
    const-string p1, "cannot read the Data folder"

    :goto_1
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1213
    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1214
    const-string p1, "cannot read Data/Skyrim.esm"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1216
    :cond_6
    :goto_2
    const-string p1, "TESV.exe"

    invoke-static {v1, p1}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 1217
    const-string v3, "f39aecebf6e332616c4c518617073f6e8250e0f8"

    invoke-direct {p0, v2, v3, p1, v0}, Lcom/tj/skyrim/LauncherActivity;->checkSha(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1218
    :cond_7
    const-string p0, "TESV_unpacked.exe"

    invoke-static {v1, p0}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_9

    const-string p0, "TESV.exe.unpacked.exe"

    invoke-static {v1, p0}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_9

    if-eqz v2, :cond_8

    .line 1219
    const-string p0, "TESV_unpacked.exe missing (unpack TESV.exe with Steamless)"

    goto :goto_3

    :cond_8
    const-string p0, "TESV_unpacked.exe missing"

    :goto_3
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1221
    :cond_9
    const-string p0, "X3DAudio1_7.dll"

    const-string p1, "binkw32.dll"

    const-string v2, "d3dx9_42.dll"

    filled-new-array {v2, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    :goto_4
    const/4 v2, 0x3

    if-ge p1, v2, :cond_b

    .line 1222
    aget-object v2, p0, p1

    .line 1223
    invoke-static {v1, v2}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " missing"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_b
    return-object v0
.end method

.method private checkSha(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1160
    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->sha1(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1162
    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1163
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " is the wrong version (SHA-1 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p3, 0x0

    const/16 v0, 0x8

    invoke-virtual {p0, p3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", expected "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void

    .line 1167
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "cannot read "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static defaultFps(Landroid/content/Context;)I
    .locals 9

    const-wide/16 v0, 0x0

    .line 255
    :try_start_0
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 256
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 257
    invoke-virtual {p0, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 258
    iget-wide v2, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-wide v2, v0

    :goto_0
    const/4 p0, 0x0

    move v4, p0

    :goto_1
    const/16 v5, 0x10

    if-ge p0, v5, :cond_0

    .line 262
    :try_start_1
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/FileReader;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "/cpufreq/cpuinfo_max_freq"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 263
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    goto :goto_2

    :catchall_1
    move-exception v6

    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    :goto_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_0
    cmp-long p0, v2, v0

    if-lez p0, :cond_1

    const-wide v0, 0x157c00000L

    cmp-long p0, v2, v0

    if-ltz p0, :cond_2

    :cond_1
    if-lez v4, :cond_3

    const p0, 0x249f00

    if-ge v4, p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    goto :goto_3

    :cond_3
    const/4 p0, 0x3

    :goto_3
    return p0
.end method

.method private defaultMode([[I)I
    .locals 2

    const/4 p0, 0x0

    .line 166
    :goto_0
    array-length v0, p1

    const/4 v1, 0x1

    if-ge p0, v0, :cond_1

    .line 167
    aget-object v0, p1, p0

    aget v0, v0, v1

    const/16 v1, 0x2d0

    if-gt v0, v1, :cond_0

    return p0

    :cond_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 169
    :cond_1
    array-length p0, p1

    sub-int/2addr p0, v1

    return p0
.end method

.method private static deleteTree(Ljava/io/File;)V
    .locals 4

    .line 2244
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2245
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2246
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 496
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private driverCandidates()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2001
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2002
    const-string v1, ""

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2003
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 2005
    invoke-static {p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 2006
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/tj/skyrim/LauncherActivity;->driverMeta(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static driverMeta(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 7

    .line 1975
    new-instance v0, Ljava/io/File;

    const-string v1, "meta.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1976
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 1979
    :cond_0
    :try_start_0
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1980
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v0, v2

    new-array v2, v0, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_1

    sub-int v5, v0, v4

    .line 1982
    invoke-virtual {p0, v2, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-ltz v5, :cond_1

    add-int/2addr v4, v5

    goto :goto_0

    .line 1983
    :cond_1
    new-instance v0, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, v2, v3, v4, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-direct {v0, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1988
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, p0

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 1990
    :catch_1
    :cond_2
    throw v0

    :catch_2
    move-object p0, v1

    :catch_3
    if-eqz p0, :cond_3

    .line 1988
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :cond_3
    return-object v1
.end method

.method private driverStat(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;
    .locals 2

    .line 1996
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "drvstat:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/tj/skyrim/DriverPick$Stat;->decode(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object p0

    return-object p0
.end method

.method private driverStats(Ljava/util/List;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/tj/skyrim/DriverPick$Stat;",
            ">;"
        }
    .end annotation

    .line 2012
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2013
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->driverStat(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private driversDir()Ljava/io/File;
    .locals 2

    .line 1969
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "drivers"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1970
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method private engineMsg(Ljava/lang/String;)V
    .locals 1

    .line 440
    new-instance v0, Lcom/tj/skyrim/LauncherActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/tj/skyrim/LauncherActivity$1;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 1148
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1149
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 1150
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1152
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 1153
    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method static findLosslessDll(Ljava/io/File;)Ljava/io/File;
    .locals 3

    .line 2272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_0

    .line 2274
    new-instance v1, Ljava/io/File;

    const-string v2, "Lossless.dll"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2275
    new-instance v1, Ljava/io/File;

    const-string v2, "lossless.dll"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2277
    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Witcher3/Lossless.dll"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2278
    new-instance p0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Witcher3/lossless.dll"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2279
    new-instance p0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Witcher3/Lossless/Lossless.dll"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2280
    new-instance p0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Download/Lossless.dll"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2281
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_0
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 2283
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private gameDir()Ljava/io/File;
    .locals 2

    .line 1231
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "folder"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v1

    .line 1232
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private hasAllFiles()Z
    .locals 1

    .line 1064
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p0, v0, :cond_1

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private hasStorage()Z
    .locals 1

    .line 1035
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p0, v0, :cond_0

    .line 1036
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private importApk(Landroid/net/Uri;)V
    .locals 2

    .line 474
    iget-boolean v0, p0, Lcom/tj/skyrim/LauncherActivity;->importing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 475
    iput-boolean v0, p0, Lcom/tj/skyrim/LauncherActivity;->importing:Z

    .line 476
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->engineStatus:Landroid/widget/TextView;

    const-string v1, "Importing game engine\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/tj/skyrim/LauncherActivity$3;

    invoke-direct {v1, p0, p1}, Lcom/tj/skyrim/LauncherActivity$3;-><init>(Lcom/tj/skyrim/LauncherActivity;Landroid/net/Uri;)V

    const-string p0, "EngineImport"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 492
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static iniInt(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 2515
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2516
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 2517
    :cond_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2518
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 2519
    :cond_2
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    float-to-int p0, p0

    return p0

    :catch_0
    :cond_3
    return v1
.end method

.method private installDriver(Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 2195
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object v1

    const-string v2, ".incoming"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2196
    invoke-static {v0}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    .line 2197
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    const/4 v1, 0x0

    .line 2200
    :try_start_0
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2201
    :try_start_1
    new-instance v2, Ljava/util/zip/ZipInputStream;

    invoke-direct {v2, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/high16 v3, 0x10000

    .line 2202
    new-array v3, v3, [B

    .line 2204
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 2205
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 2206
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "."

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 2207
    :cond_1
    new-instance v4, Ljava/io/FileOutputStream;

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v4, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2210
    :goto_1
    :try_start_2
    invoke-virtual {v2, v3}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    const/4 v6, 0x0

    invoke-virtual {v4, v3, v6, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 2212
    :cond_2
    :try_start_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 2213
    throw p0

    .line 2215
    :cond_3
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    .line 2216
    invoke-static {v0}, Lcom/tj/skyrim/LauncherActivity;->driverMeta(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2217
    const-string v3, ""

    if-eqz v2, :cond_4

    :try_start_4
    const-string v4, "libraryName"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_4
    if-eqz v2, :cond_a

    .line 2218
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_2

    .line 2223
    :cond_5
    const-string v4, "name"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[^A-Za-z0-9._ -]"

    const-string v4, "_"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2224
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const-string v4, "driver"

    if-eqz v3, :cond_6

    move-object v2, v4

    .line 2225
    :cond_6
    :try_start_5
    new-instance v3, Ljava/io/File;

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object v5

    invoke-direct {v3, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2226
    invoke-static {v3}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    .line 2227
    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 2228
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz p1, :cond_7

    .line 2238
    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    :cond_7
    return-object v1

    .line 2231
    :cond_8
    :try_start_7
    invoke-static {v0}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    .line 2232
    const-string p0, "Could not install the driver"
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz p1, :cond_9

    .line 2238
    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    :catch_1
    :cond_9
    return-object p0

    .line 2219
    :cond_a
    :goto_2
    :try_start_9
    invoke-static {v0}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    if-nez v2, :cond_b

    .line 2220
    const-string p0, "No meta.json in the zip: is it a Turnip / Adreno driver package?"

    goto :goto_3

    .line 2221
    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "meta.json names "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", which isn\'t in the zip"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :goto_3
    if-eqz p1, :cond_c

    .line 2238
    :try_start_a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    :catch_2
    :cond_c
    return-object p0

    :catchall_1
    move-exception p0

    move-object v1, p1

    goto :goto_5

    :catch_3
    move-exception p0

    move-object v1, p1

    goto :goto_4

    :catchall_2
    move-exception p0

    goto :goto_5

    :catch_4
    move-exception p0

    .line 2234
    :goto_4
    :try_start_b
    invoke-static {v0}, Lcom/tj/skyrim/LauncherActivity;->deleteTree(Ljava/io/File;)V

    .line 2235
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not read the zip: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-eqz v1, :cond_d

    .line 2238
    :try_start_c
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_5

    :catch_5
    :cond_d
    return-object p0

    :goto_5
    if-eqz v1, :cond_e

    :try_start_d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6

    .line 2240
    :catch_6
    :cond_e
    throw p0
.end method

.method private installSkse(Ljava/io/File;)V
    .locals 4

    const-string v0, "SKSE installed. "

    .line 1528
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v1

    .line 1529
    invoke-static {p1}, Lcom/tj/skyrim/Skse;->findPackage(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    if-nez v1, :cond_0

    return-void

    .line 1531
    :cond_0
    const-string v3, "Install SKSE"

    if-nez v2, :cond_1

    .line 1532
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not contain skse_1_9_32.dll. Extract the SKSE 1.7.3 7z archive (skse_1_07_03.7z) and pick the extracted skse_1_07_03 folder."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v3, p1}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1536
    :cond_1
    :try_start_0
    invoke-static {v2, v1}, Lcom/tj/skyrim/Skse;->install(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 1537
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\nPut SKSE plugins (32-bit LE .dll) in Data/SKSE/Plugins, or install mods that contain them with Install a mod."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v3, p1}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1539
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SKSE could not be installed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v3, p1}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    .line 1541
    :goto_0
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshSkse()V

    return-void
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1828
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 1829
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 1830
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1831
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1833
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static maxHz(Landroid/app/Activity;)I
    .locals 4

    const/4 v0, 0x0

    .line 274
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 278
    :catchall_0
    :cond_0
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private message(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1520
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "OK"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private migrateSettings()V
    .locals 13

    .line 366
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "settingsVersion"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v3, 0xc

    if-lt v0, v3, :cond_0

    return-void

    .line 368
    :cond_0
    iget-object v4, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/4 v5, 0x5

    const/4 v6, 0x1

    .line 369
    const-string v7, "fpscap"

    if-ge v0, v5, :cond_2

    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "folder"

    invoke-interface {v5, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_1
    move v5, v6

    goto :goto_0

    :cond_2
    move v5, v2

    :goto_0
    if-eqz v5, :cond_3

    .line 371
    invoke-interface {v4, v7, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 372
    const-string v8, "sustained"

    invoke-interface {v4, v8, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 373
    const-string v8, "diag"

    invoke-interface {v4, v8, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_3
    if-nez v5, :cond_4

    .line 377
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v7, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-nez v5, :cond_5

    :cond_4
    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->defaultFps(Landroid/content/Context;)I

    move-result v5

    invoke-interface {v4, v7, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_5
    const/4 v5, 0x6

    .line 380
    const-string v8, ""

    const-string v9, "driver"

    const-string v10, "driverAuto"

    if-ge v0, v5, :cond_6

    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v9, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    invoke-interface {v4, v10, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_6
    const/4 v5, 0x7

    const/4 v11, 0x4

    const/4 v12, 0x3

    if-ge v0, v5, :cond_7

    .line 384
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v7, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v12, :cond_7

    invoke-interface {v4, v7, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_7
    const/16 v5, 0x8

    if-ge v0, v5, :cond_8

    .line 391
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v9, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    invoke-interface {v4, v10, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_8
    const/16 v5, 0x9

    if-ge v0, v5, :cond_9

    .line 394
    const-string v5, "mapfix"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_9
    const/16 v5, 0xa

    if-ge v0, v5, :cond_a

    .line 398
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "framegen"

    invoke-interface {v5, v8, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-lt v5, v6, :cond_a

    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v8, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-gt v5, v12, :cond_a

    invoke-interface {v4, v8, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_a
    const/16 v5, 0xb

    if-ge v0, v5, :cond_b

    .line 403
    iget-object v5, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v7, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v11, :cond_b

    invoke-interface {v4, v7, v12}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_b
    if-ge v0, v3, :cond_e

    .line 408
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 409
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v5, "drvstat:"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/String;

    if-nez v2, :cond_d

    goto :goto_1

    .line 410
    :cond_d
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/tj/skyrim/DriverPick$Stat;->decode(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object v2

    .line 411
    new-instance v5, Lcom/tj/skyrim/DriverPick$Stat;

    invoke-direct {v5}, Lcom/tj/skyrim/DriverPick$Stat;-><init>()V

    .line 412
    iget v2, v2, Lcom/tj/skyrim/DriverPick$Stat;->fails:I

    iput v2, v5, Lcom/tj/skyrim/DriverPick$Stat;->fails:I

    .line 413
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v5}, Lcom/tj/skyrim/DriverPick$Stat;->encode()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 416
    :cond_e
    invoke-interface {v4, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private modOrder(Ljava/util/Set;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1237
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1238
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1239
    :cond_0
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "mods"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Lcom/tj/skyrim/Plugins;->scanMods(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lcom/tj/skyrim/Plugins;->mergeOrder(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static modeNames([[I)[Ljava/lang/String;
    .locals 6

    .line 159
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    .line 160
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, p0, v2

    aget v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " x "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p0, v2

    const/4 v5, 0x1

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private modes(I)[[I
    .locals 11

    .line 140
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->screen()[I

    move-result-object p0

    const/4 v0, 0x0

    .line 141
    aget v1, p0, v0

    const/4 v2, 0x1

    .line 142
    aget p0, p0, v2

    .line 143
    sget-object v3, Lcom/tj/skyrim/LauncherActivity;->ASPECT_V:[[I

    aget-object p1, v3, p1

    aget v3, p1, v0

    .line 144
    aget p1, p1, v2

    if-nez v3, :cond_0

    move p1, p0

    move v3, v1

    :cond_0
    int-to-long v4, p0

    int-to-long v1, v1

    int-to-long p0, p1

    mul-long/2addr v1, p0

    int-to-long v6, v3

    .line 149
    div-long/2addr v1, v6

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 150
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    int-to-long v3, v1

    mul-long/2addr v3, v6

    .line 151
    div-long/2addr v3, p0

    long-to-int v3, v3

    and-int/lit8 v3, v3, -0x2

    filled-new-array {v3, v1}, [I

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    sget-object v3, Lcom/tj/skyrim/LauncherActivity;->MODE_HEIGHTS:[I

    array-length v4, v3

    move v5, v0

    :goto_0
    if-ge v5, v4, :cond_2

    aget v8, v3, v5

    if-ge v8, v1, :cond_1

    int-to-long v9, v8

    mul-long/2addr v9, v6

    .line 153
    div-long/2addr v9, p0

    long-to-int v9, v9

    and-int/lit8 v9, v9, -0x2

    filled-new-array {v9, v8}, [I

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 155
    :cond_2
    new-array p0, v0, [[I

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[I

    return-object p0
.end method

.method private modsOn()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1248
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1249
    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->modOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/tj/skyrim/Plugins;->ticked(Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static nextVisibleStep(Lcom/tj/skyrim/ModInstaller$Choices;I)I
    .locals 2

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 1595
    iget-object v0, p0, Lcom/tj/skyrim/ModInstaller$Choices;->m:Lcom/tj/skyrim/ModInstaller$Fomod;

    iget-object v0, v0, Lcom/tj/skyrim/ModInstaller$Fomod;->steps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 1596
    iget-object v0, p0, Lcom/tj/skyrim/ModInstaller$Choices;->m:Lcom/tj/skyrim/ModInstaller$Fomod;

    iget-object v0, v0, Lcom/tj/skyrim/ModInstaller$Fomod;->steps:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tj/skyrim/ModInstaller$Step;

    invoke-virtual {p0, p1}, Lcom/tj/skyrim/ModInstaller$Choices;->flags(I)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/tj/skyrim/ModInstaller$Choices;->visible(Lcom/tj/skyrim/ModInstaller$Step;Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private nordicActions()Lcom/tj/skyrim/NordicLauncherView$Actions;
    .locals 1

    .line 927
    new-instance v0, Lcom/tj/skyrim/LauncherActivity$22;

    invoke-direct {v0, p0}, Lcom/tj/skyrim/LauncherActivity$22;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    return-object v0
.end method

.method private openPicker()V
    .locals 2

    .line 1078
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x43

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/tj/skyrim/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private persistFolderGrant(Landroid/content/Intent;)V
    .locals 4

    if-eqz p1, :persist_return

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :persist_return

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    :try_start_folder_grant
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_folder_grant
    .catch Ljava/lang/Exception; {:try_start_folder_grant .. :try_end_folder_grant} :folder_grant_failed

    goto :persist_return

    :folder_grant_failed
    move-exception v3

    :persist_return
    return-void
.end method

.method static pacing(Landroid/app/Activity;I)[I
    .locals 1

    const/4 v0, 0x0

    .line 181
    invoke-static {p0, p1, v0}, Lcom/tj/skyrim/LauncherActivity;->pacing(Landroid/app/Activity;IZ)[I

    move-result-object p0

    return-object p0
.end method

.method static pacing(Landroid/app/Activity;IZ)[I
    .locals 13

    .line 187
    sget-object v0, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    array-length v1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    .line 190
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p2

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p2

    .line 191
    invoke-virtual {p2}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v3

    .line 193
    invoke-virtual {p2}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p2

    array-length v4, p2

    move-object v6, v0

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v7, p2, v5

    .line 194
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_3

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-eq v8, v9, :cond_0

    goto :goto_1

    .line 195
    :cond_0
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    if-lez p1, :cond_1

    int-to-float v9, p1

    div-float v9, v8, v9

    .line 198
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v10, 0x3d4ccccd    # 0.05f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1

    goto :goto_1

    :cond_1
    if-eqz v6, :cond_2

    .line 200
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v9

    cmpl-float v8, v8, v9

    if-lez v8, :cond_3

    :cond_2
    move-object v6, v7

    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    if-eqz v6, :cond_5

    .line 202
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result p2

    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    filled-new-array {p2, p1, v3}, [I

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_5
    if-gtz p1, :cond_6

    .line 209
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move p0, v1

    .line 210
    :goto_2
    filled-new-array {v1, v1, p0}, [I

    move-result-object p0

    return-object p0

    .line 213
    :cond_6
    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object p2

    .line 218
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    array-length v3, p0

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    move v6, p1

    move v5, v1

    :goto_3
    if-ge v5, v3, :cond_b

    aget-object v7, p0, v5

    .line 219
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_a

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-eq v8, v9, :cond_7

    goto :goto_6

    .line 220
    :cond_7
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    if-gtz p1, :cond_8

    neg-float v8, v8

    move v11, v1

    goto :goto_5

    :cond_8
    int-to-float v9, p1

    div-float v10, v8, v9

    .line 227
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-float v10, v10

    div-float v10, v8, v10

    .line 229
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/16 v12, 0x1e

    if-gt p1, v12, :cond_9

    const/high16 v12, 0x42700000    # 60.0f

    goto :goto_4

    :cond_9
    const/high16 v12, 0x42f00000    # 120.0f

    :goto_4
    sub-float/2addr v10, v9

    .line 232
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x42c80000    # 100.0f

    mul-float/2addr v9, v10

    sub-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v10, 0x3c23d70a    # 0.01f

    mul-float/2addr v8, v10

    add-float/2addr v8, v9

    :goto_5
    cmpg-float v9, v8, v4

    if-gez v9, :cond_a

    move-object v0, v7

    move v4, v8

    move v6, v11

    :cond_a
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_b
    if-nez v0, :cond_c

    .line 240
    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    filled-new-array {v1, p1, p0}, [I

    move-result-object p0

    return-object p0

    .line 241
    :cond_c
    invoke-virtual {v0}, Landroid/view/Display$Mode;->getModeId()I

    move-result p0

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    filled-new-array {p0, v6, p2}, [I

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    .line 243
    :catchall_2
    filled-new-array {v1, p1, v1}, [I

    move-result-object p0

    return-object p0
.end method

.method private play()V
    .locals 13

    .line 1852
    const-string v0, "\n"

    const-string v1, "aspect"

    .line 0
    const-string v2, "drvstat:"

    const-string v3, "0 "

    .line 1852
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->ready(Landroid/content/Context;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 1853
    iget-boolean v0, p0, Lcom/tj/skyrim/LauncherActivity;->importing:Z

    if-eqz v0, :cond_0

    const-string v0, "Wait for the game engine import to finish."

    goto :goto_0

    .line 1854
    :cond_0
    const-string v0, "Import the game engine first: install the original Skyrim port 0.21 or tap \u201cSelect original APK\u201d."

    .line 1853
    :goto_0
    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1855
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1856
    invoke-direct {p0, v5}, Lcom/tj/skyrim/LauncherActivity;->refreshEngine(Z)V

    return-void

    .line 1859
    :cond_1
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasStorage()Z

    move-result v4

    if-nez v4, :cond_2

    .line 1860
    iput-boolean v5, p0, Lcom/tj/skyrim/LauncherActivity;->pendingPlay:Z

    .line 1861
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->requestStorage()V

    return-void

    .line 1864
    :cond_2
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->saveChoices()V

    .line 1865
    iget-object v4, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "folder"

    const/4 v7, 0x0

    invoke-interface {v4, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1866
    new-instance v6, Ljava/io/File;

    const-string v8, "port/save"

    invoke-direct {v6, v4, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1867
    new-instance v8, Ljava/io/File;

    const-string v9, "Documents/My Games/Skyrim"

    invoke-direct {v8, v6, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1868
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 1870
    :try_start_0
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v9

    invoke-direct {p0, v9}, Lcom/tj/skyrim/LauncherActivity;->modes(I)[[I

    move-result-object v9

    const-string v10, "res"

    invoke-direct {p0, v10}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v10

    aget-object v9, v9, v10

    .line 1871
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v11, Ljava/io/File;

    const-string v12, "SkyrimPrefs.ini"

    invoke-direct {v11, v8, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v10, v11, v9}, Lcom/tj/skyrim/LauncherActivity;->writePrefs(Ljava/io/File;Ljava/io/File;[I)V

    .line 1872
    new-instance v10, Ljava/io/File;

    const-string v11, "Skyrim.ini"

    invoke-direct {v10, v8, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v10}, Lcom/tj/skyrim/LauncherActivity;->writeSkyrimIni(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1874
    :try_start_1
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v10, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v11, "dlc"

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/widget/CheckBox;

    invoke-virtual {v10}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v10

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->modsOn()Ljava/util/List;

    move-result-object v11

    invoke-static {v8, v6, v10, v11, v7}, Lcom/tj/skyrim/Plugins;->write(Ljava/io/File;Ljava/io/File;ZLjava/util/List;Ljava/util/List;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1878
    :catch_0
    :try_start_2
    sget-object v8, Lcom/tj/skyrim/LauncherActivity;->ASPECT_V:[[I

    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v1

    aget-object v1, v8, v1

    .line 1879
    new-instance v8, Ljava/io/File;

    const-string v10, "display.cfg"

    invoke-direct {v8, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x0

    aget v12, v1, v11

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v1, v5

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/tj/skyrim/LauncherActivity;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 1881
    new-instance v1, Ljava/io/File;

    const-string v8, "touch.cfg"

    invoke-direct {v1, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v8, "nintendo"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "1"

    goto :goto_1

    :cond_3
    const-string v3, "0"

    :goto_1
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/tj/skyrim/LauncherActivity;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 1882
    new-instance v0, Ljava/io/File;

    const-string v1, "port/dxvk.conf"

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->writeDxvkConf(Ljava/io/File;)V

    .line 1883
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bbW"

    aget v3, v9, v11

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bbH"

    aget v3, v9, v5

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1885
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "driverAuto"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 1886
    const-string v1, ""

    if-eqz v0, :cond_4

    :try_start_3
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->autoDriver(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    iget-object v3, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "driver"

    invoke-interface {v3, v6, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1887
    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_3

    :cond_5
    new-instance v6, Ljava/io/File;

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6}, Lcom/tj/skyrim/LauncherActivity;->driverMeta(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v7

    :goto_3
    if-eqz v7, :cond_6

    .line 1888
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v8, Ljava/io/File;

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4

    :cond_6
    move-object v6, v1

    .line 1889
    :goto_4
    sget-object v8, Lcom/tj/skyrim/SkyrimActivity;->sLoadedDriver:Ljava/lang/String;

    if-eqz v8, :cond_7

    sget-object v8, Lcom/tj/skyrim/SkyrimActivity;->sLoadedDriver:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 1891
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/tj/skyrim/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 1892
    invoke-static {p0, v11, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 1893
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v6, 0x190

    add-long/2addr v2, v6

    invoke-virtual {v1, v5, v2, v3, v0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 1894
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->finishAffinity()V

    .line 1895
    invoke-static {v11}, Ljava/lang/System;->exit(I)V

    goto/16 :goto_7

    .line 1899
    :cond_7
    iget-object v8, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v9, "lastDriver"

    if-eqz v7, :cond_8

    move-object v10, v3

    goto :goto_5

    :cond_8
    move-object v10, v1

    :goto_5
    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1900
    new-instance v8, Landroid/content/Intent;

    const-class v9, Lcom/tj/skyrim/SkyrimActivity;

    invoke-direct {v8, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1901
    const-string v9, "game"

    invoke-virtual {v8, v9, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v0, :cond_a

    if-eqz v7, :cond_9

    goto :goto_6

    :cond_9
    move-object v3, v1

    .line 1905
    :goto_6
    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->driverStat(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object v0

    .line 1906
    iget v4, v0, Lcom/tj/skyrim/DriverPick$Stat;->tries:I

    add-int/2addr v4, v5

    iput v4, v0, Lcom/tj/skyrim/DriverPick$Stat;->tries:I

    .line 1907
    iget-object v4, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/tj/skyrim/DriverPick$Stat;->encode()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "drvRunning"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "drvStarted"

    .line 1908
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1909
    const-string v0, "driver_auto_key"

    invoke-virtual {v8, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_a
    if-eqz v7, :cond_b

    .line 1912
    const-string v0, "driver_dir"

    invoke-virtual {v8, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1913
    const-string v0, "driver_lib"

    const-string v2, "libraryName"

    invoke-virtual {v7, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1917
    :cond_b
    invoke-static {p0, v8}, Lcom/tj/skyrim/RGPortSplash;->launchGame(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    .line 1919
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->folderStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not write the settings: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_7
    return-void
.end method

.method private promptAllFiles(Z)V
    .locals 1

    .line 2250
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasAllFiles()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 2251
    iget-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->askedAllFiles:Z

    if-eqz p1, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 p1, 0x1

    .line 2252
    iput-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->askedAllFiles:Z

    .line 2253
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Full file access"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "To use your Skyrim folder, TESV LE needs \"All files access\". Turn it on for TESV LE on the next screen, then come back."

    .line 2254
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/tj/skyrim/LauncherActivity$40;

    invoke-direct {v0, p0}, Lcom/tj/skyrim/LauncherActivity$40;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    .line 2255
    const-string p0, "Open settings"

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Not now"

    const/4 v0, 0x0

    .line 2261
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 2262
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 2581
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v1, p1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2582
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v2

    goto :goto_0

    .line 2584
    :cond_1
    invoke-virtual {p0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/LinkedHashMap;

    if-nez p1, :cond_2

    .line 2586
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2587
    invoke-virtual {p0, v1, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2590
    :cond_2
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v0, p2

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2591
    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v0, v1

    goto :goto_1

    .line 2593
    :cond_4
    invoke-virtual {p1, v0, p3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static readIni(Ljava/io/File;Ljava/util/LinkedHashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2597
    invoke-static {p0, p1, v0}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;Z)V

    return-void
.end method

.method private static readIni(Ljava/io/File;Ljava/util/LinkedHashMap;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 2605
    invoke-static {p0, p1, p2, v0}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;ZLjava/lang/String;)V

    return-void
.end method

.method private static readIni(Ljava/io/File;Ljava/util/LinkedHashMap;ZLjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 2610
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    const/4 v0, 0x0

    .line 2613
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    if-nez p3, :cond_1

    new-instance p3, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p3, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    goto :goto_0

    .line 2614
    :cond_1
    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3, p3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    move-object p3, v2

    :goto_0
    invoke-direct {v1, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2615
    :try_start_1
    const-string p0, "General"

    const/4 p3, 0x1

    move v0, p3

    .line 2618
    :cond_2
    :goto_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    const/4 v3, 0x0

    if-eqz v0, :cond_5

    .line 2622
    const-string v0, "\ufeff"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v2, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    :cond_3
    :goto_2
    move v0, v3

    goto :goto_3

    .line 2623
    :cond_4
    const-string v0, "\u00ef\u00bb\u00bf"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x3

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 2625
    :cond_5
    :goto_3
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2626
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, ";"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "#"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    .line 2627
    :cond_6
    const-string v4, "["

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 p0, 0x5d

    .line 2628
    invoke-virtual {v2, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-lez p0, :cond_7

    .line 2629
    invoke-virtual {v2, p3, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_7
    invoke-virtual {v2, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_8
    const/16 v4, 0x3d

    .line 2631
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eqz p2, :cond_9

    .line 2632
    sget-object v5, Lcom/tj/skyrim/LauncherActivity;->NON_GRAPHICS:Ljava/util/Set;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    goto :goto_1

    :cond_9
    if-lez v4, :cond_2

    .line 2633
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, p0, v3, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_1

    .line 2640
    :cond_a
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    return-void

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_5

    :catch_0
    move-object v0, v1

    goto :goto_6

    :catchall_1
    move-exception p0

    :goto_5
    if-eqz v0, :cond_b

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 2642
    :catch_1
    :cond_b
    throw p0

    :catch_2
    :goto_6
    if-eqz v0, :cond_c

    .line 2640
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    :catch_3
    :cond_c
    :goto_7
    return-void
.end method

.method private refreshDriverStatus()V
    .locals 7

    const-string v0, "\nOptional: Turnip or Mr. Purple driver zips (the same ones emulators use). Takes effect on the next Play."

    .line 2175
    const-string v1, "Optional: Turnip or Mr. Purple driver zips (the same ones emulators use). Takes effect on the next Play."

    .line 2177
    :try_start_0
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "driverAuto"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2178
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driverCandidates()Ljava/util/List;

    move-result-object v2

    .line 2179
    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->driverStats(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    .line 2180
    invoke-static {v2, v3}, Lcom/tj/skyrim/DriverPick;->choose(Ljava/util/List;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    .line 2181
    const-string v5, "the phone\'s driver"

    .line 2182
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 2183
    new-instance v5, Ljava/io/File;

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/tj/skyrim/LauncherActivity;->driverMeta(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 2184
    const-string v6, "name"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    move-object v5, v4

    .line 2186
    :cond_1
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3, v4, v5}, Lcom/tj/skyrim/DriverPick;->describe(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v0

    .line 2191
    :catchall_0
    :cond_2
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->driverStatus:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private refreshDrivers()V
    .locals 18

    move-object/from16 v0, p0

    .line 2122
    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 2123
    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->removeAllViews()V

    .line 2124
    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "driverAuto"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 2125
    iget-object v2, v0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "driver"

    const-string v5, ""

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2126
    new-instance v6, Landroid/widget/RadioButton;

    invoke-direct {v6, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 2127
    const-string v7, "Automatic (recommended): the phone\'s driver, or an installed one if it is clearly faster"

    invoke-virtual {v6, v7}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0xeb

    const/16 v8, 0xe1

    .line 2128
    invoke-static {v7, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 2129
    const-string v9, "\u0000auto"

    invoke-virtual {v6, v9}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    .line 2130
    iget-object v9, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v9, v6}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 2131
    new-instance v9, Landroid/widget/RadioButton;

    invoke-direct {v9, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 2132
    const-string v10, "System driver"

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 2133
    invoke-static {v7, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 2134
    invoke-virtual {v9, v5}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    .line 2135
    iget-object v10, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v10, v9}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 2137
    invoke-direct {v0}, Lcom/tj/skyrim/LauncherActivity;->driversDir()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 2139
    invoke-static {v10}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 2140
    array-length v11, v10

    const/4 v12, 0x0

    move-object v13, v9

    :goto_0
    if-ge v12, v11, :cond_4

    aget-object v14, v10, v12

    .line 2141
    invoke-static {v14}, Lcom/tj/skyrim/LauncherActivity;->driverMeta(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_0

    move/from16 v16, v1

    move-object/from16 v17, v6

    move v1, v7

    move v6, v8

    goto :goto_2

    .line 2143
    :cond_0
    new-instance v3, Landroid/widget/RadioButton;

    invoke-direct {v3, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 2144
    const-string v7, "driverVersion"

    invoke-virtual {v15, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2145
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v1

    const-string v1, "name"

    move-object/from16 v17, v6

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v1, v5

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0xeb

    const/16 v6, 0xe1

    .line 2146
    invoke-static {v1, v1, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 2147
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    .line 2148
    iget-object v7, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v7, v3}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 2149
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v13, v3

    :cond_2
    :goto_2
    add-int/lit8 v12, v12, 0x1

    move v7, v1

    move v8, v6

    move/from16 v1, v16

    move-object/from16 v6, v17

    const/4 v3, 0x1

    goto/16 :goto_0

    :cond_3
    move-object v13, v9

    :cond_4
    move/from16 v16, v1

    move-object/from16 v17, v6

    .line 2152
    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/RadioGroup;->check(I)V

    if-ne v13, v9, :cond_5

    .line 2153
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    if-eqz v16, :cond_6

    move-object/from16 v6, v17

    goto :goto_3

    :cond_6
    move-object v6, v13

    :goto_3
    const/4 v1, 0x1

    .line 2155
    invoke-virtual {v6, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 2156
    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    new-instance v2, Lcom/tj/skyrim/LauncherActivity$39;

    invoke-direct {v2, v0}, Lcom/tj/skyrim/LauncherActivity$39;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 2167
    invoke-direct {v0}, Lcom/tj/skyrim/LauncherActivity;->refreshDriverStatus()V

    .line 2168
    iget-object v1, v0, Lcom/tj/skyrim/LauncherActivity;->driverStatus:Landroid/widget/TextView;

    const/16 v2, 0x96

    const/16 v3, 0xa0

    invoke-static {v3, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2169
    iget-object v0, v0, Lcom/tj/skyrim/LauncherActivity;->driverGroup:Landroid/widget/RadioGroup;

    invoke-static {v0}, Lcom/tj/skyrim/NordicLauncherView;->styleControls(Landroid/view/View;)V

    return-void
.end method

.method private refreshEngine(Z)V
    .locals 1

    .line 450
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->bundled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->engineStatus:Landroid/widget/TextView;

    const-string p1, "Engine built into this build (Skyrim port 0.23)."

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 454
    :cond_0
    invoke-static {p0}, Lcom/tj/skyrim/MainLib;->ready(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 455
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->engineStatus:Landroid/widget/TextView;

    const-string p1, "Engine ready (Skyrim port 0.23)."

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    if-eqz p1, :cond_3

    .line 458
    iget-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->importing:Z

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    .line 459
    iput-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->importing:Z

    .line 460
    iget-object p1, p0, Lcom/tj/skyrim/LauncherActivity;->engineStatus:Landroid/widget/TextView;

    const-string v0, "Looking for the original Skyrim port\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/tj/skyrim/LauncherActivity$2;

    invoke-direct {v0, p0}, Lcom/tj/skyrim/LauncherActivity$2;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    const-string p0, "EngineImport"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 470
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_3
    :goto_0
    return-void
.end method

.method private refreshFgNote()V
    .locals 4

    .line 2292
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->fgNote:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2293
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v1, "framegen"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    if-eqz v0, :cond_6

    .line 2294
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_3

    .line 2299
    :cond_1
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/tj/skyrim/LauncherActivity;->findLosslessDll(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 2300
    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    .line 2302
    const-string v0, "Auto: the game is held at 40, 30, 24 or 20 fps - the fastest your GPU keeps with room to spare - and shown at 120 (3x, 4x, 5x or 6x on a 120 Hz screen). "

    goto :goto_1

    .line 2304
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "At most "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/tj/skyrim/LauncherActivity;->FRAMEGEN_OPTS:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", always on even refreshes: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    const-string v0, "60 fps x2 = 120, or 30 x2 = 60 (40 x2 would judder). "

    goto :goto_0

    :cond_3
    const/4 v3, 0x2

    if-ne v0, v3, :cond_4

    .line 2305
    const-string v0, "40 fps x3 = 120, or 30 x2 / 20 x3 = 60. "

    goto :goto_0

    :cond_4
    const-string v0, "40 fps x3 or 30 x4 = 120. "

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2306
    :goto_1
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->fgNote:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    .line 2307
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Lossless.dll found: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Best with the 30 or 40 fps cap: the phone stays cool and the picture runs at 120."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 2308
    :cond_5
    const-string v0, "Lossless.dll NOT found: copy yours (from your Steam Lossless Scaling folder) into the Skyrim folder or /storage/emulated/0/Witcher3. Until then the game runs without frame generation."

    .line 2306
    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2309
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->fgNote:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2295
    :cond_6
    :goto_3
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->fgNote:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2296
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->fgNote:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private refreshFolder()V
    .locals 6

    .line 1800
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "folder"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1801
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->folderText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 1802
    const-string v2, "No folder chosen yet. Copy your Skyrim folder (with the 3 extra files) anywhere outside Android/data, e.g. Internal storage/Skyrim, then choose it here."

    goto :goto_0

    :cond_0
    move-object v2, v0

    .line 1801
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1804
    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->checkFolder(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1806
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1807
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/tj/skyrim/Plugins;->dlcFound(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 1808
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v2, "Ready (no DLC files in Data)"

    goto :goto_1

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ready (DLC found: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/tj/skyrim/LauncherActivity;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1809
    :goto_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/tj/skyrim/Plugins;->dlcProblems(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 1810
    :cond_2
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/tj/skyrim/Plugins;->dataIsSpecialEdition(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1811
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; warning: Data/Skyrim.esm looks like the Special Edition file, this port needs Legendary Edition data"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1812
    :cond_3
    new-instance v3, Ljava/io/File;

    const-string v4, "port/save"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/tj/skyrim/Plugins;->file(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 1813
    invoke-static {v3}, Lcom/tj/skyrim/Plugins;->managed(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; your own Plugins.txt is used as it is"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 1806
    :cond_4
    const-string v2, "Ready"

    .line 1815
    :cond_5
    :goto_3
    iget-object v3, p0, Lcom/tj/skyrim/LauncherActivity;->folderStatus:Landroid/widget/TextView;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Not ready: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/tj/skyrim/LauncherActivity;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1816
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshModsSummary()V

    .line 1817
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    .line 1818
    iget-object v3, p0, Lcom/tj/skyrim/LauncherActivity;->folderStatus:Landroid/widget/TextView;

    if-eqz v2, :cond_7

    const/16 v2, 0xc8

    const/16 v4, 0x78

    const/16 v5, 0x8c

    .line 1817
    invoke-static {v5, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_5

    :cond_7
    const/16 v2, 0x96

    const/16 v4, 0x6e

    const/16 v5, 0xe6

    .line 1818
    invoke-static {v5, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1819
    :goto_5
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->playButton:Landroid/widget/Button;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1820
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->presetNote:Landroid/widget/TextView;

    if-eqz v1, :cond_a

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 1821
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v3, "low.ini"

    invoke-static {v2, v3}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_8

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v0, "VeryHigh.ini"

    invoke-static {v2, v0}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_6

    :cond_8
    move v0, v1

    .line 1822
    :goto_6
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->presetNote:Landroid/widget/TextView;

    const-string v3, "Low.ini, Medium.ini, High.ini and VeryHigh.ini are not in your Skyrim folder, so a preset only changes the settings below (copy them from the PC game folder for the full presets)."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1823
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->presetNote:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    goto :goto_7

    :cond_9
    const/16 v1, 0x8

    :goto_7
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_a
    return-void
.end method

.method private refreshModsSummary()V
    .locals 7

    .line 1253
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->modsSummary:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 1254
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1255
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->modsSummary:Landroid/widget/TextView;

    const-string v0, "Mods: choose your Skyrim folder first."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1256
    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "port/save"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/tj/skyrim/Plugins;->file(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 1257
    invoke-static {v1}, Lcom/tj/skyrim/Plugins;->managed(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1258
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->modsSummary:Landroid/widget/TextView;

    const-string v0, "Mods: your own Plugins.txt is used as it is (tap Mods to let Skyrim+ Remastered - [Ghost Edition] manage it)."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1261
    :cond_2
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1262
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->modOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object v2

    .line 1263
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1264
    iget-object v4, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v5, "dlc"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    .line 1265
    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    goto :goto_0

    :cond_3
    iget-object v4, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    :goto_0
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->modsOn()Ljava/util/List;

    move-result-object v5

    invoke-static {v0, v4, v5, v3}, Lcom/tj/skyrim/Plugins;->loadOrder(Ljava/io/File;ZLjava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 1266
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v0, "Mods: no .esp/.esm mods in Data."

    goto :goto_1

    .line 1267
    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Mods: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " of "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " on, "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " plugins load in total."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1268
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " problem"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v6, :cond_5

    const-string v0, ""

    goto :goto_2

    :cond_5
    const-string v0, "s"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": tap Mods to see."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1269
    :cond_6
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->modsSummary:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1270
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshSkse()V

    return-void
.end method

.method private refreshPacingNote()V
    .locals 6

    .line 322
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->pacingNote:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    const-string v1, "fpscap"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 323
    :cond_0
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v0

    .line 324
    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->pacing(Landroid/app/Activity;I)[I

    move-result-object v1

    .line 325
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->FPS_V:[I

    aget v2, v2, v0

    const/4 v3, 0x4

    const/4 v4, 0x2

    if-ne v0, v3, :cond_2

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Smart: 60 fps while the phone keeps up. When it can\'t (towns, heat), frames are shown on an even "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 329
    aget v1, v1, v4

    const/16 v2, 0x73

    if-lt v1, v2, :cond_1

    const-string v1, "40 or 30 fps"

    goto :goto_0

    :cond_1
    const-string v1, "30 fps (40 needs 120 Hz: Power saving off, Motion smoothness Adaptive)"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " instead of jumping between 60 and 30, and it goes back to 60 as soon as the frames allow. Even frames, but a phone that runs 35-55 fps shows 30 or 40 most of the time: pick 60 for the most frames."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    if-lez v2, :cond_3

    const/4 v0, 0x1

    .line 332
    aget v3, v1, v0

    if-eq v3, v2, :cond_3

    aget v3, v1, v4

    if-lez v3, :cond_3

    .line 333
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "This screen has no mode that "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " fps divides evenly, so it will run at "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v1, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fps on a "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v1, v4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " Hz screen mode (smooth). With 120 Hz available, "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fps is used as chosen."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    if-lez v2, :cond_4

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "At most "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fps: the phone works less, so it runs cooler and throttles later. If the game can\'t reach "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " it simply runs as fast as it can; the cap never lowers it further."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 335
    :cond_4
    const-string v0, "No cap: the game runs with plain vsync exactly like the original port. This is the smoothest setting."

    .line 339
    :goto_1
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->pacingNote:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_2
    return-void
.end method

.method private refreshPhoneStatus()V
    .locals 4

    .line 296
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->phoneStatus:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 297
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 299
    :try_start_0
    const-string v1, "power"

    invoke-virtual {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-eqz v1, :cond_1

    .line 300
    invoke-virtual {v1}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 301
    const-string v2, "\u26a0 Power saving is ON. It limits the CPU and keeps the screen at 60 Hz. Turn it off for Skyrim.\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz v1, :cond_2

    .line 303
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_2

    .line 304
    invoke-virtual {v1}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    .line 306
    const-string v2, "\u26a0 Phone is hot ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/tj/skyrim/LauncherActivity;->thermalName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "). Android is slowing the CPU and GPU right now, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "so any game runs badly. Let it cool down and unplug the charger before playing.\n"

    .line 307
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 313
    :catchall_0
    :cond_2
    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->maxHz(Landroid/app/Activity;)I

    move-result v1

    if-lez v1, :cond_3

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->maxHz(Landroid/app/Activity;)I

    move-result v1

    const/16 v2, 0x5a

    if-ge v1, v2, :cond_3

    .line 314
    const-string v1, "\u26a0 Screen is limited to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/tj/skyrim/LauncherActivity;->maxHz(Landroid/app/Activity;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Hz (Settings \u2192 Display \u2192 Motion smoothness is set to Standard, or Power saving is on). Set it to Adaptive so 40 fps can be paced evenly.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    :cond_3
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->phoneStatus:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->phoneStatus:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_4

    const/4 v0, 0x0

    goto :goto_0

    :cond_4
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private refreshRscaleLabel()V
    .locals 5

    .line 2333
    const-string v0, ""

    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->rscaleLabel:Landroid/widget/TextView;

    if-nez v1, :cond_0

    return-void

    .line 2334
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->rscale()I

    move-result v1

    .line 2337
    :try_start_0
    const-string v2, "aspect"

    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->modes(I)[[I

    move-result-object v2

    const-string v3, "res"

    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v3

    aget-object v2, v2, v3

    .line 2338
    invoke-static {v2, v1}, Lcom/tj/skyrim/LauncherActivity;->scaledMode([II)[I

    move-result-object v2

    .line 2339
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    aget v4, v2, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " x "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    aget v2, v2, v4

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v2, v0

    .line 2343
    :goto_0
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->rscaleLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Render scale: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "  ("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x64

    if-lt v1, v0, :cond_2

    .line 2344
    const-string v0, "  - full resolution"

    goto :goto_2

    :cond_2
    const-string v0, "  - less GPU work and heat; sharpening keeps it crisp"

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2343
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private refreshSkse()V
    .locals 1

    .line 1524
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->skseStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/tj/skyrim/Skse;->status(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private removeModPick(Ljava/io/File;)V
    .locals 4

    .line 1275
    invoke-static {p1}, Lcom/tj/skyrim/ModInstaller;->installedMods(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 1276
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1277
    const-string p1, "No mods installed by Skyrim+ Remastered - [Ghost Edition] (mods copied in by hand are removed from Data by hand)."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1280
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Remove which mod?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 1281
    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/tj/skyrim/LauncherActivity$24;

    invoke-direct {v3, p0, v0, p1}, Lcom/tj/skyrim/LauncherActivity$24;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/util/List;Ljava/io/File;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 1293
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private removeModRun(Ljava/io/File;Ljava/lang/String;)V
    .locals 5

    .line 1299
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x14

    .line 1300
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1301
    const-string v1, "Deleting the files it installed\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1302
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Removing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1303
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 1304
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/tj/skyrim/LauncherActivity$25;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/tj/skyrim/LauncherActivity$25;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1330
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private renderScaleRow(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 2348
    const-string v0, ""

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->rscaleLabel:Landroid/widget/TextView;

    const/16 v1, 0xff

    const/16 v3, 0xff

    const/16 v4, 0xff

    .line 2349
    invoke-static {v4, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2350
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v1, 0xa

    .line 2351
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V
    const v1, 0xbfffffff
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 2352
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->rscale()I

    move-result v1

    add-int/lit8 v1, v1, -0x32

    div-int/lit8 v1, v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2353
    new-instance v1, Lcom/tj/skyrim/LauncherActivity$41;

    invoke-direct {v1, p0}, Lcom/tj/skyrim/LauncherActivity$41;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2368
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2369
    const-string v0, "Lower it for more FPS and a cooler phone (the GPU draws fewer pixels; menus and text scale with it). 100% = exactly the resolution above."

    const/16 v1, 0xd

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/tj/skyrim/LauncherActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 2370
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshRscaleLabel()V

    return-void
.end method

.method private requestAllFiles()V
    .locals 4

    const-string v0, "package:"

    .line 1069
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1070
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1071
    invoke-virtual {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1073
    :catch_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private requestStorage()V
    .locals 2

    .line 1040
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/tj/skyrim/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private rscale()I
    .locals 2

    .line 2319
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "rscale"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x32

    .line 2320
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 2321
    rem-int/lit8 v0, p0, 0x5

    sub-int/2addr p0, v0

    return p0
.end method

.method private static ruleHint(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    .line 1602
    const-string p0, ""

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1603
    :goto_0
    const-string v0, "selectexactlyone"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "pick one"

    return-object p0

    .line 1604
    :cond_1
    const-string v0, "selectatmostone"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "pick one or none"

    return-object p0

    .line 1605
    :cond_2
    const-string v0, "selectatleastone"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "pick at least one"

    return-object p0

    .line 1606
    :cond_3
    const-string v0, "selectall"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "all included"

    return-object p0

    .line 1607
    :cond_4
    const-string p0, "pick any"

    return-object p0
.end method

.method private runModInstall(Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Ljava/util/List;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Lcom/tj/skyrim/ModInstaller$Layout;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/tj/skyrim/ModInstaller$FileOp;",
            ">;Z)V"
        }
    .end annotation

    .line 1719
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x14

    .line 1720
    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v2

    invoke-virtual {v6, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1721
    const-string v0, "Starting\u2026"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1722
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Installing "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v9

    .line 1723
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1724
    new-instance v10, Ljava/lang/Thread;

    new-instance v0, Lcom/tj/skyrim/LauncherActivity$38;

    move-object v1, p0

    move-object v7, p1

    move-object v3, p2

    move-object v2, p3

    move-object v8, p4

    move-object/from16 v4, p5

    move/from16 v5, p6

    invoke-direct/range {v0 .. v9}, Lcom/tj/skyrim/LauncherActivity$38;-><init>(Lcom/tj/skyrim/LauncherActivity;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/io/File;Ljava/util/List;ZLandroid/widget/TextView;Ljava/io/File;Ljava/lang/String;Landroid/app/AlertDialog;)V

    const-string p0, "mod-install"

    invoke-direct {v10, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1769
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private saveChoices()V
    .locals 4

    .line 1837
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1838
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1839
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 1841
    :cond_0
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1842
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 1844
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private saveMods(Ljava/util/List;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1243
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "mods"

    invoke-static {p1, p2}, Lcom/tj/skyrim/Plugins;->encode(Ljava/util/List;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static scaledMode([II)[I
    .locals 6

    const/16 v0, 0x64

    if-lt p1, v0, :cond_0

    return-object p0

    :cond_0
    const/4 v1, 0x1

    .line 2327
    aget v2, p0, v1

    mul-int/2addr v2, p1

    div-int/2addr v2, v0

    and-int/lit8 p1, v2, -0x2

    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v2, 0x0

    .line 2328
    aget v2, p0, v2

    int-to-long v2, v2

    int-to-long v4, p1

    mul-long/2addr v2, v4

    aget p0, p0, v1

    int-to-long v4, p0

    div-long/2addr v2, v4

    const-wide/16 v4, -0x2

    and-long v1, v2, v4

    long-to-int p0, v1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 2329
    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method private screen()[I
    .locals 2

    .line 134
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 135
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 136
    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v1, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method private sel(Ljava/lang/String;)I
    .locals 0

    .line 1848
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/Spinner;

    invoke-virtual {p0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p0

    return p0
.end method

.method private settleLastSession(Ljava/io/File;)V
    .locals 10

    .line 2096
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "drvRunning"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2098
    :cond_0
    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "drvStarted"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 2099
    new-instance v1, Ljava/io/File;

    const-string v5, "port/session_end.txt"

    invoke-direct {v1, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2100
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    const/4 v5, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    const-wide/16 v8, 0x7d0

    add-long/2addr v6, v8

    cmp-long p1, v6, v3

    if-ltz p1, :cond_1

    move p1, v5

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 2101
    :goto_0
    iget-object v3, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    if-nez p1, :cond_2

    .line 2103
    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->driverStat(Ljava/lang/String;)Lcom/tj/skyrim/DriverPick$Stat;

    move-result-object p0

    .line 2104
    iget p1, p0, Lcom/tj/skyrim/DriverPick$Stat;->fails:I

    add-int/2addr p1, v5

    iput p1, p0, Lcom/tj/skyrim/DriverPick$Stat;->fails:I

    .line 2105
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "drvstat:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/tj/skyrim/DriverPick$Stat;->encode()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v2, p1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2107
    :cond_2
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2108
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_3
    :goto_1
    return-void
.end method

.method private sha1(Ljava/io/File;)Ljava/lang/String;
    .locals 10

    .line 1171
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sha1:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1172
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1173
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1174
    const-string v4, "="

    if-eqz v2, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1177
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1178
    :try_start_1
    const-string p1, "SHA-1"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/high16 v5, 0x10000

    .line 1179
    new-array v5, v5, [B

    .line 1181
    :goto_0
    invoke-virtual {v2, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_1

    invoke-virtual {p1, v5, v7, v6}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 1182
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1183
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v6, p1

    :goto_1
    if-ge v7, v6, :cond_2

    aget-byte v8, p1, v7

    const-string v9, "%02x"

    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1184
    :cond_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1185
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1191
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-object p1

    :catchall_0
    move-exception p0

    move-object v3, v2

    goto :goto_2

    :catchall_1
    move-exception p0

    :goto_2
    if-eqz v3, :cond_3

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 1193
    :catch_1
    :cond_3
    throw p0

    :catch_2
    move-object v2, v3

    :catch_3
    if-eqz v2, :cond_4

    .line 1191
    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :cond_4
    return-object v3
.end method

.method private shareLogs()V
    .locals 13

    .line 2019
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "folder"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2020
    const-string v0, "Choose your Skyrim folder first."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2021
    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2022
    new-instance v0, Ljava/io/File;

    const-string v4, "port"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2023
    new-instance v3, Ljava/io/File;

    const-string v4, "save/Documents/My Games/Skyrim"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v4, 0xb

    .line 2024
    new-array v5, v4, [Ljava/io/File;

    new-instance v6, Ljava/io/File;

    const-string v7, "log.txt"

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v7, 0x0

    aput-object v6, v5, v7

    new-instance v6, Ljava/io/File;

    const-string v8, "plus_log.txt"

    invoke-direct {v6, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v6, v5, v1

    new-instance v6, Ljava/io/File;

    const-string v8, "last_exit.txt"

    invoke-direct {v6, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x2

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "session_end.txt"

    invoke-direct {v6, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x3

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "skse_android.log"

    invoke-direct {v6, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x4

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "dxvk.conf"

    invoke-direct {v6, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x5

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "SKSE/skse.log"

    invoke-direct {v6, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x6

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "SkyrimPrefs.ini"

    invoke-direct {v6, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x7

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "Skyrim.ini"

    invoke-direct {v6, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v8, 0x8

    aput-object v6, v5, v8

    new-instance v6, Ljava/io/File;

    const-string v8, "RendererInfo.txt"

    invoke-direct {v6, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v3, 0x9

    aput-object v6, v5, v3

    new-instance v3, Ljava/io/File;

    const-string v6, "save/Documents/Skyrim/Plugins.txt"

    invoke-direct {v3, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v0, 0xa

    aput-object v3, v5, v0

    .line 2028
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd-HHmmss"

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v3, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 2029
    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 2030
    new-instance v6, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "SkyrimPlus-logs-"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".zip"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2033
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 2034
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v3}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 v3, 0x10000

    .line 2036
    :try_start_1
    new-array v3, v3, [B

    move v8, v7

    move v9, v8

    :goto_0
    if-ge v8, v4, :cond_3

    .line 2037
    aget-object v10, v5, v8

    .line 2038
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-nez v11, :cond_1

    goto :goto_2

    .line 2039
    :cond_1
    new-instance v11, Ljava/util/zip/ZipEntry;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 2040
    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2041
    :goto_1
    :try_start_2
    invoke-virtual {v11, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_2

    invoke-virtual {v0, v3, v7, v10}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :cond_2
    :try_start_3
    invoke-virtual {v11}, Ljava/io/FileInputStream;->close()V

    .line 2042
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v9, v9, 0x1

    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 2041
    invoke-virtual {v11}, Ljava/io/FileInputStream;->close()V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2046
    :cond_3
    :try_start_4
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    if-nez v9, :cond_4

    .line 2053
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    const-string v0, "No logs yet: play once first."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2054
    :cond_4
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Logs ready"

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " log files are in Download/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2055
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". On Discord tap + and pick that file from Download (or Files > Download)."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "OK"

    .line 2057
    invoke-virtual {p0, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :catchall_1
    move-exception v2

    .line 2046
    :try_start_5
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 2047
    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception v0

    .line 2049
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not write the logs to Download: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (allow All files access, then try again)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 2050
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showModStep(Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Lcom/tj/skyrim/ModInstaller$Choices;ILjava/util/ArrayList;Ljava/util/Set;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Lcom/tj/skyrim/ModInstaller$Layout;",
            "Ljava/lang/String;",
            "Lcom/tj/skyrim/ModInstaller$Choices;",
            "I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1612
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v9, p8

    invoke-interface {v9, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual/range {p5 .. p6}, Lcom/tj/skyrim/ModInstaller$Choices;->defaults(I)V

    :cond_0
    move-object/from16 v8, p5

    .line 1613
    iget-object v0, v8, Lcom/tj/skyrim/ModInstaller$Choices;->m:Lcom/tj/skyrim/ModInstaller$Fomod;

    iget-object v0, v0, Lcom/tj/skyrim/ModInstaller$Fomod;->steps:Ljava/util/List;

    move/from16 v4, p6

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/tj/skyrim/ModInstaller$Step;

    .line 1614
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1615
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1616
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 1617
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v2

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v6}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v2, v7, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1618
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1619
    new-array v7, v10, [Ljava/lang/Runnable;

    .line 1620
    new-instance v1, Lcom/tj/skyrim/LauncherActivity$35;

    move-object v2, p0

    move-object v6, v5

    move v5, v4

    move-object v4, v8

    invoke-direct/range {v1 .. v7}, Lcom/tj/skyrim/LauncherActivity$35;-><init>(Lcom/tj/skyrim/LauncherActivity;Landroid/widget/LinearLayout;Lcom/tj/skyrim/ModInstaller$Choices;ILcom/tj/skyrim/ModInstaller$Step;[Ljava/lang/Runnable;)V

    move-object v5, v6

    const/4 v12, 0x0

    aput-object v1, v7, v12

    .line 1673
    aget-object v1, v7, v12

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1674
    invoke-static/range {p5 .. p6}, Lcom/tj/skyrim/LauncherActivity;->nextVisibleStep(Lcom/tj/skyrim/ModInstaller$Choices;I)I

    .line 1675
    invoke-virtual/range {p7 .. p7}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v1, v10

    .line 1676
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v7, p4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1677
    iget-object v6, v5, Lcom/tj/skyrim/ModInstaller$Step;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "Options"

    goto :goto_0

    :cond_1
    iget-object v6, v5, Lcom/tj/skyrim/ModInstaller$Step;->name:Ljava/lang/String;

    :goto_0
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " (step "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1678
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v3, 0x0

    .line 1679
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1680
    invoke-static/range {p5 .. p6}, Lcom/tj/skyrim/LauncherActivity;->nextVisibleStep(Lcom/tj/skyrim/ModInstaller$Choices;I)I

    move-result v1

    if-gez v1, :cond_2

    const-string v1, "Install"

    goto :goto_1

    :cond_2
    const-string v1, "Next"

    :goto_1
    move-object v13, v1

    new-instance v1, Lcom/tj/skyrim/LauncherActivity$36;

    move-object v2, p0

    move-object v6, p1

    move-object/from16 v8, p3

    move-object/from16 v3, p5

    move/from16 v4, p6

    move-object/from16 v10, p7

    move-object v11, v9

    move-object v9, v7

    move-object/from16 v7, p2

    invoke-direct/range {v1 .. v11}, Lcom/tj/skyrim/LauncherActivity$36;-><init>(Lcom/tj/skyrim/LauncherActivity;Lcom/tj/skyrim/ModInstaller$Choices;ILcom/tj/skyrim/ModInstaller$Step;Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/Set;)V

    invoke-virtual {v0, v13, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1704
    invoke-virtual/range {p7 .. p7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1705
    new-instance v1, Lcom/tj/skyrim/LauncherActivity$37;

    move-object v2, p0

    move-object v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v3, p7

    move-object/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/tj/skyrim/LauncherActivity$37;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/util/ArrayList;Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Lcom/tj/skyrim/ModInstaller$Choices;Ljava/util/Set;)V

    const-string p0, "Back"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1714
    :cond_3
    invoke-virtual {v0, v12}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showMods()V
    .locals 17

    move-object/from16 v1, p0

    .line 1334
    invoke-direct {v1}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v9

    const/4 v10, 0x0

    if-nez v9, :cond_0

    .line 1336
    const-string v0, "SETUP"

    invoke-direct {v1, v0}, Lcom/tj/skyrim/LauncherActivity;->showNordicSection(Ljava/lang/String;)V

    .line 1337
    const-string v0, "Choose your Skyrim folder first."

    invoke-static {v1, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1340
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v2, "port/save"

    invoke-direct {v0, v9, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1341
    invoke-static {v0}, Lcom/tj/skyrim/Plugins;->file(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 1342
    invoke-static {v2}, Lcom/tj/skyrim/Plugins;->managed(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1343
    invoke-static {v2}, Lcom/tj/skyrim/Plugins;->listed(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 1344
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "Your own Plugins.txt"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Skyrim+ Remastered - [Ghost Edition] is leaving your own Plugins.txt ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1345
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " plugins) exactly as it is. Use the Mods list instead? Your file is kept next to it as Plugins.txt.bak, and the mods it turns on are ticked in the list, in the same order."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Lcom/tj/skyrim/LauncherActivity$26;

    invoke-direct {v4, v1, v0, v2}, Lcom/tj/skyrim/LauncherActivity$26;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/util/List;)V

    .line 1348
    const-string v0, "Use the Mods list"

    invoke-virtual {v3, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Keep mine"

    const/4 v2, 0x0

    .line 1369
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 1372
    :cond_1
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1373
    invoke-direct {v1, v3}, Lcom/tj/skyrim/LauncherActivity;->modOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object v2

    .line 1374
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v11, "REMOVE MOD"

    const-string v12, "MODS"

    const/4 v13, -0x1

    const/4 v14, 0x1

    if-eqz v0, :cond_3

    .line 1375
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1376
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1377
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1378
    const-string v3, "No ESP/ESM plugins found in your Data folder.\n\nUse INSTALL MOD to select a previously extracted mod folder. Skyrim+ Remastered - [Ghost Edition] will install the supported Data files without downloading anything."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41700000    # 15.0f

    .line 1379
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1380
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1381
    new-instance v2, Lcom/tj/skyrim/LauncherActivity$27;

    invoke-direct {v2, v1}, Lcom/tj/skyrim/LauncherActivity$27;-><init>(Lcom/tj/skyrim/LauncherActivity;)V

    const-string v3, "\u2726  INSTALL MOD"

    invoke-static {v1, v3, v14, v2}, Lcom/tj/skyrim/NordicLauncherView;->action(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 1384
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-direct {v1, v4}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1386
    invoke-static {v9}, Lcom/tj/skyrim/ModInstaller;->installedMods(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1387
    new-instance v2, Lcom/tj/skyrim/LauncherActivity$28;

    invoke-direct {v2, v1, v9}, Lcom/tj/skyrim/LauncherActivity$28;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;)V

    invoke-static {v1, v11, v10, v2}, Lcom/tj/skyrim/NordicLauncherView;->action(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 1390
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1392
    :cond_2
    iput-object v12, v1, Lcom/tj/skyrim/LauncherActivity;->currentNordicPage:Ljava/lang/String;

    .line 1393
    invoke-direct {v1}, Lcom/tj/skyrim/LauncherActivity;->nordicActions()Lcom/tj/skyrim/NordicLauncherView$Actions;

    move-result-object v2

    invoke-static {v1, v12, v0, v2}, Lcom/tj/skyrim/ApprovedLauncherView;->createPage(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;Lcom/tj/skyrim/NordicLauncherView$Actions;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/tj/skyrim/LauncherActivity;->setContentView(Landroid/view/View;)V

    return-void

    .line 1396
    :cond_3
    iget-object v0, v1, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v4, "dlc"

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    .line 1397
    const-string v0, "Data"

    invoke-static {v9, v0}, Lcom/tj/skyrim/Plugins;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1398
    new-instance v15, Landroid/widget/ScrollView;

    invoke-direct {v15, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object v7, v3

    move-object v3, v2

    .line 1399
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1400
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1401
    invoke-direct {v1, v4}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v6

    const/16 v8, 0x8

    move/from16 v16, v10

    invoke-direct {v1, v8}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v4}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v8}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v6, v10, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1402
    invoke-virtual {v15, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1403
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1404
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v10}, Lcom/tj/skyrim/Plugins;->header(Ljava/io/File;)Lcom/tj/skyrim/Plugins$Info;

    move-result-object v10

    invoke-interface {v4, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1405
    :cond_4
    new-array v8, v14, [Ljava/lang/Runnable;

    move v6, v5

    move-object v5, v0

    .line 1406
    new-instance v0, Lcom/tj/skyrim/LauncherActivity$29;

    invoke-direct/range {v0 .. v8}, Lcom/tj/skyrim/LauncherActivity$29;-><init>(Lcom/tj/skyrim/LauncherActivity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/Map;Ljava/io/File;ZLjava/util/Set;[Ljava/lang/Runnable;)V

    aput-object v0, v8, v16

    .line 1469
    aget-object v0, v8, v16

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1472
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1473
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1474
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1475
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " MOD PLUGINS IN DATA  \u2022  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1476
    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " ENABLED  \u2022  Scroll down to see every entry. Masters load first."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1475
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1477
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1480
    invoke-virtual {v15, v2}, Landroid/widget/ScrollView;->removeView(Landroid/view/View;)V

    .line 1481
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1482
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move/from16 v0, v16

    .line 1483
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1484
    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1485
    new-instance v0, Lcom/tj/skyrim/LauncherActivity$30;

    move-object v2, v3

    move v5, v6

    move-object v3, v7

    move-object v4, v9

    move/from16 v6, v16

    invoke-direct/range {v0 .. v5}, Lcom/tj/skyrim/LauncherActivity$30;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/util/List;Ljava/util/Set;Ljava/io/File;Z)V

    move-object v3, v2

    const-string v2, "\u2713   SAVE MOD ORDER"

    invoke-static {v1, v2, v14, v0}, Lcom/tj/skyrim/NordicLauncherView;->action(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 1500
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2e

    invoke-direct {v1, v5}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v9

    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v2, v6, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v9, 0x6

    .line 1501
    invoke-direct {v1, v9}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v9

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1502
    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1503
    new-instance v0, Lcom/tj/skyrim/LauncherActivity$31;

    invoke-direct {v0, v1, v7, v3, v8}, Lcom/tj/skyrim/LauncherActivity$31;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/util/Set;Ljava/util/List;[Ljava/lang/Runnable;)V

    const-string v2, "ALL OFF"

    invoke-static {v1, v2, v6, v0}, Lcom/tj/skyrim/NordicLauncherView;->action(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 1506
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v3

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1508
    new-instance v0, Lcom/tj/skyrim/LauncherActivity$32;

    invoke-direct {v0, v1, v4}, Lcom/tj/skyrim/LauncherActivity$32;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;)V

    invoke-static {v1, v11, v6, v0}, Lcom/tj/skyrim/NordicLauncherView;->action(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 1511
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1512
    iput-object v12, v1, Lcom/tj/skyrim/LauncherActivity;->currentNordicPage:Ljava/lang/String;

    .line 1513
    invoke-direct {v1}, Lcom/tj/skyrim/LauncherActivity;->nordicActions()Lcom/tj/skyrim/NordicLauncherView$Actions;

    move-result-object v0

    invoke-static {v1, v12, v10, v0}, Lcom/tj/skyrim/ApprovedLauncherView;->createPage(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;Lcom/tj/skyrim/NordicLauncherView$Actions;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/tj/skyrim/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 1514
    invoke-direct {v1}, Lcom/tj/skyrim/LauncherActivity;->applyImmersive()V

    return-void
.end method

.method private showNordicHome()V
    .locals 1

    .line 954
    const-string v0, "HOME"

    iput-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->currentNordicPage:Ljava/lang/String;

    .line 955
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->nordicActions()Lcom/tj/skyrim/NordicLauncherView$Actions;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/tj/skyrim/ApprovedLauncherView;->createHome(Landroid/app/Activity;Lcom/tj/skyrim/NordicLauncherView$Actions;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 956
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->applyImmersive()V

    return-void
.end method

.method private showNordicSection(Ljava/lang/String;)V
    .locals 2

    .line 960
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->nordicSettings:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 961
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->showNordicHome()V

    return-void

    .line 962
    :cond_0
    iput-object p1, p0, Lcom/tj/skyrim/LauncherActivity;->currentNordicPage:Ljava/lang/String;

    .line 963
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->nordicActions()Lcom/tj/skyrim/NordicLauncherView$Actions;

    move-result-object v1

    invoke-static {p0, p1, v0, v1}, Lcom/tj/skyrim/ApprovedLauncherView;->createPage(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;Lcom/tj/skyrim/NordicLauncherView$Actions;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 964
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->applyImmersive()V

    return-void
.end method

.method private smartMode([I)[I
    .locals 8

    .line 2374
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v1, "smartscale2"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v1, "sharpen3"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2376
    :cond_0
    const-string v0, "aspect"

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->modes(I)[[I

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    const/4 v4, 0x1

    .line 2377
    aget v5, v3, v4

    aget v6, p1, v4

    if-ge v5, v6, :cond_2

    mul-int/lit8 v7, v5, 0x5

    mul-int/lit8 v6, v6, 0x4

    if-lt v7, v6, :cond_2

    if-eqz v1, :cond_1

    aget v4, v1, v4

    if-le v5, v4, :cond_2

    :cond_1
    move-object v1, v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    return-object v1

    :cond_5
    :goto_1
    return-object p1
.end method

.method private spinner(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;
    .locals 5

    .line 511
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 512
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 513
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 514
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 515
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41800000    # 16.0f

    .line 516
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p3, 0xe1

    const/16 v3, 0xd2

    const/16 v4, 0xe6

    .line 517
    invoke-static {v4, p3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 518
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p3, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    new-instance p3, Landroid/widget/Spinner;

    invoke-direct {p3, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 520
    invoke-static {p0, p4}, Lcom/tj/skyrim/NordicLauncherView;->spinnerAdapter(Landroid/content/Context;[Ljava/lang/String;)Landroid/widget/ArrayAdapter;

    move-result-object v2

    .line 521
    invoke-virtual {p3, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 522
    iget-object v2, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, p2, p5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p5

    array-length p4, p4

    add-int/lit8 p4, p4, -0x1

    invoke-static {p5, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 523
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p5, 0x104

    invoke-direct {p0, p5}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result p5

    invoke-direct {p4, p5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 524
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 525
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->spinners:Ljava/util/Map;

    invoke-interface {p0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p3
.end method

.method private startModInstall(Ljava/io/File;)V
    .locals 14

    .line 1545
    invoke-static {p1}, Lcom/tj/skyrim/Skse;->findPackage(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/tj/skyrim/Skse;->installed(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->installSkse(Ljava/io/File;)V

    return-void

    .line 1546
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v3

    const/4 v0, 0x0

    if-eqz v3, :cond_1

    .line 1547
    const-string v1, "Data"

    invoke-static {v3, v1}, Lcom/tj/skyrim/Plugins;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    move-object v4, v1

    goto :goto_0

    :cond_1
    move-object v4, v0

    .line 1548
    :goto_0
    const-string v1, "Install a mod"

    if-nez v4, :cond_2

    const-string p1, "Choose your Skyrim folder (with its Data folder) first."

    invoke-direct {p0, v1, p1}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1549
    :cond_2
    invoke-static {p1}, Lcom/tj/skyrim/ModInstaller;->detect(Ljava/io/File;)Lcom/tj/skyrim/ModInstaller$Layout;

    move-result-object v5

    .line 1550
    iget-object v2, v5, Lcom/tj/skyrim/ModInstaller$Layout;->error:Ljava/lang/String;

    if-eqz v2, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v5, Lcom/tj/skyrim/ModInstaller$Layout;->error:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1551
    :cond_3
    iget-object p1, v5, Lcom/tj/skyrim/ModInstaller$Layout;->config:Ljava/io/File;

    const-string v8, "Cancel"

    const-string v9, "Install"

    const-string v2, "Install "

    if-nez p1, :cond_7

    .line 1552
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1553
    iget-object v1, v5, Lcom/tj/skyrim/ModInstaller$Layout;->root:Ljava/io/File;

    invoke-static {v1, p1}, Lcom/tj/skyrim/ModInstaller;->plainPlan(Ljava/io/File;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 1554
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "Goes into Data:\n"

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1556
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v11, "\n"

    if-eqz v10, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/tj/skyrim/ModInstaller$FileOp;

    const-string v12, "\u2022 "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v10, Lcom/tj/skyrim/ModInstaller$FileOp;->source:Ljava/lang/String;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v10, v10, Lcom/tj/skyrim/ModInstaller$FileOp;->folder:Z

    if-eqz v10, :cond_4

    const-string v10, "/"

    goto :goto_2

    :cond_4
    const-string v10, ""

    :goto_2
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1557
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "\nLeft out (not game files): "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/tj/skyrim/LauncherActivity;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1558
    :cond_6
    const-string p1, "\nThe files are moved out of the folder you picked, so no extra space is used."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1559
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v5, Lcom/tj/skyrim/ModInstaller$Layout;->name:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/tj/skyrim/LauncherActivity$33;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/tj/skyrim/LauncherActivity$33;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/util/List;)V

    .line 1560
    invoke-virtual {p1, v9, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1566
    invoke-virtual {p0, v8, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_7
    move-object v13, v2

    move-object v2, p0

    move-object p0, v13

    .line 1571
    :try_start_0
    iget-object p1, v5, Lcom/tj/skyrim/ModInstaller$Layout;->config:Ljava/io/File;

    invoke-static {p1}, Lcom/tj/skyrim/ModInstaller;->parse(Ljava/io/File;)Lcom/tj/skyrim/ModInstaller$Fomod;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1576
    iget-object v1, p1, Lcom/tj/skyrim/ModInstaller$Fomod;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, v5, Lcom/tj/skyrim/ModInstaller$Layout;->name:Ljava/lang/String;

    goto :goto_3

    :cond_8
    iget-object v1, p1, Lcom/tj/skyrim/ModInstaller$Fomod;->name:Ljava/lang/String;

    :goto_3
    move-object v6, v1

    .line 1577
    new-instance v7, Lcom/tj/skyrim/ModInstaller$Choices;

    invoke-direct {v7, p1, v4}, Lcom/tj/skyrim/ModInstaller$Choices;-><init>(Lcom/tj/skyrim/ModInstaller$Fomod;Ljava/io/File;)V

    const/4 p1, -0x1

    .line 1578
    invoke-static {v7, p1}, Lcom/tj/skyrim/LauncherActivity;->nextVisibleStep(Lcom/tj/skyrim/ModInstaller$Choices;I)I

    move-result p1

    if-gez p1, :cond_9

    .line 1580
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "This mod has no options. Install it into Data?"

    .line 1581
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v1, Lcom/tj/skyrim/LauncherActivity$34;

    invoke-direct/range {v1 .. v7}, Lcom/tj/skyrim/LauncherActivity$34;-><init>(Lcom/tj/skyrim/LauncherActivity;Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Lcom/tj/skyrim/ModInstaller$Choices;)V

    .line 1582
    invoke-virtual {p0, v9, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1588
    invoke-virtual {p0, v8, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 1591
    :cond_9
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move v7, p1

    invoke-direct/range {v1 .. v9}, Lcom/tj/skyrim/LauncherActivity;->showModStep(Ljava/io/File;Ljava/io/File;Lcom/tj/skyrim/ModInstaller$Layout;Ljava/lang/String;Lcom/tj/skyrim/ModInstaller$Choices;ILjava/util/ArrayList;Ljava/util/Set;)V

    return-void

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 1573
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "This mod\'s installer file (fomod/ModuleConfig.xml) cannot be read: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, v1, p0}, Lcom/tj/skyrim/LauncherActivity;->message(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 2

    .line 500
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p2, p3

    .line 502
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p2, 0xff

    const/16 p3, 0xff

    const/16 v1, 0xff

    .line 503
    invoke-static {v1, p2, p3}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    const/4 p2, 0x0

    const/4 p3, 0x1

    .line 504
    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    const/4 p2, 0x6

    .line 505
    invoke-direct {p0, p2}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result p2

    const/4 p3, 0x2

    invoke-direct {p0, p3}, Lcom/tj/skyrim/LauncherActivity;->dp(I)I

    move-result p0

    const/4 p3, 0x0

    invoke-virtual {v0, p3, p2, p3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 506
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static thermalName(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 290
    const-string p0, "?"

    return-object p0

    .line 289
    :pswitch_0
    const-string p0, "shutdown"

    return-object p0

    .line 288
    :pswitch_1
    const-string p0, "emergency"

    return-object p0

    .line 287
    :pswitch_2
    const-string p0, "critical"

    return-object p0

    .line 286
    :pswitch_3
    const-string p0, "severe"

    return-object p0

    .line 285
    :pswitch_4
    const-string p0, "moderate"

    return-object p0

    .line 284
    :pswitch_5
    const-string p0, "light"

    return-object p0

    .line 283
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

.method private tickInstalledPlugins(Ljava/util/List;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1774
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1775
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1776
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->gameDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "port/save"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/tj/skyrim/Plugins;->file(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/tj/skyrim/Plugins;->managed(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_4

    .line 1777
    :cond_1
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1778
    invoke-direct {p0, v1}, Lcom/tj/skyrim/LauncherActivity;->modOrder(Ljava/util/Set;)Ljava/util/List;

    move-result-object v2

    .line 1779
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1780
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 1782
    sget-object v5, Lcom/tj/skyrim/Plugins;->BASE:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    :goto_1
    if-ge v8, v6, :cond_3

    aget-object v10, v5, v8

    invoke-virtual {v10, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    or-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1783
    :cond_3
    sget-object v5, Lcom/tj/skyrim/Plugins;->DLC:[Ljava/lang/String;

    array-length v6, v5

    move v8, v7

    :goto_2
    if-ge v8, v6, :cond_4

    aget-object v10, v5, v8

    invoke-virtual {v10, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    or-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_4
    if-eqz v9, :cond_5

    goto :goto_0

    .line 1786
    :cond_5
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :cond_6
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    move-object v6, v8

    goto :goto_3

    :cond_7
    if-nez v6, :cond_8

    goto :goto_0

    .line 1788
    :cond_8
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1789
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1790
    const-string v3, "unofficial skyrim"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1791
    invoke-interface {v2, v6}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1792
    invoke-interface {v2, v7, v6}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0

    .line 1795
    :cond_9
    invoke-direct {p0, v2, v1}, Lcom/tj/skyrim/LauncherActivity;->saveMods(Ljava/util/List;Ljava/util/Set;)V

    :cond_a
    :goto_4
    return-object v0
.end method

.method private touchCheck(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 989
    const-string v0, "touch"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/tj/skyrim/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 990
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 991
    invoke-virtual {v1, p3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41600000    # 14.0f

    .line 992
    invoke-virtual {v1, p3}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 993
    invoke-interface {v0, p2, p4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {v1, p3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 994
    new-instance p3, Lcom/tj/skyrim/LauncherActivity$23;

    invoke-direct {p3, p0, v0, p2}, Lcom/tj/skyrim/LauncherActivity$23;-><init>(Lcom/tj/skyrim/LauncherActivity;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 999
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1000
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->touchQuickChecks:Ljava/util/Map;

    invoke-interface {p0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static treeToPath(Landroid/net/Uri;)Ljava/lang/String;
    .locals 4

    const-string v0, "/storage/"

    const/4 v1, 0x0

    .line 1134
    :try_start_0
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x3a

    .line 1135
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_0

    return-object v1

    :cond_0
    const/4 v3, 0x0

    .line 1137
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 1138
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1139
    const-string v2, "primary"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1140
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1141
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v0

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1
.end method

.method private unreadable(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 1057
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1058
    const-string v0, "cannot read"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static writeCustomTemplate(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    const-string v0, "; Skyrim+ Remastered - [Ghost Edition]: your own settings.\r\n; Every [Section] key=value you add below is applied over "

    .line 2527
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 2529
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " each time you press Play,\r\n; so the launcher never overwrites them. Remove a line to give the launcher the setting back.\r\n; Example (remove the ; to use it):\r\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2533
    const-string v0, "Skyrim.ini"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "; [Papyrus]\r\n; fUpdateBudgetMS=1.6\r\n"

    goto :goto_0

    :cond_1
    const-string p1, "; [Display]\r\n; iSize W=1280\r\n; iSize H=720\r\n"

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2529
    invoke-static {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private writeDxvkConf(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1939
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1940
    const-string v0, "fpscap"

    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->pacing(Landroid/app/Activity;I)[I

    move-result-object p0

    .line 1941
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "# Written by the Skyrim+ launcher each time you press Play.\nd3d9.floatEmulation = True\ndxvk.numCompilerThreads = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1953
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    const/4 v2, 0x2

    sub-int/2addr v1, v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1954
    aget v3, p0, v2

    if-lez v3, :cond_0

    .line 1958
    const-string v3, "# Frame cap: at most "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " fps; slower frames are never held back.\nd3d9.maxFrameRate = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1959
    aget p0, p0, v2

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1961
    :cond_0
    const-string p0, "# No frame cap: plain vsync, exactly as the original port runs.\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1963
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/tj/skyrim/LauncherActivity;->writeText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private writePrefs(Ljava/io/File;Ljava/io/File;[I)V
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 2382
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2383
    invoke-static {v1, v3}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;)V

    .line 2384
    const-string v4, "preset"

    invoke-direct {v0, v4}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v4

    .line 2385
    sget-object v5, Lcom/tj/skyrim/LauncherActivity;->PRESET_FILES:[Ljava/lang/String;

    aget-object v5, v5, v4

    move-object/from16 v6, p1

    invoke-static {v6, v5}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    .line 2388
    invoke-static {v5, v3, v6}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;Z)V

    .line 2389
    :cond_0
    invoke-direct {v0}, Lcom/tj/skyrim/LauncherActivity;->rscale()I

    move-result v7

    const/16 v8, 0x64

    if-ge v7, v8, :cond_1

    .line 2390
    invoke-static {v2, v7}, Lcom/tj/skyrim/LauncherActivity;->scaledMode([II)[I

    move-result-object v2

    goto :goto_0

    :cond_1
    invoke-direct {v0, v2}, Lcom/tj/skyrim/LauncherActivity;->smartMode([I)[I

    move-result-object v2

    .line 2392
    :goto_0
    iget-object v9, v0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    const/4 v10, 0x0

    if-ge v7, v8, :cond_2

    aget v11, v2, v10

    goto :goto_1

    :cond_2
    move v11, v10

    :goto_1
    const-string v12, "rsW"

    invoke-interface {v9, v12, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    if-ge v7, v8, :cond_3

    aget v7, v2, v6

    goto :goto_2

    :cond_3
    move v7, v10

    :goto_2
    const-string v8, "rsH"

    invoke-interface {v9, v8, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2393
    aget v7, v2, v10

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const-string v9, "Display"

    const-string v11, "iSize W"

    invoke-static {v3, v9, v11, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2394
    aget v2, v2, v6

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v7, "iSize H"

    invoke-static {v3, v9, v7, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2395
    const-string v2, "bFull Screen"

    const-string v7, "1"

    invoke-static {v3, v9, v2, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2396
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->AA_V:[I

    const-string v13, "aa"

    invoke-direct {v0, v13}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v13

    aget v2, v2, v13

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v13, "iMultiSample"

    invoke-static {v3, v9, v13, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2397
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->ANISO_V:[I

    const-string v13, "aniso"

    invoke-direct {v0, v13}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v13

    aget v2, v2, v13

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v13, "iMaxAnisotropy"

    invoke-static {v3, v9, v13, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2398
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->TEXQ_V:[I

    const-string v13, "texq"

    invoke-direct {v0, v13}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v13

    aget v2, v2, v13

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v13, "iTexMipMapSkip"

    invoke-static {v3, v9, v13, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2399
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->SHADOW_V:[I

    const-string v13, "shadow"

    invoke-direct {v0, v13}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v13

    aget v2, v2, v13

    .line 2400
    const-string v13, "iShadowMapResolution"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v9, v13, v14}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2401
    const-string v13, "iShadowMapResolutionPrimary"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v9, v13, v14}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v13, 0x200

    const/4 v14, 0x2

    .line 2402
    div-int/2addr v2, v14

    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v13, "iShadowMapResolutionSecondary"

    invoke-static {v3, v9, v13, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2403
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->DECALS_V:[I

    const-string v13, "decals"

    invoke-direct {v0, v13}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v13

    aget v2, v2, v13

    .line 2404
    const-string v13, "0"

    if-lez v2, :cond_4

    move-object v15, v7

    goto :goto_3

    :cond_4
    move-object v15, v13

    :goto_3
    move/from16 p1, v6

    const-string v6, "Decals"

    const-string v10, "bDecals"

    invoke-static {v3, v6, v10, v15}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-lez v2, :cond_5

    move-object v10, v7

    goto :goto_4

    :cond_5
    move-object v10, v13

    .line 2405
    :goto_4
    const-string v15, "bSkinnedDecals"

    invoke-static {v3, v6, v15, v10}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2406
    const-string v10, "uMaxDecals"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v3, v6, v10, v15}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2407
    div-int/lit8 v10, v2, 0xa

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    const-string v14, "uMaxSkinDecals"

    invoke-static {v3, v6, v14, v15}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2408
    const-string v6, "iMaxDecalsPerFrame"

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v9, v6, v10}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2409
    div-int/lit8 v2, v2, 0x28

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "iMaxSkinDecalsPerFrame"

    invoke-static {v3, v9, v6, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2410
    const-string v2, "blur"

    invoke-direct {v0, v2}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "Imagespace"

    const-string v10, "iRadialBlurLevel"

    invoke-static {v3, v6, v10, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2411
    sget-object v2, Lcom/tj/skyrim/LauncherActivity;->FADE_V:[Ljava/lang/String;

    const-string v6, "fade"

    invoke-direct {v0, v6}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v6

    aget-object v2, v2, v6

    .line 2412
    const-string v6, "fLODFadeOutMultObjects"

    const-string v10, "LOD"

    invoke-static {v3, v10, v6, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2413
    const-string v6, "fLODFadeOutMultItems"

    invoke-static {v3, v10, v6, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2414
    const-string v6, "fLODFadeOutMultActors"

    invoke-static {v3, v10, v6, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2415
    iget-object v2, v0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v6, "fxaa"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v2, v7

    goto :goto_5

    :cond_6
    move-object v2, v13

    :goto_5
    const-string v6, "bFXAAEnabled"

    invoke-static {v3, v9, v6, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2420
    iget-object v2, v0, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v6, "dof"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_7

    move-object v2, v7

    goto :goto_6

    :cond_7
    move-object v2, v13

    :goto_6
    const-string v6, "Imagespace"

    const-string v14, "bDoDepthOfField"

    invoke-static {v3, v6, v14, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2422
    const-string v2, "iPresentInterval"

    invoke-static {v3, v9, v2, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2423
    const-string v2, "fGrassStartFadeDistance"

    const-string v6, "Grass"

    const-string v14, "1500.0000"

    const-string v15, "bDrawLandShadows"

    move-object/from16 v16, v5

    const-string v5, "bTreesReceiveShadows"

    const-string v1, "512"

    move-object/from16 v17, v8

    const-string v8, "4000.0000"

    move-object/from16 v18, v12

    const-string v12, "fShadowDistance"

    move-object/from16 v19, v11

    const-string v11, "Water"

    move-object/from16 v20, v10

    const/4 v10, 0x2

    if-gt v4, v10, :cond_8

    .line 2425
    const-string v10, "2500.0000"

    filled-new-array {v14, v10, v8}, [Ljava/lang/String;

    move-result-object v10

    move-object/from16 v21, v10

    .line 2426
    const-string v10, "3000.0000"

    const-string v0, "5000.0000"

    filled-new-array {v14, v10, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 2427
    const-string v10, "256"

    filled-new-array {v10, v1, v1}, [Ljava/lang/String;

    move-result-object v10

    .line 2428
    filled-new-array {v13, v13, v7}, [Ljava/lang/String;

    move-result-object v22

    .line 2429
    filled-new-array {v13, v13, v7}, [Ljava/lang/String;

    move-result-object v23

    move-object/from16 v24, v0

    .line 2430
    const-string v0, "500"

    move-object/from16 v25, v10

    const-string v10, "750"

    move-object/from16 v26, v13

    const-string v13, "250"

    filled-new-array {v13, v0, v10}, [Ljava/lang/String;

    move-result-object v0

    .line 2431
    aget-object v10, v21, v4

    invoke-static {v3, v9, v12, v10}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2432
    aget-object v10, v23, v4

    invoke-static {v3, v9, v5, v10}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2433
    aget-object v10, v23, v4

    invoke-static {v3, v9, v15, v10}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2434
    aget-object v10, v24, v4

    invoke-static {v3, v6, v2, v10}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2435
    const-string v10, "iWaterReflectWidth"

    aget-object v13, v25, v4

    invoke-static {v3, v11, v10, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2436
    const-string v10, "iWaterReflectHeight"

    aget-object v13, v25, v4

    invoke-static {v3, v11, v10, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2437
    const-string v10, "bReflectLODObjects"

    aget-object v13, v22, v4

    invoke-static {v3, v11, v10, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2438
    const-string v10, "bReflectLODTrees"

    aget-object v13, v22, v4

    invoke-static {v3, v11, v10, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2439
    const-string v10, "bReflectLODLand"

    aget-object v13, v22, v4

    invoke-static {v3, v11, v10, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2440
    const-string v10, "iMaxDesired"

    aget-object v0, v0, v4

    const-string v13, "Particles"

    invoke-static {v3, v13, v10, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_8
    move-object/from16 v26, v13

    :goto_7
    const/4 v0, 0x4

    if-ne v4, v0, :cond_9

    .line 2445
    invoke-static {v3, v9, v12, v8}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2446
    const-string v10, "iBlurDeferredShadowMask"

    const-string v13, "3"

    invoke-static {v3, v9, v10, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2447
    const-string v10, "iWaterReflectWidth"

    invoke-static {v3, v11, v10, v1}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2448
    const-string v10, "iWaterReflectHeight"

    invoke-static {v3, v11, v10, v1}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2449
    const-string v1, "5500.0000"

    invoke-static {v3, v6, v2, v1}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    move-object/from16 v1, p0

    .line 2451
    iget-object v10, v1, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v13, "noshadows"

    invoke-interface {v10, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/widget/CheckBox;

    invoke-virtual {v10}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v10

    if-nez v10, :cond_c

    .line 2452
    iget-object v13, v1, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "noshadowsApplied"

    move/from16 v22, v10

    const/4 v10, 0x0

    invoke-interface {v13, v0, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v10, 0x2

    if-le v4, v10, :cond_a

    if-nez v16, :cond_d

    .line 2455
    :cond_a
    const-string v0, "2500.0000"

    const-string v10, "8000.0000"

    filled-new-array {v14, v0, v8, v10, v8}, [Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x4

    if-eq v4, v8, :cond_b

    .line 2456
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v10, 0x0

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    aget-object v0, v0, v8

    invoke-static {v3, v9, v12, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2457
    :cond_b
    const-string v0, "fInteriorShadowDistance"

    const-string v8, "3000.0000"

    invoke-static {v3, v9, v0, v8}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x2

    if-le v4, v10, :cond_d

    .line 2459
    invoke-static {v3, v9, v5, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2460
    invoke-static {v3, v9, v15, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_c
    move/from16 v22, v10

    .line 2463
    :cond_d
    :goto_8
    iget-object v0, v1, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v4, "cpusaver"

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 2465
    const-string v0, "fLODFadeOutMultObjects"

    const-string v4, "2.5"

    move-object/from16 v8, v20

    invoke-static {v3, v8, v0, v4}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2466
    const-string v0, "fLODFadeOutMultItems"

    const-string v4, "2.5"

    invoke-static {v3, v8, v0, v4}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2467
    const-string v0, "2000.0000"

    invoke-static {v3, v9, v12, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v26

    .line 2468
    invoke-static {v3, v9, v5, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2469
    invoke-static {v3, v9, v15, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2470
    const-string v4, "2000.0000"

    invoke-static {v3, v6, v2, v4}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2471
    const-string v2, "iMaxDesired"

    const-string v4, "250"

    const-string v6, "Particles"

    invoke-static {v3, v6, v2, v4}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2472
    const-string v2, "bReflectLODObjects"

    invoke-static {v3, v11, v2, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2473
    const-string v2, "bReflectLODTrees"

    invoke-static {v3, v11, v2, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2474
    const-string v2, "bReflectLODLand"

    invoke-static {v3, v11, v2, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_e
    move-object/from16 v0, v26

    :goto_9
    if-eqz v22, :cond_f

    .line 2478
    const-string v2, "0.0000"

    invoke-static {v3, v9, v12, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2479
    const-string v2, "fInteriorShadowDistance"

    const-string v4, "0.0000"

    invoke-static {v3, v9, v2, v4}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2480
    invoke-static {v3, v9, v5, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2481
    invoke-static {v3, v9, v15, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2483
    :cond_f
    iget-object v2, v1, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "noshadowsApplied"

    move/from16 v5, v22

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2484
    iget-object v2, v1, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v4, "subs"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_10

    move-object v2, v7

    goto :goto_a

    :cond_10
    move-object v2, v0

    :goto_a
    const-string v4, "Interface"

    const-string v5, "bDialogueSubtitles"

    invoke-static {v3, v4, v5, v2}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2485
    iget-object v2, v1, Lcom/tj/skyrim/LauncherActivity;->checks:Ljava/util/Map;

    const-string v4, "subsgen"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_11

    move-object v13, v7

    goto :goto_b

    :cond_11
    move-object v13, v0

    :goto_b
    const-string v0, "Interface"

    const-string v2, "bGeneralSubtitles"

    invoke-static {v3, v0, v2, v13}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2486
    sget-object v0, Lcom/tj/skyrim/LauncherActivity;->AUTOSAVE_V:[Ljava/lang/String;

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    const-string v4, "autosave"

    invoke-direct {v1, v4}, Lcom/tj/skyrim/LauncherActivity;->sel(Ljava/lang/String;)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v10, 0x0

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v0, v0, v2

    const-string v2, "SaveGame"

    const-string v4, "fAutosaveEveryXMins"

    invoke-static {v3, v2, v4, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2487
    const-string v0, "MAIN"

    const-string v2, "bGamepadEnable"

    invoke-static {v3, v0, v2, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2488
    const-string v0, "Controls"

    const-string v2, "bGamePadRumble"

    invoke-static {v3, v0, v2, v7}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2492
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v4, "SkyrimPrefs_custom.ini"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2493
    const-string v2, "SkyrimPrefs.ini"

    invoke-static {v0, v2}, Lcom/tj/skyrim/LauncherActivity;->writeCustomTemplate(Ljava/io/File;Ljava/lang/String;)V

    .line 2494
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2495
    invoke-static {v0, v2}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;)V

    .line 2496
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 2497
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v3, v7, v8, v6}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    :cond_13
    move-object/from16 v4, v19

    .line 2498
    invoke-static {v2, v9, v4}, Lcom/tj/skyrim/LauncherActivity;->iniInt(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const-string v4, "iSize H"

    invoke-static {v2, v9, v4}, Lcom/tj/skyrim/LauncherActivity;->iniInt(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/16 v4, 0x140

    if-lt v0, v4, :cond_14

    const/16 v4, 0xb4

    if-lt v2, v4, :cond_14

    const/16 v4, 0x1e00

    if-gt v0, v4, :cond_14

    const/16 v4, 0x10e0

    if-gt v2, v4, :cond_14

    .line 2499
    iget-object v1, v1, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    move-object/from16 v4, v18

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v1, v17

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2500
    :cond_14
    new-instance v1, Ljava/io/OutputStreamWriter;

    new-instance v0, Ljava/io/FileOutputStream;

    move-object/from16 v2, p2

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 2502
    :try_start_0
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2503
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]\r\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 2504
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 2505
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\r\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_e

    .line 2507
    :cond_15
    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_d

    .line 2510
    :cond_16
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    .line 2511
    throw v0
.end method

.method private writeSkyrimIni(Ljava/io/File;)V
    .locals 11

    .line 2546
    const-string v0, "2.4"

    const-string v1, "Papyrus"

    :try_start_0
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2549
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x0

    const-string v5, "ISO-8859-1"

    if-nez v3, :cond_2

    .line 2552
    :try_start_1
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "folder"

    const/4 v6, 0x0

    invoke-interface {p0, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 2553
    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string p0, "Skyrim_default.ini"

    invoke-static {v3, p0}, Lcom/tj/skyrim/LauncherActivity;->findCi(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    :goto_0
    if-eqz v6, :cond_5

    .line 2554
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x40

    cmp-long p0, v7, v9

    if-gez p0, :cond_1

    goto/16 :goto_3

    .line 2555
    :cond_1
    invoke-static {v6, v2, v4, v5}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;ZLjava/lang/String;)V

    .line 2556
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    goto/16 :goto_3

    .line 2558
    :cond_2
    invoke-static {p1, v2, v4, v5}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;ZLjava/lang/String;)V

    .line 2559
    const-string p0, "fUpdateBudgetMS"

    invoke-static {v2, v1, p0, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2560
    const-string p0, "fExtraTaskletBudgetMS"

    invoke-static {v2, v1, p0, v0}, Lcom/tj/skyrim/LauncherActivity;->put(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2561
    new-instance p0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const-string v1, "Skyrim_custom.ini"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2562
    const-string v0, "Skyrim.ini"

    invoke-static {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->writeCustomTemplate(Ljava/io/File;Ljava/lang/String;)V

    .line 2563
    invoke-static {p0, v2, v4, v5}, Lcom/tj/skyrim/LauncherActivity;->readIni(Ljava/io/File;Ljava/util/LinkedHashMap;ZLjava/lang/String;)V

    .line 2564
    new-instance p0, Ljava/io/OutputStreamWriter;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 2566
    :try_start_2
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2567
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 2568
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v2, "\r\n"

    if-eqz v1, :cond_3

    :try_start_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_2

    .line 2569
    :cond_3
    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 2572
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    .line 2573
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_5
    :goto_3
    return-void
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1924
    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 1926
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1928
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 1929
    throw p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1083
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x3

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_d

    if-eqz p3, :cond_d

    .line 1085
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->importApk(Landroid/net/Uri;)V

    return-void

    :cond_0
    const/4 v0, 0x5

    const/4 v2, 0x1

    if-ne p1, v0, :cond_3

    if-ne p2, v1, :cond_d

    if-eqz p3, :cond_d

    .line 1089
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    .line 1090
    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Lcom/tj/skyrim/LauncherActivity;->treeToPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    .line 1092
    const-string p1, "That is not a plain folder on this phone. Extract the mod into Download and pick that folder."

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1095
    :cond_2
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/tj/skyrim/LauncherActivity;->startModInstall(Ljava/io/File;)V

    return-void

    :cond_3
    const/4 v0, 0x6

    if-ne p1, v0, :cond_6

    if-ne p2, v1, :cond_d

    if-eqz p3, :cond_d

    .line 1099
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    .line 1100
    :cond_4
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Lcom/tj/skyrim/LauncherActivity;->treeToPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5

    .line 1102
    const-string p1, "That is not a plain folder on this phone. Extract SKSE into Download and pick that folder."

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1105
    :cond_5
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/tj/skyrim/LauncherActivity;->installSkse(Ljava/io/File;)V

    return-void

    :cond_6
    const/4 v0, 0x4

    if-ne p1, v0, :cond_9

    if-ne p2, v1, :cond_d

    if-eqz p3, :cond_d

    .line 1109
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    .line 1110
    :cond_7
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/tj/skyrim/LauncherActivity;->installDriver(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 1111
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshDrivers()V

    .line 1115
    iget-object p2, p0, Lcom/tj/skyrim/LauncherActivity;->driverStatus:Landroid/widget/TextView;

    if-nez p1, :cond_8

    .line 1113
    const-string p0, "Installed and selected. Takes effect on the next Play."

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1115
    :cond_8
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1116
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->driverStatus:Landroid/widget/TextView;

    const/16 p1, 0x96

    const/16 p2, 0x6e

    const/16 p3, 0xe6

    invoke-static {p3, p1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_9
    if-ne p1, v2, :cond_d

    if-ne p2, v1, :cond_d

    if-eqz p3, :cond_d

    invoke-direct {p0, p3}, Lcom/tj/skyrim/LauncherActivity;->persistFolderGrant(Landroid/content/Intent;)V

    .line 1120
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_a

    goto :goto_0

    .line 1121
    :cond_a
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Lcom/tj/skyrim/LauncherActivity;->treeToPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b

    .line 1123
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->folderStatus:Landroid/widget/TextView;

    const-string p1, "That location is not a plain folder on this device; choose one on internal storage or the SD card."

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1126
    :cond_b
    iget-object p2, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "folder"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1127
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshFolder()V

    .line 1128
    .line 1129
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasAllFiles()Z

    move-result p3

    if-nez p3, :cond_d

    :cond_c
    invoke-direct {p0, v2}, Lcom/tj/skyrim/LauncherActivity;->promptAllFiles(Z)V

    :cond_d
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 983
    const-string v0, "HOME"

    iget-object v1, p0, Lcom/tj/skyrim/LauncherActivity;->currentNordicPage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->showNordicHome()V

    return-void

    .line 984
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 344
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 346
    :try_start_0
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x1

    .line 347
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 348
    invoke-virtual {p0}, Lcom/tj/skyrim/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 352
    :catchall_0
    const-string p1, "launcher"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/tj/skyrim/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/tj/skyrim/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 353
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->migrateSettings()V

    .line 354
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->buildUi()V

    .line 355
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshFolder()V

    .line 356
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->showNordicHome()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1046
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    return-void

    .line 1048
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasStorage()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1049
    iget-boolean p2, p0, Lcom/tj/skyrim/LauncherActivity;->pendingPick:Z

    if-eqz p2, :cond_1

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->openPicker()V

    :cond_1
    if-eqz p1, :cond_2

    .line 1050
    iget-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->pendingPlay:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->play()V

    :cond_2
    const/4 p1, 0x0

    .line 1051
    iput-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->pendingPlay:Z

    .line 1052
    iput-boolean p1, p0, Lcom/tj/skyrim/LauncherActivity;->pendingPick:Z

    .line 1053
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshFolder()V

    return-void
.end method

.method protected onResume()V
    .locals 5

    .line 421
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 422
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->checkDeviceLost()V

    .line 423
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshFolder()V

    .line 424
    iget-object v0, p0, Lcom/tj/skyrim/LauncherActivity;->allFilesButton:Landroid/widget/Button;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->hasAllFiles()Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x8

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    :cond_1
    const/4 v0, 0x1

    .line 425
    invoke-direct {p0, v0}, Lcom/tj/skyrim/LauncherActivity;->refreshEngine(Z)V

    .line 426
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshPhoneStatus()V

    .line 427
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshPacingNote()V

    .line 428
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshFgNote()V

    .line 429
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->refreshRscaleLabel()V

    .line 432
    const-string v2, "touch"

    invoke-virtual {p0, v2, v1}, Lcom/tj/skyrim/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 433
    iget-object p0, p0, Lcom/tj/skyrim/LauncherActivity;->touchQuickChecks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 434
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 435
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    if-eq v4, v3, :cond_2

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_1

    :cond_3
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 978
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 979
    invoke-direct {p0}, Lcom/tj/skyrim/LauncherActivity;->applyImmersive()V

    :cond_0
    return-void
.end method

