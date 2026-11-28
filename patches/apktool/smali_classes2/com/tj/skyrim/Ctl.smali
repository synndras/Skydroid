.class final Lcom/tj/skyrim/Ctl;
.super Ljava/lang/Object;
.source "Ctl.java"


# static fields
.field static final ACTION:I = 0x3

.field static final ACT_HIDE:I = 0x3

.field static final ACT_KEYBOARD:I = 0x2

.field static final ACT_SETTINGS:I = 0x1

.field static final BUTTON:I = 0x0

.field static final DEFAULTS:Ljava/lang/String; = "[{\"id\":\"stick\",\"t\":1,\"l\":\"\",\"s\":\"Move\",\"c\":\"#D8C9A3\",\"x\":0.15,\"y\":0.7,\"d\":150},{\"id\":\"rt\",\"t\":0,\"l\":\"RT\",\"s\":\"Right hand\",\"tr\":2,\"c\":\"#E0603F\",\"x\":0.251,\"y\":0.05,\"d\":130,\"lk\":1},{\"id\":\"lt\",\"t\":0,\"l\":\"LT\",\"s\":\"Left hand\",\"tr\":1,\"c\":\"#5FA8E0\",\"x\":0.107,\"y\":0.05,\"d\":104,\"lk\":1},{\"id\":\"a\",\"t\":0,\"l\":\"A\",\"s\":\"Use\",\"m\":4096,\"c\":\"#6CC04A\",\"x\":0.735,\"y\":0.854,\"d\":60},{\"id\":\"x\",\"t\":0,\"l\":\"X\",\"s\":\"Draw\",\"m\":16384,\"c\":\"#3E8EDE\",\"x\":0.965,\"y\":0.655,\"d\":56},{\"id\":\"y\",\"t\":0,\"l\":\"Y\",\"s\":\"Jump\",\"m\":32768,\"c\":\"#E6C440\",\"x\":0.852,\"y\":0.055,\"d\":136},{\"id\":\"b\",\"t\":0,\"l\":\"B\",\"s\":\"Menu\",\"m\":8192,\"c\":\"#D9443A\",\"x\":0.81,\"y\":0.854,\"d\":60},{\"id\":\"rb\",\"t\":0,\"l\":\"RB\",\"s\":\"Shout\",\"m\":512,\"c\":\"#C9B07A\",\"x\":0.965,\"y\":0.35,\"d\":58},{\"id\":\"r3\",\"t\":0,\"l\":\"RS\",\"s\":\"View\",\"m\":128,\"c\":\"#B9B9B9\",\"x\":0.965,\"y\":0.503,\"d\":48},{\"id\":\"lb\",\"t\":0,\"l\":\"LB\",\"s\":\"Sprint\",\"m\":256,\"c\":\"#C9B07A\",\"x\":0.05,\"y\":0.43,\"d\":54,\"tg\":1,\"v\":0},{\"id\":\"l3\",\"t\":0,\"l\":\"LS\",\"s\":\"Sneak\",\"m\":64,\"c\":\"#B9B9B9\",\"x\":0.217,\"y\":0.93,\"d\":55},{\"id\":\"up\",\"t\":0,\"l\":\"@up\",\"s\":\"Favs\",\"m\":1,\"c\":\"#CFCFCF\",\"x\":0.05,\"y\":0.281,\"d\":36},{\"id\":\"down\",\"t\":0,\"l\":\"@down\",\"s\":\"\",\"m\":2,\"c\":\"#CFCFCF\",\"x\":0.05,\"y\":0.376,\"d\":36},{\"id\":\"left\",\"t\":0,\"l\":\"@left\",\"s\":\"\",\"m\":4,\"c\":\"#CFCFCF\",\"x\":0.022,\"y\":0.328,\"d\":36},{\"id\":\"right\",\"t\":0,\"l\":\"@right\",\"s\":\"\",\"m\":8,\"c\":\"#CFCFCF\",\"x\":0.078,\"y\":0.328,\"d\":36},{\"id\":\"back\",\"t\":0,\"l\":\"Back\",\"s\":\"Wait\",\"m\":32,\"c\":\"#CFCFCF\",\"x\":0.453,\"y\":0.972,\"d\":32},{\"id\":\"start\",\"t\":0,\"l\":\"Start\",\"s\":\"Journal\",\"m\":16,\"c\":\"#CFCFCF\",\"x\":0.49,\"y\":0.972,\"d\":32},{\"id\":\"f5\",\"t\":2,\"l\":\"F5\",\"s\":\"Q.save\",\"k\":135,\"c\":\"#9FD08C\",\"x\":0.692,\"y\":0.055,\"d\":30},{\"id\":\"f9\",\"t\":2,\"l\":\"F9\",\"s\":\"Q.load\",\"k\":139,\"c\":\"#E0A06A\",\"x\":0.728,\"y\":0.055,\"d\":30},{\"id\":\"kbd\",\"t\":3,\"l\":\"@kbd\",\"s\":\"\",\"a\":2,\"c\":\"#CFCFCF\",\"x\":0.045,\"y\":0.08,\"d\":40,\"v\":0},{\"id\":\"hide\",\"t\":3,\"l\":\"@eye\",\"s\":\"\",\"a\":3,\"c\":\"#CFCFCF\",\"x\":0.023,\"y\":0.118,\"d\":38},{\"id\":\"gear\",\"t\":3,\"l\":\"@gear\",\"s\":\"\",\"a\":1,\"c\":\"#E8D9A8\",\"x\":0.967,\"y\":0.063,\"d\":43},{\"id\":\"esc\",\"t\":2,\"l\":\"Esc\",\"s\":\"\",\"k\":111,\"c\":\"#CFCFCF\",\"x\":0.42,\"y\":0.972,\"d\":32,\"v\":1},{\"id\":\"map\",\"t\":2,\"l\":\"M\",\"s\":\"Map\",\"k\":41,\"c\":\"#CFCFCF\",\"x\":0.525,\"y\":0.972,\"d\":32,\"v\":1},{\"id\":\"console\",\"t\":2,\"l\":\"~\",\"s\":\"Console\",\"k\":68,\"c\":\"#CFCFCF\",\"x\":0.5,\"y\":0.2,\"d\":40,\"v\":0},{\"id\":\"fps\",\"t\":4,\"l\":\"FPS\",\"s\":\"\",\"c\":\"#F2EEE4\",\"x\":0.019,\"y\":0.027,\"d\":36,\"o\":0.9}]"

