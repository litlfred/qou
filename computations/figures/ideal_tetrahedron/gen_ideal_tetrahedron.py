"""Regular ideal tetrahedron (shape z = e^{i pi/3}), its vertex link, and the figure-eight cusp torus
(modulus 2 sqrt3 i). Exact values asserted in sympy (and the cusp shape against SnapPy); floats only for drawing."""
import os, sys
QOU = os.environ.get("QOU", os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..")))
sys.path.insert(0, os.path.join(QOU, "computations/figures"))
import qou_figure_style as st; st.apply()
import matplotlib; matplotlib.use("Agg"); matplotlib.rcParams.update({"font.size": 13, "svg.hashsalt": "qou-ideal-tetrahedron", "pdf.compression": 6})
import sympy as sp, numpy as np, matplotlib.pyplot as plt, matplotlib.patches as mpa
from mpl_toolkits.mplot3d.art3d import Poly3DCollection
s3 = sp.sqrt(3); z = sp.Rational(1,2) + s3/2*sp.I
assert sp.simplify(z**3 + 1) == 0
cen = (0 + 1 + z)/3; R = sp.sqrt(sp.simplify(sp.Abs(cen)**2)); assert sp.simplify(R - 1/s3) == 0
h = s3/2; l = 2*s3; assert sp.simplify(8*s3/4 - l*1) == 0
try:
    import snappy; cs = snappy.Manifold("4_1").cusp_info()[0]["shape"]; assert abs(complex(cs) - 2j*3**.5) < 1e-9
except ImportError: pass
LINK_FILL, HEMI, WALL = "#e3e6ea", st.FILL_A, "#f2f3f5"
V = [(0.0,0.0),(1.0,0.0),(0.5,float(h))]; c = (0.5, float(h)/3); r = float(R)
fig = plt.figure(figsize=(11.5, 4.6))
fig.suptitle(r"Shape $z=e^{i\pi/3}$ at every vertex of each tetrahedron, but cusp modulus $\tau=2\sqrt{3}\,i$: two different numbers", fontsize=13.5, x=.02, ha="left", y=.98)
# A: oblique projection drawn by hand (exact geometry, painter's order)
ax = fig.add_subplot(1,3,1); H = 1.35
P = lambda x,y,zz: (x + .3*y, .62*y + .8*zz)
def hgt(x,y): return np.sqrt(np.maximum(r*r-(x-c[0])**2-(y-c[1])**2, 0))
ax.add_patch(mpa.Polygon([P(x,y,0) for x,y in V], fc="#e9ebee", ec=st.CONTEXT, lw=.8, ls=(0,(3,2)), zorder=1))
fl=[P(-.25,-.2,0),P(1.3,-.2,0),P(1.3,1.1,0),P(-.25,1.1,0)]; ax.add_patch(mpa.Polygon(fl, fc="#fafafa", ec=st.GHOST, lw=.8))
ax.text(*P(1.22,-.12,0), "$\\mathbb{C}$", fontsize=12, color=st.CONTEXT)
arcs=[]
for i in range(3):
    p,q=np.array(V[i]),np.array(V[(i+1)%3]); t=np.arange(80)/79.0; Q=p+(q-p)*t[:,None]; zz=hgt(Q[:,0],Q[:,1]); arcs.append([P(x,y,w) for (x,y),w in zip(Q,zz)])
# back wall (side 1->z is at the back-right? draw walls over sides z->0 and 1->z first, front wall 0->1 last)
from matplotlib.collections import PolyCollection
def wall(i,alpha):
    p,q=np.array(V[i]),np.array(V[(i+1)%3]); ax.add_patch(mpa.Polygon(arcs[i]+[P(q[0],q[1],H),P(p[0],p[1],H)], fc="#eef0f3", ec="none", alpha=alpha))
wall(1,.95); wall(2,.95)
n=40; tris=[]
for i in range(n):
    for j in range(n-i):
        pts=[(i,j),(i+1,j),(i,j+1)]+([(i+1,j),(i+1,j+1),(i,j+1)] if i+j<n-1 else [])
        for k in range(0,len(pts),3):
            q3=[]
            for (a_,b_) in pts[k:k+3]:
                x=a_/n*1+b_/n*.5; y=b_/n*float(h); q3.append(P(x,y,float(hgt(x,y))))
            tris.append(q3)
ax.add_collection(PolyCollection(tris, facecolors=HEMI, edgecolors=HEMI, linewidths=.3))
wall(0,.35)
for i in range(3):
    ax.plot(*zip(*arcs[i]), color=st.INK, lw=1.3)
    ax.plot(*zip(P(V[i][0],V[i][1],0),P(V[i][0],V[i][1],H)), color=st.INK, lw=1.3)
cap=[P(x,y,H) for x,y in V]; ax.add_patch(mpa.Polygon(cap, fc=LINK_FILL, ec=st.ACCENT, lw=2.2))
for (x,y),lab,o in zip(V,["$0$","$1$",r"$z$"],[(-.07,-.1),(0,-.11),(.05,-.02)]): X,Y=P(x,y,0); ax.text(X+o[0],Y+o[1],lab,fontsize=13)
X,Y=P(.5,float(h)/3,H); ax.text(X+.05,Y+.32,r"$\uparrow\infty$",fontsize=13,ha="center")
ax.annotate("horosphere slice\n= vertex link of $\\infty$", xy=(X+.15,Y), xytext=(X+.55,Y-.15), fontsize=10, arrowprops=dict(arrowstyle="-",lw=.8,color=st.INK))
ax.text(*P(.35,.55,.62), "hemisphere\nface", fontsize=10, ha="center")
ax.set_aspect("equal"); ax.set_xlim(-.4,2.2); ax.set_ylim(-.3,1.95); ax.axis("off")
ax.set_title("A. The tetrahedron $0,1,z,\\infty$ in $\\mathbb{H}^3$", fontsize=12.5, loc="left")
fig.text(.03,.04,"Floor: the plane $\\mathbb{C}$. Three walls rise to $\\infty$;\nthe fourth face is the hemisphere over $0,1,z$ (blue).", fontsize=10.5)
# B
b = fig.add_subplot(1,3,2); t = 2*np.pi*np.arange(300)/299.0
b.plot(c[0]+r*np.cos(t), c[1]+r*np.sin(t), color=st.CONTEXT, lw=st.LW["context"])
b.fill(*zip(*V), color=LINK_FILL, ec=st.ACCENT, lw=2.4, zorder=2)
for (x,y),lab,off in zip(V,["$0$","$1$",r"$z=e^{i\pi/3}$"],[(-.09,-.08),(.03,-.08),(.05,.02)]):
    b.plot(x,y,"o",color=st.INK,ms=4,zorder=3); b.text(x+off[0], y+off[1], lab, fontsize=13)
for i in range(3):
    p=np.array(V[i]); q=np.array(V[(i+1)%3]); w=np.array(V[(i+2)%3])
    a1=np.degrees(np.arctan2(*(q-p)[::-1])); a2=np.degrees(np.arctan2(*(w-p)[::-1])); lo,hi=sorted([a1,a2])
    if hi-lo>180: lo,hi=hi,lo+360
    b.add_patch(mpa.Arc(p,.24,.24,theta1=lo,theta2=hi,color=st.INK,lw=1.2,zorder=4)); mid=np.radians((lo+hi)/2)
    b.text(p[0]+.2*np.cos(mid), p[1]+.2*np.sin(mid), r"$\pi/3$", fontsize=11, ha="center", va="center", zorder=5)
b.text(.5,-.42,"Seen from $\\infty$ the horosphere slice is the\ntriangle $0,1,z$; all angles $\\pi/3$, shape $z$.", ha="center", fontsize=10.5)
b.set_aspect("equal"); b.set_xlim(-.3,1.35); b.set_ylim(-.62,1.02); b.axis("off")
b.set_title("B. Vertex link: shape $z=e^{i\\pi/3}$", fontsize=12.5, loc="left")
# C: clean tiling of exactly the fundamental rectangle, two tetrahedra in grey / white
d = fig.add_axes([.64,.1,.36,.76]); Hf=float(h); L=float(l)
clip = mpa.Rectangle((0,0),1,L, transform=d.transData)
for row in range(4):
    for k in range(-2,3):
        x0 = k + (0.5 if row%2 else 0)
        for tri,fc in (([(x0,row*Hf),(x0+1,row*Hf),(x0+.5,(row+1)*Hf)],LINK_FILL),([(x0+.5,(row+1)*Hf),(x0+1.5,(row+1)*Hf),(x0+1,row*Hf)],"#ffffff")):
            pp=d.fill(*zip(*tri), color=fc, ec=st.CONTEXT, lw=.8)[0]; pp.set_clip_path(clip)
d.fill([0,1,.5],[0,0,Hf], color=LINK_FILL, ec=st.ACCENT, lw=2.4, zorder=3)
d.annotate("the link of $\\infty$ (A, B)", xy=(.5,Hf*.4), xytext=(1.25,.25), fontsize=10.5, arrowprops=dict(arrowstyle="-",color=st.INK,lw=.8))
d.plot([0,1,1,0,0],[0,0,L,L,0], color=st.INK, lw=st.LW["main"])
d.annotate("", xy=(1,-.17), xytext=(0,-.17), arrowprops=dict(arrowstyle="->", lw=1.3, color=st.INK)); d.text(.5,-.42,"meridian $m=1$", ha="center", fontsize=11.5)
d.annotate("", xy=(-.17,L), xytext=(-.17,0), arrowprops=dict(arrowstyle="->", lw=1.3, color=st.INK)); d.text(-.27, L/2, r"longitude $\ell=2\sqrt{3}\,i$", rotation=90, va="center", ha="right", fontsize=11.5)
d.text(1.15, L*.62, "8 equilateral triangles:\nthe 4 vertex links of each\nof the 2 tetrahedra\n(shading only separates tiles).\nArea $2\\sqrt{3}=|m|\\,|\\ell|$.", fontsize=10.5, va="center")
d.set_aspect("equal"); d.set_xlim(-.75,4.1); d.set_ylim(-.55,L+.1); d.axis("off")
d.text(1.15,L*.3,r"$\tau=\ell/m=2\sqrt{3}\,i$", fontsize=15, color=st.ACCENT)
d.set_title("C. Cusp torus of the figure-eight complement", fontsize=12.5, loc="left")
plt.subplots_adjust(left=.01,right=.99,top=.86,bottom=.1,wspace=.02)
OUT = os.environ.get("OUT", os.path.join(QOU, "figures", "ideal-tetrahedron"))
os.makedirs(OUT, exist_ok=True); out = os.path.join(OUT, "ideal-tetrahedron")
DESC = "The regular ideal tetrahedron 0,1,z,infinity with shape e^{i pi/3}, its equilateral vertex link, and the figure-eight cusp torus tiled by 8 such links with modulus 2 sqrt3 i."
plt.savefig(out + ".svg", metadata={"Date": None, "Description": DESC})
plt.savefig(out + ".pdf", metadata={"CreationDate": None, "ModDate": None})
if os.environ.get("PREVIEW"): plt.savefig(out + ".png", dpi=110)
print("ok")
