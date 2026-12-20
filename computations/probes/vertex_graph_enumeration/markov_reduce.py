import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import itertools, json
from vg_enumerate import perms, rmul, ctype, length  # reuses exact helpers
def types(n):
    t=set()
    for p in perms(n):
        for i in range(n-1):
            q=rmul(p,i); t.add((ctype(p),ctype(q),length(q)>length(p)))
    return t
def stab(t):  # Markov II: add a fixed point (part 1) to both cycle types
    return (tuple(sorted(t[0]+(1,),reverse=True)),tuple(sorted(t[1]+(1,),reverse=True)),t[2])
out={}
prev=None
for n in range(2,8):
    T=types(n)
    inherited=set(stab(t) for t in prev) if prev else set()
    new=T-inherited
    # Markov-II-new vertex types with no fixed point on either side are the genuinely new ones
    out[n]=dict(types=len(T),inherited_from_n_minus_1=len(T&inherited),new=len(new),
                new_list=sorted([[list(a),list(b),d] for a,b,d in new]))
    prev=T
    nrows2=n//2+1  # partitions of n with at most 2 parts (TL / convention-D truncation, Wedderburn blocks)
    out[n]['TL_blocks_le2_parts']=nrows2
print(json.dumps({k:{kk:vv for kk,vv in v.items() if kk!='new_list'} for k,v in out.items()},indent=1))
json.dump(out,open('markov_reduce_results.json','w'))