.field static final DISPLAY:I = 0x4

.field static final KEY:I = 0x2

.field static final STICK:I = 0x1


# instance fields
.field action:I

.field alpha:F

.field color:I

.field holders:I

.field id:Ljava/lang/String;

.field key:I

.field label:Ljava/lang/String;

.field latched:Z

.field look:Z

.field mask:I

.field minUntil:J

.field pressed:Z

.field size:F

.field sub:Ljava/lang/String;

.field toggle:Z

.field trigger:I

.field type:I

.field visible:Z

.field x:F

.field y:F


# direct methods
.method constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 22
    iput v0, p0, Lcom/tj/skyrim/Ctl;->alpha:F

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/tj/skyrim/Ctl;->visible:Z

    return-void
.end method

.method static clamp(FFF)F
    .locals 1

    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    return p1

    :cond_0
    cmpl-float p1, p0, p2

    if-lez p1, :cond_1

    return p2

    :cond_1
    return p0
.end method

.method static defaults()Ljava/util/ArrayList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/tj/skyrim/Ctl;",
            ">;"
        }
    .end annotation

    .line 94
    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "[{\"id\":\"stick\",\"t\":1,\"l\":\"\",\"s\":\"\",\"c\":\"#E7E7E7\",\"x\":0.15,\"y\":0.7,\"d\":150},{\"id\":\"rt\",\"t\":0,\"l\":\"\\u270a\\ufe0e\",\"s\":\"\",\"tr\":2,\"c\":\"#E7E7E7\",\"x\":0.251,\"y\":0.05,\"d\":130,\"lk\":1},{\"id\":\"lt\",\"t\":0,\"l\":\"\\u26e8\",\"s\":\"\",\"tr\":1,\"c\":\"#E7E7E7\",\"x\":0.107,\"y\":0.05,\"d\":104,\"lk\":1},{\"id\":\"a\",\"t\":0,\"l\":\"\\u261e\",\"s\":\"\",\"m\":4096,\"c\":\"#E7E7E7\",\"x\":0.735,\"y\":0.854,\"d\":60},{\"id\":\"x\",\"t\":0,\"l\":\"\\u2694\\ufe0e\",\"s\":\"\",\"m\":16384,\"c\":\"#E7E7E7\",\"x\":0.965,\"y\":0.655,\"d\":56},{\"id\":\"y\",\"t\":0,\"l\":\"\\u2191\",\"s\":\"\",\"m\":32768,\"c\":\"#E7E7E7\",\"x\":0.852,\"y\":0.055,\"d\":136},{\"id\":\"b\",\"t\":0,\"l\":\"\\u25a4\",\"s\":\"\",\"m\":8192,\"c\":\"#E7E7E7\",\"x\":0.81,\"y\":0.854,\"d\":60},{\"id\":\"rb\",\"t\":0,\"l\":\"\\u2739\",\"s\":\"\",\"m\":512,\"c\":\"#E7E7E7\",\"x\":0.965,\"y\":0.35,\"d\":58},{\"id\":\"r3\",\"t\":0,\"l\":\"\\u21bb\",\"s\":\"\",\"m\":128,\"c\":\"#E7E7E7\",\"x\":0.965,\"y\":0.503,\"d\":48},{\"id\":\"lb\",\"t\":0,\"l\":\"\\ud83c\\udfc3\\ufe0e\",\"s\":\"\",\"m\":256,\"c\":\"#E7E7E7\",\"x\":0.05,\"y\":0.43,\"d\":54,\"tg\":1,\"v\":0},{\"id\":\"l3\",\"t\":0,\"l\":\"\\u25c9\",\"s\":\"\",\"m\":64,\"c\":\"#E7E7E7\",\"x\":0.217,\"y\":0.93,\"d\":55},{\"id\":\"up\",\"t\":0,\"l\":\"@up\",\"s\":\"\",\"m\":1,\"c\":\"#E7E7E7\",\"x\":0.05,\"y\":0.281,\"d\":36},{\"id\":\"down\",\"t\":0,\"l\":\"@down\",\"s\":\"\",\"m\":2,\"c\":\"#E7E7E7\",\"x\":0.05,\"y\":0.376,\"d\":36},{\"id\":\"left\",\"t\":0,\"l\":\"@left\",\"s\":\"\",\"m\":4,\"c\":\"#E7E7E7\",\"x\":0.022,\"y\":0.328,\"d\":36},{\"id\":\"right\",\"t\":0,\"l\":\"@right\",\"s\":\"\",\"m\":8,\"c\":\"#E7E7E7\",\"x\":0.078,\"y\":0.328,\"d\":36},{\"id\":\"back\",\"t\":0,\"l\":\"\\u231b\\ufe0e\",\"s\":\"\",\"m\":32,\"c\":\"#E7E7E7\",\"x\":0.453,\"y\":0.972,\"d\":32},{\"id\":\"start\",\"t\":0,\"l\":\"\\u25a4\",\"s\":\"\",\"m\":16,\"c\":\"#E7E7E7\",\"x\":0.49,\"y\":0.972,\"d\":32},{\"id\":\"f5\",\"t\":2,\"l\":\"\\u2193\",\"s\":\"\",\"k\":135,\"c\":\"#E7E7E7\",\"x\":0.692,\"y\":0.055,\"d\":30},{\"id\":\"f9\",\"t\":2,\"l\":\"\\u2191\",\"s\":\"\",\"k\":139,\"c\":\"#E7E7E7\",\"x\":0.728,\"y\":0.055,\"d\":30},{\"id\":\"kbd\",\"t\":3,\"l\":\"@kbd\",\"s\":\"\",\"a\":2,\"c\":\"#E7E7E7\",\"x\":0.045,\"y\":0.08,\"d\":40,\"v\":0},{\"id\":\"hide\",\"t\":3,\"l\":\"@eye\",\"s\":\"\",\"a\":3,\"c\":\"#E7E7E7\",\"x\":0.023,\"y\":0.118,\"d\":38},{\"id\":\"gear\",\"t\":3,\"l\":\"@gear\",\"s\":\"\",\"a\":1,\"c\":\"#E7E7E7\",\"x\":0.967,\"y\":0.063,\"d\":43},{\"id\":\"esc\",\"t\":2,\"l\":\"\\u21b6\",\"s\":\"\",\"k\":111,\"c\":\"#E7E7E7\",\"x\":0.42,\"y\":0.972,\"d\":32,\"v\":1},{\"id\":\"map\",\"t\":2,\"l\":\"\\u25a7\",\"s\":\"\",\"k\":41,\"c\":\"#E7E7E7\",\"x\":0.525,\"y\":0.972,\"d\":32,\"v\":1},{\"id\":\"console\",\"t\":2,\"l\":\"~\",\"s\":\"\",\"k\":68,\"c\":\"#E7E7E7\",\"x\":0.5,\"y\":0.2,\"d\":40,\"v\":0},{\"id\":\"fps\",\"t\":4,\"l\":\"FPS\",\"s\":\"\",\"c\":\"#E7E7E7\",\"x\":0.019,\"y\":0.027,\"d\":36,\"o\":0.9}]"

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    move v4, v3

    .line 97
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 98
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 99
    new-instance v6, Lcom/tj/skyrim/Ctl;

    invoke-direct {v6}, Lcom/tj/skyrim/Ctl;-><init>()V

    .line 100
    const-string v7, "id"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    .line 101
    const-string v7, "t"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->type:I

    .line 102
    const-string v7, "l"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    .line 103
    const-string v7, "s"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    .line 104
    const-string v7, "m"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->mask:I

    .line 105
    const-string v7, "tr"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->trigger:I

    .line 106
    const-string v7, "k"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->key:I

    .line 107
    const-string v7, "a"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->action:I

    .line 108
    const-string v7, "c"

    const-string v8, "#CFCFCF"

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->color:I

    .line 109
    const-string v7, "x"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v7, v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->x:F

    .line 110
    const-string v7, "y"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v7, v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->y:F

    .line 111
    const-string v7, "d"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v7, v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->size:F

    .line 112
    const-string v7, "o"

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v7, v7

    iput v7, v6, Lcom/tj/skyrim/Ctl;->alpha:F

    .line 113
    const-string v7, "v"

    const/4 v8, 0x1

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-eqz v7, :cond_0

    move v7, v8

    goto :goto_1

    :cond_0
    move v7, v3

    :goto_1
    iput-boolean v7, v6, Lcom/tj/skyrim/Ctl;->visible:Z

    .line 114
    const-string v7, "tg"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-eqz v7, :cond_1

    move v7, v8

    goto :goto_2

    :cond_1
    move v7, v3

    :goto_2
    iput-boolean v7, v6, Lcom/tj/skyrim/Ctl;->toggle:Z

    .line 115
    const-string v7, "lk"

    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_3

    :cond_2
    move v8, v3

    :goto_3
    iput-boolean v8, v6, Lcom/tj/skyrim/Ctl;->look:Z

    .line 116
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catch_0
    :cond_3
    return-object v1
