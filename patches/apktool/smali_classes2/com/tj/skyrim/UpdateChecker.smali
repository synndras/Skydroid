.class public final Lcom/tj/skyrim/UpdateChecker;
.super Ljava/lang/Thread;
.source "UpdateChecker.java"

.field private final surface:Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;

.method public constructor <init>(Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V
    iput-object p1, p0, Lcom/tj/skyrim/UpdateChecker;->surface:Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;
    return-void
.end method

.method public run()V
    .locals 10
    :try_start_update
    new-instance v0, Ljava/net/URL;
    const-string v1, "https://api.github.com/repos/synndras/Skydroid/releases?per_page=1"
    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
    const-string v1, "GET"
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    const-string v1, "User-Agent"
    const-string v2, "Skydroid-Android"
    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "Accept"
    const-string v2, "application/vnd.github+json"
    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const/16 v1, 0x1388
    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setConnectTimeout(I)V
    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setReadTimeout(I)V
    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/InputStreamReader;
    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    new-instance v3, Ljava/io/BufferedReader;
    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    :read_update_line
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :read_update_done
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :read_update_line
    :read_update_done
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Lorg/json/JSONArray;
    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "tag_name"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    const-string v6, "v"
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :update_tag_ready
    const/4 v6, 0x1
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v5
    :update_tag_ready
    iget-object v6, p0, Lcom/tj/skyrim/UpdateChecker;->surface:Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;
    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v7
    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v8
    const/4 v9, 0x0
    invoke-virtual {v7, v8, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v7
    iget-object v7, v7, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :update_check_done
    iget-object v6, p0, Lcom/tj/skyrim/UpdateChecker;->surface:Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;
    const/4 v7, 0x1
    invoke-virtual {v6, v7}, Lcom/tj/skyrim/ApprovedLauncherView$ReferenceSurface;->setUpdateAvailable(Z)V
    :try_end_update
    .catch Ljava/lang/Exception; {:try_start_update .. :try_end_update} :update_check_error
    :update_check_done
    return-void
    :update_check_error
    move-exception v0
    return-void
.end method
