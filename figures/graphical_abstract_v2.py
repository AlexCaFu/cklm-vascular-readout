import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt, numpy as np
from matplotlib.patches import FancyBboxPatch, Circle, Ellipse, Rectangle, FancyArrowPatch
plt.rcParams.update({"font.family":"Liberation Sans"})
INK,MUTED,NAVY,BLUE,ORANGE,AQUA,PALE="#0b0b0b","#52514e","#12304f","#2a78d6","#eb6834","#1baf7a","#e8f1f0"
W,H=14.3,7.63
fig=plt.figure(figsize=(W,H)); ax=fig.add_axes([0,0,1,1]); ax.set_xlim(0,W); ax.set_ylim(0,H); ax.axis("off")
ax.text(W/2,7.12,"Lipid history in serum and pericyte coverage in human vascular organoids",ha="center",va="center",fontsize=21,weight="bold",color=NAVY)
ax.add_patch(Rectangle((0,5.75),W,0.95,color=PALE,lw=0))
ax.text(0.45,6.38,"Vascular organoid studies",fontsize=14,weight="bold",color=NAVY,va="center")
ax.text(0.45,6.02,"AI coding verified by the authors",fontsize=11.5,color=INK,va="center")
ax.plot([4.2,4.2],[5.9,6.55],color="#9fb3b0",lw=1); ax.plot([8.6,8.6],[5.9,6.55],color="#9fb3b0",lw=1)
ax.text(4.5,6.22,"2/91",fontsize=24,weight="bold",color=NAVY,va="center"); ax.text(6.0,6.22,"studies applied material\nfrom patients",fontsize=11.5,color=INK,va="center")
ax.text(8.9,6.22,"25/71",fontsize=24,weight="bold",color=NAVY,va="center"); ax.text(10.75,6.22,"full-text studies used automated image\nanalysis for the main vascular phenotype",fontsize=11.5,color=INK,va="center")
ax.plot([0.5,5.3],[5.38,5.38],color="#b9c6c4",lw=0.8); ax.plot([9.0,13.8],[5.38,5.38],color="#b9c6c4",lw=0.8)
ax.text(W/2,5.38,"PROPOSED EXPERIMENT",ha="center",va="center",fontsize=14,weight="bold",color=NAVY)
cols=[1.9,5.45,9.0,12.3]; heads=["AIP trajectories","Paired serum samples","Human vascular organoids","Automated imaging"]
for x,h in zip(cols,heads): ax.text(x,4.92,h,ha="center",fontsize=14,weight="bold",color=NAVY)
# 1 trajectories converging at collection
x0,x1,y0=0.75,3.05,2.75
ax.plot([x0,x0],[y0,4.55],color=INK,lw=1.2); ax.plot([x0,x1+0.1],[y0,y0],color=INK,lw=1.2)
t=np.linspace(0,1,80); xs=x0+0.1+t*(x1-x0-0.15)
hi=y0+0.95+0.75*(1-t)**1.6*(1+0.06*np.sin(9*t)); lo=y0+0.95-0.55*(1-t)**1.6*(1+0.06*np.sin(8*t))
ax.plot(xs,hi,color=ORANGE,lw=3,solid_capstyle="round"); ax.plot(xs,lo,color=BLUE,lw=3,solid_capstyle="round")
ax.text(x0+0.18,y0+1.78,"High",color=ORANGE,fontsize=11.5,weight="bold"); ax.text(x0+0.18,y0+0.2,"Low",color=BLUE,fontsize=11.5,weight="bold")
ax.plot([xs[-1],xs[-1]],[y0,y0+1.35],color=MUTED,lw=0.9,ls=(0,(3,3))); ax.text(xs[-1],y0+1.45,"serum\ncollection",ha="center",fontsize=9.5,color=MUTED)
ax.text((x0+x1)/2,y0-0.22,"Years before collection",ha="center",fontsize=10,color=INK)
ax.text(1.9,2.12,"Similar lipids at collection",ha="center",fontsize=11.5,color=INK)
ax.text(1.9,1.80,"\u226514 donors per class (lower bound)",ha="center",fontsize=11.5,color=INK)
ax.text(1.9,1.48,"Donors are the replicates",ha="center",fontsize=11.5,color=INK)
# 2 tubes
def tube(cx,dots,label):
    ax.add_patch(FancyBboxPatch((cx-0.33,2.75),0.66,1.55,boxstyle="round,pad=0.02,rounding_size=0.3",fc="#fdf3d6",ec=NAVY,lw=1.5))
    ax.add_patch(FancyBboxPatch((cx-0.4,4.25),0.8,0.28,boxstyle="round,pad=0.01,rounding_size=0.06",fc="#4a6f95",ec=NAVY,lw=1.2))
    rng=np.random.RandomState(3)
    for i in range(dots):
        ax.add_patch(Circle((cx+rng.uniform(-0.2,0.2),rng.uniform(2.95,4.0)),rng.uniform(0.04,0.085),fc="white",ec="#6250d6",lw=1.3))
    ax.text(cx,2.5,label,ha="center",fontsize=11.5,weight="bold",color=INK)
