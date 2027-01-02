"""Exact Y-Delta test in Kauffman-bracket / Potts (Tait) form, scope (a), nothing wired.
Crossing weights (sigma = q - e, delta = q+1/q, Q = delta^2): v(s)=-delta/q, v(s^-1)=-delta*q.
Checks, symbolically in q (sympy, exact) then at q0 (mpf):
 1. all 5 boundary patterns: star(p) == W * triangle(p) for the 8 handedness patterns; which close?
 2. the scalar W and the triangle weights, as crossing weights.
 3. relation of W to z_D = q^3/(q^2+1)."""
import sympy as sp, itertools, json, sys
from pathlib import Path
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import mpmath as mp
set_compute_dps(60)
q=sp.symbols('q'); d=q+1/q; Q=d**2
v={1:-d/q,-1:-d*q}
def star_pat(x,p):
    labs=set(p); tot=0
    for l in labs:
        t=1
        for i in range(3):
            if p[i]==l: t*=(1+x[i])
        tot+=t
    return tot+(Q-len(labs))
def tri_pat(y,p):
    r=1
    if p[0]==p[1]: r*=(1+y[0])
    if p[0]==p[2]: r*=(1+y[1])
    if p[1]==p[2]: r*=(1+y[2])
    return r
pats=[(0,1,2),(0,0,1),(0,1,0),(1,0,0),(0,0,0)]
out={}
for pat in itertools.product([1,-1],repeat=3):
    x=[v[e] for e in pat]; W=sp.cancel(Q+sum(x))
    y=[sp.cancel(x[i]*x[j]/W) for i,j in ((0,1),(0,2),(1,2))]
    resid=[sp.simplify(star_pat(x,p)-W*tri_pat(y,p)) for p in pats]
    ok=all(r==0 for r in resid)
    cls=[]
    for t in y:
        cls.append('s' if sp.simplify(t-v[1])==0 else 's-1' if sp.simplify(t-v[-1])==0 else 'other')
    out[str(pat)]=dict(closes=ok,W=str(sp.factor(W)),triangle_letters=cls,
                       W_is=('sigma' if sp.simplify(W-v[1])==0 else 'sigma^-1' if sp.simplify(W-v[-1])==0 else 'other'),
                       residual_all_equal_pattern=str(sp.factor(resid[4])))
    print(pat,out[str(pat)],flush=True)
# numerics at q0 with mpf
sys.path[:0]=[str(Path(__file__).resolve().parents[2])]
from qou_substrate.constants import q_at
q0=q_at(60); d0=q0+1/q0; zD=q0**3/(q0**2+1)
W0=-d0/q0   # = v(sigma)
rep=dict(q0=mp.nstr(q0,25),zD=mp.nstr(zD,25),W=mp.nstr(W0,25),
         W_times_zD=mp.nstr(W0*zD,25),q0_again=mp.nstr(-W0*zD,25),
         delta=mp.nstr(d0,25),zD_times_delta_over_q=mp.nstr(zD*d0/q0,25))
print(rep); out['q0']=rep
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy+mpmath", q0_anchor="proton")
_awj(Path(__file__).parent/"yd-exact.witness.json", _payload, indent=1)
