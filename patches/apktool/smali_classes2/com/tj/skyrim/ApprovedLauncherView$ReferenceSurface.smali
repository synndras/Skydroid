.class final Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;
.super Landroid/view/View;
.source "ApprovedLauncherView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tj/skyrim/ApprovedLauncherView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ReferenceSurface"
.end annotation


# instance fields
.field private final actions:Lcom/tj/skyrim/NordicLauncherView$Actions;

.field private approved:Landroid/graphics/Bitmap;

.field private final brush:Landroid/graphics/Paint;

.field private cloudPaint:Landroid/graphics/Paint;

.field private cloudShader:Landroid/graphics/BitmapShader;

.field private cloudMatrix:Landroid/graphics/Matrix;

.field private focusPaint:Landroid/graphics/Paint;

.field private selectedItem:I

.field private submenu:Z

.field private subItem:I

.field private showNavigation:Z

.field private updateAvailable:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/tj/skyrim/NordicLauncherView$Actions;)V
.locals 6

    move-object v5, p1

    .line 294
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 290
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->brush:Landroid/graphics/Paint;

    .line 295
    iput-object p2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;

    .line 297
    :try_start_0
    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "skydroid_landscape.png"

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 298
    :try_start_1
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->approved:Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 299
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    throw p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    :try_start_3
    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "cloud_shader.webp"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    new-instance v3, Landroid/graphics/BitmapShader;

    invoke-direct {v3, v1, v2, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v3, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudShader:Landroid/graphics/BitmapShader;

    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x3

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/16 v1, 0x5a

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iput-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_cloud

    goto :cloud_done

    :catch_cloud
    move-exception v0

    :cloud_done
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const v1, -0x274a86

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iput-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->focusPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    iput v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I

    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->showNavigation:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->setFocusableInTouchMode(Z)V

    const/4 p1, 0x1

    const/4 p2, 0x0

    .line 301
    invoke-virtual {p0, p1, p2}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4
    iget-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->approved:Landroid/graphics/Bitmap;
    if-eqz v0, :draw_fallback
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v1
    if-nez v1, :draw_fallback
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I
    move-result v2
    int-to-float v2, v2
    new-instance v3, Landroid/graphics/RectF;
    const/4 v0, 0x0
    invoke-direct {v3, v0, v0, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V
    iget-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->approved:Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->brush:Landroid/graphics/Paint;
    const/4 v2, 0x0
    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    invoke-direct {p0, p1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->drawClouds(Landroid/graphics/Canvas;)V
    invoke-direct {p0, p1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->drawMenu(Landroid/graphics/Canvas;)V
    return-void
    :draw_fallback
    const/16 v0, 0x13
    const/16 v1, 0x17
    const/16 v2, 0x12
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I
    move-result v0
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V
    iget-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->brush:Landroid/graphics/Paint;
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v1, 0x42080000
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V
    const/high16 v1, 0x3f000000
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    const-string v2, "SKYDROID artwork missing"
    const/high16 v3, 0x41f00000
    invoke-virtual {p1, v2, v3, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    return-void
.end method

.method private drawStatus(Landroid/graphics/Canvas;)V
    .locals 14
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x3
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    iget-boolean v6, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->updateAvailable:Z
    if-eqz v6, :draw_status_main
    new-instance v7, Landroid/graphics/RectF;
    const/high16 v8, 0x42000000
    const/high16 v9, 0x442c0000
    const v10, 0x44098000
    const v11, 0x443a0000
    invoke-direct {v7, v8, v9, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V
    const v8, -0x33dbd7d3
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v12, 0x41400000
    invoke-virtual {p1, v7, v12, v12, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    const/4 v8, -0x1
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v8, 0x40000000
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    invoke-virtual {p1, v7, v12, v12, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v8, 0x41600000
    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setTextSize(F)V
    const-string v8, "UPDATE AVAILABLE  \u2022  VIEW RELEASES  \u2197"
    const/high16 v9, 0x42280000
    const/high16 v10, 0x44350000
    invoke-virtual {p1, v8, v9, v10, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :draw_status_main
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v2, 0x42000000
    const/high16 v3, 0x443c0000
    const v4, 0x44098000
    const/high16 v5, 0x44510000
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    const v2, -0x33dbd7d3
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v2, 0x41c00000
    invoke-virtual {p1, v1, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    const/4 v2, -0x1
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v2, 0x40000000
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/high16 v2, 0x41c00000
    invoke-virtual {p1, v1, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v2, 0x41600000
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V
    const/high16 v2, 0x42280000
    const/high16 v3, 0x44440000
    const-string v4, "GAME ENGINE  \u2022  Skyrim port 0.23"
    invoke-virtual {p1, v4, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getContext()Landroid/content/Context;
    move-result-object v2
    check-cast v2, Lcom/tj/skyrim/LauncherActivity;
    invoke-static {v2}, Lcom/tj/skyrim/LauncherActivity;->access$900(Lcom/tj/skyrim/LauncherActivity;)Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v3, "folder"
    const/4 v4, 0x0
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :folder_none
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "SKYRIM FOLDER  \u2022  "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :folder_ready
    :folder_none
    const-string v2, "SKYRIM FOLDER  \u2022  NOT SELECTED"
    :folder_ready
    const/high16 v3, 0x41600000
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V
    const/high16 v3, 0x42340000
    const/high16 v4, 0x44480000
    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    return-void
.end method

.method private drawMenu(Landroid/graphics/Canvas;)V
    .locals 9

    iget-boolean v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->showNavigation:Z
    if-nez v0, :draw_home_menu
    return-void
    :draw_home_menu

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x44c00000
    div-float/2addr v0, v1
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x44580000
    div-float/2addr v1, v2
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 0x3
    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    # Silver wordmark on the left, kept separate from the landscape artwork.
    const/high16 v1, 0x42900000
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V
    sget-object v1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;
    const/4 v2, 0x1
    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    const-string v1, "SKYDROID"
    const/high16 v2, 0x42700000
    const/high16 v3, 0x43a00000
    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    # Dark glass navigation panel anchored to the right edge.
    new-instance v4, Landroid/graphics/RectF;
    const/high16 v1, 0x449a0000
    const/high16 v2, 0x41a00000
    const/high16 v3, 0x44bf0000
    const/high16 v5, 0x44560000
    invoke-direct {v4, v1, v2, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    const v1, -0x4ae4e0dd
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v1, 0x41c00000
    invoke-virtual {p1, v4, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v1, 0x40000000
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/high16 v1, 0x41c00000
    invoke-virtual {p1, v4, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    # Fine silver dividers and diamond marks between the four categories.
    const v1, -0x66000001
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v1, 0x40000000
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/high16 v1, 0x449f0000
    const/high16 v2, 0x43660000
    const/high16 v3, 0x44bb0000
    new-instance v4, Landroid/graphics/RectF;
    const/high16 v5, 0x43680000
    invoke-direct {v4, v1, v2, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    const/high16 v2, 0x43ae0000
    const/high16 v5, 0x43b00000
    new-instance v4, Landroid/graphics/RectF;
    invoke-direct {v4, v1, v2, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    const/high16 v2, 0x43e60000
    const/high16 v5, 0x43e80000
    new-instance v4, Landroid/graphics/RectF;
    invoke-direct {v4, v1, v2, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v2, 0x44ab0000
    const/high16 v3, 0x43620000
    const/high16 v4, 0x44ad0000
    const/high16 v5, 0x43660000
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v2, 0x44ab0000
    const/high16 v3, 0x43aa0000
    const/high16 v4, 0x44ad0000
    const/high16 v5, 0x43ae0000
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v2, 0x44ab0000
    const/high16 v3, 0x43e20000
    const/high16 v4, 0x44ad0000
    const/high16 v5, 0x43e60000
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-boolean v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v1, :main_focus
    iget v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    const/high16 v2, 0x43520000
    const/high16 v3, 0x43960000
    packed-switch v1, :sub_focus
    goto :focus_draw
    :sub_focus_0
    const/high16 v2, 0x43680000
    const/high16 v3, 0x43960000
    goto :focus_draw
    :sub_focus_1
    const/high16 v2, 0x43b60000
    const/high16 v3, 0x43d80000
    goto :focus_draw
    :sub_focus_2
    const/high16 v2, 0x43f70000
    const/high16 v3, 0x440c0000
    goto :focus_draw
    :main_focus
    iget v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    packed-switch v1, :main_focus_cases
    goto :focus_draw
    :main_focus_0
    const/high16 v2, 0x43040000
    const/high16 v3, 0x43440000
    goto :focus_draw
    :main_focus_1
    const/high16 v2, 0x43780000
    const/high16 v3, 0x439c0000
    goto :focus_draw
    :main_focus_2
    const/high16 v2, 0x43b60000
    const/high16 v3, 0x43d80000
    goto :focus_draw
    :main_focus_3
    const/high16 v2, 0x43f00000
    const/high16 v3, 0x44080000
    :focus_draw
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v5, 0x449f0000
    const/high16 v6, 0x44b80000
    invoke-direct {v1, v5, v2, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V
    new-instance v2, Landroid/graphics/Paint;
    const/4 v5, 0x3
    invoke-direct {v2, v5}, Landroid/graphics/Paint;-><init>(I)V
    const v5, -0x33dbd7d3
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v5, 0x41c00000
    invoke-virtual {p1, v1, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v1, -0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v1, 0x41e00000
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V
    const/high16 v1, 0x449f0000
    const/high16 v2, 0x43480000
    iget-boolean v3, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v3, :draw_main_text
    iget v3, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    packed-switch v3, :submenu_titles
    const-string v3, "SETTINGS"
    goto :draw_title
    :title_play
    const-string v3, "PLAY"
    goto :draw_title
    :title_mods
    const-string v3, "MODS"
    goto :draw_title
    :title_settings
    const-string v3, "SETTINGS"
    :draw_title
    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    const/high16 v2, 0x43820000
    const/high16 v3, 0x449f0000
    iget v7, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    packed-switch v7, :submenu_rows
    const-string v4, "SETTINGS"
    const-string v5, "GRAPHICS"
    const-string v6, "DRIVERS"
    goto :draw_rows
    :rows_play
    const-string v4, "CONTINUE"
    const-string v5, "NEW GAME"
    const-string v6, "LOAD"
    goto :draw_rows
    :rows_mods
    const-string v4, "MODS"
    const-string v5, "DLC"
    const-string v6, ""
    goto :draw_rows
    :rows_settings
    const-string v4, "SETTINGS"
    const-string v5, "GRAPHICS"
    const-string v6, "DRIVERS"
    :draw_rows
    const/high16 v7, 0x438c0000
    invoke-virtual {p1, v4, v3, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    const/high16 v7, 0x43c80000
    invoke-virtual {p1, v5, v3, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    const-string v7, ""
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :draw_status
    const/high16 v7, 0x44020000
    invoke-virtual {p1, v6, v3, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    goto :draw_status

    :draw_main_text
    const/high16 v2, 0x43200000
    const-string v3, "\u25b6  PLAY"
    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    const/high16 v2, 0x438c0000
    const-string v3, "\u2723  MODS"
    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    const/high16 v2, 0x43c80000
    const-string v3, "\u2699  SETTINGS"
    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    const/high16 v2, 0x44020000
    const-string v3, "\u25a4  CREDITS"
    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :draw_status
    invoke-direct {p0, p1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->drawStatus(Landroid/graphics/Canvas;)V
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V
    return-void
    :main_focus_cases
    .packed-switch 0x0
        :main_focus_0
        :main_focus_1
        :main_focus_2
        :main_focus_3
    .end packed-switch
    :sub_focus
    .packed-switch 0x0
        :sub_focus_0
        :sub_focus_1
        :sub_focus_2
    .end packed-switch
    :submenu_titles
    .packed-switch 0x0
        :title_play
        :title_mods
        :title_settings
    .end packed-switch
    :submenu_rows
    .packed-switch 0x0
        :rows_play
        :rows_mods
        :rows_settings
    .end packed-switch
.end method

.method public hideNavigation()V
    .locals 2
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->showNavigation:Z
    return-void
.end method

.method public hideNavigation(Ljava/lang/String;)V
    .locals 2
    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->showNavigation:Z

    const-string v1, "GRAPHICS"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :page_gamepad
    const/4 v0, 0x0
    goto :settings_page_state

    :page_gamepad
    const-string v1, "GAMEPAD"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :settings_controls_state
    const-string v1, "TOUCH"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :page_performance
    :settings_controls_state
    const/4 v0, 0x1
    goto :settings_page_state

    :page_performance
    const-string v1, "PERFORMANCE"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :page_drivers
    const/4 v0, 0x2
    goto :settings_page_state

    :page_drivers
    const-string v1, "DRIVERS"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :page_system
    const/4 v0, 0x3
    goto :settings_page_state

    :page_system
    const-string v1, "SETUP"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :page_done
    const/4 v0, 0x4

    :settings_page_state
    iput v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    const/4 v0, 0x2
    iput v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    :page_done
    return-void
.end method

.method private drawClouds(Landroid/graphics/Canvas;)V
    .locals 6

    iget-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cloud_return

    iget-object v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-float v3, v1

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, v4

    iget-object v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudMatrix:Landroid/graphics/Matrix;

    const/4 v2, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudShader:Landroid/graphics/BitmapShader;

    iget-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v3

    iget-object v5, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->cloudPaint:Landroid/graphics/Paint;

    move-object v0, p1

    move v3, v1

    move v4, v2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const-wide/16 v0, 0x20

    invoke-virtual {p0, v0, v1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->postInvalidateDelayed(J)V

    :cloud_return
    return-void
.end method

.method private drawFocus(Landroid/graphics/Canvas;)V
    .locals 7

    iget v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I

    if-ltz v0, :focus_return

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44c00000    # 1536.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x44580000    # 864.0f

    div-float/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    const/16 v1, 0x28

    int-to-float v1, v1

    const/16 v2, 0x145

    int-to-float v2, v2

    const/16 v3, 0x14f

    int-to-float v3, v3

    packed-switch v0, :focus_switch_data

    goto :focus_draw

    :focus_0
    const/16 v4, 0x90

    int-to-float v2, v4

    const/16 v4, 0xd7

    int-to-float v3, v4

    goto :focus_draw

    :focus_1
    const/16 v4, 0xd6

    int-to-float v2, v4

    const/16 v4, 0x10b

    int-to-float v3, v4

    goto :focus_draw

    :focus_2
    const/16 v4, 0x10e

    int-to-float v2, v4

    const/16 v4, 0x143

    int-to-float v3, v4

    goto :focus_draw

    :focus_3
    const/16 v4, 0x158

    int-to-float v2, v4

    const/16 v4, 0x18b

    int-to-float v3, v4

    goto :focus_draw

    :focus_4
    const/16 v4, 0x18d

    int-to-float v2, v4

    const/16 v4, 0x1bf

    int-to-float v3, v4

    goto :focus_draw

    :focus_5
    const/16 v4, 0x1d0

    int-to-float v2, v4

    const/16 v4, 0x203

    int-to-float v3, v4

    goto :focus_draw

    :focus_6
    const/16 v4, 0x206

    int-to-float v2, v4

    const/16 v4, 0x237

    int-to-float v3, v4

    goto :focus_draw

    :focus_7
    const/16 v4, 0x23a

    int-to-float v2, v4

    const/16 v4, 0x26a

    int-to-float v3, v4

    goto :focus_draw

    :focus_8
    const/16 v4, 0x270

    int-to-float v2, v4

    const/16 v4, 0x2bc

    int-to-float v3, v4

    :focus_draw
    new-instance v4, Landroid/graphics/RectF;

    const/16 v5, 0x14e

    int-to-float v5, v5

    invoke-direct {v4, v1, v2, v5, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x41700000    # 15.0f

    iget-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->focusPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :focus_return
    return-void

    :focus_switch_data
    .packed-switch 0x0
        :focus_0
        :focus_1
        :focus_2
        :focus_3
        :focus_4
        :focus_5
        :focus_6
        :focus_7
        :focus_8
    .end packed-switch
.end method

.method private dispatchSettingsFocus(I)Z
    .locals 5
    const/16 v0, 0x13
    if-eq p1, v0, :focus_up
    const/16 v0, 0x14
    if-eq p1, v0, :focus_down
    const/16 v0, 0x15
    if-eq p1, v0, :focus_left
    const/16 v0, 0x16
    if-eq p1, v0, :focus_right
    const/16 v0, 0x17
    if-eq p1, v0, :focus_accept
    const/16 v0, 0x42
    if-eq p1, v0, :focus_accept
    const/16 v0, 0x60
    if-eq p1, v0, :focus_accept
    const/4 v0, 0x0
    return v0

    :focus_up
    const/16 v2, 0x21
    goto :focus_move
    :focus_down
    const/16 v2, 0x82
    goto :focus_move
    :focus_left
    const/16 v2, 0x11
    goto :focus_move
    :focus_right
    const/16 v2, 0x42
    :focus_move
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getContext()Landroid/content/Context;
    move-result-object v0
    instance-of v1, v0, Landroid/app/Activity;
    if-eqz v1, :focus_not_handled
    check-cast v0, Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :focus_start_surface
    if-ne v1, p0, :focus_start_ready
    :focus_start_surface
    move-object v1, p0
    :focus_start_ready
    invoke-virtual {v1, v2}, Landroid/view/View;->focusSearch(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :focus_handled
    if-eq v3, p0, :focus_handled
    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z
    goto :focus_handled

    :focus_accept
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getContext()Landroid/content/Context;
    move-result-object v0
    instance-of v1, v0, Landroid/app/Activity;
    if-eqz v1, :focus_not_handled
    check-cast v0, Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :focus_not_handled
    if-ne v1, p0, :focus_perform_click
    goto :focus_not_handled
    :focus_perform_click
    invoke-virtual {v1}, Landroid/view/View;->performClick()Z
    :focus_handled
    const/4 v0, 0x1
    return v0
    :focus_not_handled
    const/4 v0, 0x0
    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 6
    move-object v5, p0
    iget-boolean v0, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->showNavigation:Z
    if-eqz v0, :dispatch_page_focus
    goto :key_down
    :dispatch_page_focus
    invoke-direct {v5, p1}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->dispatchSettingsFocus(I)Z
    move-result v0
    if-eqz v0, :key_down
    return v0
    const/16 v0, 0x13
    if-ne p1, v0, :key_down
    iget-boolean v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v1, :root_up
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    add-int/lit8 v1, v1, -0x1
    if-gez v1, :store_sub
    iget v2, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    const/4 v3, 0x1
    if-ne v2, v3, :check_sub_settings
    const/4 v1, 0x1
    goto :store_sub
    :check_sub_settings
    const/4 v3, 0x2
    if-ne v2, v3, :store_old_sub
    const/4 v1, 0x4
    goto :store_sub
    :store_old_sub
    const/4 v1, 0x2
    :store_sub
    iput v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    goto :invalidate_key
    :root_up
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    add-int/lit8 v1, v1, -0x1
    if-gez v1, :store_root
    const/4 v1, 0x3
    :store_root
    iput v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    goto :invalidate_key
    :key_down
    const/16 v0, 0x14
    if-ne p1, v0, :key_bump
    iget-boolean v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v1, :root_down
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    add-int/lit8 v1, v1, 0x1
    iget v2, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    const/4 v3, 0x1
    if-ne v2, v3, :check_settings_item_count
    const/4 v3, 0x2
    goto :sub_count
    :check_settings_item_count
    const/4 v3, 0x2
    if-ne v2, v3, :three_items
    const/4 v3, 0x5
    goto :sub_count
    :three_items
    const/4 v3, 0x3
    :sub_count
    rem-int/2addr v1, v3
    iput v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    goto :invalidate_key
    :root_down
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    add-int/lit8 v1, v1, 0x1
    rem-int/lit8 v1, v1, 0x4
    iput v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    goto :invalidate_key
    :key_bump
    const/16 v0, 0x67
    if-eq p1, v0, :settings_next
    const/16 v0, 0x69
    if-eq p1, v0, :settings_previous
    goto :key_accept
    :settings_next
    iget-boolean v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v1, :key_other
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    const/4 v2, 0x2
    if-ne v1, v2, :key_other
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    add-int/lit8 v1, v1, 0x1
    rem-int/lit8 v1, v1, 0x5
    iput v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    invoke-direct {v5}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->activateSubmenu()V
    goto :invalidate_key
    :settings_previous
    iget-boolean v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v1, :key_other
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    const/4 v2, 0x2
    if-ne v1, v2, :key_other
    iget v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    add-int/lit8 v1, v1, -0x1
    if-gez v1, :store_settings_tab
    const/4 v1, 0x4
    :store_settings_tab
    iput v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    invoke-direct {v5}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->activateSubmenu()V
    goto :invalidate_key
    :key_accept
    const/16 v0, 0x17
    if-eq p1, v0, :accept
    const/16 v0, 0x42
    if-eq p1, v0, :accept
    const/16 v0, 0x60
    if-eq p1, v0, :accept
    const/16 v0, 0x61
    if-eq p1, v0, :back
    const/16 v0, 0x4
    if-ne p1, v0, :key_other
    goto :back
    :accept
    iget-boolean v0, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v0, :open_category
    invoke-direct {v5}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->activateSubmenu()V
    const/4 v0, 0x1
    return v0
    :open_category
    iget v0, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    const/4 v1, 0x3
    if-ne v0, v1, :enter_category
    iget-object v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {v1}, Lcom/tj/skyrim/NordicLauncherView$Actions;->credits()V
    const/4 v0, 0x1
    return v0
    :enter_category
    iget-object v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    packed-switch v0, :open_actions
    goto :key_other
    :open_play
    invoke-interface {v1}, Lcom/tj/skyrim/NordicLauncherView$Actions;->play()V
    const/4 v0, 0x1
    return v0
    :open_mods
    invoke-interface {v1}, Lcom/tj/skyrim/NordicLauncherView$Actions;->mods()V
    const/4 v0, 0x1
    return v0
    :open_settings
    invoke-interface {v1}, Lcom/tj/skyrim/NordicLauncherView$Actions;->setup()V
    const/4 v0, 0x1
    return v0
    :open_actions
    .packed-switch 0x0
        :open_play
        :open_mods
        :open_settings
    .end packed-switch
    :back
    iget-boolean v0, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->showNavigation:Z
    if-eqz v0, :back_to_home
    iget-boolean v0, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    if-eqz v0, :key_other
    const/4 v0, 0x0
    iput-boolean v0, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->submenu:Z
    goto :invalidate_key
    :back_to_home
    iget-object v1, v5, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {v1}, Lcom/tj/skyrim/NordicLauncherView$Actions;->home()V
    const/4 v0, 0x1
    return v0
    :key_other
    invoke-super {v5, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result v0
    return v0
    :invalidate_key
    invoke-virtual {v5}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->invalidate()V
    const/4 v0, 0x1
    return v0
.end method

.method private activateSubmenu()V
    .locals 4
    iget-object v0, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    iget v1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    iget v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->subItem:I
    packed-switch v1, :activate_categories
    return-void
    :activate_play
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->play()V
    return-void
    :activate_mods
    if-nez v2, :activate_dlc
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->mods()V
    return-void
    :activate_dlc
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->dlc()V
    return-void
    :activate_settings
    packed-switch v2, :activate_settings_tabs
    return-void
    :settings_graphics
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->graphics()V
    return-void
    :settings_gamepad
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->controls()V
    return-void
    :settings_performance
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->performance()V
    return-void
    :settings_drivers
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->drivers()V
    return-void
    :settings_system
    invoke-interface {v0}, Lcom/tj/skyrim/NordicLauncherView$Actions;->setup()V
    return-void
    :activate_categories
    .packed-switch 0x0
        :activate_play
        :activate_mods
        :activate_settings
    .end packed-switch
    :activate_settings_tabs
    .packed-switch 0x0
        :settings_graphics
        :settings_gamepad
        :settings_performance
        :settings_drivers
        :settings_system
    .end packed-switch
.end method

.method public setUpdateAvailable(Z)V
    .locals 0
    iput-boolean p1, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->updateAvailable:Z
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->requestFocus()Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :touch_done

    # The home panel occupies the rightmost 20% of the reference canvas.
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v0, v2
    const/high16 v2, 0x44c00000
    mul-float/2addr v0, v2
    const v2, 0x44098000
    cmpl-float v2, v0, v2
    if-lez v2, :touch_update_x_valid
    goto :touch_nav_region
    :touch_update_x_valid
    const/high16 v2, 0x42000000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_nav_region
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v0, v2
    const/high16 v2, 0x44580000
    mul-float/2addr v0, v2
    const/high16 v2, 0x442c0000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_nav_region
    const v2, 0x443a0000
    cmpl-float v2, v0, v2
    if-lez v2, :touch_update_check
    goto :touch_nav_region
    :touch_update_check
    iget-boolean v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->updateAvailable:Z
    if-eqz v2, :touch_nav_region
    new-instance v3, Landroid/content/Intent;
    const-string v4, "android.intent.action.VIEW"
    const-string v2, "https://github.com/synndras/Skydroid/releases"
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct {v3, v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    goto :touch_done
    :touch_nav_region
    const/high16 v2, 0x449a0000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_done

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-virtual {p0}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v0, v2
    const/high16 v2, 0x44580000
    mul-float/2addr v0, v2

    # Match the visual focus bands; dividers and empty space do nothing.
    const/high16 v2, 0x43040000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_mods_test
    const/high16 v2, 0x43440000
    cmpl-float v2, v0, v2
    if-lez v2, :touch_play
    :touch_mods_test
    const/high16 v2, 0x43780000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_settings_test
    const/high16 v2, 0x439c0000
    cmpl-float v2, v0, v2
    if-lez v2, :touch_mods
    :touch_settings_test
    const/high16 v2, 0x43b60000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_credits_test
    const/high16 v2, 0x43d80000
    cmpl-float v2, v0, v2
    if-lez v2, :touch_settings
    :touch_credits_test
    const/high16 v2, 0x43f00000
    cmpg-float v2, v0, v2
    if-ltz v2, :touch_done
    const/high16 v2, 0x44080000
    cmpl-float v2, v0, v2
    if-lez v2, :touch_credits
    goto :touch_done

    :touch_play
    const/4 v2, 0x0
    iput v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    iget-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {v2}, Lcom/tj/skyrim/NordicLauncherView$Actions;->play()V
    goto :touch_done
    :touch_mods
    const/4 v2, 0x1
    iput v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    iget-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {v2}, Lcom/tj/skyrim/NordicLauncherView$Actions;->mods()V
    goto :touch_done
    :touch_settings
    const/4 v2, 0x2
    iput v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    iget-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {v2}, Lcom/tj/skyrim/NordicLauncherView$Actions;->setup()V
    goto :touch_done
    :touch_credits
    const/4 v2, 0x3
    iput v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->selectedItem:I
    iget-object v2, p0, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->actions:Lcom/tj/skyrim/NordicLauncherView$Actions;
    invoke-interface {v2}, Lcom/tj/skyrim/NordicLauncherView$Actions;->credits()V
    :touch_done
    return v1
.end method