tube(4.85,7,"Whole"); tube(6.05,1,"EV-depleted")
ax.text(5.45,2.12,"Both from the same donor",ha="center",fontsize=11.5,color=INK)
ax.text(5.45,1.80,"Lipoprotein-matched control",ha="center",fontsize=11.5,color=INK)
# 3 organoid
ax.add_patch(Ellipse((9.0,2.95),2.7,0.55,fc="#dbe7ee",ec=NAVY,lw=1.3)); ax.add_patch(Circle((9.0,3.7),0.85,fc="#d9f1ea",ec=AQUA,lw=1.6))
rng=np.random.RandomState(7); pts=[(9.0+0.7*np.cos(a)*r,3.7+0.7*np.sin(a)*r) for a,r in zip(rng.uniform(0,6.28,16),rng.uniform(0.2,1,16))]
for i in range(len(pts)):
    for j in range(i+1,len(pts)):
        d=np.hypot(pts[i][0]-pts[j][0],pts[i][1]-pts[j][1])
        if d<0.48: ax.plot([pts[i][0],pts[j][0]],[pts[i][1],pts[j][1]],color="#1d8f8a",lw=1.6,solid_capstyle="round")
for p in pts[::3]: ax.add_patch(Ellipse(p,0.13,0.07,fc=ORANGE,ec="none"))
ax.text(9.0,2.12,"10 organoids per donor",ha="center",fontsize=11.5,color=INK); ax.text(9.0,1.80,"across two batches",ha="center",fontsize=11.5,color=INK)
ax.text(9.0,1.48,"Positive control in every batch",ha="center",fontsize=11.5,color=INK)
# 4 vessel with pericytes
vx=np.linspace(11.0,13.6,60); vy=3.55+0.18*np.sin((vx-11)*2.2)
ax.plot(vx,vy,color="#8fd3c9",lw=22,solid_capstyle="round"); ax.plot(vx,vy,color="#1d8f8a",lw=1.0,alpha=0.0)
for k in (8,24,40,54): ax.add_patch(Ellipse((vx[k],vy[k]+0.2*(1 if k%16 else -1)),0.5,0.17,angle=12,fc=ORANGE,ec="#b4461c",lw=1))
ax.annotate("Pericyte",xy=(vx[24],vy[24]+0.22),xytext=(11.2,4.4),fontsize=11.5,weight="bold",color="#b4461c",arrowprops=dict(arrowstyle="-",color="#b4461c",lw=1))
ax.annotate("Microvessel",xy=(vx[46],vy[46]-0.1),xytext=(12.2,2.72),fontsize=11.5,weight="bold",color="#0f6e66",arrowprops=dict(arrowstyle="-",color="#0f6e66",lw=1))
ax.text(12.3,2.12,"Primary endpoint",ha="center",fontsize=11.5,color=INK); ax.text(12.3,1.80,"Pericyte coverage, blinded",ha="center",fontsize=12,weight="bold",color=INK)
for a,b in ((3.35,4.2),(6.85,7.5),(10.45,10.95)):
    ax.add_patch(FancyArrowPatch((a,3.6),(b,3.6),arrowstyle="-|>",mutation_scale=18,color=NAVY,lw=1.6))
ax.add_patch(Rectangle((0,0.48),W,0.72,color=NAVY,lw=0))
ax.text(W/2,0.84,"Among adults with similar current lipids, does pericyte coverage differ between AIP trajectory groups,\nand does EV depletion reduce that difference?",ha="center",va="center",fontsize=13,weight="bold",color="white")
ax.text(W/2,0.2,"CKLM, cardiovascular-kidney-liver-metabolic        AIP, atherogenic index of plasma        EV, extracellular vesicle",ha="center",va="center",fontsize=10.5,color=INK)
for ext,kw in (("png",dict(dpi=300)),("pdf",{}),("tif",dict(dpi=600,pil_kwargs={"compression":"tiff_lzw"}))): fig.savefig("Graphical_abstract_v2."+ext,facecolor="white",**kw)
from PIL import Image; Image.MAX_IMAGE_PIXELS=None
im=Image.open("Graphical_abstract_v2.png").convert("RGB"); im.save("Graphical_abstract_v2.png",dpi=(300,300)); im.resize((1150,int(1150*im.height/im.width))).save("ga_s.jpg"); print(im.size)
t=Image.open("Graphical_abstract_v2.tif").convert("RGB"); t.save("Graphical_abstract_v2.tif",compression="tiff_lzw",dpi=(600,600))
