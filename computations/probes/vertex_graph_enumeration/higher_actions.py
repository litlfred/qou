# Test: do higher products of the generating vertex words create new classes, or only new coefficients?
# H_3(q): T_i^2 = h T_i + 1, h = q - 1/q. Coefficients are polynomials in h (dict deg->int). Exact.
import itertools, json
def padd(a,b):
    r=dict(a)
    for k,v in b.items():
        r[k]=r.get(k,0)+v
        if r[k]==0: del r[k]
    return r
def pmul(a,b):
    r={}
    for i,x in a.items():
        for j,y in b.items():
            r[i+j]=r.get(i+j,0)+x*y
    return {k:v for k,v in r.items() if v}
def length(p): return sum(1 for i in range(len(p)) for j in range(i+1,len(p)) if p[i]>p[j])
def rs(p,i):
    q=list(p); q[i],q[i+1]=q[i+1],q[i]; return tuple(q)
def times_gen(x,i):   # x = {perm: poly}, right-multiply by T_i
    out={}
    for w,c in x.items():
        v=rs(w,i)
        if length(v)>length(w): out[v]=padd(out.get(v,{}),c)
        else:
            out[v]=padd(out.get(v,{}),c)
            out[w]=padd(out.get(w,{}),pmul(c,{1:1}))
    return {k:v for k,v in out.items() if v}
def times_sigma_inv(x,i): # T_i^{-1} = T_i - h
    a=times_gen(x,i)
    for w,c in x.items():
        a[w]=padd(a.get(w,{}),pmul(c,{1:-1}))
        if not a[w]: del a[w]
    return a
n=3; e=tuple(range(n))
def word(x,letters):
    for l in letters:
        if l=='s0': x=times_gen(x,0)
        elif l=='s1': x=times_gen(x,1)
        elif l=='V': x=times_sigma_inv(times_gen(x,0),1)
    return x
A=['1','s0','s1','V']
res={}
# iterate gamma^k: sum over all words (as a formal product, support = union of supports of monomials)
for k in range(1,9):
    supp=set(); maxdeg=0
    cur={e:{0:1}}
    # support of the full sum: propagate union of supports over all letters
    layer=[{e:{0:1}}]
    seen={}
    allw=set()
    for letters in itertools.product(A,repeat=k) if k<=6 else []:
        x=word({e:{0:1}},[l for l in letters if l!='1'])
        for w,c in x.items():
            allw.add(w); maxdeg=max(maxdeg,max(c))
    res[k]=dict(classes_in_support=len(allw),max_h_degree=maxdeg) if k<=6 else None
# powers of one generator: T^k = a_k T + a_{k-1}, a_{k+1}=h a_k + a_{k-1}; check against direct
x={e:{0:1}}; ok=True; a=[{},{0:1}]
for k in range(1,9):
    x=times_gen(x,0)
    if k>=2: a.append(padd(pmul({1:1},a[k-1]),a[k-2]))
    pred={}
    s0=rs(e,0)
    if a[k]: pred[s0]=a[k]
    if a[k-1]: pred[e]=a[k-1]
    ok&=(x==pred)
res['power_recurrence_T^k=a_k T + a_{k-1}_verified_k<=8']=ok
print(json.dumps(res,indent=1)); json.dump(res,open('higher_actions_results.json','w'),indent=1)