.end method


# virtual methods
.method applyJson(Lorg/json/JSONObject;)V
    .locals 5

    .line 50
    iget v0, p0, Lcom/tj/skyrim/Ctl;->x:F

    float-to-double v0, v0

    const-string v2, "x"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/Ctl;->x:F

    .line 51
    iget v0, p0, Lcom/tj/skyrim/Ctl;->y:F

    float-to-double v3, v0

    const-string v0, "y"

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v0, v3

    invoke-static {v0, v1, v2}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/Ctl;->y:F

    .line 52
    iget v0, p0, Lcom/tj/skyrim/Ctl;->size:F

    float-to-double v3, v0

    const-string v0, "d"

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v0, v3

    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v4, 0x43820000    # 260.0f

    invoke-static {v0, v3, v4}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/Ctl;->size:F

    .line 53
    iget v0, p0, Lcom/tj/skyrim/Ctl;->alpha:F

    float-to-double v3, v0

    const-string v0, "o"

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v0, v3

    invoke-static {v0, v1, v2}, Lcom/tj/skyrim/Ctl;->clamp(FFF)F

    move-result v0

    iput v0, p0, Lcom/tj/skyrim/Ctl;->alpha:F

    .line 54
    const-string v0, "v"

    iget-boolean v1, p0, Lcom/tj/skyrim/Ctl;->visible:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/Ctl;->visible:Z

    .line 55
    const-string v0, "tg"

    iget-boolean v1, p0, Lcom/tj/skyrim/Ctl;->toggle:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tj/skyrim/Ctl;->toggle:Z

    .line 56
    const-string v0, "lk"

    iget-boolean v1, p0, Lcom/tj/skyrim/Ctl;->look:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/tj/skyrim/Ctl;->look:Z

    .line 57
    const-string p1, "gear"

    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "hide"

    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/tj/skyrim/Ctl;->visible:Z

    return-void
