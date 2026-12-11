"""Simplified (minimal) diagrams of the closures, as projections of 3D
curves. Crossings, over/under and a PD code are read off the SAME polyline
that is drawn; spherogram then identifies the link (Jones, Alexander,
components) so the picture is checked, not assumed."""
import numpy as np
def torus_link_2n(n, R=1.0, d=0.32, m=1200):
    """T(2,n) drawn round an annulus: strand k at radius R + d cos(n th/2 + k pi).
    Height z = -d sin(...) makes the strand moving outward pass over -> all
    crossings have one sign; flip=True mirrors."""
    comps=[]
    th=np.linspace(0,2*np.pi*(1 if n%2==0 else 2),m*(1 if n%2==0 else 2),endpoint=False)
    ks=[0,1] if n%2==0 else [0]
    for k in ks:
        ph=n*th/2+k*np.pi; r=R+d*np.cos(ph)
        comps.append(np.c_[r*np.cos(th), r*np.sin(th), -np.sin(ph)])
    return comps
def figure_eight(m=1600, view=None):
    """Classic parametrisation ((a+cos2t)cos3t, (a+cos2t)sin3t, zc sin4t),
    seen from a rotation chosen by search (fig8_view.npy) for transverse,
    well-separated crossings."""
    import os
    if view is None and os.path.exists(os.path.join(os.path.dirname(__file__),"fig8_view.npy")):
        view=np.load(os.path.join(os.path.dirname(__file__),"fig8_view.npy"))
    a,zc,Rm=(2,1,np.eye(3)) if view is None else (view[0],view[1],view[2:].reshape(3,3))
    t=np.linspace(0,2*np.pi,m,endpoint=False)
    C=np.c_[(a+np.cos(2*t))*np.cos(3*t),(a+np.cos(2*t))*np.sin(3*t),zc*np.sin(4*t)]@Rm.T
    C[:,:2]-=C[:,:2].mean(0); C[:,:2]/=np.ptp(C[:,:2],axis=0).max()/2
    return [C]

def seg_intersect(p,q,r,s):
    d=(q[0]-p[0])*(s[1]-r[1])-(q[1]-p[1])*(s[0]-r[0])
    if abs(d)<1e-14: return None
    u=((r[0]-p[0])*(s[1]-r[1])-(r[1]-p[1])*(s[0]-r[0]))/d
    v=((r[0]-p[0])*(q[1]-p[1])-(r[1]-p[1])*(q[0]-p[0]))/d
    if 0<=u<1 and 0<=v<1: return u,v
    return None
def crossings(comps):
    """Return list of dicts: over=(ci, param), under=(ci,param), point, sign."""
    segs=[]
    for ci,C in enumerate(comps):
        n=len(C)
        for i in range(n): segs.append((ci,i,C[i],C[(i+1)%n]))
    # grid bucketing
    from collections import defaultdict
    h=0.08; B=defaultdict(list)
    for idx,(ci,i,a,b) in enumerate(segs):
        for gx in range(int(np.floor(min(a[0],b[0])/h)),int(np.floor(max(a[0],b[0])/h))+1):
            for gy in range(int(np.floor(min(a[1],b[1])/h)),int(np.floor(max(a[1],b[1])/h))+1):
                B[(gx,gy)].append(idx)
    seen=set(); X=[]
    for cell,lst in B.items():
        for a_ in range(len(lst)):
            for b_ in range(a_+1,len(lst)):
                I,J=lst[a_],lst[b_]
                if (I,J) in seen: continue
                seen.add((I,J))
                c1,i1,p,q=segs[I]; c2,i2,r,s=segs[J]
                if c1==c2 and abs(i1-i2)<=1 or (c1==c2 and {i1,i2}=={0,len(comps[c1])-1}): continue
                res=seg_intersect(p,q,r,s)
                if not res: continue
                u,v=res; z1=p[2]+u*(q[2]-p[2]); z2=r[2]+v*(s[2]-r[2])
                o,un=((c1,i1+u,q-p),(c2,i2+v,s-r)) if z1>z2 else ((c2,i2+v,s-r),(c1,i1+u,q-p))
                # sign: +1 iff (over x under)_z > 0 (over bl->tr, under br->tl is positive)
                cz=o[2][0]*un[2][1]-o[2][1]*un[2][0]
                X.append(dict(over=o[:2],under=un[:2],pt=p[:2]+u*(q[:2]-p[:2]),sign=1 if cz>0 else -1))
    return X
