"""Products of the six H_3(q) basis operators, drawn as braids.
Each product x·y is drawn as the stacked word (x below, y above, a dashed
line between them); each term on the right is its normal-form word. Strand
colour = component of that diagram's braid closure (the figure rule).
The coefficients are computed exactly by hecke3.product, not typed."""
import sys, numpy as np, matplotlib, sympy as sp
matplotlib.use("Agg"); matplotlib.rcParams["mathtext.fontset"]="cm"; matplotlib.rcParams["svg.hashsalt"]="qou-braid-closures"
import matplotlib.pyplot as plt
import draw_braids as DB
from braidlib import components, linking_numbers
from hecke3 import product, q, NAMES
OUT=sys.argv[1] if len(sys.argv)>1 else "../../../figures/braid-closures"
TEX={():r"\gamma",(0,):r"\sigma_0",(1,):r"\sigma_1",(0,1):r"L_+",(1,0):r"L_-",(0,1,0):r"e^-"}
h=sp.symbols('h')
def coef_tex(c):
    """Rewrite an exact coefficient in h = q - q^{-1} (checked, not assumed)."""
    for cand in (sp.Integer(1), h, h**2, h**3+h, h**4+h**2):
        if sp.simplify(c-cand.subs(h,q-1/q))==0: return "" if cand==1 else "("+sp.latex(cand)+")" if cand.is_Add else sp.latex(cand)
    raise ValueError(c)
CLOSURE={():"3 unknots",(0,):"2 unknots",(1,):"2 unknots",(0,1):"unknot",(1,0):"unknot",(0,1,0):"Hopf link"}
def check_closure(w,name):
    bw=[(i,1) for i in w]
    c=components(bw,3) if w else [[0],[1],[2]]
    nc=len(c); lk=linking_numbers(bw,3) if w else None
    if name=="Hopf link": assert list(lk[1].values())==[1],lk
    expect={"3 unknots":3,"2 unknots":2,"unknot":1,"Hopf link":2,"Hopf link ⊔ unknot":3}[name]
    assert nc==expect,(w,nc,name)
def draw_term(ax,w,x0,yc,H,sep=None):
    w=[(i,1) for i in w]; n=3
    if not w:
        for j in range(n): ax.plot([x0+j,x0+j],[yc-H/2,yc+H/2],color=DB.COL[j],lw=DB.LW,solid_capstyle="round")
        return
    L=len(w); s=H/L
    f=plt.figure(); a=f.add_subplot(); plt.close(f)
    segs,pos=DB.braid_paths(w,n); cid=DB.comp_of(w,n); nc=len(set(cid.values()))
    for layer in (0,1,2):
        for xs,ys,st,ov in segs:
            if ov!=layer: continue
            col=DB.KNOT if nc==1 else DB.COL[cid[st]%3]
            X=x0+xs; Y=yc-H/2+ys*s
            if ov==2: ax.plot(X,Y,color="white",lw=DB.HALO,solid_capstyle="butt",zorder=3)
            ax.plot(X,Y,color=col,lw=DB.LW,solid_capstyle="round",zorder=4 if ov==2 else 2)
    if sep is not None:
        ax.plot([x0-0.35,x0+n-0.65],[yc-H/2+sep*s]*2,color="#888",lw=1.0,ls=(0,(3,3)),zorder=1)
ROWS=[((0,),(1,),"composition, no reduction"),
      ((0,),(0,),"quadratic (skein) relation"),
      ((0,),(1,0),"two short words build the longest one"),
      ((0,1),(1,0),"a word times its reverse"),
      ((0,1,0),(0,1,0),"the square of the longest word fills all six")]
def main():
    H=2.4; rowh=H+1.9
    fig,ax=plt.subplots(figsize=(26,rowh*len(ROWS)*0.95))
    for r,(x,y,note) in enumerate(ROWS):
        yc=-r*rowh
        prod=list(x)+list(y)
        draw_term(ax,tuple(prod),0,yc,H,sep=len(x))
        ax.text(1,yc-H/2-0.55,rf"${TEX[x]}\cdot {TEX[y]}$",ha="center",fontsize=16)
        ax.text(-0.9,yc,note,ha="right",va="center",fontsize=13,color="#444",wrap=True)
        v=product(x,y); xx=3.4
        ax.text(xx,yc,"=",fontsize=24,ha="center",va="center"); xx+=0.8
        terms=sorted(v.items(),key=lambda t:(len(t[0]),t[0]))
        for k,(w,c) in enumerate(terms):
            check_closure(w,CLOSURE[w])
            if k: ax.text(xx,yc,"+",fontsize=24,ha="center",va="center"); xx+=0.6
            ct=coef_tex(c)
            if ct: ax.text(xx,yc,rf"${ct}$",fontsize=18,ha="left",va="center"); xx+=0.35*len(ct.replace("\\","").replace("{","").replace("}",""))*0.55+0.5
            draw_term(ax,w,xx,yc,H); ax.text(xx+1,yc-H/2-0.55,rf"${TEX[w]}$",ha="center",fontsize=16)
            ax.text(xx+1,yc-H/2-1.05,CLOSURE[w],ha="center",fontsize=10.5,color="#555")
            xx+=3.2
    ax.text(12,1.9,r"Products in $H_3(q)$, $\sigma_i^2=h\,\sigma_i+1$, $h=q-q^{-1}$: each factor stacked (lower first), then reduced to normal-form words",ha="center",fontsize=15)
    ax.set_aspect("equal"); ax.axis("off"); ax.set_xlim(-6.5,31.5); ax.set_ylim(-(len(ROWS)-1)*rowh-H/2-1.4,2.4)
    for ext in ("svg","pdf"): fig.savefig(f"{OUT}/fig-operator-products.{ext}",metadata=({"Date":None} if ext=="svg" else {"CreationDate":None}),dpi=170,bbox_inches="tight",facecolor="white")
    print("ok")
if __name__=="__main__": main()
