.class final Lcom/tj/skyrim/TouchOverlay;
.super Landroid/view/View;
.source "TouchOverlay.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tj/skyrim/TouchOverlay$Host;,
        Lcom/tj/skyrim/TouchOverlay$Ptr;
    }
.end annotation


# static fields
.field private static final FLAG_CANCELED:I = 0x20

.field private static final R_BUTTON:I = 0x1

.field private static final R_EDIT:I = 0x5

.field private static final R_IGNORE:I = 0x4

.field private static final R_LOOK:I = 0x3

.field private static final R_PINCH:I = 0x6

.field private static final R_RSTICK:I = 0x7

.field private static final R_STICK:I = 0x2

.field private static final SJ_END_MS:J = 0x3b6L

.field private static final SJ_PULSE_MS:J = 0x2bcL

.field private static final TOOL_TYPE_PALM:I = 0x5


# instance fields
.field private autoHideSuppressed:Z

.field private baseX:F

.field private baseY:F

.field final cfg:Lcom/tj/skyrim/TouchConfig;

.field private final dash:Landroid/graphics/Paint;

.field private final dp:F

.field private editMode:Z

.field private editOffX:F

.field private editOffY:F

.field private fgGen0:J

.field private fgMult:I

.field private fgShown:I

.field private fgState:I

.field private final fill:Landroid/graphics/Paint;

.field private fpsDev0:I

.field private fpsSc0:I

.field private fpsShown:I

.field private fpsT0:J

.field private final fpsTick:Ljava/lang/Runnable;

.field private hiddenManual:Z

.field private final host:Lcom/tj/skyrim/TouchOverlay$Host;

.field private final icon:Landroid/graphics/Paint;

.field private final hudBitmaps:Ljava/util/HashMap;

.field private final iconPrefs:Landroid/content/SharedPreferences;

.field private im:Landroid/hardware/input/InputManager;

.field private knobX:F

.field private knobY:F

.field private lastDrawnKnobX:F

.field private lastDrawnKnobY:F

.field private final look:Lcom/tj/skyrim/LookEngine;

.field private final main:Landroid/graphics/Paint;

.field private padConnected:Z

.field private final path:Landroid/graphics/Path;

.field private pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

.field private pinchStartDist:F

.field private pinchStartSize:F

.field private final previewOnly:Z

.field private final ptrs:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/tj/skyrim/TouchOverlay$Ptr;",
            ">;"
        }
    .end annotation
.end field

.field private rBaseX:F

.field private rBaseY:F

.field private rDrawnX:F

.field private rDrawnY:F

.field private rKnobX:F

.field private rKnobY:F

.field private rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

.field private final resync:Ljava/lang/Runnable;

.field private final rf:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private safeB:I

.field private safeL:I

.field private safeR:I

.field private safeT:I

.field private selected:Lcom/tj/skyrim/Ctl;

.field private showFps:Z

.field private sjPulse:Z

.field private sjStart:J

.field private final sjTick:Ljava/lang/Runnable;

.field private sprintByStick:Z

.field private stCancel:I

.field private stMenuStick:I

.field private stNear:I

.field private stPalm:I

.field private stPress:I

.field private stSprintJump:I

.field private stick:Lcom/tj/skyrim/Ctl;

.field private stickNX:F

.field private stickNY:F

.field private stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

.field private final subP:Landroid/graphics/Paint;

.field private suspended:Z

.field private final tb:Landroid/graphics/Rect;

.field private final ui:Landroid/os/Handler;

