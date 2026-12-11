"""N23 route 2: the herm chart over the Elrifai-Morton super summit set of each G-cell piece.

The production chart R^_k = [k+1]^n J_k(W^+ W)/J_k(W)^2 depends on the word's conjugacy
representative (W^+ = reversal). SSS(W) is a finite conjugacy invariant, so the SSS average of
M(W') is a conjugation-invariant chart. Compare it with production (W itself). Fusion engine
(arb balls), q0 from the production pin. SHADOW ONLY: nothing scored.
Run from computations/: python3 -I probes/meson_electron/n23_sss_probe.py [K]
"""
import sys, time
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
sys.argv = ['x']
from pathlib import Path
R = Path(__file__).resolve().parents[2]
for p in [R, R/'substrate', R/'qbeta', R/'probes'/'mtower', R/'probes'/'meson_electron', R.parent/'tools'/'qou-substrate'/'python']:
    sys.path.insert(0, str(p))
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import f2c_gg_bond_links_probe as F2C
set_compute_dps(90)
import mtower_fusion_engine as E
from flint import arb
from _li_2_q_util import load_q_50dps
from _divided_power_commring import slot_f_commring_mpf
import garside_sss as GS
q = load_q_50dps()[0]; E.set_q(mp.nstr(q, 90)); H = E.Q() - 1/E.Q()
X = F2C.X
def hecke(w): return [F2C.SIG(i) if e > 0 else F2C.SINV(i) for i, e in w]
def conv(w): return [(1, arb(mp.nstr(d, 80)), g) for c, d, g in X.shift(w)[0]]
def to_mp(a): return mp.mpf(a.mid().str(60, radius=False))
br = lambda m: (q**m - q**-m)/(q - 1/q)
f = lambda x: slot_f_commring_mpf(x, q, 1/q, eps=mp.mpf(10)**-95)
tau = [br(k+1)/br(2)**k for k in range(K+1)]
G = [(0, 1), (1, -1)]*3
pieces = {"G": (G, 3), "bond.G": (G + [(1, 1), (2, -1)]*3, 4)}
t0 = time.time(); out = {}
def M_of(w, n):
    hw = hecke(w); cw = conv(hw); dag = conv(X.dag(hw) + hw); m = mp.mpf(0); xs = []
    for k in range(1, K+1):
        a = to_mp(E.J_hecke(cw, k, n, H)); b = to_mp(E.J_hecke(dag, k, n, H))
        x = a**2/(br(k+1)**n*b); xs.append(x); m += tau[k]*(f(x) - f(1))
    return m, xs
for nm, (w, n) in pieces.items():
    prod, _ = M_of(w, n)
    S = GS.sss(GS.from_word(w, n), n); Ms = []
    for y in S:
        m, xs = M_of(GS.to_word_short(y, n), n); Ms.append(m)
        print(f"{nm} SSS rep {GS.to_word_short(y, n)}: M={mp.nstr(m, 12)} x_k={[mp.nstr(v, 6) for v in xs]} [{time.time()-t0:.0f}s]", flush=True)
    avg = sum(Ms)/len(Ms)
    out[nm] = (prod, avg, min(Ms), max(Ms))
    print(f"{nm}: production M={mp.nstr(prod, 12)}  SSS avg={mp.nstr(avg, 12)}  range [{mp.nstr(min(Ms), 8)}, {mp.nstr(max(Ms), 8)}]  |SSS|={len(S)}", flush=True)
print("b(G) production", mp.nstr(out['G'][0] - out['bond.G'][0], 10), " SSS avg", mp.nstr(out['G'][1] - out['bond.G'][1], 10))
