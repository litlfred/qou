"""Draw braid diagrams and their closures from the SAME crossing list that
braidlib.jones() evaluates, so the invariant checks the picture.
Convention: word read left->right is drawn bottom->top; strands oriented
upward; sigma_i = positive crossing, the strand moving from position i to
i+1 (bottom-left -> top-right) passes OVER."""
import sys, numpy as np, matplotlib
matplotlib.use("Agg"); matplotlib.rcParams["svg.hashsalt"]="qou-braid-closures"
import matplotlib.pyplot as plt
from braidlib import WORDS, components
OUT = sys.argv[1] if len(sys.argv)>1 else "../../../figures/braid-closures"
COL = ["#1f4e9e", "#f0a03a", "#2a9d55"]   # dark blue / light orange: distinct in greyscale
LS = ["-", "-", "-"]
matplotlib.rcParams["mathtext.fontset"]="cm"
KNOT="#8e44ad"   # one-component closures: one colour, the same in every panel
LW, HALO = 3.2, 9

def smooth(x0,x1,y0,m=40):
    u=np.linspace(0,1,m); s=(1-np.cos(np.pi*u))/2
    return x0+(x1-x0)*s, y0+u

def braid_paths(w, n):
    """Return list of segments (xs, ys, strand_start, over_flag, z) and the
    final permutation. z orders drawing: under first."""
    pos=list(range(n)); segs=[]
    for k,(i,e) in enumerate(w):
        for j in range(n):
            if j not in (i,i+1):
                segs.append((np.array([j,j]),np.array([k,k+1]),pos[j],0))
        a,b = pos[i],pos[i+1]           # a: bottom-left, b: bottom-right
        xa,ya = smooth(i,i+1,k); xb,yb = smooth(i+1,i,k)
        over_a = (e>0)                  # positive: bl->tr over
        segs.append((xa,ya,a, 2 if over_a else 1)); segs.append((xb,yb,b, 1 if over_a else 2))
        pos[i],pos[i+1]=b,a
    return segs, pos

def comp_of(w,n):
    cid={}
    for ci,c in enumerate(components(w,n)):
        for k in c: cid[k]=ci
    return cid

def draw(ax, w, n, closed=False, y0=0.0, labels=True, brackets=None, x0=0.0):
    segs, pos = braid_paths(w,n); cid=comp_of(w,n); H=len(w)
    allsegs=list(segs)
    if closed:
        # return arcs, nested on the right, never crossing
        for j in range(n):
            xc = n-1 + 0.6; rho = xc - j      # concentric semicircles about (xc, H) and (xc, 0)
            r = xc + rho; top=H; bot=0
            th=np.linspace(np.pi,0,60)
            xs1=xc+rho*np.cos(th); ys1=top+rho*np.sin(th)
            xs2=np.array([r,r]); ys2=np.array([top,bot])
            th2=np.linspace(0,-np.pi,60)
            xs3=xc+rho*np.cos(th2); ys3=bot+rho*np.sin(th2)
            # strand that sits at top position j started at bottom pos[j]
            allsegs += [(xs1,ys1,pos[j],0),(xs2,ys2,pos[j],0),(xs3,ys3,pos[j],0)]
    for layer in (0,1,2):
        for xs,ys,st,ov in allsegs:
            if ov!=layer: continue
            nc=len(set(cid.values())); c=KNOT if nc==1 else COL[cid[st]%3]; xs=xs+x0
            ls=LS[cid[st]%3] if nc>1 else "-"
            if ov==2: ax.plot(xs,ys+y0,color="white",lw=HALO,solid_capstyle="butt",zorder=3)
            ax.plot(xs,ys+y0,color=c,lw=LW,ls=ls,solid_capstyle="round",zorder=4 if ov==2 else 2)
    # orientation arrows at mid-height of first level
    for j in range(n):
        if closed:
            r = 2*(n-1+0.6) - j
            ax.annotate("",xy=(r+x0,H/2-0.25+y0),xytext=(r+x0,H/2+0.25+y0),arrowprops=dict(arrowstyle="-|>",color="#222",lw=1.4,mutation_scale=16),zorder=5)
        else:
            ax.annotate("",xy=(j+x0,-0.05+y0),xytext=(j+x0,-0.45+y0),arrowprops=dict(arrowstyle="-|>",color="#222",lw=1.4,mutation_scale=14),zorder=5)
    if labels:
        names={(0,1):r"$\sigma_0$",(0,-1):r"$\sigma_0^{-1}$",(1,1):r"$\sigma_1$",(1,-1):r"$\sigma_1^{-1}$"}
        for k,x in enumerate(w):
            ax.text(-0.55,k+0.5+y0,names[x],ha="right",va="center",fontsize=15,color="#222")
    if brackets:
        for (a,b,txt) in brackets:
            ax.plot([-1.55,-1.65,-1.65,-1.55],[a+0.08,a+0.08,b-0.08,b-0.08],color="#666",lw=1.2)
            ax.text(-1.75,(a+b)/2,txt,ha="right",va="center",fontsize=15,color="#444")
    ax.set_aspect("equal"); ax.axis("off")