.field private vib:Landroid/os/Vibrator;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/LookEngine;Lcom/tj/skyrim/TouchOverlay$Host;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 167
    invoke-direct/range {v0 .. v5}, Lcom/tj/skyrim/TouchOverlay;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/LookEngine;Lcom/tj/skyrim/TouchOverlay$Host;Z)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/LookEngine;Lcom/tj/skyrim/TouchOverlay$Host;Z)V
    .locals 10

    .line 171
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 57
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    .line 77
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    .line 78
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    .line 79
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    .line 80
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    .line 81
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    .line 82
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    .line 83
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    const/high16 v7, -0x40800000    # -1.0f

    .line 87
    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->lastDrawnKnobX:F

    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->lastDrawnKnobY:F

    .line 89
    new-instance v8, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v8, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    .line 94
    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->rDrawnX:F

    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->rDrawnY:F

    .line 98
    new-instance v7, Lcom/tj/skyrim/TouchOverlay$1;

    invoke-direct {v7, p0}, Lcom/tj/skyrim/TouchOverlay$1;-><init>(Lcom/tj/skyrim/TouchOverlay;)V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->resync:Ljava/lang/Runnable;

    .line 107
    new-instance v7, Lcom/tj/skyrim/TouchOverlay$2;

    invoke-direct {v7, p0}, Lcom/tj/skyrim/TouchOverlay$2;-><init>(Lcom/tj/skyrim/TouchOverlay;)V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->sjTick:Ljava/lang/Runnable;

    const/4 v7, -0x1

    .line 129
    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    .line 132
    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->fgShown:I

    iput v1, p0, Lcom/tj/skyrim/TouchOverlay;->fgMult:I

    .line 135
    new-instance v7, Lcom/tj/skyrim/TouchOverlay$3;

    invoke-direct {v7, p0}, Lcom/tj/skyrim/TouchOverlay$3;-><init>(Lcom/tj/skyrim/TouchOverlay;)V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->fpsTick:Ljava/lang/Runnable;

    .line 1111
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    .line 1112
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->hudBitmaps:Ljava/util/HashMap;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getContext()Landroid/content/Context;
    move-result-object v7
    const-string v8, "touch"
    const/4 v9, 0x0
    invoke-virtual {v7, v8, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v7
    iput-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->iconPrefs:Landroid/content/SharedPreferences;

    .line 172
    iput-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    .line 173
    iput-object p3, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    .line 174
    iput-object p4, p0, Lcom/tj/skyrim/TouchOverlay;->host:Lcom/tj/skyrim/TouchOverlay$Host;

    .line 175
    iput-boolean p5, p0, Lcom/tj/skyrim/TouchOverlay;->previewOnly:Z

    .line 176
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/4 p3, 0x0

    .line 177
    invoke-virtual {p0, p3}, Lcom/tj/skyrim/TouchOverlay;->setFocusable(Z)V

    .line 178
    invoke-virtual {p0, p3}, Lcom/tj/skyrim/TouchOverlay;->setFocusableInTouchMode(Z)V

    .line 179
    invoke-virtual {p0, p3}, Lcom/tj/skyrim/TouchOverlay;->setClickable(Z)V

    .line 180
    invoke-virtual {p0, p3}, Lcom/tj/skyrim/TouchOverlay;->setWillNotDraw(Z)V

    const/4 p4, 0x0

    .line 181
    invoke-virtual {p0, p3, p4}, Lcom/tj/skyrim/TouchOverlay;->setLayerType(ILandroid/graphics/Paint;)V

    .line 182
    sget-object p5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 183
    sget-object p5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 184
    sget-object p5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    sget-object p5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 186
    sget-object p5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, p5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 187
    new-instance p5, Landroid/graphics/DashPathEffect;

    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr v0, p2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr p2, v2

    const/4 v2, 0x2

    new-array v2, v2, [F

    aput v0, v2, p3

    aput p2, v2, v1

    const/4 p2, 0x0

    invoke-direct {p5, v2, p2}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v3, p5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 188
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 189
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v5, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 190
    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 191
    const-string p2, "sans-serif-condensed"

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v6, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 193
    :try_start_0
    const-string p2, "vibrator"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Vibrator;

    iput-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->vib:Landroid/os/Vibrator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 195
    :catchall_0
    iput-object p4, p0, Lcom/tj/skyrim/TouchOverlay;->vib:Landroid/os/Vibrator;

    .line 197
    :goto_0
    const-string p2, "input"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/input/InputManager;

    iput-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->im:Landroid/hardware/input/InputManager;

    .line 198
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->refreshControls()V

    .line 199
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->checkPads()V

    return-void
.end method

.method static synthetic access$000(Lcom/tj/skyrim/TouchOverlay;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->syncAll()V

    return-void
.end method

.method static synthetic access$100(Lcom/tj/skyrim/TouchOverlay;)J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    return-wide v0
.end method

.method static synthetic access$1000(Lcom/tj/skyrim/TouchOverlay;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    return p0
.end method

.method static synthetic access$1002(Lcom/tj/skyrim/TouchOverlay;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    return p1
.end method

.method static synthetic access$102(Lcom/tj/skyrim/TouchOverlay;J)J
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    return-wide p1
.end method

.method static synthetic access$1100(Lcom/tj/skyrim/TouchOverlay;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->fgShown:I

    return p0
.end method

.method static synthetic access$1102(Lcom/tj/skyrim/TouchOverlay;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->fgShown:I

    return p1
.end method

.method static synthetic access$1200(Lcom/tj/skyrim/TouchOverlay;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->fgState:I

    return p0
.end method

.method static synthetic access$1202(Lcom/tj/skyrim/TouchOverlay;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->fgState:I

    return p1
.end method

.method static synthetic access$1300(Lcom/tj/skyrim/TouchOverlay;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->fgMult:I

    return p0
.end method

.method static synthetic access$1302(Lcom/tj/skyrim/TouchOverlay;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->fgMult:I

    return p1
.end method

.method static synthetic access$200(Lcom/tj/skyrim/TouchOverlay;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/tj/skyrim/TouchOverlay;->sjPulse:Z

    return p0
.end method

.method static synthetic access$202(Lcom/tj/skyrim/TouchOverlay;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->sjPulse:Z

    return p1
.end method

.method static synthetic access$300()F
    .locals 1

    .line 31
    invoke-static {}, Lcom/tj/skyrim/TouchOverlay;->frameMs()F

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/tj/skyrim/TouchOverlay;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/tj/skyrim/TouchOverlay;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/tj/skyrim/TouchOverlay;->showFps:Z

    return p0
.end method

.method static synthetic access$600(Lcom/tj/skyrim/TouchOverlay;)J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsT0:J

    return-wide v0
.end method

.method static synthetic access$602(Lcom/tj/skyrim/TouchOverlay;J)J
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/tj/skyrim/TouchOverlay;->fpsT0:J

    return-wide p1
.end method

.method static synthetic access$700(Lcom/tj/skyrim/TouchOverlay;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsDev0:I

    return p0
.end method

.method static synthetic access$702(Lcom/tj/skyrim/TouchOverlay;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->fpsDev0:I

    return p1
.end method

.method static synthetic access$800(Lcom/tj/skyrim/TouchOverlay;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsSc0:I

    return p0
.end method

.method static synthetic access$802(Lcom/tj/skyrim/TouchOverlay;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->fpsSc0:I

    return p1
.end method

.method static synthetic access$900(Lcom/tj/skyrim/TouchOverlay;)J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/tj/skyrim/TouchOverlay;->fgGen0:J

    return-wide v0
.end method

.method static synthetic access$902(Lcom/tj/skyrim/TouchOverlay;J)J
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/tj/skyrim/TouchOverlay;->fgGen0:J

    return-wide p1
.end method

.method private alpha(F)I
    .locals 0

    const/high16 p0, 0x3f800000    # 1.0f

    .line 1051
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p1, 0x437f0000    # 255.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private buzz()V
    .locals 3

    .line 791
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v0, v0, Lcom/tj/skyrim/TouchConfig;->haptics:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->vib:Landroid/os/Vibrator;

    if-nez v0, :cond_0

    goto :goto_0

    .line 793
    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 796
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->vib:Landroid/os/Vibrator;

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    const/4 v0, 0x2

    .line 794
    :try_start_1
    invoke-static {v0}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    return-void

    :cond_1
    const-wide/16 v0, 0xc

    const/16 v2, 0x5a

    .line 796
    invoke-static {v0, v1, v2}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private canStick(FF)Z
    .locals 5

    .line 302
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, v0, Lcom/tj/skyrim/Ctl;->visible:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v0, v0, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 304
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v0, v0, Lcom/tj/skyrim/TouchConfig;->stickZone:F

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const p1, 0x3e6147ae    # 0.22f

    mul-float/2addr p0, p1

    cmpl-float p0, p2, p0

    if-lez p0, :cond_1

    return v2

    :cond_1
    return v1

    .line 306
    :cond_2
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v0

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v0

    sub-float/2addr p2, v0

    mul-float/2addr p1, p1

    mul-float/2addr p2, p2

    add-float/2addr p1, p2

    float-to-double p1, p1

    .line 307
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result p0

    const v0, 0x3fa66666    # 1.3f

    mul-float/2addr p0, v0

    float-to-double v3, p0

    cmpg-double p0, p1, v3

    if-gtz p0, :cond_3

    return v2

    :cond_3
    :goto_0
    return v1
.end method

.method private checkPads()V
    .locals 7

    const/4 v0, 0x0

    .line 947
    :try_start_0
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v1

    .line 948
    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget v4, v1, v3

    .line 949
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 950
    invoke-virtual {v4}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 951
    :cond_0
    invoke-virtual {v4}, Landroid/view/InputDevice;->getSources()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v5, v4, 0x401

    const/16 v6, 0x401

    if-eq v5, v6, :cond_1

    const v5, 0x1000010

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_2

    :cond_1
    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    move v1, v0

    .line 961
    :goto_2
    iget-boolean v2, p0, Lcom/tj/skyrim/TouchOverlay;->padConnected:Z

    if-eq v1, v2, :cond_6

    if-eqz v1, :cond_4

    .line 962
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->autoHideSuppressed:Z

    .line 963
    :cond_4
    iput-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->padConnected:Z

    .line 964
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 965
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->releaseAll()V

    .line 966
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->clearLatches()V

    .line 968
    :cond_5
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    :cond_6
    return-void
.end method

.method private cx(Lcom/tj/skyrim/Ctl;)F
    .locals 0

    .line 273
    iget p1, p1, Lcom/tj/skyrim/Ctl;->x:F

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getWidth()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p1, p0

    return p1
.end method

.method private cy(Lcom/tj/skyrim/Ctl;)F
    .locals 0

    .line 274
    iget p1, p1, Lcom/tj/skyrim/Ctl;->y:F

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p1, p0

    return p1
.end method

.method private static dist(FFFF)F
    .locals 0

    sub-float/2addr p0, p2

    sub-float/2addr p1, p3

    mul-float/2addr p0, p0

    mul-float/2addr p1, p1

    add-float/2addr p0, p1

    float-to-double p0, p0

    .line 939
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private doAction(Lcom/tj/skyrim/Ctl;)V
    .locals 2

    .line 768
    iget p1, p1, Lcom/tj/skyrim/Ctl;->action:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_1

    .line 776
    :cond_0
    iget-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->padConnected:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean p1, p1, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->autoHideSuppressed:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->hiddenManual:Z

    if-nez p1, :cond_1

    .line 778
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->autoHideSuppressed:Z

    goto :goto_0

    .line 780
    :cond_1
    iget-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->hiddenManual:Z

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->hiddenManual:Z

    .line 782
    :goto_0
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->clearLatches()V

    goto :goto_1

    .line 773
    :cond_2
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->host:Lcom/tj/skyrim/TouchOverlay$Host;

    invoke-interface {p1}, Lcom/tj/skyrim/TouchOverlay$Host;->toggleKeyboard()V

    goto :goto_1

    .line 770
    :cond_3
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->host:Lcom/tj/skyrim/TouchOverlay$Host;

    invoke-interface {p1}, Lcom/tj/skyrim/TouchOverlay$Host;->openSettings()V

    .line 787
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method private down(Landroid/view/MotionEvent;I)V
    .locals 3

    .line 360
    new-instance v0, Lcom/tj/skyrim/TouchOverlay$Ptr;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tj/skyrim/TouchOverlay$Ptr;-><init>(Lcom/tj/skyrim/TouchOverlay$1;)V

    .line 361
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->id:I

    .line 362
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iput v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    .line 363
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iput v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    iput v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    .line 364
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    .line 365
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    iget v2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->id:I

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 367
    invoke-direct {p0, p1, p2}, Lcom/tj/skyrim/TouchOverlay;->isPalm(Landroid/view/MotionEvent;I)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    .line 368
    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 369
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->stPalm:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stPalm:I

    return-void

    .line 372
    :cond_0
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    iget v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2}, Lcom/tj/skyrim/TouchOverlay;->hit(FFZ)Lcom/tj/skyrim/Ctl;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 374
    iput p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 375
    iput-object p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    .line 376
    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->press(Lcom/tj/skyrim/Ctl;)V

    return-void

    .line 379
    :cond_1
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    iget v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    invoke-direct {p0, p1, v1}, Lcom/tj/skyrim/TouchOverlay;->canStick(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x2

    .line 380
    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 381
    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    .line 382
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean p1, p1, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    .line 387
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    if-eqz p1, :cond_2

    .line 383
    invoke-direct {p0, p2}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result p1

    const p2, 0x3f19999a    # 0.6f

    mul-float/2addr p1, p2

    .line 384
    iget p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/tj/skyrim/TouchOverlay;->baseX:F

    .line 385
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, p1

    iget v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->baseY:F

    goto :goto_0

    .line 387
    :cond_2
    invoke-direct {p0, p2}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result p1

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->baseX:F

    .line 388
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result p1

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->baseY:F

    .line 390
    :goto_0
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->knobX:F

    .line 391
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->knobY:F

    .line 392
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->updateStick()V

    .line 393
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void

    .line 396
    :cond_3
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean p1, p1, Lcom/tj/skyrim/TouchConfig;->menuStick:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {p1}, Lcom/tj/skyrim/LookEngine;->inMenu()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x7

    .line 397
    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 398
    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    .line 399
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    .line 400
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    .line 401
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {p1, p2}, Lcom/tj/skyrim/LookEngine;->setStickOverride(Z)V

    .line 402
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->updateMenuStick()V

    .line 403
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->stMenuStick:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stMenuStick:I

    .line 404
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void

    .line 407
    :cond_4
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    iget v1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    invoke-direct {p0, p1, v1}, Lcom/tj/skyrim/TouchOverlay;->nearButton(FF)Z

    move-result p1

    if-eqz p1, :cond_5

    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->stNear:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stNear:I

    :cond_5
    const/4 p1, 0x3

    .line 408
    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 409
    iput-boolean p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->looking:Z

    .line 410
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {p1, p2}, Lcom/tj/skyrim/LookEngine;->touchActive(Z)V

    .line 411
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    iget-wide p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    invoke-static {p1, p2}, Lcom/tj/skyrim/TouchOverlay;->nanos(J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/tj/skyrim/LookEngine;->anchor(J)V

    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;Lcom/tj/skyrim/Ctl;Z)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p2

    .line 1060
    iget-object v2, v0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v2, v2, Lcom/tj/skyrim/TouchConfig;->opacity:F

    iget v3, v7, Lcom/tj/skyrim/Ctl;->alpha:F

    mul-float/2addr v2, v3

    if-eqz p3, :cond_0

    const v3, 0x3eb33333    # 0.35f

    .line 1061
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1062
    :cond_0
    iget-boolean v3, v0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v3, :cond_1

    const v3, 0x3ee66666    # 0.45f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1063
    :cond_1
    iget-boolean v3, v7, Lcom/tj/skyrim/Ctl;->pressed:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_3

    iget-boolean v3, v7, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v3, :cond_2

    iget-boolean v3, v7, Lcom/tj/skyrim/Ctl;->latched:Z

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v3, v4

    goto :goto_1

    :cond_3
    :goto_0
    move v3, v5

    .line 1064
    :goto_1
    invoke-direct {v0, v7}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v6

    move v8, v4

    invoke-direct {v0, v7}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v4

    move v9, v5

    invoke-direct {v0, v7}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v5

    .line 1066
    iget-boolean v10, v0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    const/high16 v11, 0x3f000000    # 0.5f

    const/high16 v12, 0x3f800000    # 1.0f

    if-eqz v10, :cond_4

    iget-boolean v10, v7, Lcom/tj/skyrim/Ctl;->visible:Z

    if-nez v10, :cond_4

    .line 1067
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    const/high16 v13, 0x40000000    # 2.0f

    iget v14, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v14, v13

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1068
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    const v13, -0x66000001

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1069
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v4, v5, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 1071
    :cond_4
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    if-eqz v3, :cond_5

    iget v13, v7, Lcom/tj/skyrim/Ctl;->color:I

    const v14, 0x3f59999a    # 0.85f

    mul-float/2addr v14, v2

    const v15, 0x3e4ccccd    # 0.2f

    add-float/2addr v14, v15

    invoke-static {v12, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-direct {v0, v14}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v14

    invoke-static {v13, v14}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v13

    goto :goto_2

    :cond_5
    const v13, 0x00000000    # 0.0f

    mul-float/2addr v13, v2

    .line 1072
    invoke-direct {v0, v13}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v13

    const v14, -0xf4f4f3

    invoke-static {v14, v13}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v13

    .line 1071
    :goto_2
    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1073
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v4, v5, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1074
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget-boolean v13, v7, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v13, :cond_6

    iget-boolean v13, v7, Lcom/tj/skyrim/Ctl;->latched:Z

    if-eqz v13, :cond_6

    const v13, 0x404ccccd    # 3.2f

    goto :goto_3

    :cond_6
    const v13, 0x3fe66666    # 1.8f

    :goto_3
    iget v14, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v13, v14

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1075
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget v13, v7, Lcom/tj/skyrim/Ctl;->color:I

    const/high16 v14, 0x00000000    # 0.0f

    mul-float/2addr v14, v2

    invoke-static {v12, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-direct {v0, v14}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v14

    invoke-static {v13, v14}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v13

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1076
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v10

    mul-float/2addr v10, v11

    sub-float v10, v5, v10

    iget-object v13, v0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v4, v10, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1079
    :goto_4
    iget v10, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/high16 v13, 0x41300000    # 11.0f

    mul-float/2addr v13, v10

    const/high16 v14, 0x41b00000    # 22.0f

    mul-float/2addr v10, v14

    const v14, 0x3f1eb852    # 0.62f

    mul-float/2addr v14, v5

    invoke-static {v10, v14}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 1080
    iget-object v13, v7, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    if-eqz v13, :cond_7

    iget-object v13, v7, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_7

    iget v13, v7, Lcom/tj/skyrim/Ctl;->size:F

    iget-object v14, v0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v14, v14, Lcom/tj/skyrim/TouchConfig;->scale:F

    mul-float/2addr v13, v14

    const/high16 v14, 0x42480000    # 50.0f

    cmpl-float v13, v13, v14

    if-ltz v13, :cond_7

    move v13, v9

    goto :goto_5

    :cond_7
    move v13, v8

    .line 1081
    :goto_5
    iget-object v14, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float v15, v2, v14

    const v16, 0x3dcccccd    # 0.1f

    add-float v15, v15, v16

    .line 1082
    invoke-static {v12, v15}, Ljava/lang/Math;->min(FF)F

    move-result v15

    invoke-direct {v0, v15}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v15

    move/from16 p3, v11

    .line 1083
    iget-object v11, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    const v16, -0xd111c

    move/from16 v17, v14

    const/4 v14, -0x1

    if-eqz v3, :cond_8

    move v12, v14

    goto :goto_6

    :cond_8
    move/from16 v12, v16

    :goto_6
    invoke-static {v12, v15}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1084
    iget-object v11, v7, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    if-nez v11, :cond_9

    const-string v11, ""

    goto :goto_7

    :cond_9
    iget-object v11, v7, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    .line 1085
    :goto_7
    invoke-direct {v0, v7}, Lcom/tj/skyrim/TouchOverlay;->iconToken(Lcom/tj/skyrim/Ctl;)Ljava/lang/String;
    move-result-object v11
    const-string v12, "@"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :custom_or_asset_icon

    const-string v12, "content://"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    :custom_or_asset_icon

    const v18, 0x40266666    # 2.6f

    const v19, 0x3f3851ec    # 0.72f

    if-eqz v12, :cond_b

    if-eqz v3, :cond_a

    move v2, v14

    goto :goto_8

    :cond_a
    move/from16 v2, v16

    .line 1086
    :goto_8
    invoke-static {v2, v15}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v2

    move v3, v6

    move v6, v2

    move-object v2, v11

    invoke-direct/range {v0 .. v6}, Lcom/tj/skyrim/TouchOverlay;->drawIcon(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 1087
    iget-boolean v2, v7, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v2, :cond_12

    iget-boolean v2, v7, Lcom/tj/skyrim/Ctl;->latched:Z

    if-eqz v2, :cond_12

    .line 1088
    iget-object v2, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-static {v14, v15}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v5, v5, v19

    sub-float/2addr v4, v5

    .line 1089
    iget v2, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float v2, v2, v18

    iget-object v0, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_b
    move v3, v6

    .line 1093
    iget-object v6, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    mul-float v12, v5, v17

    cmpl-float v12, v6, v12

    if-lez v12, :cond_c

    .line 1094
    iget-object v12, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    mul-float/2addr v10, v5

    mul-float v10, v10, v17

    div-float/2addr v10, v6

    invoke-virtual {v12, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1095
    :cond_c
    iget-object v6, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_d

    const-string v10, "A"

    goto :goto_9

    :cond_d
    move-object v10, v11

    :goto_9
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v9

    iget-object v12, v0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    invoke-virtual {v6, v10, v8, v9, v12}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1096
    iget-object v6, v0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, p3

    add-float/2addr v6, v4

    if-eqz v13, :cond_e

    const v8, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, v5

    goto :goto_a

    :cond_e
    const/4 v8, 0x0

    :goto_a
    sub-float/2addr v6, v8

    .line 1097
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_f

    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v3, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_f
    if-eqz v13, :cond_11

    .line 1099
    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    iget v9, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/high16 v10, 0x41000000    # 8.0f

    mul-float/2addr v10, v9

    const/high16 v11, 0x41380000    # 11.5f

    mul-float/2addr v9, v11

    const v11, 0x3e99999a    # 0.3f

    mul-float/2addr v11, v5

    invoke-static {v9, v11}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1100
    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    iget-object v9, v7, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    const v9, 0x3fd9999a    # 1.7f

    mul-float v10, v5, v9

    cmpl-float v10, v8, v10

    if-lez v10, :cond_10

    .line 1101
    iget-object v10, v0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v11

    mul-float/2addr v11, v5

    mul-float/2addr v11, v9

    div-float/2addr v11, v8

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1102
    :cond_10
    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    const v9, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v9

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-direct {v0, v2}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v2

    const v9, -0x161d30

    invoke-static {v9, v2}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1103
    iget-object v2, v7, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v8

    const v9, 0x3f933333    # 1.15f

    mul-float/2addr v8, v9

    add-float/2addr v6, v8

    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1105
    :cond_11
    iget-boolean v2, v7, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v2, :cond_12

    iget-boolean v2, v7, Lcom/tj/skyrim/Ctl;->latched:Z

    if-eqz v2, :cond_12

    .line 1106
    iget-object v2, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-static {v14, v15}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v5, v5, v19

    sub-float/2addr v4, v5

    .line 1107
    iget v2, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float v2, v2, v18

    iget-object v0, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_12
    return-void
.end method

.method private drawFps(Landroid/graphics/Canvas;Lcom/tj/skyrim/Ctl;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1238
    iget v3, v0, Lcom/tj/skyrim/TouchOverlay;->fgState:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_0

    iget v3, v0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    if-ltz v3, :cond_0

    iget v3, v0, Lcom/tj/skyrim/TouchOverlay;->fgShown:I

    if-lez v3, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 1239
    :goto_0
    iget v6, v0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    if-eqz v3, :cond_1

    iget v7, v0, Lcom/tj/skyrim/TouchOverlay;->fgShown:I

    add-int/2addr v6, v7

    .line 1240
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-ltz v6, :cond_2

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_2
    const-string v6, "--"

    :goto_1
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " FPS"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1241
    iget v7, v0, Lcom/tj/skyrim/TouchOverlay;->fgState:I

    if-eqz v7, :cond_5

    iget v8, v0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    if-ltz v8, :cond_5

    if-eqz v3, :cond_3

    move v7, v5

    goto :goto_2

    :cond_3
    if-ne v7, v5, :cond_4

    const/4 v7, 0x2

    :cond_4
    :goto_2
    iget v3, v0, Lcom/tj/skyrim/TouchOverlay;->fgShown:I

    iget v9, v0, Lcom/tj/skyrim/TouchOverlay;->fgMult:I

    invoke-static {v7, v8, v3, v9}, Lcom/tj/skyrim/TouchOverlay;->fgLine(IIII)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    const-string v3, ""

    .line 1242
    :goto_3
    invoke-direct {v0, v2}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v7

    .line 1243
    iget-object v8, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    const/high16 v9, 0x41100000    # 9.0f

    iget v10, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v10, v9

    const v9, 0x3f1eb852    # 0.62f

    mul-float/2addr v7, v9

    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1244
    iget-object v7, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    const v8, 0x3f0ccccd    # 0.55f

    mul-float v10, v7, v8

    .line 1246
    iget-object v11, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v11, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    const v12, 0x3f666666    # 0.9f

    mul-float/2addr v12, v7

    add-float/2addr v11, v12

    const v13, 0x3fb9999a    # 1.45f

    mul-float/2addr v13, v7

    .line 1247
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_6

    .line 1248
    iget-object v14, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1249
    iget-object v14, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v14, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    add-float/2addr v14, v12

    invoke-static {v11, v14}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 1250
    iget-object v12, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v12, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v12, 0x3fa00000    # 1.25f

    mul-float/2addr v12, v10

    add-float/2addr v13, v12

    .line 1253
    :cond_6
    iget v12, v0, Lcom/tj/skyrim/TouchOverlay;->safeL:I

    int-to-float v12, v12

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v11, v14

    add-float/2addr v12, v11

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->getWidth()I

    move-result v15

    move/from16 v16, v8

    iget v8, v0, Lcom/tj/skyrim/TouchOverlay;->safeR:I

    sub-int/2addr v15, v8

    int-to-float v8, v15

    sub-float/2addr v8, v11

    invoke-direct {v0, v2}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v15

    invoke-static {v8, v15}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v12, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 1254
    iget v12, v0, Lcom/tj/skyrim/TouchOverlay;->safeT:I

    int-to-float v12, v12

    div-float/2addr v13, v14

    add-float/2addr v12, v13

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result v15

    move/from16 v17, v9

    iget v9, v0, Lcom/tj/skyrim/TouchOverlay;->safeB:I

    sub-int/2addr v15, v9

    int-to-float v9, v15

    sub-float/2addr v9, v13

    invoke-direct {v0, v2}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v15

    invoke-static {v9, v15}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v12, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1255
    iget-boolean v12, v0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    iget v2, v2, Lcom/tj/skyrim/Ctl;->alpha:F

    if-eqz v12, :cond_7

    const v12, 0x3f19999a    # 0.6f

    invoke-static {v2, v12}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1256
    :cond_7
    iget-object v12, v0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    sub-float v15, v8, v11

    move/from16 v18, v14

    sub-float v14, v9, v13

    add-float/2addr v11, v8

    add-float v4, v9, v13

    invoke-virtual {v12, v15, v14, v11, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1257
    iget-boolean v4, v0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v4, :cond_8

    iget-boolean v4, v0, Lcom/tj/skyrim/TouchOverlay;->showFps:Z

    if-nez v4, :cond_8

    .line 1258
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    iget v11, v0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float v11, v11, v18

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1259
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    const v11, -0x66000001

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1260
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    iget-object v11, v0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v13, v13, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 1262
    :cond_8
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    mul-float v11, v2, v16

    invoke-direct {v0, v11}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v11

    const v12, -0xf4f4f3

    invoke-static {v12, v11}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v11

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1263
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    iget-object v11, v0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v13, v13, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1265
    :goto_4
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    const v11, -0xd111c

    invoke-direct {v0, v2}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v12

    invoke-static {v11, v12}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v11

    invoke-virtual {v4, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1266
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    iget-object v11, v0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    const-string v12, "0"

    const/4 v13, 0x0

    invoke-virtual {v4, v12, v13, v5, v11}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1267
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    .line 1272
    iget-object v11, v0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    const/high16 v13, 0x3f000000    # 0.5f

    if-eqz v4, :cond_9

    .line 1268
    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v13

    add-float/2addr v9, v2

    iget-object v0, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v8, v9, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_9
    const v4, 0x3e666666    # 0.225f

    mul-float/2addr v4, v7

    add-float/2addr v14, v4

    mul-float v4, v7, v13

    add-float/2addr v4, v14

    .line 1272
    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v13

    add-float/2addr v4, v9

    iget-object v9, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v8, v4, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1273
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1274
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-virtual {v4, v12, v9, v5, v6}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1275
    iget-object v4, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    iget v6, v0, Lcom/tj/skyrim/TouchOverlay;->fgState:I

    if-ne v6, v5, :cond_a

    const v5, -0x602760

    goto :goto_5

    :cond_a
    const v5, -0x1f3f80

    :goto_5
    invoke-direct {v0, v2}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v2

    invoke-static {v5, v2}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v14, v7

    mul-float v10, v10, v17

    add-float/2addr v14, v10

    .line 1276
    iget-object v2, v0, Lcom/tj/skyrim/TouchOverlay;->tb:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v13

    add-float/2addr v14, v2

    iget-object v2, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v14, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1277
    iget-object v0, v0, Lcom/tj/skyrim/TouchOverlay;->main:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method


.method private hudBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 8

    if-eqz p1, :hud_missing

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->hudBitmaps:Ljava/util/HashMap;
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/Bitmap;
    if-eqz v1, :hud_load
    return-object v1

    :hud_load
    const-string v1, "@"
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :hud_asset_load

    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->loadCustomBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v3
    if-eqz v3, :hud_missing
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->hudBitmaps:Ljava/util/HashMap;
    invoke-virtual {v0, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v3

    :hud_asset_load
    const/4 v1, 0x1
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "hud/"
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, ".png"
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1

    const/4 v2, 0x0
    :try_start_hud_load
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v3
    invoke-virtual {v3, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v2
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_hud_load
    .catch Ljava/lang/Exception; {:try_start_hud_load .. :try_end_hud_load} :hud_load_failed

    if-eqz v3, :hud_missing
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->hudBitmaps:Ljava/util/HashMap;
    invoke-virtual {v0, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v3

    :hud_load_failed
    move-exception v4
    :try_start_hud_close
    if-eqz v2, :hud_missing
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_hud_close
    .catch Ljava/lang/Exception; {:try_start_hud_close .. :try_end_hud_close} :hud_close_failed
    goto :hud_missing

    :hud_close_failed
    move-exception v5

    :hud_missing
    const/4 v0, 0x0
    return-object v0
.end method

.method private loadCustomBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 5
    const/4 v0, 0x0
    :try_start_custom_icon
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v3
    if-eqz v3, :custom_icon_missing
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    return-object v4
    :try_end_custom_icon
    .catch Ljava/lang/Exception; {:try_start_custom_icon .. :try_end_custom_icon} :custom_icon_failed
    :custom_icon_failed
    move-exception v1
    :custom_icon_missing
    return-object v0
.end method

.method public refreshCustomIcons()V
    .locals 1
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->hudBitmaps:Ljava/util/HashMap;
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V
    return-void
.end method

.method private iconToken(Lcom/tj/skyrim/Ctl;)Ljava/lang/String;
    .locals 3
    iget-object v0, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;
    if-eqz v0, :token_label
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "custom_icon_"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->iconPrefs:Landroid/content/SharedPreferences;
    const/4 v0, 0x0
    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :token_default
    return-object v1
    :token_default
    iget-object v0, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;
    const-string v1, "lt"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_0
    const-string v0, "@shield"
    return-object v0
    :token_next_0
    const-string v1, "rt"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_1
    const-string v0, "@fist"
    return-object v0
    :token_next_1
    const-string v1, "a"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_2
    const-string v0, "@hand"
    return-object v0
    :token_next_2
    const-string v1, "x"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_3
    const-string v0, "@swords"
    return-object v0
    :token_next_3
    const-string v1, "y"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_4
    const-string v0, "@run"
    return-object v0
    :token_next_4
    const-string v1, "b"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_5
    const-string v0, "@book"
    return-object v0
    :token_next_5
    const-string v1, "rb"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_6
    const-string v0, "@shout"
    return-object v0
    :token_next_6
    const-string v1, "r3"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_7
    const-string v0, "@crouch"
    return-object v0
    :token_next_7
    const-string v1, "lb"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_8
    const-string v0, "@run"
    return-object v0
    :token_next_8
    const-string v1, "l3"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_9
    const-string v0, "@crouch"
    return-object v0
    :token_next_9
    const-string v1, "up"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_10
    const-string v0, "@up"
    return-object v0
    :token_next_10
    const-string v1, "down"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_11
    const-string v0, "@down"
    return-object v0
    :token_next_11
    const-string v1, "left"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_12
    const-string v0, "@left"
    return-object v0
    :token_next_12
    const-string v1, "right"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_13
    const-string v0, "@right"
    return-object v0
    :token_next_13
    const-string v1, "back"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_14
    const-string v0, "@hourglass"
    return-object v0
    :token_next_14
    const-string v1, "start"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_15
    const-string v0, "@book"
    return-object v0
    :token_next_15
    const-string v1, "f5"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_16
    const-string v0, "@save"
    return-object v0
    :token_next_16
    const-string v1, "f9"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_17
    const-string v0, "@load"
    return-object v0
    :token_next_17
    const-string v1, "kbd"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_18
    const-string v0, "@kbd"
    return-object v0
    :token_next_18
    const-string v1, "hide"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_19
    const-string v0, "@eye"
    return-object v0
    :token_next_19
    const-string v1, "gear"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_20
    const-string v0, "@gear"
    return-object v0
    :token_next_20
    const-string v1, "esc"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_21
    const-string v0, "@back"
    return-object v0
    :token_next_21
    const-string v1, "map"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_22
    const-string v0, "@map"
    return-object v0
    :token_next_22
    const-string v1, "console"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :token_next_23
    const-string v0, "@kbd"
    return-object v0
    :token_next_23
    :token_label
    iget-object v0, p1, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;
    if-eqz v0, :token_empty
    return-object v0
    :token_empty
    const-string v0, ""
    return-object v0
.end method

.method private drawIcon(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 8
    invoke-direct {p0, p2}, Lcom/tj/skyrim/TouchOverlay;->hudBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-eqz v0, :icon_legacy
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    move/from16 v2, p6
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V
    const v2, 0x3f8ccccd    # 1.1x touch radius
    mul-float v2, v2, p5
    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F
    const/high16 v4, 0x40a00000    # 5.0f touch padding
    mul-float/2addr v3, v4
    add-float/2addr v2, v3
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;
    sub-float v4, p3, v2
    sub-float v5, p4, v2
    add-float v6, p3, v2
    add-float v7, p4, v2
    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V
    const/4 v4, 0x0
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;
    iget-object v6, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    const/16 v2, 0xff
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V
    return-void

    :icon_legacy
    invoke-direct/range {p0 .. p6}, Lcom/tj/skyrim/TouchOverlay;->drawIconLegacy(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    return-void
.end method

.method private drawStickRunes(Landroid/graphics/Canvas;FFF)V
    .locals 7
    const-string v0, "@stick"
    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->hudBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-eqz v0, :stick_legacy
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    const/16 v2, 0xe0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;
    sub-float v2, p2, p4
    sub-float v3, p3, p4
    add-float v4, p2, p4
    add-float v5, p3, p4
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V
    const/4 v2, 0x0
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;
    iget-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    const/16 v2, 0xff
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V
    return-void

    :stick_legacy
    invoke-direct/range {p0 .. p4}, Lcom/tj/skyrim/TouchOverlay;->drawStickRunesLegacy(Landroid/graphics/Canvas;FFF)V
    return-void
.end method


.method private drawKnob(Landroid/graphics/Canvas;FFF)V
    .locals 7
    const-string v0, "@knob"
    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->hudBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-eqz v0, :knob_done
    const v1, 0x3ed70a3d    # 0.42f
    mul-float v1, v1, p4
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;
    sub-float v3, p2, v1
    sub-float v4, p3, v1
    add-float v5, p2, v1
    add-float v6, p3, v1
    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    const/16 v3, 0xff
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V
    const/4 v2, 0x0
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;
    iget-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;
    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :knob_done
    return-void
.end method

.method private drawIconLegacy(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 14

    move-object/from16 v0, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v1, p6

    const v8, 0x3ed70a3d    # 0.42f

    mul-float v9, p5, v8

    .line 1117
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1118
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1119
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v3, v2

    const v2, 0x3da3d70a    # 0.08f

    mul-float v2, v2, p5

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1120
    const-string v1, "@up"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "@left"

    const-string v4, "@down"

    if-nez v2, :cond_7

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "@right"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 1133
    :cond_0
    const-string v1, "@gear"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v10, 0x0

    if-eqz v1, :cond_2

    const v0, 0x3f866666    # 1.05f

    mul-float v8, v9, v0

    const v0, 0x3f1eb852    # 0.62f

    mul-float v11, v9, v0

    :goto_0
    const/16 v0, 0x8

    const v1, 0x3e6147ae    # 0.22f

    if-ge v10, v0, :cond_1

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v4, v10

    mul-double/2addr v4, v2

    const-wide/high16 v2, 0x4020000000000000L    # 8.0

    div-double/2addr v4, v2

    .line 1137
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v0, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v3, v0, v11

    add-float/2addr v3, v6

    mul-float v4, v2, v11

    add-float/2addr v4, v7

    mul-float/2addr v1, v9

    add-float/2addr v1, v8

    mul-float/2addr v0, v1

    add-float/2addr v0, v6

    mul-float/2addr v2, v1

    add-float v1, v7, v2

    .line 1138
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    move v2, v4

    move v4, v1

    move v1, v3

    move v3, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 1140
    :cond_1
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    add-float/2addr v11, v0

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v11, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v9, v1

    .line 1141
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v9, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    .line 1142
    :cond_2
    const-string v1, "@kbd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1143
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v9

    sub-float v3, v6, v1

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v4, v9

    sub-float v5, v7, v4

    add-float/2addr v1, v6

    add-float/2addr v4, v7

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1144
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v9

    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v0, 0x3ea3d70a    # 0.32f

    mul-float v11, v9, v0

    move v12, v10

    :goto_1
    const/4 v0, 0x2

    if-ge v12, v0, :cond_4

    move v13, v10

    :goto_2
    const/4 v0, 0x4

    if-ge v13, v0, :cond_3

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v0, v9

    sub-float v0, v6, v0

    int-to-float v1, v13

    mul-float/2addr v1, v9

    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    const v1, 0x3eb33333    # 0.35f

    mul-float v3, v9, v1

    sub-float v3, v7, v3

    int-to-float v4, v12

    mul-float/2addr v4, v9

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    mul-float/2addr v1, v11

    move v4, v1

    sub-float v1, v0, v4

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v11

    sub-float v2, v3, v5

    add-float/2addr v0, v4

    add-float v4, v3, v5

    .line 1150
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    move v3, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_4
    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v9

    sub-float v1, v6, v0

    mul-float/2addr v9, v8

    add-float v2, v7, v9

    add-float v3, v6, v0

    add-float v4, v7, v0

    .line 1153
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    .line 1154
    :cond_5
    const-string v1, "@eye"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1155
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rf:Landroid/graphics/RectF;

    const v1, 0x3f933333    # 1.15f

    mul-float/2addr v1, v9

    sub-float v3, v6, v1

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v4, v9

    sub-float v5, v7, v4

    add-float/2addr v1, v6

    add-float/2addr v4, v7

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1156
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1157
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1158
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    const v4, 0x3fa66666    # 1.3f

    mul-float/2addr v4, v9

    sub-float v5, v7, v4

    invoke-virtual {v0, v6, v5, v1, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1159
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    add-float v1, v7, v4

    invoke-virtual {v0, v6, v1, v3, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1160
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 1161
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, v9

    .line 1162
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1163
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    if-eqz v0, :cond_6

    sub-float v1, v6, v9

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v9

    add-float v2, v7, v0

    add-float v3, v6, v9

    sub-float v4, v7, v0

    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->icon:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_6
    return-void

    .line 1121
    :cond_7
    :goto_3
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 1122
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v5, 0x3f19999a    # 0.6f

    if-eqz v1, :cond_8

    .line 1123
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    sub-float v1, v7, v9

    invoke-virtual {v0, v6, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    add-float v1, v6, v9

    mul-float/2addr v5, v9

    add-float v3, v7, v5

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    sub-float v1, v6, v9

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_4

    .line 1124
    :cond_8
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 1125
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    add-float v1, v7, v9

    invoke-virtual {v0, v6, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    add-float v1, v6, v9

    mul-float/2addr v5, v9

    sub-float v3, v7, v5

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    sub-float v1, v6, v9

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_4

    .line 1126
    :cond_9
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1129
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    if-eqz v0, :cond_a

    sub-float v0, v6, v9

    .line 1127
    invoke-virtual {v1, v0, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    mul-float/2addr v5, v9

    add-float v1, v6, v5

    sub-float v3, v7, v9

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    add-float v3, v7, v9

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_4

    :cond_a
    add-float v0, v6, v9

    .line 1129
    invoke-virtual {v1, v0, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    mul-float/2addr v5, v9

    sub-float v1, v6, v5

    sub-float v3, v7, v9

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    add-float v3, v7, v9

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1131
    :goto_4
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 1132
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawMenuStick(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1207
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->menuStickRadius()F

    move-result v0

    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v1, v1, Lcom/tj/skyrim/TouchConfig;->opacity:F

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1208
    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    sub-float/2addr v3, v4

    mul-float v4, v2, v2

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 1209
    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    iget v6, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    cmpl-float v7, v4, v0

    if-lez v7, :cond_0

    .line 1210
    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    div-float/2addr v2, v4

    mul-float/2addr v2, v0

    add-float/2addr v5, v2

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    div-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float v6, v2, v3

    .line 1211
    :cond_0
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v1

    invoke-direct {p0, v3}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v3

    const v4, -0xf4f4f3

    invoke-static {v4, v3}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1212
    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    iget-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1213
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1214
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    const v3, 0x3f8ccccd    # 1.1f

    mul-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-direct {p0, v4}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v4

    const v7, -0xa05720

    invoke-static {v7, v4}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1215
    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    iget v8, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    sub-float v8, v0, v8

    iget-object v9, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1216
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-direct {p0, v1}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v1

    invoke-static {v7, v1}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, v1

    .line 1217
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1218
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->rDrawnX:F

    .line 1219
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->rDrawnY:F

    return-void
.end method

.method private drawStick(Landroid/graphics/Canvas;Lcom/tj/skyrim/Ctl;)V
    .locals 13

    .line 1168
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v0, v0, Lcom/tj/skyrim/TouchConfig;->opacity:F

    iget v1, p2, Lcom/tj/skyrim/Ctl;->alpha:F

    mul-float/2addr v0, v1

    .line 1169
    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    const v2, 0x3ee66666    # 0.45f

    if-eqz v1, :cond_0

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1170
    :cond_0
    invoke-direct {p0, p2}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v1

    .line 1171
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-nez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    .line 1172
    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->baseX:F

    goto :goto_1

    :cond_2
    invoke-direct {p0, p2}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v4

    :goto_1
    if-eqz v3, :cond_3

    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->baseY:F

    goto :goto_2

    :cond_3
    invoke-direct {p0, p2}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v5

    :goto_2
    if-eqz v3, :cond_4

    .line 1173
    iget v6, p0, Lcom/tj/skyrim/TouchOverlay;->knobX:F

    goto :goto_3

    :cond_4
    move v6, v4

    :goto_3
    if-eqz v3, :cond_5

    iget v7, p0, Lcom/tj/skyrim/TouchOverlay;->knobY:F

    goto :goto_4

    :cond_5
    move v7, v5

    :goto_4
    if-eqz v3, :cond_6

    sub-float v8, v6, v4

    sub-float v9, v7, v5

    mul-float v10, v8, v8

    mul-float v11, v9, v9

    add-float/2addr v10, v11

    float-to-double v10, v10

    .line 1176
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    cmpl-float v11, v10, v1

    if-lez v11, :cond_6

    div-float/2addr v8, v10

    mul-float/2addr v8, v1

    add-float v6, v4, v8

    div-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v7, v5, v9

    :cond_6
    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v3, :cond_7

    move v9, v8

    goto :goto_5

    .line 1182
    :cond_7
    iget-object v9, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v9, v9, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    if-eqz v9, :cond_8

    const v9, 0x3f19999a    # 0.6f

    goto :goto_5

    :cond_8
    const v9, 0x3f59999a    # 0.85f

    .line 1183
    :goto_5
    iget-boolean v10, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    const/high16 v11, 0x40000000    # 2.0f

    if-eqz v10, :cond_9

    iget-boolean v10, p2, Lcom/tj/skyrim/Ctl;->visible:Z

    if-nez v10, :cond_9

    .line 1184
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    iget v0, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v0, v11

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1185
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    const v0, -0x66000001

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1186
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->dash:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v1, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    .line 1189
    :cond_9
    iget-object v10, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    mul-float/2addr v2, v0

    mul-float/2addr v2, v9

    invoke-direct {p0, v2}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v2

    const v12, -0xf4f4f3

    invoke-static {v12, v2}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1190
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1191
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget v10, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v10, v11

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1192
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget v10, p2, Lcom/tj/skyrim/Ctl;->color:I

    const v11, 0x3f8ccccd    # 1.1f

    mul-float v12, v0, v11

    mul-float/2addr v12, v9

    invoke-direct {p0, v12}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v12

    invoke-static {v10, v12}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1193
    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    sub-float v2, v1, v2

    iget-object v10, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v2, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-direct {p0, p1, v4, v5, v1}, Lcom/tj/skyrim/TouchOverlay;->drawStickRunes(Landroid/graphics/Canvas;FFF)V

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v1

    .line 1195
    iget-object v10, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    iget-boolean v12, p0, Lcom/tj/skyrim/TouchOverlay;->sprintByStick:Z

    if-eqz v12, :cond_a

    const p2, -0x193bc0

    goto :goto_6

    :cond_a
    iget p2, p2, Lcom/tj/skyrim/Ctl;->color:I

    :goto_6
    if-eqz v3, :cond_b

    goto :goto_7

    :cond_b
    const v11, 0x3f4ccccd    # 0.8f

    :goto_7
    mul-float/2addr v11, v0

    mul-float/2addr v11, v9

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v8, v11}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-direct {p0, v8}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v8

    invoke-static {p2, v8}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result p2

    invoke-virtual {v10, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1196
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v2, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-direct {p0, p1, v6, v7, v1}, Lcom/tj/skyrim/TouchOverlay;->drawKnob(Landroid/graphics/Canvas;FFF)V

    .line 1197
    iput v6, p0, Lcom/tj/skyrim/TouchOverlay;->lastDrawnKnobX:F

    .line 1198
    iput v7, p0, Lcom/tj/skyrim/TouchOverlay;->lastDrawnKnobY:F

    if-nez v3, :cond_c

    .line 1199
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean p2, p2, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    if-eqz p2, :cond_c

    iget-boolean p2, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-nez p2, :cond_c

    .line 1200
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    const/high16 v2, 0x41100000    # 9.0f

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v3, v2

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1201
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v0, v2

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->alpha(F)I

    move-result v0

    const v2, -0x161d30

    invoke-static {v2, v0}, Lcom/tj/skyrim/TouchOverlay;->withAlpha(II)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v5, v1

    const/high16 p2, 0x41400000    # 12.0f

    .line 1202
    iget v0, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v0, p2

    add-float/2addr v5, v0

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;

    const-string p2, ""

    invoke-virtual {p1, p2, v4, v5, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_c
    return-void
.end method

.method private editDown(Landroid/view/MotionEvent;I)V
    .locals 3

    .line 876
    new-instance v0, Lcom/tj/skyrim/TouchOverlay$Ptr;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tj/skyrim/TouchOverlay$Ptr;-><init>(Lcom/tj/skyrim/TouchOverlay$1;)V

    .line 877
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iput v2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->id:I

    .line 878
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iput v2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    .line 879
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    .line 880
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    iget p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->id:I

    invoke-virtual {p1, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 881
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    .line 882
    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 883
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    iget p2, p2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    iget v1, v1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    iget v2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iget v0, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    invoke-static {p2, v1, v2, v0}, Lcom/tj/skyrim/TouchOverlay;->dist(FFFF)F

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/tj/skyrim/TouchOverlay;->pinchStartDist:F

    .line 884
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    iget p2, p2, Lcom/tj/skyrim/Ctl;->size:F

    iput p2, p0, Lcom/tj/skyrim/TouchOverlay;->pinchStartSize:F

    .line 885
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    return-void

    .line 888
    :cond_0
    iget p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    iget p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    const/4 v2, 0x1

    invoke-direct {p0, p1, p2, v2}, Lcom/tj/skyrim/TouchOverlay;->hit(FFZ)Lcom/tj/skyrim/Ctl;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 890
    iput-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    const/4 p2, 0x5

    .line 891
    iput p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 892
    iput-object p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    .line 893
    iget p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v1

    sub-float/2addr p2, v1

    iput p2, p0, Lcom/tj/skyrim/TouchOverlay;->editOffX:F

    .line 894
    iget p2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result p1

    sub-float/2addr p2, p1

    iput p2, p0, Lcom/tj/skyrim/TouchOverlay;->editOffY:F

    .line 895
    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    .line 897
    iput p1, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 898
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-ne p1, v2, :cond_2

    iput-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    .line 900
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->host:Lcom/tj/skyrim/TouchOverlay$Host;

    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    invoke-interface {p1, p2}, Lcom/tj/skyrim/TouchOverlay$Host;->onEditSelection(Lcom/tj/skyrim/Ctl;)V

    .line 901
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method private editMove(Landroid/view/MotionEvent;)V
    .locals 6

    .line 905
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 907
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez v3, :cond_0

    goto :goto_1

    .line 909
    :cond_0
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    iput v4, v3, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    .line 910
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    iput v4, v3, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    move-object v0, p1

    move v2, v1

    .line 913
    :goto_2
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 914
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tj/skyrim/TouchOverlay$Ptr;

    .line 915
    iget v4, v3, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    const/4 v5, 0x6

    if-ne v4, v5, :cond_3

    if-nez p1, :cond_2

    move-object p1, v3

    goto :goto_3

    :cond_2
    if-nez v0, :cond_3

    move-object v0, v3

    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    if-eqz p1, :cond_5

    if-eqz v0, :cond_5

    .line 919
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    if-eqz v2, :cond_5

    .line 920
    iget v1, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iget p1, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    iget v2, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iget v0, v0, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    invoke-static {v1, p1, v2, v0}, Lcom/tj/skyrim/TouchOverlay;->dist(FFFF)F

    move-result p1

    .line 921
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->pinchStartSize:F

    mul-float/2addr v1, p1

    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->pinchStartDist:F

    div-float/2addr v1, p1

    const/high16 p1, 0x41c00000    # 24.0f

    const/high16 v2, 0x43820000    # 260.0f

    invoke-static {v1, p1, v2}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result p1

    iput p1, v0, Lcom/tj/skyrim/Ctl;->size:F

    .line 922
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->host:Lcom/tj/skyrim/TouchOverlay$Host;

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    invoke-interface {p1, v0}, Lcom/tj/skyrim/TouchOverlay$Host;->onEditSelection(Lcom/tj/skyrim/Ctl;)V

    .line 923
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void

    .line 926
    :cond_5
    :goto_4
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-ge v1, p1, :cond_7

    .line 927
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tj/skyrim/TouchOverlay$Ptr;

    .line 928
    iget v0, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_6

    iget-object v0, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    if-eqz v0, :cond_6

    .line 929
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getWidth()I

    move-result v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getHeight()I

    move-result v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    .line 930
    iget-object v3, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    iget v4, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->editOffX:F

    sub-float/2addr v4, v5

    div-float/2addr v4, v0

    const/4 v0, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v0, v5}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result v4

    iput v4, v3, Lcom/tj/skyrim/Ctl;->x:F

    .line 931
    iget-object v3, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    iget p1, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->editOffY:F

    sub-float/2addr p1, v4

    div-float/2addr p1, v2

    invoke-static {p1, v0, v5}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result p1

    iput p1, v3, Lcom/tj/skyrim/Ctl;->y:F

    .line 932
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_7
    return-void
.end method

.method private endMenuStick()V
    .locals 2

    .line 677
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 678
    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    const/4 v0, 0x0

    .line 679
    invoke-static {v0, v0}, Lcom/tj/skyrim/Pad;->setRight(II)V

    .line 680
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v1, v0}, Lcom/tj/skyrim/LookEngine;->setStickOverride(Z)V

    .line 681
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method private endPtr(Lcom/tj/skyrim/TouchOverlay$Ptr;Z)V
    .locals 4

    .line 537
    iget v0, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eq v0, v1, :cond_4

    const/4 p2, 0x2

    const/4 v1, 0x0

    if-eq v0, p2, :cond_3

    if-eq v0, v2, :cond_2

    const/4 p2, 0x5

    if-eq v0, p2, :cond_1

    const/4 p2, 0x6

    if-eq v0, p2, :cond_1

    const/4 p2, 0x7

    if-eq v0, p2, :cond_0

    goto :goto_0

    .line 561
    :cond_0
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-ne p2, p1, :cond_7

    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->endMenuStick()V

    return-void

    .line 565
    :cond_1
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-ne p2, p1, :cond_7

    iput-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    return-void

    .line 558
    :cond_2
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {p0, v3}, Lcom/tj/skyrim/LookEngine;->touchActive(Z)V

    return-void

    .line 550
    :cond_3
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-ne p2, p1, :cond_7

    .line 551
    iput-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    const/4 p1, 0x0

    .line 552
    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stickNY:F

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stickNX:F

    .line 553
    iput-boolean v3, p0, Lcom/tj/skyrim/TouchOverlay;->sprintByStick:Z

    .line 554
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void

    .line 539
    :cond_4
    iget-boolean v0, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->looking:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v0, v3}, Lcom/tj/skyrim/LookEngine;->touchActive(Z)V

    .line 540
    :cond_5
    iget-object v0, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    if-eqz v0, :cond_7

    if-eqz p2, :cond_6

    .line 541
    iget-object p2, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    iget p2, p2, Lcom/tj/skyrim/Ctl;->type:I

    if-ne p2, v2, :cond_6

    .line 542
    iget-object p1, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    iput-boolean v3, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    .line 543
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void

    .line 545
    :cond_6
    iget-object p1, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->release(Lcom/tj/skyrim/Ctl;)V

    :cond_7
    :goto_0
    return-void
.end method

.method private feedLook(Lcom/tj/skyrim/TouchOverlay$Ptr;FFJ)V
    .locals 5

    .line 520
    iget v0, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    sub-float v0, p2, v0

    iget v1, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    sub-float v1, p3, v1

    .line 521
    iget-wide v2, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    sub-long v2, p4, v2

    long-to-float v2, v2

    .line 522
    iget-wide v3, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    cmp-long v3, p4, v3

    if-gez v3, :cond_0

    iget-wide p4, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    .line 523
    :cond_0
    iput p2, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    .line 524
    iput p3, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    .line 525
    iput-wide p4, p1, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    const/4 p1, 0x0

    cmpl-float p2, v0, p1

    if-nez p2, :cond_2

    cmpl-float p1, v1, p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 526
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-static {p4, p5}, Lcom/tj/skyrim/TouchOverlay;->nanos(J)J

    move-result-wide p4

    move p1, v0

    move p2, v1

    move p3, v2

    invoke-virtual/range {p0 .. p5}, Lcom/tj/skyrim/LookEngine;->addSwipe(FFFJ)V

    return-void
.end method

.method private feedLookHist(Landroid/view/MotionEvent;ILcom/tj/skyrim/TouchOverlay$Ptr;)V
    .locals 8

    .line 513
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 515
    invoke-virtual {p1, p2, v1}, Landroid/view/MotionEvent;->getHistoricalX(II)F

    move-result v4

    invoke-virtual {p1, p2, v1}, Landroid/view/MotionEvent;->getHistoricalY(II)F

    move-result v5

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getHistoricalEventTime(I)J

    move-result-wide v6

    move-object v2, p0

    move-object v3, p3

    invoke-direct/range {v2 .. v7}, Lcom/tj/skyrim/TouchOverlay;->feedLook(Lcom/tj/skyrim/TouchOverlay$Ptr;FFJ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static fgLine(IIII)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 1233
    const-string p0, ""

    return-object p0

    .line 1232
    :pswitch_0
    const-string p0, "FG: window refused"

    return-object p0

    .line 1231
    :pswitch_1
    const-string p0, "FG: no room at this fps"

    return-object p0

    .line 1230
    :pswitch_2
    const-string p0, "FG: error (see log)"

    return-object p0

    .line 1229
    :pswitch_3
    const-string p0, "FG: GPU can\'t"

    return-object p0

    .line 1228
    :pswitch_4
    const-string p0, "FG: no Lossless.dll"

    return-object p0

    .line 1227
    :pswitch_5
    const-string p0, "FG paused (under 12 fps)"

    return-object p0

    .line 1226
    :pswitch_6
    const-string p0, "FG starting"

    return-object p0

    .line 1225
    :pswitch_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " real + "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " FG ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x2

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "x)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static frameMs()F
    .locals 2

    .line 241
    invoke-static {}, Lcom/tj/skyrim/Native;->frameMs()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x42080000    # 34.0f

    return v0
.end method

.method private hidden()Z
    .locals 1

    .line 268
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->hiddenManual:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->padConnected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v0, v0, Lcom/tj/skyrim/TouchConfig;->hideWithPad:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/tj/skyrim/TouchOverlay;->autoHideSuppressed:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private hit(FFZ)Lcom/tj/skyrim/Ctl;
    .locals 10

    .line 280
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    if-nez p3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const/4 v3, 0x0

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    .line 281
    :goto_1
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v5, v5, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_7

    .line 282
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v5, v5, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tj/skyrim/Ctl;

    .line 283
    iget v6, v5, Lcom/tj/skyrim/Ctl;->type:I

    if-eq v6, v2, :cond_1

    iget v6, v5, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v7, 0x4

    if-ne v6, v7, :cond_2

    :cond_1
    if-nez p3, :cond_2

    goto :goto_3

    :cond_2
    if-nez p3, :cond_3

    .line 284
    iget-boolean v6, v5, Lcom/tj/skyrim/Ctl;->visible:Z

    if-nez v6, :cond_3

    goto :goto_3

    :cond_3
    if-eqz v0, :cond_4

    .line 285
    const-string v6, "hide"

    iget-object v7, v5, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_3

    .line 286
    :cond_4
    invoke-direct {p0, v5}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v6

    .line 287
    iget v7, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    if-eqz p3, :cond_5

    const/high16 v8, 0x41200000    # 10.0f

    goto :goto_2

    :cond_5
    const/high16 v8, 0x40a00000    # 5.0f

    :goto_2
    mul-float/2addr v7, v8

    .line 288
    invoke-direct {p0, v5}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v8

    sub-float v8, p1, v8

    invoke-direct {p0, v5}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v9

    sub-float v9, p2, v9

    mul-float/2addr v8, v8

    mul-float/2addr v9, v9

    add-float/2addr v8, v9

    float-to-double v8, v8

    .line 289
    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v8, v8

    const v9, 0x3f8ccccd    # 1.1f

    mul-float/2addr v9, v6

    add-float/2addr v9, v7

    cmpg-float v7, v8, v9

    if-gtz v7, :cond_6

    const/high16 v7, 0x3f800000    # 1.0f

    .line 291
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    div-float/2addr v8, v6

    cmpg-float v6, v8, v4

    if-gez v6, :cond_6

    move-object v3, v5

    move v4, v8

    :cond_6
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    return-object v3
.end method

.method private static holdMs()J
    .locals 2

    const/high16 v0, 0x40200000    # 2.5f

    .line 247
    invoke-static {}, Lcom/tj/skyrim/TouchOverlay;->frameMs()F

    move-result v1

    mul-float/2addr v1, v0

    const/high16 v0, 0x43340000    # 180.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-long v0, v0

    return-wide v0
.end method

.method private static holdable(Lcom/tj/skyrim/Ctl;)Z
    .locals 2

    .line 610
    iget v0, p0, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/tj/skyrim/Ctl;->type:I

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private isPalm(Landroid/view/MotionEvent;I)Z
    .locals 3

    .line 430
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    return v2

    .line 431
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v0, v0, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    if-gtz v0, :cond_1

    return v1

    .line 432
    :cond_1
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getTouchMajor(I)F

    move-result p1

    .line 433
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget p2, p2, Lcom/tj/skyrim/TouchConfig;->palmDp:F

    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr p2, p0

    cmpl-float p0, p1, p2

    if-lez p0, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method private menuStickRadius()F
    .locals 2

    .line 646
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x42960000    # 75.0f

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v1, v0

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget p0, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    mul-float/2addr p0, v1

    :goto_0
    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr p0, v0

    return p0
.end method

.method private move(Landroid/view/MotionEvent;)V
    .locals 13

    .line 437
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 438
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v0, :cond_d

    .line 440
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez v2, :cond_0

    goto :goto_1

    .line 442
    :cond_0
    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    .line 443
    iget v1, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    const/4 v9, 0x1

    if-eq v1, v9, :cond_9

    const/4 v10, 0x2

    const/high16 v11, 0x3fc00000    # 1.5f

    if-eq v1, v10, :cond_7

    const/4 v10, 0x3

    if-eq v1, v10, :cond_5

    const/4 v12, 0x7

    if-eq v1, v12, :cond_2

    :cond_1
    :goto_1
    move-object v1, p0

    goto/16 :goto_2

    .line 462
    :cond_2
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v1}, Lcom/tj/skyrim/LookEngine;->inMenu()Z

    move-result v1

    if-nez v1, :cond_3

    .line 463
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->endMenuStick()V

    .line 464
    iput v10, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 465
    iput-boolean v9, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->looking:Z

    .line 466
    iput v3, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    .line 467
    iput v4, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    .line 468
    iput-wide v5, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    .line 469
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v1, v9}, Lcom/tj/skyrim/LookEngine;->touchActive(Z)V

    .line 470
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-static {v5, v6}, Lcom/tj/skyrim/TouchOverlay;->nanos(J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/tj/skyrim/LookEngine;->anchor(J)V

    goto :goto_1

    .line 473
    :cond_3
    iput v3, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    .line 474
    iput v4, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    .line 475
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->updateMenuStick()V

    .line 476
    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rDrawnX:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v2, v11

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_4

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rDrawnY:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v2, v11

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    :cond_4
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    goto :goto_1

    .line 445
    :cond_5
    invoke-direct {p0, p1, v8}, Lcom/tj/skyrim/TouchOverlay;->isPalm(Landroid/view/MotionEvent;I)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x4

    .line 446
    iput v1, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    .line 447
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v1, v7}, Lcom/tj/skyrim/LookEngine;->touchActive(Z)V

    goto :goto_1

    .line 450
    :cond_6
    invoke-direct {p0, p1, v8, v2}, Lcom/tj/skyrim/TouchOverlay;->feedLookHist(Landroid/view/MotionEvent;ILcom/tj/skyrim/TouchOverlay$Ptr;)V

    move-object v1, p0

    .line 451
    invoke-direct/range {v1 .. v6}, Lcom/tj/skyrim/TouchOverlay;->feedLook(Lcom/tj/skyrim/TouchOverlay$Ptr;FFJ)V

    goto/16 :goto_2

    :cond_7
    move-object v1, p0

    .line 454
    iput v3, v1, Lcom/tj/skyrim/TouchOverlay;->knobX:F

    .line 455
    iput v4, v1, Lcom/tj/skyrim/TouchOverlay;->knobY:F

    .line 456
    invoke-direct {v1}, Lcom/tj/skyrim/TouchOverlay;->updateStick()V

    .line 457
    iget p0, v1, Lcom/tj/skyrim/TouchOverlay;->knobX:F

    iget v2, v1, Lcom/tj/skyrim/TouchOverlay;->lastDrawnKnobX:F

    sub-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    iget v2, v1, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v2, v11

    cmpl-float p0, p0, v2

    if-gtz p0, :cond_8

    iget p0, v1, Lcom/tj/skyrim/TouchOverlay;->knobY:F

    iget v2, v1, Lcom/tj/skyrim/TouchOverlay;->lastDrawnKnobY:F

    sub-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    iget v2, v1, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v2, v11

    cmpl-float p0, p0, v2

    if-lez p0, :cond_c

    .line 458
    :cond_8
    invoke-virtual {v1}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    goto :goto_2

    :cond_9
    move-object v1, p0

    .line 479
    iget-object p0, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    if-eqz p0, :cond_b

    .line 480
    iget-boolean v10, p0, Lcom/tj/skyrim/Ctl;->look:Z

    if-eqz v10, :cond_b

    .line 481
    iget-boolean p0, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->looking:Z

    if-nez p0, :cond_a

    .line 482
    iget p0, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->downX:F

    sub-float p0, v3, p0

    iget v10, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->downY:F

    sub-float v10, v4, v10

    mul-float/2addr p0, p0

    mul-float/2addr v10, v10

    add-float/2addr p0, v10

    .line 483
    iget v10, v1, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/high16 v11, 0x41100000    # 9.0f

    mul-float/2addr v11, v10

    mul-float/2addr v11, v10

    cmpl-float p0, p0, v11

    if-lez p0, :cond_c

    .line 484
    iput-boolean v9, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->looking:Z

    .line 485
    iput v3, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastX:F

    .line 486
    iput v4, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastY:F

    .line 487
    iput-wide v5, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->lastT:J

    .line 488
    iget-object p0, v1, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {p0, v9}, Lcom/tj/skyrim/LookEngine;->touchActive(Z)V

    .line 489
    iget-object p0, v1, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-static {v5, v6}, Lcom/tj/skyrim/TouchOverlay;->nanos(J)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/tj/skyrim/LookEngine;->anchor(J)V

    goto :goto_2

    .line 492
    :cond_a
    invoke-direct {v1, p1, v8, v2}, Lcom/tj/skyrim/TouchOverlay;->feedLookHist(Landroid/view/MotionEvent;ILcom/tj/skyrim/TouchOverlay$Ptr;)V

    .line 493
    invoke-direct/range {v1 .. v6}, Lcom/tj/skyrim/TouchOverlay;->feedLook(Lcom/tj/skyrim/TouchOverlay$Ptr;FFJ)V

    goto :goto_2

    .line 495
    :cond_b
    iget-object v9, v1, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v9, v9, Lcom/tj/skyrim/TouchConfig;->slide:Z

    if-eqz v9, :cond_c

    if-eqz p0, :cond_c

    iget v9, p0, Lcom/tj/skyrim/Ctl;->type:I

    if-nez v9, :cond_c

    iget-boolean v9, p0, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-nez v9, :cond_c

    .line 496
    invoke-direct {v1, v3, v4, v7}, Lcom/tj/skyrim/TouchOverlay;->hit(FFZ)Lcom/tj/skyrim/Ctl;

    move-result-object v3

    if-eqz v3, :cond_c

    if-eq v3, p0, :cond_c

    .line 497
    iget v4, v3, Lcom/tj/skyrim/Ctl;->type:I

    if-nez v4, :cond_c

    iget-boolean v4, v3, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-nez v4, :cond_c

    .line 498
    invoke-direct {v1, p0}, Lcom/tj/skyrim/TouchOverlay;->release(Lcom/tj/skyrim/Ctl;)V

    .line 499
    iput-object v3, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    .line 500
    invoke-direct {v1, v3}, Lcom/tj/skyrim/TouchOverlay;->press(Lcom/tj/skyrim/Ctl;)V

    :cond_c
    :goto_2
    add-int/lit8 v8, v8, 0x1

    move-object p0, v1

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method private static nanos(J)J
    .locals 2

    const-wide/32 v0, 0xf4240

    mul-long/2addr p0, v0

    return-wide p0
.end method

.method private nearButton(FF)Z
    .locals 8

    .line 416
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    move v0, v1

    .line 417
    :goto_0
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v2, v2, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 418
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v2, v2, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tj/skyrim/Ctl;

    .line 419
    iget-boolean v3, v2, Lcom/tj/skyrim/Ctl;->visible:Z

    if-eqz v3, :cond_2

    iget v3, v2, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    iget v3, v2, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v5, 0x4

    if-ne v3, v5, :cond_1

    goto :goto_1

    .line 420
    :cond_1
    invoke-direct {p0, v2}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v3

    invoke-direct {p0, v2}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v5

    sub-float v5, p1, v5

    invoke-direct {p0, v2}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v2

    sub-float v2, p2, v2

    mul-float/2addr v5, v5

    mul-float/2addr v2, v2

    add-float/2addr v5, v2

    const v2, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v2

    .line 421
    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/high16 v6, 0x41200000    # 10.0f

    mul-float v7, v2, v6

    add-float/2addr v7, v3

    mul-float/2addr v2, v6

    add-float/2addr v3, v2

    mul-float/2addr v7, v3

    cmpg-float v2, v5, v7

    if-gtz v2, :cond_2

    return v4

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static now()J
    .locals 2

    .line 1283
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private press(Lcom/tj/skyrim/Ctl;)V
    .locals 8

    .line 694
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 695
    iget v2, p1, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    const/4 v4, 0x2

    if-eq v2, v4, :cond_1

    const/4 v0, 0x3

    if-eq v2, v0, :cond_0

    goto :goto_0

    .line 713
    :cond_0
    iput-boolean v3, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    goto :goto_0

    .line 708
    :cond_1
    iget v2, p1, Lcom/tj/skyrim/Ctl;->holders:I

    add-int/2addr v2, v3

    iput v2, p1, Lcom/tj/skyrim/Ctl;->holders:I

    .line 709
    iget v2, p1, Lcom/tj/skyrim/Ctl;->holders:I

    if-ne v2, v3, :cond_2

    iget-wide v4, p1, Lcom/tj/skyrim/Ctl;->minUntil:J

    invoke-static {}, Lcom/tj/skyrim/TouchOverlay;->holdMs()J

    move-result-wide v6

    add-long/2addr v6, v0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, p1, Lcom/tj/skyrim/Ctl;->minUntil:J

    .line 710
    :cond_2
    invoke-direct {p0, p1, v0, v1}, Lcom/tj/skyrim/TouchOverlay;->sync(Lcom/tj/skyrim/Ctl;J)V

    goto :goto_0

    .line 697
    :cond_3
    iget-boolean v2, p1, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v2, :cond_4

    .line 698
    iget-boolean v0, p1, Lcom/tj/skyrim/Ctl;->latched:Z

    xor-int/2addr v0, v3

    iput-boolean v0, p1, Lcom/tj/skyrim/Ctl;->latched:Z

    .line 699
    iput-boolean v3, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    goto :goto_0

    .line 701
    :cond_4
    iget v2, p1, Lcom/tj/skyrim/Ctl;->holders:I

    add-int/2addr v2, v3

    iput v2, p1, Lcom/tj/skyrim/Ctl;->holders:I

    .line 702
    iget v2, p1, Lcom/tj/skyrim/Ctl;->holders:I

    if-ne v2, v3, :cond_5

    iget-wide v4, p1, Lcom/tj/skyrim/Ctl;->minUntil:J

    invoke-static {}, Lcom/tj/skyrim/TouchOverlay;->holdMs()J

    move-result-wide v6

    add-long/2addr v6, v0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, p1, Lcom/tj/skyrim/Ctl;->minUntil:J

    .line 703
    :cond_5
    invoke-direct {p0, p1, v0, v1}, Lcom/tj/skyrim/TouchOverlay;->sync(Lcom/tj/skyrim/Ctl;J)V

    .line 704
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v2, v2, Lcom/tj/skyrim/TouchConfig;->sprintJump:Z

    if-eqz v2, :cond_6

    iget p1, p1, Lcom/tj/skyrim/Ctl;->mask:I

    const v2, 0x8000

    and-int/2addr p1, v2

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->sprinting()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0, v0, v1}, Lcom/tj/skyrim/TouchOverlay;->startSprintJump(J)V

    .line 718
    :cond_6
    :goto_0
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->stPress:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stPress:I

    .line 719
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->buzz()V

    .line 720
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method private rad(Lcom/tj/skyrim/Ctl;)F
    .locals 1

    .line 275
    iget p1, p1, Lcom/tj/skyrim/Ctl;->size:F

    iget v0, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr p1, v0

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget p0, p0, Lcom/tj/skyrim/TouchConfig;->scale:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr p1, p0

    return p1
.end method

.method private readSafeArea()V
    .locals 10

    const/high16 v0, 0x40c00000    # 6.0f

    .line 997
    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v1, v0

    float-to-int v0, v1

    .line 999
    :try_start_0
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1000
    invoke-virtual {v1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1001
    invoke-virtual {v1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    .line 1002
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    add-int/2addr v3, v0

    .line 1003
    :try_start_1
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    add-int/2addr v4, v0

    .line 1004
    :try_start_2
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/2addr v5, v0

    .line 1005
    :try_start_3
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/2addr v0, v2

    move v2, v0

    move v0, v3

    goto :goto_1

    :catchall_0
    move v2, v0

    goto :goto_0

    :catchall_1
    move v2, v0

    move v5, v2

    goto :goto_0

    :catchall_2
    move v2, v0

    move v4, v2

    move v5, v4

    :goto_0
    move v0, v3

    goto :goto_3

    :cond_0
    move v2, v0

    move v4, v2

    move v5, v4

    :goto_1
    if-eqz v1, :cond_3

    .line 1007
    :try_start_4
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1f

    if-lt v3, v6, :cond_3

    const/4 v3, 0x3

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x0

    .line 1009
    filled-new-array {v8, v6, v3, v7}, [I

    move-result-object v3

    move v6, v8

    :goto_2
    const/4 v9, 0x4

    if-ge v8, v9, :cond_2

    .line 1011
    aget v9, v3, v8

    .line 1012
    invoke-virtual {v1, v9}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 1013
    invoke-virtual {v9}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    int-to-float v1, v6

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    add-int/2addr v0, v1

    add-int v3, v5, v1

    .line 1016
    :try_start_5
    div-int/lit8 v5, v1, 0x2

    add-int/2addr v4, v5

    div-int/2addr v1, v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    add-int/2addr v2, v1

    :catchall_3
    move v5, v3

    goto :goto_3

    :catchall_4
    move v2, v0

    move v4, v2

    move v5, v4

    .line 1021
    :catchall_5
    :cond_3
    :goto_3
    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->safeL:I

    iput v4, p0, Lcom/tj/skyrim/TouchOverlay;->safeT:I

    iput v5, p0, Lcom/tj/skyrim/TouchOverlay;->safeR:I

    iput v2, p0, Lcom/tj/skyrim/TouchOverlay;->safeB:I

    return-void
.end method

.method private release(Lcom/tj/skyrim/Ctl;)V
    .locals 3

    .line 742
    iget v0, p1, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 756
    :cond_0
    iget-boolean v0, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    if-eqz v0, :cond_4

    .line 757
    iput-boolean v1, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    .line 758
    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->doAction(Lcom/tj/skyrim/Ctl;)V

    goto :goto_0

    .line 752
    :cond_1
    iget v0, p1, Lcom/tj/skyrim/Ctl;->holders:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Lcom/tj/skyrim/Ctl;->holders:I

    .line 753
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->syncAll()V

    goto :goto_0

    .line 744
    :cond_2
    iget-boolean v0, p1, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v0, :cond_3

    .line 745
    iput-boolean v1, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    goto :goto_0

    .line 747
    :cond_3
    iget v0, p1, Lcom/tj/skyrim/Ctl;->holders:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Lcom/tj/skyrim/Ctl;->holders:I

    .line 748
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->syncAll()V

    .line 764
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method private sprinting()Z
    .locals 6

    .line 725
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->sprintByStick:Z

    const/4 v1, 0x0

    move v2, v1

    .line 726
    :goto_0
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v3, v3, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    if-nez v0, :cond_2

    .line 727
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v3, v3, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tj/skyrim/Ctl;

    .line 728
    iget v5, v3, Lcom/tj/skyrim/Ctl;->type:I

    if-nez v5, :cond_1

    iget v5, v3, Lcom/tj/skyrim/Ctl;->mask:I

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_1

    iget-boolean v5, v3, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v5, :cond_0

    iget-boolean v3, v3, Lcom/tj/skyrim/Ctl;->latched:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_0
    iget-boolean v3, v3, Lcom/tj/skyrim/Ctl;->pressed:Z

    if-eqz v3, :cond_1

    :goto_1
    move v0, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 730
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/tj/skyrim/TouchOverlay;->stickNX:F

    mul-float/2addr v0, v0

    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->stickNY:F

    mul-float/2addr p0, p0

    add-float/2addr v0, p0

    const/high16 p0, 0x3e800000    # 0.25f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_3

    return v4

    :cond_3
    return v1
.end method

.method private startSprintJump(J)V
    .locals 0

    .line 734
    iput-wide p1, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    const/4 p1, 0x0

    .line 735
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->sjPulse:Z

    .line 736
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->stSprintJump:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stSprintJump:I

    .line 737
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->sjTick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 738
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->sjTick:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sync(Lcom/tj/skyrim/Ctl;J)V
    .locals 2

    .line 615
    invoke-static {p1}, Lcom/tj/skyrim/TouchOverlay;->holdable(Lcom/tj/skyrim/Ctl;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 616
    :cond_0
    iget v0, p1, Lcom/tj/skyrim/Ctl;->holders:I

    if-gtz v0, :cond_2

    iget-wide v0, p1, Lcom/tj/skyrim/Ctl;->minUntil:J

    cmp-long p2, p2, v0

    if-gez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p2, 0x1

    .line 617
    :goto_1
    iget-boolean p3, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    if-ne p2, p3, :cond_3

    :goto_2
    return-void

    .line 618
    :cond_3
    iput-boolean p2, p1, Lcom/tj/skyrim/Ctl;->pressed:Z

    .line 619
    iget p3, p1, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v0, 0x2

    if-ne p3, v0, :cond_5

    if-eqz p2, :cond_4

    .line 621
    :try_start_0
    iget p1, p1, Lcom/tj/skyrim/Ctl;->key:I

    invoke-static {p1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    goto :goto_3

    .line 622
    :cond_4
    iget p1, p1, Lcom/tj/skyrim/Ctl;->key:I

    invoke-static {p1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 627
    :catchall_0
    :cond_5
    :goto_3
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method private syncAll()V
    .locals 10

    .line 632
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    const/4 v4, 0x0

    move-wide v5, v2

    .line 633
    :goto_0
    iget-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v7, v7, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_1

    .line 634
    iget-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v7, v7, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tj/skyrim/Ctl;

    .line 635
    invoke-direct {p0, v7, v0, v1}, Lcom/tj/skyrim/TouchOverlay;->sync(Lcom/tj/skyrim/Ctl;J)V

    .line 636
    invoke-static {v7}, Lcom/tj/skyrim/TouchOverlay;->holdable(Lcom/tj/skyrim/Ctl;)Z

    move-result v8

    if-eqz v8, :cond_0

    iget v8, v7, Lcom/tj/skyrim/Ctl;->holders:I

    if-nez v8, :cond_0

    iget-wide v8, v7, Lcom/tj/skyrim/Ctl;->minUntil:J

    cmp-long v8, v8, v0

    if-lez v8, :cond_0

    iget-wide v7, v7, Lcom/tj/skyrim/Ctl;->minUntil:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 638
    :cond_1
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->pushPad()V

    .line 639
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->resync:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    cmp-long v0, v5, v2

    if-eqz v0, :cond_2

    .line 640
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->resync:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1

    add-long/2addr v5, v1

    invoke-virtual {v0, p0, v5, v6}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method private up(IZ)V
    .locals 2

    .line 530
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez v0, :cond_0

    return-void

    .line 532
    :cond_0
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 533
    invoke-direct {p0, v0, p2}, Lcom/tj/skyrim/TouchOverlay;->endPtr(Lcom/tj/skyrim/TouchOverlay$Ptr;Z)V

    return-void
.end method

.method private updateMenuStick()V
    .locals 7

    .line 650
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->rPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    if-nez v0, :cond_0

    return-void

    .line 651
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->menuStickRadius()F

    move-result v0

    .line 652
    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    sub-float/2addr v2, v3

    mul-float v3, v1, v1

    mul-float v4, v2, v2

    add-float/2addr v3, v4

    float-to-double v3, v3

    .line 653
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    cmpl-float v4, v3, v0

    if-lez v4, :cond_1

    .line 655
    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobX:F

    div-float/2addr v1, v3

    mul-float/2addr v1, v0

    sub-float v1, v4, v1

    iput v1, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseX:F

    .line 656
    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->rKnobY:F

    div-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float v2, v5, v2

    iput v2, p0, Lcom/tj/skyrim/TouchOverlay;->rBaseY:F

    sub-float v1, v4, v1

    sub-float v2, v5, v2

    move v3, v0

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    .line 661
    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v3, v0

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 662
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    cmpg-float v5, v0, v5

    const/4 v6, 0x0

    if-gtz v5, :cond_2

    move p0, v6

    goto :goto_0

    .line 665
    :cond_2
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    sub-float/2addr v0, v5

    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    sub-float v5, v4, v5

    div-float/2addr v0, v5

    .line 666
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget p0, p0, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    sub-float p0, v4, p0

    mul-float/2addr p0, v0

    add-float/2addr v5, p0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result p0

    :goto_0
    const v0, 0x3a83126f    # 0.001f

    cmpl-float v0, v3, v0

    if-lez v0, :cond_3

    cmpl-float v0, p0, v6

    if-lez v0, :cond_3

    div-float/2addr v1, v3

    mul-float/2addr v1, p0

    const v0, 0x46fffe00    # 32767.0f

    mul-float/2addr v1, v0

    .line 670
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    neg-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v2, p0

    mul-float/2addr v2, v0

    .line 671
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    move p0, v1

    .line 673
    :goto_1
    invoke-static {v1, p0}, Lcom/tj/skyrim/Pad;->setRight(II)V

    return-void
.end method

.method private updateStick()V
    .locals 8

    .line 806
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    if-nez v0, :cond_0

    return-void

    .line 807
    :cond_0
    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v0

    .line 808
    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->knobX:F

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->baseX:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tj/skyrim/TouchOverlay;->knobY:F

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->baseY:F

    sub-float/2addr v2, v3

    mul-float v3, v1, v1

    mul-float v4, v2, v2

    add-float/2addr v3, v4

    float-to-double v3, v3

    .line 809
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 810
    iget-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v4, v4, Lcom/tj/skyrim/TouchConfig;->floatingStick:Z

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v4, v4, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    if-nez v4, :cond_1

    cmpl-float v4, v3, v0

    if-lez v4, :cond_1

    .line 811
    iget v4, p0, Lcom/tj/skyrim/TouchOverlay;->knobX:F

    div-float/2addr v1, v3

    mul-float/2addr v1, v0

    sub-float v1, v4, v1

    iput v1, p0, Lcom/tj/skyrim/TouchOverlay;->baseX:F

    .line 812
    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->knobY:F

    div-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float v2, v5, v2

    iput v2, p0, Lcom/tj/skyrim/TouchOverlay;->baseY:F

    sub-float v1, v4, v1

    sub-float v2, v5, v2

    move v3, v0

    .line 817
    :cond_1
    iget-object v4, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v4, v4, Lcom/tj/skyrim/TouchConfig;->autoSprint:Z

    if-eqz v4, :cond_2

    const v4, 0x3f99999a    # 1.2f

    mul-float/2addr v4, v0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    iput-boolean v4, p0, Lcom/tj/skyrim/TouchOverlay;->sprintByStick:Z

    const/high16 v4, 0x3f800000    # 1.0f

    .line 818
    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v3, v0

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 820
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    cmpg-float v5, v0, v5

    const/4 v6, 0x0

    if-gtz v5, :cond_3

    move v4, v6

    goto :goto_1

    .line 823
    :cond_3
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    sub-float/2addr v0, v5

    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickDead:F

    sub-float v5, v4, v5

    div-float/2addr v0, v5

    .line 824
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v5, v5, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    iget-object v7, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget v7, v7, Lcom/tj/skyrim/TouchConfig;->stickAntiDead:F

    sub-float v7, v4, v7

    mul-float/2addr v7, v0

    add-float/2addr v5, v7

    cmpl-float v0, v5, v4

    if-lez v0, :cond_4

    goto :goto_1

    :cond_4
    move v4, v5

    :goto_1
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, v3, v0

    if-ltz v0, :cond_6

    cmpl-float v0, v4, v6

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    div-float/2addr v1, v3

    mul-float/2addr v1, v4

    .line 830
    iput v1, p0, Lcom/tj/skyrim/TouchOverlay;->stickNX:F

    div-float/2addr v2, v3

    mul-float/2addr v2, v4

    .line 831
    iput v2, p0, Lcom/tj/skyrim/TouchOverlay;->stickNY:F

    return-void

    .line 828
    :cond_6
    :goto_2
    iput v6, p0, Lcom/tj/skyrim/TouchOverlay;->stickNY:F

    iput v6, p0, Lcom/tj/skyrim/TouchOverlay;->stickNX:F

    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method attachListeners()V
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->im:Landroid/hardware/input/InputManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 211
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->checkPads()V

    .line 212
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->fpsTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    .line 213
    iput-wide v0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsT0:J

    .line 214
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->showFps:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsTick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method clearLatches()V
    .locals 3

    .line 686
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v0, v0, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tj/skyrim/Ctl;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/tj/skyrim/Ctl;->latched:Z

    goto :goto_0

    .line 687
    :cond_0
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->pushPad()V

    .line 688
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method detachListeners()V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->im:Landroid/hardware/input/InputManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsTick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method isEditMode()Z
    .locals 0

    .line 263
    iget-boolean p0, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    return p0
.end method

.method logStats()V
    .locals 3

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "touch: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->stPress:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " presses (taps held "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/tj/skyrim/TouchOverlay;->holdMs()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms), "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->stNear:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " near-misses, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->stPalm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " palms ignored, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->stCancel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cancelled gestures, menu joystick "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->stMenuStick:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sprint-jumps "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->stSprintJump:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tj/skyrim/Native;->note(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 237
    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->stSprintJump:I

    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->stMenuStick:I

    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->stCancel:I

    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->stPalm:I

    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->stNear:I

    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->stPress:I

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1028
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1029
    :goto_0
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v3, v3, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_7

    .line 1030
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v3, v3, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tj/skyrim/Ctl;

    .line 1031
    iget v4, v3, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    .line 1032
    iget-boolean v4, p0, Lcom/tj/skyrim/TouchOverlay;->showFps:Z

    if-nez v4, :cond_1

    iget-boolean v4, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v4, :cond_6

    :cond_1
    invoke-direct {p0, p1, v3}, Lcom/tj/skyrim/TouchOverlay;->drawFps(Landroid/graphics/Canvas;Lcom/tj/skyrim/Ctl;)V

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 1035
    const-string v4, "hide"

    iget-object v5, v3, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    .line 1036
    :cond_3
    iget-boolean v4, v3, Lcom/tj/skyrim/Ctl;->visible:Z

    if-nez v4, :cond_4

    iget-boolean v4, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-nez v4, :cond_4

    goto :goto_1

    .line 1037
    :cond_4
    iget v4, v3, Lcom/tj/skyrim/Ctl;->type:I

    if-ne v4, v2, :cond_5

    invoke-direct {p0, p1, v3}, Lcom/tj/skyrim/TouchOverlay;->drawStick(Landroid/graphics/Canvas;Lcom/tj/skyrim/Ctl;)V

    goto :goto_1

    .line 1038
    :cond_5
    invoke-direct {p0, p1, v3, v0}, Lcom/tj/skyrim/TouchOverlay;->drawButton(Landroid/graphics/Canvas;Lcom/tj/skyrim/Ctl;Z)V

    :cond_6
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1040
    :cond_7
    :cond_8
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    if-eqz v0, :cond_a

    .line 1042
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    iget v3, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v3, v1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1043
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    const v1, -0xb01c01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1044
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v0

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    .line 1045
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    iget v1, v1, Lcom/tj/skyrim/Ctl;->type:I

    if-ne v1, v2, :cond_9

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v0}, Lcom/tj/skyrim/TouchOverlay;->rad(Lcom/tj/skyrim/Ctl;)F

    move-result v0

    iget v1, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    .line 1046
    :cond_9
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v1}, Lcom/tj/skyrim/TouchOverlay;->cx(Lcom/tj/skyrim/Ctl;)F

    move-result v1

    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    invoke-direct {p0, v2}, Lcom/tj/skyrim/TouchOverlay;->cy(Lcom/tj/skyrim/Ctl;)F

    move-result v2

    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, p0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_a
    return-void
.end method

.method public onInputDeviceAdded(I)V
    .locals 0

    .line 972
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->checkPads()V

    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 0

    .line 974
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->checkPads()V

    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 0

    .line 973
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->checkPads()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 980
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 981
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->readSafeArea()V

    .line 982
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_1

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 984
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 985
    iget-object p2, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean p2, p2, Lcom/tj/skyrim/TouchConfig;->edgeGuard:Z

    if-eqz p2, :cond_0

    .line 986
    iget p2, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F

    const/high16 p3, 0x42200000    # 40.0f

    mul-float/2addr p3, p2

    float-to-int p3, p3

    int-to-float v0, p5

    const/high16 v1, 0x43480000    # 200.0f

    mul-float/2addr p2, v1

    .line 987
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    float-to-int p2, p2

    .line 988
    new-instance v0, Landroid/graphics/Rect;

    sub-int p2, p5, p2

    const/4 v1, 0x0

    invoke-direct {v0, v1, p2, p3, p5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 989
    new-instance v0, Landroid/graphics/Rect;

    sub-int p3, p4, p3

    invoke-direct {v0, p3, p2, p4, p5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 991
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->setSystemGestureExclusionRects(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 314
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit16 v1, v0, 0x2002

    const/4 v2, 0x0

    const/16 v3, 0x2002

    if-eq v1, v3, :cond_b

    const v1, 0x100008

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto/16 :goto_1

    .line 319
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    .line 321
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->releaseAll()V

    .line 322
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v1, v3, :cond_1

    .line 323
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->requestUnbufferedDispatch(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
    :catchall_0
    :cond_1
    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->suspended:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    return v3

    .line 329
    :cond_2
    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->previewOnly:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-nez v1, :cond_3

    return v3

    :cond_3
    if-eqz v0, :cond_9

    if-eq v0, v3, :cond_7

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_9

    const/4 v1, 0x6

    if-eq v0, v1, :cond_7

    goto :goto_0

    .line 349
    :cond_4
    iget p1, p0, Lcom/tj/skyrim/TouchOverlay;->stCancel:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/tj/skyrim/TouchOverlay;->stCancel:I

    .line 350
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->releaseAll()V

    goto :goto_0

    .line 339
    :cond_5
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v0, :cond_6

    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->editMove(Landroid/view/MotionEvent;)V

    goto :goto_0

    :cond_6
    invoke-direct {p0, p1}, Lcom/tj/skyrim/TouchOverlay;->move(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 343
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 344
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getFlags()I

    move-result v1

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_8

    move v2, v3

    .line 345
    :cond_8
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    invoke-direct {p0, p1, v2}, Lcom/tj/skyrim/TouchOverlay;->up(IZ)V

    goto :goto_0

    .line 334
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 335
    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v1, :cond_a

    invoke-direct {p0, p1, v0}, Lcom/tj/skyrim/TouchOverlay;->editDown(Landroid/view/MotionEvent;I)V

    goto :goto_0

    :cond_a
    invoke-direct {p0, p1, v0}, Lcom/tj/skyrim/TouchOverlay;->down(Landroid/view/MotionEvent;I)V

    .line 355
    :goto_0
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->pushPad()V

    return v3

    :cond_b
    :goto_1
    return v2
.end method

.method pushPad()V
    .locals 9

    .line 839
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->previewOnly:Z

    if-eqz v0, :cond_0

    return-void

    .line 840
    :cond_0
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->suspended:Z

    const/4 v1, 0x0

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v0, :cond_1

    goto/16 :goto_4

    .line 845
    :cond_1
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->hidden()Z

    move-result v0

    move v2, v1

    move v3, v2

    move v4, v3

    .line 846
    :goto_0
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v5, v5, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_7

    .line 847
    iget-object v5, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v5, v5, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tj/skyrim/Ctl;

    .line 848
    iget v6, v5, Lcom/tj/skyrim/Ctl;->type:I

    if-eqz v6, :cond_2

    goto :goto_2

    .line 849
    :cond_2
    iget-boolean v6, v5, Lcom/tj/skyrim/Ctl;->toggle:Z

    if-eqz v6, :cond_3

    iget-boolean v6, v5, Lcom/tj/skyrim/Ctl;->latched:Z

    goto :goto_1

    :cond_3
    iget-boolean v6, v5, Lcom/tj/skyrim/Ctl;->pressed:Z

    :goto_1
    if-eqz v6, :cond_6

    if-eqz v0, :cond_4

    goto :goto_2

    .line 851
    :cond_4
    iget v6, v5, Lcom/tj/skyrim/Ctl;->mask:I

    or-int/2addr v2, v6

    .line 852
    iget v6, v5, Lcom/tj/skyrim/Ctl;->trigger:I

    const/16 v7, 0xff

    const/4 v8, 0x1

    if-ne v6, v8, :cond_5

    move v3, v7

    .line 853
    :cond_5
    iget v5, v5, Lcom/tj/skyrim/Ctl;->trigger:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_6

    move v4, v7

    :cond_6
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 855
    :cond_7
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->sprintByStick:Z

    if-eqz v0, :cond_8

    or-int/lit16 v2, v2, 0x100

    .line 856
    :cond_8
    iget-wide v0, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    const-wide/16 v5, 0x0

    cmp-long v0, v0, v5

    if-eqz v0, :cond_b

    .line 857
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v7, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    sub-long/2addr v0, v7

    const-wide/16 v7, 0x3b6

    cmp-long v7, v0, v7

    if-gez v7, :cond_a

    and-int/lit16 v5, v2, -0x101

    const-wide/16 v6, 0x2bc

    cmp-long v0, v0, v6

    if-gez v0, :cond_9

    const v0, -0x8101

    and-int/2addr v2, v0

    .line 862
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->sjPulse:Z

    if-eqz v0, :cond_b

    const v0, 0x8000

    or-int/2addr v2, v0

    goto :goto_3

    :cond_9
    move v2, v5

    goto :goto_3

    .line 865
    :cond_a
    iput-wide v5, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    .line 868
    :cond_b
    :goto_3
    iget v0, p0, Lcom/tj/skyrim/TouchOverlay;->stickNX:F

    const v1, 0x46fffe00    # 32767.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 869
    iget p0, p0, Lcom/tj/skyrim/TouchOverlay;->stickNY:F

    neg-float p0, p0

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 870
    invoke-static {v2, v0, p0, v3, v4}, Lcom/tj/skyrim/Pad;->setMain(IIIII)V

    return-void

    .line 841
    :cond_c
    :goto_4
    invoke-static {v1, v1, v1, v1, v1}, Lcom/tj/skyrim/Pad;->setMain(IIIII)V

    return-void
.end method

.method refreshControls()V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    const-string v1, "stick"

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchConfig;->find(Ljava/lang/String;)Lcom/tj/skyrim/Ctl;

    move-result-object v0

    iput-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->stick:Lcom/tj/skyrim/Ctl;

    .line 206
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method releaseAll()V
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    .line 573
    :goto_0
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 581
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->ptrs:Landroid/util/SparseArray;

    if-ge v1, v2, :cond_1

    .line 574
    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tj/skyrim/TouchOverlay$Ptr;

    .line 575
    iget v3, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->role:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget-object v3, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    iget v3, v3, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_0

    .line 576
    iget-object v2, v2, Lcom/tj/skyrim/TouchOverlay$Ptr;->ctl:Lcom/tj/skyrim/Ctl;

    iput-boolean v0, v2, Lcom/tj/skyrim/Ctl;->pressed:Z

    goto :goto_1

    .line 579
    :cond_0
    invoke-direct {p0, v2, v4}, Lcom/tj/skyrim/TouchOverlay;->endPtr(Lcom/tj/skyrim/TouchOverlay$Ptr;Z)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 581
    :cond_1
    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    .line 582
    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->look:Lcom/tj/skyrim/LookEngine;

    invoke-virtual {v1}, Lcom/tj/skyrim/LookEngine;->clearTouches()V

    const/4 v1, 0x0

    .line 583
    iput-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->stickPtr:Lcom/tj/skyrim/TouchOverlay$Ptr;

    const/4 v2, 0x0

    .line 584
    iput v2, p0, Lcom/tj/skyrim/TouchOverlay;->stickNY:F

    iput v2, p0, Lcom/tj/skyrim/TouchOverlay;->stickNX:F

    .line 585
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->sprintByStick:Z

    .line 586
    iput-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->pinchA:Lcom/tj/skyrim/TouchOverlay$Ptr;

    .line 587
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->endMenuStick()V

    .line 588
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 589
    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v3, v3, Lcom/tj/skyrim/TouchConfig;->ctls:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tj/skyrim/Ctl;

    .line 590
    iput v0, v4, Lcom/tj/skyrim/Ctl;->holders:I

    .line 591
    invoke-static {v4}, Lcom/tj/skyrim/TouchOverlay;->holdable(Lcom/tj/skyrim/Ctl;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 594
    iget-boolean v7, p0, Lcom/tj/skyrim/TouchOverlay;->suspended:Z

    if-nez v7, :cond_2

    iget-boolean v7, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v7, :cond_3

    :cond_2
    iput-wide v5, v4, Lcom/tj/skyrim/Ctl;->minUntil:J

    .line 595
    :cond_3
    invoke-direct {p0, v4, v1, v2}, Lcom/tj/skyrim/TouchOverlay;->sync(Lcom/tj/skyrim/Ctl;J)V

    goto :goto_2

    .line 597
    :cond_4
    iput-boolean v0, v4, Lcom/tj/skyrim/Ctl;->pressed:Z

    goto :goto_2

    .line 600
    :cond_5
    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->suspended:Z

    if-nez v1, :cond_6

    iget-boolean v1, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    if-eqz v1, :cond_7

    .line 601
    :cond_6
    iput-wide v5, p0, Lcom/tj/skyrim/TouchOverlay;->sjStart:J

    .line 602
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->sjPulse:Z

    .line 604
    :cond_7
    invoke-direct {p0}, Lcom/tj/skyrim/TouchOverlay;->syncAll()V

    .line 605
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method selected()Lcom/tj/skyrim/Ctl;
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    return-object p0
.end method

.method setEditMode(Z)V
    .locals 0

    .line 257
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->editMode:Z

    const/4 p1, 0x0

    .line 258
    iput-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->selected:Lcom/tj/skyrim/Ctl;

    .line 259
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->releaseAll()V

    .line 260
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method setShowFps(Z)V
    .locals 2

    .line 223
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchOverlay;->showFps:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 224
    :cond_0
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->showFps:Z

    .line 225
    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tj/skyrim/TouchOverlay;->fpsTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, -0x1

    .line 226
    iput v0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsShown:I

    const-wide/16 v0, 0x0

    .line 227
    iput-wide v0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsT0:J

    if-eqz p1, :cond_1

    .line 228
    iget-object p1, p0, Lcom/tj/skyrim/TouchOverlay;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->fpsTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 229
    :cond_1
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method setSuspended(Z)V
    .locals 0

    .line 252
    iput-boolean p1, p0, Lcom/tj/skyrim/TouchOverlay;->suspended:Z

    .line 253
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->releaseAll()V

    return-void
.end method

.method private drawStickRunesLegacy(Landroid/graphics/Canvas;FFF)V
    .locals 7

    iget-object v0, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V
    const v1, 0x3f59999a    # 0.85f
    mul-float/2addr v1, p4
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual {v0, p2, p3, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v3, p0, Lcom/tj/skyrim/TouchOverlay;->subP:Landroid/graphics/Paint;
    const/high16 v4, 0x41400000    # 12.0f
    iget v5, p0, Lcom/tj/skyrim/TouchOverlay;->dp:F
    mul-float/2addr v4, v5
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V
    const/4 v4, -0x1
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V
    const/16 v4, 0xb0
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    move-object v5, v3
    move-object v0, p1
    const-string v1, "\u16a0\u16a2\u16a6\u16a8\u16b1\u16b2\u16b7\u16b9\u16ba\u16be\u16c1\u16c3 \u16a0\u16a2\u16a6\u16a8\u16b1\u16b2\u16b7\u16b9\u16ba\u16be\u16c1\u16c3"
    iget-object v2, p0, Lcom/tj/skyrim/TouchOverlay;->path:Landroid/graphics/Path;
    const/4 v3, 0x0
    const/4 v4, 0x0
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V
    return-void
.end method
