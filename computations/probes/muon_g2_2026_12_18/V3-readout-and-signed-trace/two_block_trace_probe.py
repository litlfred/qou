import sympy as sp
q=sp.symbols('q',positive=True)
br=lambda n: sp.simplify((q**n-q**-n)/(q-1/q))
d=-br(2)
# two-block traces on TL_3: t = w3*chi_{3/2} (dim 1, cups 0) + w1*chi_{1/2} (dim 2, each cup trace d)
def C(w3,w1): return sp.simplify(-d*(w1*d)/(w3+2*w1))
cands={
 'Markov / Kauffman qdims (-[4], -[2])':(-br(4),-br(2)),
 'unsigned qdims ([4],[2])':(br(4),br(2)),
 'super: flip spin-1/2 ([4],-[2])':(br(4),-br(2)),
 'super: flip spin-3/2 (-[4],[2])':(-br(4),br(2)),
 'plain dims (1,1)':(1,1),
 'super plain (1,-1)':(1,-1),
 'spin-1/2 block only (0,1)':(0,1),
}
for k,(a,b) in cands.items():
    c=C(a,b); 
    try: c1=sp.limit(c,q,1)
    except Exception as e: c1='?'
    print(f'{k:40s} C = {sp.factor(c)}   q->1: {c1}')
print('per-cup readout t(first V)/t(e) = -d =',sp.factor(-d),' q->1:',(-d).subs(q,1))