def pd_code(comps, X):
    """Build PD code (KnotTheory convention via spherogram): label arcs between
    consecutive crossing-passes along each component."""
    events={ci:[] for ci in range(len(comps))}
    for k,x in enumerate(X):
        events[x["over"][0]].append((x["over"][1],k,"o"))
        events[x["under"][0]].append((x["under"][1],k,"u"))
    lab=0; inl={}; outl={}
    for ci in events:
        ev=sorted(events[ci]); start=lab
        for j,(t,k,typ) in enumerate(ev):
            a=lab; b=lab+1 if j<len(ev)-1 else start
            inl[(k,typ)]=a; outl[(k,typ)]=b; lab+=1
    PD=[]
    for k,x in enumerate(X):
        ui,uo=inl[(k,"u")],outl[(k,"u")]; oi,oo=inl[(k,"o")],outl[(k,"o")]
        # X[a,b,c,d]: a incoming under, then counterclockwise. Positive crossing: over goes right-to-left as seen from under incoming -> X[ui, oo, uo, oi]; negative: X[ui, oi, uo, oo]
        PD.append([ui,oo,uo,oi] if x["sign"]>0 else [ui,oi,uo,oo])
    return PD

def jones_from_pd(PD, signs):
    """Kauffman bracket over PD [a,b,c,d] (a = incoming under, ccw). A-smoothing
    joins (a,b),(c,d); B joins (a,d),(b,c). V = (-A^3)^-w <L>, A = t^-1/4.
    Returns polynomial in s = t^(1/2)."""
    import sympy as sp, itertools
    A=sp.symbols('A'); s=sp.symbols('s'); tot=0
    labels={x for c in PD for x in c}
    for st in itertools.product([0,1],repeat=len(PD)):
        par={x:x for x in labels}
        def f(x):
            while par[x]!=x: x=par[x]
            return x
        def u(a,b): par[f(a)]=f(b)
        for (a,b,c,d),k in zip(PD,st):
            if k==0: u(a,b);u(c,d)
            else: u(a,d);u(b,c)
        loops=len({f(x) for x in labels}); na=st.count(0); nb=len(PD)-na
        tot+=A**(na-nb)*(-A**2-A**-2)**(loops-1)
    w=sum(signs)
    return sp.expand(sp.expand((-A**3)**(-w)*tot).subs(A,s**sp.Rational(-1,2)))

def _circ_smooth(C, sig=0.035):
    """Smooth radius and height along the closed curve with a circular
    Gaussian (sigma in units of the full turn), removing the flat spots the
    piecewise smoothstep leaves between crossings. Angle is untouched, so
    the projection still meets each other strand at the same crossings."""
    m=len(C); r=np.hypot(C[:,0],C[:,1]); th=np.unwrap(np.arctan2(C[:,1],C[:,0]))
    k=np.fft.fftfreq(m)*m; turns=round((th[-1]-th[0])/(2*np.pi)) or 1
    G=np.exp(-0.5*(k*sig*2*np.pi/turns)**2)
    rs=np.real(np.fft.ifft(np.fft.fft(r)*G)); zs=np.real(np.fft.ifft(np.fft.fft(C[:,2])*G))
    return np.c_[rs*np.cos(th),rs*np.sin(th),zs]
def circular_closed_braid(word, n, R=1.0, d=0.42, m=2400):
    """Closed braid drawn round a circle: braid height -> angle (ccw), braid
    position -> radius (position 0 innermost). This map preserves the plane's
    orientation, so crossing signs are those of the word. In sigma_i the
    strand moving to position i+1 (outward) is lifted (over) for e=+1."""
    K=len(word); th=np.linspace(0,2*np.pi,m,endpoint=False)
    rad=lambda pos: R+(pos-(n-1)/2)*d
    # follow each strand through the word, building its radius & height
    pos=list(range(n)); paths={j:[] for j in range(n)}   # strand id by start position
    owner=list(range(n))
    seg=2*np.pi/K; w=0.5*seg
    for k,(i,e) in enumerate(word):
        a0=k*seg; c=a0+seg/2
        for p in range(n):
            sid=owner[p]
            if p==i or p==i+1:
                q=p+1 if p==i else p-1
                paths[sid].append((a0,a0+seg,p,q,c,w,(1 if (p==i)==(e>0) else -1)))
            else: paths[sid].append((a0,a0+seg,p,p,c,w,0))
        owner[i],owner[i+1]=owner[i+1],owner[i]
    # strands concatenate into components
    comps=[]; used=set()
    endpos={sid:paths[sid][-1][3] for sid in paths}
    for s0 in range(n):
        if s0 in used: continue
        sid=s0; pts=[]
        while sid not in used:
            used.add(sid)
            for (a0,a1,p,q,c,ww,h) in paths[sid]:
                tt=np.linspace(a0,a1,m//K,endpoint=False)
                u=np.clip((tt-(c-ww))/(2*ww),0,1); sm=(1-np.cos(np.pi*u))/2
                r=rad(p)+(rad(q)-rad(p))*sm; z=h*np.sin(np.pi*u)
                pts.append(np.c_[r*np.cos(tt),r*np.sin(tt),z])
            sid=endpos[sid]  # next strand starts at the position this one ends at
        C=np.vstack(pts)
        comps.append(_circ_smooth(C))
    return comps
