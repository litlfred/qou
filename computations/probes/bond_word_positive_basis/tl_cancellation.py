"""tl_cancellation.py — sign cancellation of tau(xK) in the Temperley–Lieb diagram basis (exact Z[q,1/q] coefficients).

Expands x K (x = V(0)^3 per nucleon, K a bond word) in the TL diagram basis with tl_engine, evaluates each
coefficient times tr(D) = [2]^(loops - N) at q0, and prints the positive and negative parts relative to the
total. Usage: tl_cancellation.py A CHECKPOINT. Nothing fitted; AME not read.
"""
import sys, json, time, os, mpmath as mp
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE); A=int(sys.argv[1]); f=sys.argv[2]; sys.argv=['x','1',str(A)]
sys.path.insert(0, os.path.join(HERE, '..', 'binding_ceiling_q0'))
import binding_ceiling_q0_probe as b
import tl_engine as t
Q=b.Q; N=3*A; d=Q+1/Q
x=[(s+3*a,i) for a in range(A) for (s,i) in t.V(0)*3]
t0=time.time()
X=t.word_element(x,N)
trx=sum(t.peval(c,Q)*d**t.trace_exponent(D,N) for D,c in X.items())
print("x: diagrams",len(X),"neg coefs",sum(t.peval(c,Q)<0 for c in X.values()), time.time()-t0)
for l in open(f):
    r=json.loads(l)
    if not r['pass_q0']: continue
    Y=X
    for s in r['gens']:
        for (g,i) in t.V(s): Y=t.elt_mul_letter(Y,g,i,N)
    pos=neg=0
    for D,c in Y.items():
        v=t.peval(c,Q)*d**t.trace_exponent(D,N)
        if v>0: pos+=v
        else: neg+=v
    tot=pos+neg
    print(r['word'], r.get('merges'), len(Y), 'r=',mp.nstr(tot/trx,10), 'pos/tot',mp.nstr(pos/tot,6),'neg/tot',mp.nstr(neg/tot,6), round(time.time()-t0))
