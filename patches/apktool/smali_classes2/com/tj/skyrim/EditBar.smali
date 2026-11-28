.class final Lcom/tj/skyrim/EditBar;
.super Landroid/widget/FrameLayout;
.source "EditBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tj/skyrim/EditBar$Listener;
    }
.end annotation


# instance fields
.field private final card:Landroid/widget/LinearLayout;

.field private final cfg:Lcom/tj/skyrim/TouchConfig;

.field private current:Lcom/tj/skyrim/Ctl;

.field private final detail:Landroid/widget/LinearLayout;

.field private dragX:F

.field private dragY:F

.field private final listener:Lcom/tj/skyrim/EditBar$Listener;

.field private sizeBar:Landroid/widget/SeekBar;

.field private final title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/tj/skyrim/TouchConfig;Lcom/tj/skyrim/EditBar$Listener;)V
    .locals 6

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 33
    iput-object p2, p0, Lcom/tj/skyrim/EditBar;->cfg:Lcom/tj/skyrim/TouchConfig;

    .line 34
    iput-object p3, p0, Lcom/tj/skyrim/EditBar;->listener:Lcom/tj/skyrim/EditBar$Listener;

    const/16 p2, 0x8

    .line 35
    invoke-virtual {p0, p2}, Lcom/tj/skyrim/EditBar;->setVisibility(I)V

    .line 37
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/tj/skyrim/EditBar;->card:Landroid/widget/LinearLayout;

    const/4 p3, 0x1

    .line 38
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 39
    invoke-static {p1}, Lcom/tj/skyrim/Ui;->panelBg(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 40
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 41
    invoke-static {p1, v0}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p1, v2}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v0}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p1, v2}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2, v1, v3, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    invoke-static {p1}, Lcom/tj/skyrim/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 44
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/tj/skyrim/EditBar;->title:Landroid/widget/TextView;

    const v2, -0x12192a

    .line 45
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 46
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 47
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 48
    invoke-static {p1, v2}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p1, v4}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v2}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 49
    new-instance v2, Lcom/tj/skyrim/EditBar$1;

    invoke-direct {v2, p0}, Lcom/tj/skyrim/EditBar$1;-><init>(Lcom/tj/skyrim/EditBar;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 66
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v2, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v1, Lcom/tj/skyrim/EditBar$2;

    invoke-direct {v1, p0}, Lcom/tj/skyrim/EditBar$2;-><init>(Lcom/tj/skyrim/EditBar;)V

    const-string v2, "Done"

    invoke-static {p1, v2, v1}, Lcom/tj/skyrim/Ui;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    .line 73
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v0, 0x43aa0000    # 340.0f

    invoke-static {p1, v0}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-direct {p3, p1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x11

    .line 77
    iput p1, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 78
    invoke-virtual {p0, p2, p3}, Lcom/tj/skyrim/EditBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 79
    invoke-virtual {p0, p1}, Lcom/tj/skyrim/EditBar;->bind(Lcom/tj/skyrim/Ctl;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tj/skyrim/EditBar;)F
    .locals 0

    .line 15
    iget p0, p0, Lcom/tj/skyrim/EditBar;->dragX:F

    return p0
.end method

.method static synthetic access$002(Lcom/tj/skyrim/EditBar;F)F
    .locals 0

    .line 15
    iput p1, p0, Lcom/tj/skyrim/EditBar;->dragX:F

    return p1
.end method

.method static synthetic access$100(Lcom/tj/skyrim/EditBar;)Landroid/widget/LinearLayout;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/tj/skyrim/EditBar;->card:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tj/skyrim/EditBar;)F
    .locals 0

    .line 15
    iget p0, p0, Lcom/tj/skyrim/EditBar;->dragY:F

    return p0
.end method

.method static synthetic access$202(Lcom/tj/skyrim/EditBar;F)F
    .locals 0

    .line 15
    iput p1, p0, Lcom/tj/skyrim/EditBar;->dragY:F

    return p1
.end method

.method static synthetic access$300(Lcom/tj/skyrim/EditBar;)Lcom/tj/skyrim/EditBar$Listener;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/tj/skyrim/EditBar;->listener:Lcom/tj/skyrim/EditBar$Listener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tj/skyrim/EditBar;)Landroid/widget/TextView;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/tj/skyrim/EditBar;->title:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$502(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)Lcom/tj/skyrim/Ctl;
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/tj/skyrim/EditBar;->current:Lcom/tj/skyrim/Ctl;

    return-object p1
