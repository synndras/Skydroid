.class Lcom/tj/skyrim/EditBar$11;
.super Ljava/lang/Object;
.source "EditBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tj/skyrim/EditBar;->bind(Lcom/tj/skyrim/Ctl;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

# instance fields
.field final synthetic this$0:Lcom/tj/skyrim/EditBar;
.field final synthetic val$c:Lcom/tj/skyrim/Ctl;

# direct methods
.method constructor <init>(Lcom/tj/skyrim/EditBar;Lcom/tj/skyrim/Ctl;)V
    .locals 0
    iput-object p1, p0, Lcom/tj/skyrim/EditBar$11;->this$0:Lcom/tj/skyrim/EditBar;
    iput-object p2, p0, Lcom/tj/skyrim/EditBar$11;->val$c:Lcom/tj/skyrim/Ctl;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lcom/tj/skyrim/EditBar$11;->this$0:Lcom/tj/skyrim/EditBar;
    invoke-static {v0}, Lcom/tj/skyrim/EditBar;->access$300(Lcom/tj/skyrim/EditBar;)Lcom/tj/skyrim/EditBar$Listener;
    move-result-object v0
    iget-object p0, p0, Lcom/tj/skyrim/EditBar$11;->val$c:Lcom/tj/skyrim/Ctl;
    invoke-interface {v0, p0}, Lcom/tj/skyrim/EditBar$Listener;->onChooseIcon(Lcom/tj/skyrim/Ctl;)V
    return-void
.end method