import simple
def simple_comps(kind):
    if kind=="unknot":
        t=np.linspace(0,2*np.pi,400,endpoint=False); return [np.c_[np.cos(t),np.sin(t),0*t]]
    if kind=="4_1": return simple.circular_closed_braid([(0,1),(1,-1),(0,1),(1,-1)],3)
    if kind=="C0": return simple.circular_closed_braid([(0,1),(0,1),(1,-1),(0,1),(1,-1)],3)
    if isinstance(kind,list): return simple.circular_closed_braid(kind,3)   # the word's own circular closure
    return simple.circular_closed_braid([(0,1)]*int(kind),2)
def draw_simple(ax, kind, colours, x0, y0, scale):
    comps=simple_comps(kind); X=simple.crossings(comps)
    P=[c[:,:2]*scale+np.array([x0,y0]) for c in comps]
    for ci,Q in enumerate(P):
        Qc=np.vstack([Q,Q[:1]]); ax.plot(*Qc.T,color=colours[ci],lw=LW,zorder=2,solid_capstyle="round")
    for x in X:
        ci,t=x["over"]; Q=P[ci]; m=len(Q); k=int(t)
        hw=max(14,m//(len(X)*7))
        halo=Q[[(k+d)%m for d in range(-hw,hw+2)]]; over=Q[[(k+d)%m for d in range(-hw-3,hw+5)]]
        ax.plot(*halo.T,color="white",lw=HALO,solid_capstyle="butt",zorder=3)
        ax.plot(*over.T,color=colours[ci],lw=LW,zorder=4,solid_capstyle="round")
    # one orientation arrow per component, on its left half, as far as possible from every crossing
    XP=np.array([P[x["over"][0]][int(x["over"][1])] for x in X]) if X else np.zeros((0,2))
    for ci,Q in enumerate(P):
        cx=Q[:,0].mean(); dist=np.min(np.linalg.norm(Q[:,None]-XP[None],axis=2),axis=1) if len(XP) else np.ones(len(Q))
        scores = np.where(Q[:, 0] < cx - 0.3 * np.ptp(Q[:, 0]) * 0.5, dist, -1)
        k = max(range(len(scores)), key=lambda idx: float(scores[idx]))
        a,b=Q[k],Q[(k+6)%len(Q)]
        ax.annotate("",xy=b,xytext=a,arrowprops=dict(arrowstyle="-|>",color="#222",lw=1.2,mutation_scale=16),zorder=6)
    return comps, X

def row(ax, w, n, title_left, title_mid, simple_kind, title_right, brackets=None):
    """Draw the three panels (braid, closure, simplified diagram) on one axis; return its limits."""
    H=len(w); gap = n+2.6
    xc=n-1+0.6; rmax=xc
    left = -3.4 if brackets else -1.7
    mid_right = gap + 2*xc + 0.4
    sx = mid_right + 1.2 + 2.9          # centre of the simplified panel
    right = sx + 3.2
    cid=comp_of(w,n); nc=len(set(cid.values()))
    colours=[KNOT] if nc==1 else COL[:nc]
    draw(ax,w,n,closed=False,brackets=brackets)
    draw(ax,w,n,closed=True,labels=False,x0=gap)
    draw_simple(ax, simple_kind, colours, sx, H/2, 2.1)
    ty=H+rmax+1.0
    ax.text((n-1)/2, ty, title_left, ha="center", fontsize=14)
    ax.text(gap+xc, ty, title_mid, ha="center", fontsize=14)
    ax.text(sx, ty, title_right, ha="center", fontsize=14)
    for xx in (gap-1.3, mid_right+0.6):
        ax.text(xx, H/2, "→" if xx<gap else "≅", ha="center", va="center", fontsize=22, color="#666")
    ax.set_xlim(left,right); ax.set_ylim(-rmax-0.9,ty+0.7)
    return left, right, -rmax-0.9, ty+0.7

def save(f, fname):
    for ext in ("svg","pdf"): f.savefig(f"{OUT}/{fname}.{ext}",metadata=({"Date":None} if ext=="svg" else {"CreationDate":None}),dpi=200,bbox_inches="tight",facecolor="white")
    plt.close(f)

def fig(word_key, w, n, title_left, title_mid, fname, simple_kind, title_right, brackets=None):
    f,ax=plt.subplots(figsize=(1,1))
    l,r,b,t=row(ax,w,n,title_left,title_mid,simple_kind,title_right,brackets)
    f.set_size_inches(0.95*(r-l), 0.95*(t-b)); save(f,fname)

def fig_rows(rows, fname, heads):
    """Several braids stacked as rows of one figure, each row headed by a label, on a common x scale."""
    import matplotlib.gridspec as gs
    f=plt.figure(figsize=(1,1)); lims=[]
    tmp=[f.add_subplot(len(rows),1,i+1) for i in range(len(rows))]
    for ax,(w,n,tl,tm,sk,tr),hd in zip(tmp,rows,heads):
        l,r,b,t=row(ax,w,n,tl,tm,sk,tr); lims.append((l,r,b,t+1.2))
        ax.text(l, t+0.5, hd, ha="left", fontsize=15, fontweight="bold")
    L=min(x[0] for x in lims); R=max(x[1] for x in lims); Hs=[x[3]-x[2] for x in lims]
    g=gs.GridSpec(len(rows),1,height_ratios=Hs,hspace=0.02,figure=f)
    for i,ax in enumerate(tmp):
        ax.set_subplotspec(g[i]); ax.set_xlim(L,R); ax.set_ylim(lims[i][2],lims[i][3])
    f.set_size_inches(0.95*(R-L), 0.95*sum(Hs)); save(f,fname)

if __name__=="__main__":
    fig("e",WORDS["e"],3,r"braid  $e=\sigma_0\sigma_1\sigma_0$","closure (3 crossings)","fig-electron","2","positive Hopf link")
    fig("mu",WORDS["mu"],3,r"braid  $\mu=\sigma_0^4\sigma_1^{-1}$","closure (5 crossings)","fig-muon","4",r"torus link $T(2,4)$")
    fig("V2",WORDS["V2"],3,r"braid  $V^2=(\sigma_0\sigma_1^{-1})^2$","closure (4 crossings)","fig-figure-eight","4_1",r"figure-eight knot $4_1$")
    print("ok")
    fig_rows([(WORDS[k],3,r"braid  $\mathrm{%s}=%s$"%(k,tex),"closure (%d crossings)"%len(WORDS[k]),sk,lab)
              for k,tex,sk,lab in [
                ("C0",r"\sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}","C0",r"Whitehead link $5^2_1$, lk 0"),
                ("C1",r"\Delta^5=(\sigma_0\sigma_1\sigma_0)^5",WORDS["C1"],r"non-hyperbolic, lk 5"),
                ("C2b",r"\sigma_0^6\sigma_1","6",r"torus link $T(2,6)$, lk 3"),
                ("C3a",r"\sigma_0^{-2}\sigma_1\sigma_0^3\sigma_1",WORDS["C3a"],r"Whitehead link $5^2_1$, lk 0"),
                ("C3b",r"\sigma_0^{-1}\sigma_1\sigma_0^{-1}\sigma_1^4",WORDS["C3b"],r"link $7^2_1$, lk 1"),
                ("C3c",r"\sigma_0^{-1}\sigma_1^2\sigma_0^{-1}\sigma_1^3",WORDS["C3c"],r"link $7^2_4$, lk 0")]],
             "fig-tau-excluded",["(a) C0, the earlier tau word","(b) C1","(c) C2b","(d) C3a","(e) C3b","(f) C3c"])
    fig_rows([(WORDS["C2a"],3,r"braid  $K_5=\mathrm{C2a}=\sigma_0^6\sigma_1^{-1}$","closure (7 crossings)","6",r"torus link $T(2,6)$, writhe 5"),
              (WORDS["K7"],3,r"braid  $K_7=\sigma_0^5\sigma_1\sigma_0$","closure (7 crossings)","6",r"torus link $T(2,6)$, writhe 7")],
             "fig-tau-candidates",["(a) candidate $K_5$ (C2a)","(b) candidate $K_7$"])
    print("tau ok")
