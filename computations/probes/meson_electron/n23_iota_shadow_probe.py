"""N23 shadow: the bar-anti-involution chart R^iota on the G-cell production pieces, all colours.

G-cell pieces (beta_Bor and the bond piece V(0)^3 + shifted beta_Bor) are pure braids, so
iota(W) W = 1 and R^iota_k = [k+1]^(2n) / J_k(W)^2 (writhe 0, no framing term). Compared with
the production herm chart R^_k = [k+1]^n J_k(W^+ W)/J_k(W)^2. Fusion engine (arb balls) as in
computations/mtower_colour_fidelity.py; q0 from the production pin. SHADOW ONLY: nothing scored.
Run from computations/: python3 -I probes/meson_electron/n23_iota_shadow_probe.py [K]
"""
import sys, time
sys.argv=['x']
from pathlib import Path
R=Path('/home/claude/qou/computations')
for p in [R, R/'substrate', R/'qbeta', R/'probes'/'mtower', R.parent/'tools'/'qou-substrate'/'python']:
    sys.path.insert(0,str(p))
import mpmath as mp
import f2c_gg_bond_links_probe as F2C
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(90, mp.mp.dps))
import mtower_fusion_engine as E
from flint import arb
from _li_2_q_util import load_q_50dps
q=load_q_50dps()[0]; E.set_q(mp.nstr(q,90)); H=E.Q()-1/E.Q()
X=F2C.X
def conv(w): return [(1, arb(mp.nstr(d,80)), g) for c,d,g in X.shift(w)[0]]
def to_mp(a): return mp.mpf(a.mid().str(60, radius=False))
pieces={"G":F2C.WG,"bond.G":F2C.bond(0)+F2C.shifted(F2C.WG,1)}
K=int(sys.argv[1]) if len(sys.argv)>1 else 6
br=lambda m:(q**m-q**-m)/(q-1/q)
t0=time.time()
for nm,w in pieces.items():
    n=X.strands(X.shift(w)[0]); cw=conv(w); dag=conv(X.dag(w)+w)
    for k in range(1,K+1):
        a=to_mp(E.J_hecke(cw,k,n,H)); b=to_mp(E.J_hecke(dag,k,n,H))
        Rh=br(k+1)**n*b/a**2; Ri=br(k+1)**(2*n)/a**2
        print(f"{nm} k={k}: R_herm={mp.nstr(Rh,10)}  R_iota={mp.nstr(Ri,10)}  x_iota={mp.nstr(1/Ri,10)}  [{time.time()-t0:.0f}s]",flush=True)
from _divided_power_commring import slot_f_commring_mpf
qi=1/q
f=lambda x: slot_f_commring_mpf(x,q,qi,eps=mp.mpf(10)**-95)
tau=[br(k+1)/br(2)**k for k in range(K+1)]
M={}
for nm,w in pieces.items():
    n=X.strands(X.shift(w)[0]); cw=conv(w); dag=conv(X.dag(w)+w)
    Mh=Mi=mp.mpf(0)
    for k in range(1,K+1):
        a=to_mp(E.J_hecke(cw,k,n,H)); b=to_mp(E.J_hecke(dag,k,n,H))
        Mh+=tau[k]*(f(a**2/(br(k+1)**n*b))-f(1)); Mi+=tau[k]*(f(a**2/br(k+1)**(2*n))-f(1))
    M[nm]=(Mh,Mi); print(nm,"M_herm",mp.nstr(Mh,10),"M_iota",mp.nstr(Mi,10))
print("b(G) herm",mp.nstr(M['G'][0]-M['bond.G'][0],10)," iota",mp.nstr(M['G'][1]-M['bond.G'][1],10))