.end method


# virtual methods
.method bind(Lcom/tj/skyrim/Ctl;)V
    .locals 12

    .line 96
    invoke-virtual {p0}, Lcom/tj/skyrim/EditBar;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->current:Lcom/tj/skyrim/Ctl;

    const/4 v10, 0x0

    const-string v2, " dp"

    const-string v3, "  \u00b7  "

    if-ne p1, v1, :cond_1

    if-eqz p1, :cond_1

    .line 98
    iget-object v0, p0, Lcom/tj/skyrim/EditBar;->title:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/tj/skyrim/Ctl;->title()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/tj/skyrim/Ctl;->size:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object p0, p0, Lcom/tj/skyrim/EditBar;->sizeBar:Landroid/widget/SeekBar;

    if-eqz p0, :cond_0

    iget p1, p1, Lcom/tj/skyrim/Ctl;->size:F

    const/high16 v0, 0x41c00000    # 24.0f

    const/high16 v1, 0x43820000    # 260.0f

    invoke-static {p1, v0, v1, v10}, Lcom/tj/skyrim/Ui;->toBar(FFFZ)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void

    .line 102
    :cond_1
    iput-object p1, p0, Lcom/tj/skyrim/EditBar;->current:Lcom/tj/skyrim/Ctl;

    .line 103
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v11, 0x0

    .line 104
    iput-object v11, p0, Lcom/tj/skyrim/EditBar;->sizeBar:Landroid/widget/SeekBar;

    .line 110
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->title:Landroid/widget/TextView;

    if-nez p1, :cond_2

    .line 106
    const-string p1, "Edit layout"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object p0, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    const-string p1, "Tap a control to select it. Drag to move, pinch with two fingers to resize. Dashed circles are hidden controls; select one and tick Visible to bring it back."

    invoke-static {v0, p0, p1}, Lcom/tj/skyrim/Ui;->note(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    return-void

    .line 110
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/tj/skyrim/Ctl;->title()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/tj/skyrim/Ctl;->size:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    iget v5, p1, Lcom/tj/skyrim/Ctl;->size:F

    new-instance v9, Lcom/tj/skyrim/EditBar$3;

    invoke-direct {v9, p0, p1}, Lcom/tj/skyrim/EditBar$3;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V

    const-string v2, "Size"

    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v4, 0x43820000    # 260.0f

    const/4 v6, 0x0

    const-string v7, "%.0f dp"

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static/range {v0 .. v9}, Lcom/tj/skyrim/Ui;->slider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFFZLjava/lang/String;FLcom/tj/skyrim/Ui$FloatSink;)Landroid/widget/SeekBar;

    move-result-object v1

    iput-object v1, p0, Lcom/tj/skyrim/EditBar;->sizeBar:Landroid/widget/SeekBar;

    .line 118
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    iget v5, p1, Lcom/tj/skyrim/Ctl;->alpha:F

    new-instance v9, Lcom/tj/skyrim/EditBar$4;

    invoke-direct {v9, p0, p1}, Lcom/tj/skyrim/EditBar$4;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V

    const-string v2, "Opacity"

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const-string v7, "%.0f%%"

    const/high16 v8, 0x42c80000    # 100.0f

    invoke-static/range {v0 .. v9}, Lcom/tj/skyrim/Ui;->slider(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FFFZLjava/lang/String;FLcom/tj/skyrim/Ui$FloatSink;)Landroid/widget/SeekBar;

    .line 122
    iget v1, p1, Lcom/tj/skyrim/Ctl;->type:I

    .line 125
    iget-object v2, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    if-ne v1, v3, :cond_3

    .line 123
    const-string v1, "Turn the counter on or off with Show FPS counter in Settings (gear) or the launcher. It always stays clear of the camera cut-out and curved corners."

    invoke-static {v0, v2, v1}, Lcom/tj/skyrim/Ui;->note(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    goto :goto_0

    .line 125
    :cond_3
    iget-boolean v1, p1, Lcom/tj/skyrim/Ctl;->visible:Z

    new-instance v3, Lcom/tj/skyrim/EditBar$5;

    invoke-direct {v3, p0, p1}, Lcom/tj/skyrim/EditBar$5;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V

    const-string v4, "Visible"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/tj/skyrim/Ui;->check(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLcom/tj/skyrim/Ui$BoolSink;)Landroid/widget/CheckBox;

    move-result-object v11

    .line 129
    :goto_0
    iget v1, p1, Lcom/tj/skyrim/Ctl;->type:I

    if-nez v1, :cond_4

    .line 130
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    iget-boolean v2, p1, Lcom/tj/skyrim/Ctl;->look:Z

    new-instance v3, Lcom/tj/skyrim/EditBar$6;

    invoke-direct {v3, p0, p1}, Lcom/tj/skyrim/EditBar$6;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V

    const-string v4, "Drag from it to turn the camera"

    invoke-static {v0, v1, v4, v2, v3}, Lcom/tj/skyrim/Ui;->check(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLcom/tj/skyrim/Ui$BoolSink;)Landroid/widget/CheckBox;

    .line 133
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    iget-boolean v2, p1, Lcom/tj/skyrim/Ctl;->toggle:Z

    new-instance v3, Lcom/tj/skyrim/EditBar$7;

    invoke-direct {v3, p0, p1}, Lcom/tj/skyrim/EditBar$7;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V

    const-string v4, "Toggle (tap on, tap off)"

    invoke-static {v0, v1, v4, v2, v3}, Lcom/tj/skyrim/Ui;->check(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLcom/tj/skyrim/Ui$BoolSink;)Landroid/widget/CheckBox;

    :cond_4
    if-eqz v11, :cond_6

    .line 137
    const-string v1, "gear"

    iget-object v2, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "hide"

    iget-object v2, p1, Lcom/tj/skyrim/Ctl;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 138
    :cond_5
    invoke-virtual {v11, v10}, Landroid/widget/CheckBox;->setEnabled(Z)V

    const/4 v1, 0x1

    .line 139
    invoke-virtual {v11, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 140
    iput-boolean v1, p1, Lcom/tj/skyrim/Ctl;->visible:Z

    .line 141
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    const-string v2, "Settings and show/hide always stay visible (set opacity low if you want them subtle)."

    invoke-static {v0, v1, v2}, Lcom/tj/skyrim/Ui;->note(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 143
    :cond_6
    iget-object v1, p0, Lcom/tj/skyrim/EditBar;->detail:Landroid/widget/LinearLayout;

    iget v3, p1, Lcom/tj/skyrim/Ctl;->type:I
    const/4 v4, 0x1
    if-eq v3, v4, :skip_custom_icon_buttons
    const/4 v4, 0x4
    if-eq v3, v4, :skip_custom_icon_buttons

    new-instance v2, Lcom/tj/skyrim/EditBar$11;
    invoke-direct {v2, p0, p1}, Lcom/tj/skyrim/EditBar$11;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V
    const-string v3, "Choose custom icon"
    invoke-static {v0, v3, v2}, Lcom/tj/skyrim/Ui;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    move-result-object v3
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/tj/skyrim/EditBar$12;
    invoke-direct {v2, p0, p1}, Lcom/tj/skyrim/EditBar$12;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V
    const-string v3, "Use default icon"
    invoke-static {v0, v3, v2}, Lcom/tj/skyrim/Ui;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    move-result-object v3
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :skip_custom_icon_buttons
    new-instance v2, Lcom/tj/skyrim/EditBar$8;

    invoke-direct {v2, p0, p1}, Lcom/tj/skyrim/EditBar$8;-><init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V

    const-string p0, "Reset this control"

    invoke-static {v0, p0, v2}, Lcom/tj/skyrim/Ui;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method hide()V
    .locals 1

    const/16 v0, 0x8

    .line 93
    invoke-virtual {p0, v0}, Lcom/tj/skyrim/EditBar;->setVisibility(I)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method show()V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/tj/skyrim/EditBar;->card:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 88
    iget-object v0, p0, Lcom/tj/skyrim/EditBar;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/tj/skyrim/EditBar;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {v1, v2}, Lcom/tj/skyrim/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    const/4 v0, 0x0

    .line 89
    invoke-virtual {p0, v0}, Lcom/tj/skyrim/EditBar;->bind(Lcom/tj/skyrim/Ctl;)V

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, v0}, Lcom/tj/skyrim/EditBar;->setVisibility(I)V

    return-void
.end method
