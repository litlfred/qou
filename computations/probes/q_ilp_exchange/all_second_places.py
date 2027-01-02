# Two cores (s0 s1^-1)^3 side by side. Every way to insert two crossings of strands of different nucleons (owners are
# carried along the word, so the second may sit at any place). Exact rationals. Up to rotation the first is at places 3, 4.
import itertools,collections,os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from inserted_crossings import A,B,Rep,ctype,perm,trM
from flint import fmpq
Q=[fmpq(101,100),fmpq(111,100)]; R=[Rep(q) for q in Q]; c=collections.Counter(); tr=collections.defaultdict(list)
for ra,rb,x,y,i,s,t in itertools.product(range(2),range(2),range(7),range(7),range(5),(1,-1),(1,-1)):
    AA=(A*2)[ra:ra+6]; BB=(B*2)[rb:rb+6]
    parts=(((2,s),),tuple(AA[:x]),tuple(BB[:y]),((i,t),),tuple(AA[x:]),tuple(BB[y:]))
    h=[0,0,0,1,1,1]
    for j,_ in sum(parts[:3],()): h[j],h[j+1]=h[j+1],h[j]
    if h[i]==h[i+1]: continue
    cs=[r.chars(parts) for r in R]
    k=(ctype(perm(sum(parts,()))),tuple(min(ch)>=0 for ch in cs)); c[k]+=1
    v=trM(cs[1],Q[1]); tr[k].append(int(v.p)/int(v.q))
for k in sorted(c,key=str): print(k,c[k],round(min(tr[k]),4),round(max(tr[k]),4))
