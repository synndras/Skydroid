.class public final Lcom/tj/skyrim/TouchEditorActivity;
.super Landroid/app/Activity;
.source "TouchEditorActivity.java"

# interfaces
.implements Lcom/tj/skyrim/TouchOverlay$Host;
.implements Lcom/tj/skyrim/SettingsPanel$Listener;
.implements Lcom/tj/skyrim/EditBar$Listener;


# instance fields
.field private cfg:Lcom/tj/skyrim/TouchConfig;

.field private closing:Z

.field private editBar:Lcom/tj/skyrim/EditBar;

.field private launcher:Landroid/content/SharedPreferences;

.field private look:Lcom/tj/skyrim/LookEngine;

.field private overlay:Lcom/tj/skyrim/TouchOverlay;

.field private pendingIconId:Ljava/lang/String;

.field private settings:Lcom/tj/skyrim/SettingsPanel;

.field private status:Landroid/widget/TextView;

.field private surface:Landroid/widget/RelativeLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/tj/skyrim/TouchEditorActivity;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/tj/skyrim/TouchEditorActivity;->saveAndExit()V

    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 54
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 55
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 56
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 57
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0x112a55

    .line 58
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 60
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, -0x13e7e5df

    const v4, -0x18f3eee9

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 64
    invoke-static {p0, v2}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v2

    const v3, -0x728fb6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 65
    invoke-static {p0, p1}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 66
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 67
    new-instance p1, Lcom/tj/skyrim/TouchEditorActivity$1;

    invoke-direct {p1, p0, p2}, Lcom/tj/skyrim/TouchEditorActivity$1;-><init>(Lcom/tj/skyrim/TouchEditorActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private immersive()V
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private saveAndExit()V
    .locals 3

    .line 136
    iget-boolean v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->closing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 137
    iput-boolean v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->closing:Z

    .line 138
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->save()V

    .line 139
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v1, v1, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    const-string v2, "fps"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 140
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/tj/skyrim/EditBar;->hide()V

    .line 141
    :cond_1
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 142
    :cond_2
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->finish()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/tj/skyrim/SettingsPanel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    invoke-virtual {v0}, Lcom/tj/skyrim/SettingsPanel;->close()V

    .line 196
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->onEditLayout()V

    return-void

    .line 198
    :cond_0
    invoke-direct {p0}, Lcom/tj/skyrim/TouchEditorActivity;->saveAndExit()V

    return-void
.end method

.method public onChooseIcon(Lcom/tj/skyrim/Ctl;)V
    .locals 4
    iget-object v0, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;
    iput-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->pendingIconId:Ljava/lang/String;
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
    invoke-virtual {p0, v1, v2}, Lcom/tj/skyrim/TouchEditorActivity;->startActivityForResult(Landroid/content/Intent;I)V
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
    invoke-virtual {p0, v1, v2}, Lcom/tj/skyrim/TouchEditorActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;
    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->refreshCustomIcons()V
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x58
    if-ne p1, v0, :custom_icon_result_done
    const/4 v0, -0x1
    if-ne p2, v0, :custom_icon_result_done
    if-eqz p3, :custom_icon_result_done
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :custom_icon_result_done
    :try_start_icon_permission
    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I
    move-result v1
    and-int/lit8 v1, v1, 0x1
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_icon_permission
    .catch Ljava/lang/Exception; {:try_start_icon_permission .. :try_end_icon_permission} :custom_icon_permission_failed
    goto :custom_icon_permission_done
    :custom_icon_permission_failed
    move-exception v1
    :custom_icon_permission_done
    iget-object v1, p0, Lcom/tj/skyrim/TouchEditorActivity;->pendingIconId:Ljava/lang/String;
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
    invoke-virtual {p0, v4, v5}, Lcom/tj/skyrim/TouchEditorActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v4, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;
    invoke-virtual {v4}, Lcom/tj/skyrim/TouchOverlay;->refreshCustomIcons()V
    :custom_icon_result_done
    return-void
.end method

.method public onClosed()V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->save()V

    .line 180
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 74
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 77
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 78
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 79
    invoke-direct {p0}, Lcom/tj/skyrim/TouchEditorActivity;->immersive()V

    .line 80
    const-string p1, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/tj/skyrim/TouchEditorActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/tj/skyrim/TouchEditorActivity;->launcher:Landroid/content/SharedPreferences;

    .line 81
    new-instance p1, Lcom/tj/skyrim/TouchConfig;

    invoke-direct {p1, p0}, Lcom/tj/skyrim/TouchConfig;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    .line 82
    iget-object v2, p0, Lcom/tj/skyrim/TouchEditorActivity;->launcher:Landroid/content/SharedPreferences;

    const-string v3, "fps"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p1, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    .line 83
    new-instance p1, Lcom/tj/skyrim/LookEngine;

    iget-object v2, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-direct {p1, p0, v2}, Lcom/tj/skyrim/LookEngine;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;)V

    iput-object p1, p0, Lcom/tj/skyrim/TouchEditorActivity;->look:Lcom/tj/skyrim/LookEngine;

    .line 84
    new-instance p1, Landroid/widget/RelativeLayout;

    invoke-direct {p1, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/tj/skyrim/TouchEditorActivity;->surface:Landroid/widget/RelativeLayout;

    .line 85
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 86
    iget-object p1, p0, Lcom/tj/skyrim/TouchEditorActivity;->surface:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, p1}, Lcom/tj/skyrim/TouchEditorActivity;->setContentView(Landroid/view/View;)V

    .line 87
    new-instance v2, Lcom/tj/skyrim/TouchOverlay;

    iget-object v4, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-object v5, p0, Lcom/tj/skyrim/TouchEditorActivity;->look:Lcom/tj/skyrim/LookEngine;

    const/4 v7, 0x1

    move-object v6, p0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/tj/skyrim/TouchOverlay;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/LookEngine;Lcom/tj/skyrim/TouchOverlay$Host;Z)V

    iput-object v2, v3, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    .line 88
    invoke-virtual {v2, v1}, Lcom/tj/skyrim/TouchOverlay;->setShowFps(Z)V

    .line 89
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->surface:Landroid/widget/RelativeLayout;

    iget-object p1, v3, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance p0, Landroid/view/ContextThemeWrapper;

    const p1, 0x1030128

    invoke-direct {p0, v3, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 91
    new-instance p1, Lcom/tj/skyrim/SettingsPanel;

    iget-object v0, v3, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    const/4 v4, 0x1

    invoke-direct {p1, p0, v0, v3, v4}, Lcom/tj/skyrim/SettingsPanel;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/SettingsPanel$Listener;Z)V

    iput-object p1, v3, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    .line 92
    new-instance p1, Lcom/tj/skyrim/EditBar;

    iget-object v0, v3, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-direct {p1, p0, v0, v3}, Lcom/tj/skyrim/EditBar;-><init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/EditBar$Listener;)V

    iput-object p1, v3, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    .line 93
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->surface:Landroid/widget/RelativeLayout;

    iget-object p1, v3, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->surface:Landroid/widget/RelativeLayout;

    iget-object p1, v3, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 99
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x10

    .line 100
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 p1, 0x40800000    # 4.0f

    .line 101
    invoke-static {v3, p1}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v3, p1}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v0, v1, p1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 102
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v0, 0x43b90000    # 370.0f

    .line 103
    invoke-static {v3, v0}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x42300000    # 44.0f

    invoke-static {v3, v2}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {p1, v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xa

    .line 104
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v0, 0xe

    .line 105
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 106
    invoke-static {v3, v0}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 107
    iget-object v0, v3, Lcom/tj/skyrim/TouchEditorActivity;->surface:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance p1, Lcom/tj/skyrim/TouchEditorActivity$2;

    invoke-direct {p1, v3}, Lcom/tj/skyrim/TouchEditorActivity$2;-><init>(Lcom/tj/skyrim/TouchEditorActivity;)V

    const-string v0, "\u2713  SAVE & EXIT"

    invoke-direct {v3, v0, p1}, Lcom/tj/skyrim/TouchEditorActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 111
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-static {v3, v2}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v5

    const v6, 0x3f99999a    # 1.2f

    invoke-direct {v0, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 112
    invoke-static {v3, v5}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance p1, Lcom/tj/skyrim/TouchEditorActivity$3;

    invoke-direct {p1, v3}, Lcom/tj/skyrim/TouchEditorActivity$3;-><init>(Lcom/tj/skyrim/TouchEditorActivity;)V

    const-string v0, "\u2699  TOUCH & LOOK"

    invoke-direct {v3, v0, p1}, Lcom/tj/skyrim/TouchEditorActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 116
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v3, v2}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v6

    const v7, 0x3fa66666    # 1.3f

    invoke-direct {v0, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 117
    invoke-static {v3, v5}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance p1, Lcom/tj/skyrim/TouchEditorActivity$4;

    invoke-direct {p1, v3}, Lcom/tj/skyrim/TouchEditorActivity$4;-><init>(Lcom/tj/skyrim/TouchEditorActivity;)V

    const-string v0, "\u2725  EDIT"

    invoke-direct {v3, v0, p1}, Lcom/tj/skyrim/TouchEditorActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 121
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v3, v2}, Lcom/tj/skyrim/TouchEditorActivity;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v5, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    invoke-virtual {v3}, Lcom/tj/skyrim/TouchEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {v3}, Lcom/tj/skyrim/TouchEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string p1, "open_settings"

    invoke-virtual {p0, p1, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 127
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 128
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    invoke-virtual {p0}, Lcom/tj/skyrim/SettingsPanel;->open()V

    return-void

    .line 130
    :cond_0
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0, v4}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 131
    iget-object p0, v3, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {p0}, Lcom/tj/skyrim/EditBar;->show()V

    return-void
.end method

.method public onEditChanged()V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    .line 184
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchConfig;->save()V

    return-void
.end method

.method public onEditDone()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {v0}, Lcom/tj/skyrim/EditBar;->hide()V

    .line 188
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 189
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->save()V

    .line 190
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    invoke-virtual {p0}, Lcom/tj/skyrim/SettingsPanel;->open()V

    return-void
.end method

.method public onEditLayout()V
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    invoke-virtual {v0}, Lcom/tj/skyrim/SettingsPanel;->close()V

    .line 168
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 169
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {p0}, Lcom/tj/skyrim/EditBar;->show()V

    return-void
.end method

.method public onEditSelection(Lcom/tj/skyrim/Ctl;)V
    .locals 0

    .line 155
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {p0, p1}, Lcom/tj/skyrim/EditBar;->bind(Lcom/tj/skyrim/Ctl;)V

    return-void
.end method

.method public onKeyboard()V
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/tj/skyrim/TouchEditorActivity;->toggleKeyboard()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->save()V

    .line 203
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResetLayout()V
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->resetLayout()V

    .line 173
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->refreshControls()V

    .line 174
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->clearLatches()V

    .line 175
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method public onSettingsChanged()V
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchConfig;->save()V

    .line 159
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->launcher:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/tj/skyrim/TouchEditorActivity;->cfg:Lcom/tj/skyrim/TouchConfig;

    iget-boolean v1, v1, Lcom/tj/skyrim/TouchConfig;->showFps:Z

    const-string v2, "fps"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 160
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->refreshControls()V

    .line 161
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {v0}, Lcom/tj/skyrim/TouchOverlay;->requestLayout()V

    .line 162
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    invoke-virtual {p0}, Lcom/tj/skyrim/TouchOverlay;->invalidate()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 206
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 207
    invoke-direct {p0}, Lcom/tj/skyrim/TouchEditorActivity;->immersive()V

    :cond_0
    return-void
.end method

.method public openSettings()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->overlay:Lcom/tj/skyrim/TouchOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/tj/skyrim/TouchOverlay;->setEditMode(Z)V

    .line 148
    iget-object v0, p0, Lcom/tj/skyrim/TouchEditorActivity;->editBar:Lcom/tj/skyrim/EditBar;

    invoke-virtual {v0}, Lcom/tj/skyrim/EditBar;->hide()V

    .line 149
    iget-object p0, p0, Lcom/tj/skyrim/TouchEditorActivity;->settings:Lcom/tj/skyrim/SettingsPanel;

    invoke-virtual {p0}, Lcom/tj/skyrim/SettingsPanel;->open()V

    return-void
.end method

.method public toggleKeyboard()V
    .locals 2

    .line 152
    const-string v0, "On-screen keyboard requires running Skyrim."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
