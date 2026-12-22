import itertools, collections
# weights: (p1,p2 of SU3 in fundamental-weight coords, 2*m of SU2L, 2*mL, 2*mR, 6Y)
def su3_fund_weights(): return [(1,0),(-1,1),(0,-1)]       # 3
def su3_anti(): return [tuple(-x for x in w) for w in su3_fund_weights()]
su2=[1,-1]
BQ={'Q':1,'uc':-1,'dc':-1,'L':0,'ec':0}
COL={'Q':1,'uc':1,'dc':1,'L':0,'ec':0}
LQ={'Q':0,'uc':0,'dc':0,'L':1,'ec':-1}
fields=[ # name, su3 weights, su2L weights, 6Y, lorentz (L,R)
 ("Q",su3_fund_weights(),su2,1,(1,0)),
 ("uc",su3_anti(),[0],-4,(1,0)),
 ("dc",su3_anti(),[0],2,(1,0)),
 ("L",[(0,0)],su2,-3,(1,0)),
 ("ec",[(0,0)],[0],6,(1,0))]
ferm=[]
for n,s3,s2,y,(l,r) in fields:
    for a in s3:
        for b in s2:
            for lw in ([1,-1] if l else [0]):
                ferm.append((a[0],a[1],b,lw,0,y,1,BQ[n],LQ[n],COL[n]))
            # conjugate
    for a in s3:
        for b in s2:
            for rw in [1,-1]:
                ferm.append((-a[0],-a[1],-b,0,rw,-y,1,-BQ[n],-LQ[n],COL[n]))
H=[(0,0,b,0,0,3,0,0,0,0) for b in su2]; Hc=[(0,0,-b,0,0,-3,0,0,0,0) for b in su2]
N=12
# state: dict (2d, weight)->count, build fermion Fock up to 4 fermions
def add(w1,w2): return tuple(a+b for a,b in zip(w1,w2))
cur={(0,(0,)*10):1}
# fermions: process each single state as (1 + t^3 x^w)
for w in ferm:
    new=collections.defaultdict(int)
    for (d,ww),c in cur.items():
        new[(d,ww)]+=c
        if d+3<=N: new[(d+3,add(ww,w))]+=c
    cur=new
for w in H+Hc:  # bosonic: 1/(1-t^2 x^w)
    new=collections.defaultdict(int)
    for (d,ww),c in cur.items():
        k=0;ww2=ww
        while d+2*k<=N:
            new[(d+2*k,ww2)]+=c; k+=1; ww2=add(ww2,w)
    cur=new
# Weyl alternating sum.  Group: S3 (su3), Z2 x3 (su2L,L,R)
rho3=(1,1)
def s1(p): return (-p[0],p[1]+p[0])
def s2(p): return (p[0]+p[1],-p[1])
def compose(fs,p):
    for f in fs: p=f(p)
    return p
words=[((),1),((s1,),-1),((s2,),-1),((s1,s2),1),((s2,s1),1),((s1,s2,s1),-1)]
extras=sorted({ww[6:] for (d,ww) in cur})
def count(d,ex):
    tot=0
    for fs,sg3 in words:
        w3=compose(fs,rho3); sh3=(w3[0]-rho3[0],w3[1]-rho3[1])
        for e2,s2g in ((0,1),(1,-1)):
            for eL,sL in ((0,1),(1,-1)):
                for eR,sR in ((0,1),(1,-1)):
                    key=(d,(-sh3[0],-sh3[1],2 if e2 else 0,2 if eL else 0,2 if eR else 0,0)+ex)
                    tot+=sg3*s2g*sL*sR*cur.get(key,0)
    return tot

# header: weights are (p1,p2,su2L,lorL,lorR,6Y, nF,B3,L,ncol). B3=n3-n3b, ncol=n3+n3b
import sys
res={}
for d in (8,10,12):
    rows=[(ex,count(d,ex)) for ex in extras]; rows=[(ex,c) for ex,c in rows if c]
    res[d]=rows
    print("2d=%d total=%d"%(d,sum(c for _,c in rows)))
    by=collections.defaultdict(int)
    for (nF,B3,L,ncol),c in rows:
        n3=(ncol+B3)//2; n3b=(ncol-B3)//2
        by[(nF,n3,n3b)]+=c
    for k in sorted(by): print("   nF=%d n3=%d n3bar=%d : %d"%(k+(by[k],)))
    # M1: strands n3+2*n3b; coloured => 3-row block => D-weight 0
    m1=sum(c for (nF,B3,L,ncol),c in rows if ncol>0)
    m2=sum(c for (nF,B3,L,ncol),c in rows if abs(B3)==3)
    print("   M1 excluded (any coloured field): %d of %d ; M2 excluded (|n3-n3b|=3): %d of %d"%(m1,sum(c for _,c in rows),m2,sum(c for _,c in rows)))
