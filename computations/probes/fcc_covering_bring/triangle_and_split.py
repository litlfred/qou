"""Checks prompted by the mixing-angle thread. Exact; not preregistered; no measured value.
1. Double covers fixed by S4 and by S3 x S2. 2. Every nonzero double cover admits six loops that all exchange sheets.
3. Sign patterns on the six FCC directions for which every triangle of contacts keeps the sheet."""
import io,contextlib,os,itertools
from collections import Counter
here=os.path.dirname(os.path.abspath(__file__));g={}
with contextlib.redirect_stdout(io.StringIO()): exec(compile(open(here+'/fcc_cover_of_bring.py').read(),'c','exec'),g)
act=g['act'];G=g['G']
A={h:[[int(act(h)[i,j])%2 for j in range(8)] for i in range(8)] for h in G}
C=[c for c in itertools.product((0,1),repeat=8) if any(c)]
mv=lambda c,m:tuple(sum(c[i]*m[i][j] for i in range(8))%2 for j in range(8))
S4=[h for h in G if h[4]==4]; S32=[h for h in G if set(h[:3])=={0,1,2}]
f4=[c for c in C if all(mv(c,A[h])==c for h in S4)]; f32=[c for c in C if all(mv(c,A[h])==c for h in S32)]
print("1. fixed by S4:",len(f4)," by S3xS2:",len(f32)," by both:",len(set(f4)&set(f32))," stabiliser orders of the S3xS2 ones:",[sum(mv(c,A[h])==c for h in G) for c in f32])
f=lambda x,y:sum(x[2*i]*y[2*i+1]+x[2*i+1]*y[2*i] for i in range(4))%2
s={C[0]};st=[C[0]]
while st:
    x=st.pop()
    for v in C:
        if f(x,v):
            y=tuple((a+b)%2 for a,b in zip(x,v))
            if y not in s:s.add(y);st.append(y)
print("2. orbit of one nonzero class under the symplectic group mod 2:",len(s),"of 255")
R=g['roots'];neg=lambda r:tuple(-c for c in r);idx={**{r:i for i,r in enumerate(R)},**{neg(r):i for i,r in enumerate(R)}}
tri={tuple(sorted((idx[a],idx[b],idx[tuple(x+y for x,y in zip(a,b))]))) for a in idx for b in idx if tuple(x+y for x,y in zip(a,b)) in idx}
ok=[p for p in itertools.product((0,1),repeat=6) if all((p[i]+p[j]+p[k])%2==0 for i,j,k in tri)]
print("3. triangle types",len(tri),"; patterns with every triangle even:",len(ok),"; exchanging directions in them:",sorted(Counter(map(sum,ok)).items()))