.end method

.method copy()Lcom/tj/skyrim/Ctl;
    .locals 2

    .line 34
    new-instance v0, Lcom/tj/skyrim/Ctl;

    invoke-direct {v0}, Lcom/tj/skyrim/Ctl;-><init>()V

    .line 35
    iget-object v1, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    iput-object v1, v0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    iget v1, p0, Lcom/tj/skyrim/Ctl;->type:I

    iput v1, v0, Lcom/tj/skyrim/Ctl;->type:I

    iget-object v1, p0, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    iput-object v1, v0, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    iget-object v1, p0, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    iput-object v1, v0, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    iget v1, p0, Lcom/tj/skyrim/Ctl;->mask:I

    iput v1, v0, Lcom/tj/skyrim/Ctl;->mask:I

    iget v1, p0, Lcom/tj/skyrim/Ctl;->trigger:I

    iput v1, v0, Lcom/tj/skyrim/Ctl;->trigger:I

    .line 36
    iget v1, p0, Lcom/tj/skyrim/Ctl;->key:I

    iput v1, v0, Lcom/tj/skyrim/Ctl;->key:I

    iget v1, p0, Lcom/tj/skyrim/Ctl;->action:I

    iput v1, v0, Lcom/tj/skyrim/Ctl;->action:I

    iget v1, p0, Lcom/tj/skyrim/Ctl;->color:I

    iput v1, v0, Lcom/tj/skyrim/Ctl;->color:I

    iget v1, p0, Lcom/tj/skyrim/Ctl;->x:F

    iput v1, v0, Lcom/tj/skyrim/Ctl;->x:F

    iget v1, p0, Lcom/tj/skyrim/Ctl;->y:F

    iput v1, v0, Lcom/tj/skyrim/Ctl;->y:F

    iget v1, p0, Lcom/tj/skyrim/Ctl;->size:F

    iput v1, v0, Lcom/tj/skyrim/Ctl;->size:F

    .line 37
    iget v1, p0, Lcom/tj/skyrim/Ctl;->alpha:F

    iput v1, v0, Lcom/tj/skyrim/Ctl;->alpha:F

    iget-boolean v1, p0, Lcom/tj/skyrim/Ctl;->visible:Z

    iput-boolean v1, v0, Lcom/tj/skyrim/Ctl;->visible:Z

    iget-boolean v1, p0, Lcom/tj/skyrim/Ctl;->toggle:Z

    iput-boolean v1, v0, Lcom/tj/skyrim/Ctl;->toggle:Z

    iget-boolean p0, p0, Lcom/tj/skyrim/Ctl;->look:Z

    iput-boolean p0, v0, Lcom/tj/skyrim/Ctl;->look:Z

    return-object v0
