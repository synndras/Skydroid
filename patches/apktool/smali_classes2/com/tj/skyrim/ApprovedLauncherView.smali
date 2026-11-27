.class final Lcom/tj/skyrim/ApprovedLauncherView;
.super Ljava/lang/Object;
.source "ApprovedLauncherView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;
    }
.end annotation


# static fields
.field private static final CREAM:I = -0x1

.field private static final DARK:I = -0xcf4efea

.field private static final GOLD:I = -0x1

.field private static final MUTED:I = -0x1

.field private static final REF_H:I = 0x360

.field private static final REF_W:I = 0x600

.field private static final STROKE:I = -0x5a75a2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 5

    const/16 v0, 0xe

    const/4 v1, 0x1

    .line 69
    invoke-static {p0, p1, v0, v1}, Lcom/tj/skyrim/ApprovedLauncherView;->text(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 70
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, -0x1

    .line 71
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, 0xaa3a4047

    const v4, 0x99282e35

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v2, 0x41100000    # 9.0f

    .line 76
    invoke-static {p0, v2}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 77
    invoke-static {p0, v2}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result p0

    const v2, 0xbfffffff    # -7.310601E7f

    invoke-virtual {v0, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 78
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 79
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 80
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 81
    new-instance p0, Lcom/tj/skyrim/ApprovedLauncherView$1;

    invoke-direct {p0, p2}, Lcom/tj/skyrim/ApprovedLauncherView$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method static createHome(Landroid/app/Activity;Lcom/tj/skyrim/NordicLauncherView$Actions;)Landroid/view/View;
    .locals 1

    .line 107
    new-instance v0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;

    invoke-direct {v0, p0, p1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;-><init>(Landroid/content/Context;Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    return-object v0
.end method

.method static createPage(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;Lcom/tj/skyrim/NordicLauncherView$Actions;)Landroid/view/View;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 112
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 115
    new-instance v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;

    invoke-direct {v5, v0, v3}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;-><init>(Landroid/content/Context;Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    invoke-virtual {v5, v1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->hideNavigation(Ljava/lang/String;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 118
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v5, v5

    const/high16 v8, 0x3e6c0000

    mul-float/2addr v8, v5

    float-to-int v8, v8

    const/high16 v9, 0x41200000    # 10.0f

    .line 120
    invoke-static {v0, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v9

    const v10, 0x3cb43958    # 0.022f

    mul-float/2addr v10, v5

    float-to-int v10, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/high16 v10, 0x40e00000    # 7.0f

    .line 121
    invoke-static {v0, v10}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v6, v6

    const v12, 0x3d0b4396    # 0.034f

    mul-float/2addr v12, v6

    float-to-int v12, v12

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 122
    invoke-static {v0, v10}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v12

    const v13, 0x3cc49ba6    # 0.024f

    mul-float/2addr v13, v6

    float-to-int v13, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 124
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-static {v0}, Lcom/tj/skyrim/ApprovedLauncherView;->goldFrame(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40a00000    # 5.0f

    .line 127
    invoke-static {v0, v15}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v10

    const v15, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, v15

    float-to-int v5, v5

    invoke-static {v10, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/2addr v8, v5

    iput v8, v14, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 128
    iput v9, v14, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 129
    iput v11, v14, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 130
    iput v12, v14, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 131
    invoke-virtual {v4, v13, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 134
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v10, 0x41400000    # 12.0f

    .line 136
    invoke-static {v0, v10}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41100000    # 9.0f

    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v10}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v9, v11, v14, v10, v12}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 137
    invoke-virtual {v13, v5, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    const-string v9, "SETUP"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "MOD MANAGER"

    const-string v12, "GAME SETTINGS"

    const-string v14, "MODS"

    if-eqz v10, :cond_0

    move-object v10, v12

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    move-object v10, v11

    goto :goto_0

    .line 142
    :cond_1
    const-string v10, "ABOUT"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const-string v10, "CREDITS"

    goto :goto_0

    :cond_2
    move-object v10, v1

    .line 143
    :goto_0
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/4 v14, 0x0

    if-eqz v11, :cond_3

    const-string v10, "Mod Manager"

    goto :goto_1

    .line 144
    :cond_3
    const-string v11, "SKSE"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    const-string v10, "SKSE \u2014 Script Extender"

    goto :goto_1

    .line 145
    :cond_4
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    const-string v10, "System"

    goto :goto_1

    .line 146
    :cond_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_1
    const/16 v11, 0x17

    .line 147
    invoke-static {v0, v10, v11, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->text(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v10

    const v11, 0x800013

    .line 148
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 149
    invoke-static {v0, v11}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v11, v14, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    const v11, -0x1

    .line 150
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const v11, 0x3dd70a3d    # 0.105f

    mul-float/2addr v11, v6

    float-to-int v11, v11

    const v12, 0x3db43958    # 0.088f

    mul-float/2addr v12, v6

    float-to-int v12, v12

    const/16 v15, 0x26

    .line 152
    invoke-static {v15, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 153
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v11, 0xbfffffff

    .line 156
    invoke-virtual {v10, v11}, Landroid/view/View;->setBackgroundColor(I)V

    .line 157
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v11, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Settings tabs remain visible while each existing functional section is open.
    const-string v11, "SETUP"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :settings_tabs_main
    const-string v11, "GRAPHICS"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :settings_tabs_main
    const-string v11, "GAMEPAD"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :settings_tabs_main
    const-string v11, "TOUCH"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :settings_tabs_main
    const-string v11, "PERFORMANCE"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :settings_tabs_main
    const-string v11, "DRIVERS"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :settings_tabs_done

    :settings_tabs_main
    new-instance v10, Landroid/widget/LinearLayout;
    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v11, 0x0
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$10;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$10;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "GRAPHICS"
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V

    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$11;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$11;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "CONTROLS"
    const-string v22, "GAMEPAD"
    move-object/from16 v15, v22
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    if-nez v14, :settings_controls_active
    const-string v22, "TOUCH"
    move-object/from16 v15, v22
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    :settings_controls_active
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V

    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$12;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$12;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "PERFORMANCE"
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V

    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$13;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$13;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "DRIVERS"
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V

    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$14;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$14;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "SYSTEM"
    const-string v22, "SETUP"
    move-object/from16 v15, v22
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V

    const/16 v11, 0x2
    const/high16 v12, 0x42300000    # 44.0f
    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I
    move-result v13
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v14, -0x1
    move/from16 v11, v14
    invoke-direct {v12, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # CONTROLS is split into the real controller-layout switch and touch controls.
    const-string v11, "GAMEPAD"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-nez v12, :settings_controls_subtabs
    const-string v11, "TOUCH"
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :settings_tabs_done
    :settings_controls_subtabs
    new-instance v10, Landroid/widget/LinearLayout;
    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v11, 0x0
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V
    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$11;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$11;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "GAMEPAD"
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V
    new-instance v11, Lcom/tj/skyrim/ApprovedLauncherView$15;
    invoke-direct {v11, v3}, Lcom/tj/skyrim/ApprovedLauncherView$15;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V
    const-string v12, "TOUCH"
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    invoke-static {v0, v10, v12, v11, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V
    const/16 v11, 0x2
    const/high16 v12, 0x42100000    # 36.0f
    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I
    move-result v13
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v14, -0x1
    move/from16 v11, v14
    invoke-direct {v12, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :settings_tabs_done
    .line 162
    const-string v10, "TOUCH"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const v16, 0x3d9fbe77    # 0.078f

    const/high16 v11, 0x42400000    # 48.0f

    const v17, 0x3d99999a    # 0.075f

    const/high16 v8, 0x40c00000    # 6.0f

    if-eqz v10, :cond_6

    .line 165
    new-instance v9, Lcom/tj/skyrim/ApprovedLauncherView$3;

    invoke-direct {v9, v3}, Lcom/tj/skyrim/ApprovedLauncherView$3;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v10, "\u2699   ALL TOUCH & LOOK SETTINGS"

    invoke-static {v0, v10, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v9

    .line 168
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 169
    invoke-static {v0, v11}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v15

    mul-float v12, v6, v17

    float-to-int v12, v12

    invoke-static {v15, v12}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-direct {v10, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40e00000    # 7.0f

    .line 170
    invoke-static {v0, v15}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 171
    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    new-instance v9, Lcom/tj/skyrim/ApprovedLauncherView$4;

    invoke-direct {v9, v3}, Lcom/tj/skyrim/ApprovedLauncherView$4;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v10, "\u2725   EDIT JOYSTICKS & BUTTON LAYOUT"

    invoke-static {v0, v10, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v9

    .line 175
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 176
    invoke-static {v0, v11}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-direct {v10, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 177
    invoke-static {v0, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 178
    invoke-static {v0, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 179
    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2

    .line 180
    :cond_6
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 183
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 184
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 185
    new-instance v12, Lcom/tj/skyrim/ApprovedLauncherView$5;

    invoke-direct {v12, v3}, Lcom/tj/skyrim/ApprovedLauncherView$5;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v14, "\u25ce  TOUCH CONTROLS"

    invoke-static {v0, v14, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v12

    .line 188
    new-instance v14, Lcom/tj/skyrim/ApprovedLauncherView$6;

    invoke-direct {v14, v3}, Lcom/tj/skyrim/ApprovedLauncherView$6;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v15, "\u25c8  PERFORMANCE"

    invoke-static {v0, v15, v14}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v14

    .line 191
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v15, v10, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 192
    invoke-static {v0, v11}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 193
    invoke-virtual {v9, v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v7, v10, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42400000    # 48.0f

    .line 196
    invoke-static {v0, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v8

    mul-float v10, v6, v16

    float-to-int v10, v10

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-direct {v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40e00000    # 7.0f

    .line 197
    invoke-static {v0, v15}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v8, 0x40a00000    # 5.0f

    .line 198
    invoke-static {v0, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 199
    invoke-virtual {v5, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 200
    :cond_7
    const-string v22, "MODS"
    move-object/from16 v15, v22
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 202
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 203
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 204
    new-instance v8, Lcom/tj/skyrim/ApprovedLauncherView$7;

    invoke-direct {v8, v3}, Lcom/tj/skyrim/ApprovedLauncherView$7;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v9, "\uff0b   INSTALL A MOD"

    invoke-static {v0, v9, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v8

    .line 207
    new-instance v9, Lcom/tj/skyrim/ApprovedLauncherView$8;

    invoke-direct {v9, v3}, Lcom/tj/skyrim/ApprovedLauncherView$8;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v11, "\u2699   SKSE"

    invoke-static {v0, v11, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v9

    .line 210
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v14, -0x1

    invoke-direct {v11, v10, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x41000000    # 8.0f

    .line 211
    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 212
    invoke-virtual {v7, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v10, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42340000    # 45.0f

    .line 215
    invoke-static {v0, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v9

    mul-float v15, v6, v17

    float-to-int v10, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-direct {v8, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 216
    invoke-static {v0, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 217
    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    :cond_8
    :goto_2
    const-string v10, "GAMEPAD"
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-eqz v11, :gamepad_note_done
    const-string v10, "Physical controller mapping is fixed by the game input layer. The supported launcher option swaps A/B and X/Y (Xbox/Nintendo layout); arbitrary remapping is not implemented. Applied on next game launch."
    const/16 v11, 0x10
    const/4 v12, 0x0
    invoke-static {v0, v10, v11, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->text(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;
    move-result-object v10
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v12, -0x1
    const/4 v13, -0x2
    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :gamepad_note_done
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 223
    invoke-virtual {v7, v10}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v8, 0x1

    .line 224
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 225
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v8, 0x41c00000    # 24.0f

    .line 226
    invoke-static {v0, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 227
    invoke-virtual {v7, v10}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 228
    invoke-static {v0, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v9}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v12}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v7, v8, v11, v9, v12}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 229
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v14, -0x1

    invoke-direct {v8, v14, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 232
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v14, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    instance-of v7, v2, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_9

    const-string v22, "MODS"
    move-object/from16 v15, v22
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 237
    move-object v1, v2

    check-cast v1, Landroid/widget/LinearLayout;

    .line 238
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    const/4 v9, 0x3

    if-lt v7, v9, :cond_9

    const/16 v18, 0x1

    add-int/lit8 v7, v7, -0x1

    .line 239
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_9

    .line 241
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    .line 242
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_3

    :cond_9
    const/4 v9, 0x0

    :goto_3
    if-eqz v2, :cond_b

    .line 246
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_a

    .line 247
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 248
    :cond_a
    invoke-static {v2}, Lcom/tj/skyrim/NordicLauncherView;->styleControls(Landroid/view/View;)V

    .line 249
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v1, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    :cond_b
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 253
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 254
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 255
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    mul-float v6, v6, v16

    float-to-int v6, v6

    const/16 v7, 0x2c

    .line 256
    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v14, -0x1

    invoke-direct {v2, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40a00000    # 5.0f

    .line 257
    invoke-static {v0, v8}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 258
    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v9, :cond_f

    .line 261
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40400000    # 3.0f

    const/4 v10, 0x0

    invoke-direct {v2, v10, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v15, 0x40e00000    # 7.0f

    .line 262
    invoke-static {v0, v15}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 264
    instance-of v5, v9, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_e

    .line 265
    move-object v5, v9

    check-cast v5, Landroid/widget/LinearLayout;

    const/4 v10, 0x0

    .line 266
    :goto_4
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v10, v6, :cond_e

    .line 267
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 268
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    if-eqz v7, :cond_c

    const/4 v14, -0x1

    .line 269
    iput v14, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    :cond_c
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_d

    check-cast v6, Landroid/widget/TextView;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_d
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 273
    :cond_e
    invoke-virtual {v1, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    :cond_f
    new-instance v2, Lcom/tj/skyrim/ApprovedLauncherView$9;

    invoke-direct {v2, v3}, Lcom/tj/skyrim/ApprovedLauncherView$9;-><init>(Lcom/tj/skyrim/NordicLauncherView$Actions;)V

    const-string v3, "\u25c0   RETURN HOME"

    invoke-static {v0, v3, v2}, Lcom/tj/skyrim/ApprovedLauncherView;->click(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    .line 279
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v9, :cond_10

    move v12, v11

    goto :goto_5

    :cond_10
    const v12, 0x3f933333    # 1.15f

    :goto_5
    const/4 v10, 0x0

    const/4 v14, -0x1

    .line 280
    invoke-direct {v2, v10, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 279
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    move-object/from16 v14, p0

    new-instance v2, Lcom/tj/skyrim/NordicLauncherView$OrnateBorder;

    invoke-direct {v2, v14}, Lcom/tj/skyrim/NordicLauncherView$OrnateBorder;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v4
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private static goldFrame(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .line 49
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, 0xaa292e34

    const v3, 0x99272c32

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 51
    invoke-static {p0, v1}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result v1

    const v2, -0x2f433f3f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 52
    invoke-static {p0, v1}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static tab(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;Z)V
    .locals 3

    const/16 v0, 0xb

    const/4 v1, 0x1

    .line 89
    invoke-static {p0, p2, v0, v1}, Lcom/tj/skyrim/ApprovedLauncherView;->text(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, 0x1
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    const/16 v0, 0x11

    .line 90
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, -0x1

    .line 91
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    invoke-static {p0, p4}, Lcom/tj/skyrim/NordicLauncherView;->buttonBG(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 93
    new-instance v1, Lcom/tj/skyrim/ApprovedLauncherView$2;

    invoke-direct {v1, p3}, Lcom/tj/skyrim/ApprovedLauncherView$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p3, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 97
    invoke-static {p0, v0}, Lcom/tj/skyrim/ApprovedLauncherView;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 98
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 1

    .line 57
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p0, p2

    .line 59
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p3, :cond_0

    const p0, -0x1

    goto :goto_0

    :cond_0
    const p0, -0x1

    .line 60
    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_1

    .line 61
    const-string p0, "serif"

    goto :goto_1

    :cond_1
    const-string p0, "sans-serif"

    :goto_1
    invoke-static {p0, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p0, 0x10

    .line 63
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p3, :cond_2

    const p0, 0x3d6147ae    # 0.055f

    .line 64
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    :cond_2
    return-object v0
.end method