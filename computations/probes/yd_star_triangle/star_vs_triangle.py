import sympy as sp, itertools, json
from hecke import *
n=4; f=3
def W(ops): return word(ops,n)
def star(order,sg=(1,1,1)):
    ops=[]
    for i,e in zip(order,sg): ops+=C(i,f,e)
    return W(ops)
def tri(order,sg=(1,1,1)):
    ops=[]
    pairs={'ab':(0,1),'ac':(0,2),'bc':(1,2)}
    for p,e in zip(order,sg): ops+=C(*pairs[p],e)
    return W(ops)
def prop(x,y):
    """is x = lam*y for scalar lam(q,z)? return lam or None"""
    keys=set(x)|set(y); lam=None
    for k in keys:
        a,b=x.get(k,0),y.get(k,0)
        if b==0:
            if a!=0:return None
            continue
        r=sp.cancel(a/b)
        if lam is None: lam=r
        elif sp.cancel(r-lam)!=0:return None
    return lam
def main():
    # sanity: one crossing on the fresh strand
    r=E(W(C(0,f,1)),n); print("E(one crossing) =",r)
    res={}
    tris=[(o,s) for o in itertools.permutations(['ab','ac','bc']) for s in itertools.product([1,-1],repeat=3)]
    for so in itertools.permutations([0,1,2]):
      for ss in itertools.product([1,-1],repeat=3):
        Es=E(star(so,ss),n)
        hit=[]
        for to,ts in tris:
            lam=prop(Es,tri(to,ts))
            if lam is not None: hit.append((to,ts,str(sp.factor(lam))))
        # also vs identity (scalar)
        lam1=prop(Es,one(n))
        res[str((so,ss))]=dict(prop_identity=str(sp.factor(lam1)) if lam1 is not None else None,prop_triangle=hit[:3],n_hit=len(hit))
        print(so,ss,'id:',res[str((so,ss))]['prop_identity'],'tri hits:',len(hit),hit[:1],flush=True)
    json.dump(res,open('star_vs_triangle.json','w'),indent=1)
if __name__=='__main__': main()