.end method

.method title()Ljava/lang/String;
    .locals 2

    .line 125
    iget v0, p0, Lcom/tj/skyrim/Ctl;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string p0, "Move stick"

    return-object p0

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 126
    const-string p0, "FPS counter"

    return-object p0

    .line 127
    :cond_1
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    if-eqz v0, :cond_5

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 128
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "up"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "D-pad up  Favourites"

    return-object p0

    .line 129
    :cond_2
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "down"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "D-pad down"

    return-object p0

    .line 130
    :cond_3
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "left"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "D-pad left"

    return-object p0

    .line 131
    :cond_4
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "right"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "D-pad right"

    return-object p0

    .line 133
    :cond_5
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/tj/skyrim/Ctl;->sub:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :cond_6
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "gear"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "Settings"

    return-object p0

    .line 135
    :cond_7
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "kbd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "Keyboard"

    return-object p0

    .line 136
    :cond_8
    iget-object v0, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    const-string v1, "hide"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "Hide controls"

    return-object p0

    .line 137
    :cond_9
    iget-object p0, p0, Lcom/tj/skyrim/Ctl;->label:Ljava/lang/String;

    return-object p0
.end method

.method toJson()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 43
    const-string v1, "id"

    iget-object v2, p0, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget v1, p0, Lcom/tj/skyrim/Ctl;->x:F

    float-to-double v1, v1

    const-string v3, "x"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget v1, p0, Lcom/tj/skyrim/Ctl;->y:F

    float-to-double v1, v1

    const-string v3, "y"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget v1, p0, Lcom/tj/skyrim/Ctl;->size:F

    float-to-double v1, v1

    const-string v3, "d"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget v1, p0, Lcom/tj/skyrim/Ctl;->alpha:F

    float-to-double v1, v1

    const-string v3, "o"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 44
    const-string v1, "v"

    iget-boolean v2, p0, Lcom/tj/skyrim/Ctl;->visible:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "tg"

    iget-boolean v2, p0, Lcom/tj/skyrim/Ctl;->toggle:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "lk"

    iget-boolean p0, p0, Lcom/tj/skyrim/Ctl;->look:Z

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    return-object v0
.end method
