"""Probe the SSS averaging (N23 backup) in three forms, at the G cell. SHADOW ONLY.

(a) mean of the mass:      M_a = (1/N) sum_y M(y)                (backup as recorded)
(b) mean of the fidelity:  x_k = (1/N) sum_y x_k(y), M_b = sum_k tau_k (f(x_k) - f(1))
(c) class sum in the Hecke algebra: Wbar = (1/N) sum_y y. J_k is a trace, so J_k(Wbar) = J_k(W);
    the herm numerator is J_k(Wbar^+ Wbar) = (1/N^2) sum_{y,z} J_k(y^+ z); Cauchy-Schwarz holds.
f has the divided-power expansion f(x) = sum_n (-1)^(n-1) x^n/(n [n]_q), so
(a) = sum_n c_n E[x^n] (all moments) while (b) keeps only the first moment; (a) - (b) is the
cumulant correction (kappa_2, kappa_3, ...), written through divided powers by the Hurwitz
moment-cumulant relation (qou_substrate.divided_power.hurwitz_moments_from_cumulants).
Run from computations/: python3 -I probes/meson_electron/n23_sss_average_forms_probe.py [K]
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
def conv(w, m): return [(1, arb(mp.nstr(d, 80)), g - m) for c, d, g in w]
def to_mp(a): return mp.mpf(a.mid().str(60, radius=False))
br = lambda m: (q**m - q**-m)/(q - 1/q)
f = lambda x: slot_f_commring_mpf(x, q, 1/q, eps=mp.mpf(10)**-95)
tau = [br(k+1)/br(2)**k for k in range(K+1)]
G = [(0, 1), (1, -1)]*3
pieces = {"G": (G, 3), "bond.G": (G + [(1, 1), (2, -1)]*3, 4)}
def J(w, k, n): return to_mp(E.J_hecke(conv(w, 0), k, n, H))
res = {}; t0 = time.time()
for nm, (w, n) in pieces.items():
    S = [hecke(GS.to_word_short(y, n)) for y in GS.sss(GS.from_word(w, n), n)]; N = len(S)
    Ma = Mb = Mc = mp.mpf(0)
    for k in range(1, K+1):
        a = J(S[0], k, n)                                     # J_k is a class function
        xs = [a**2/(br(k+1)**n*J(X.dag(y) + y, k, n)) for y in S]
        Ma += tau[k]*sum(f(x) - f(1) for x in xs)/N
        xb = sum(xs)/N; Mb += tau[k]*(f(xb) - f(1))
        num = sum(J(X.dag(y) + z, k, n) for y in S for z in S)/N**2
        xc = a**2/(br(k+1)**n*num); Mc += tau[k]*(f(xc) - f(1))
        print(f"{nm} k={k}: x spread [{mp.nstr(min(xs),8)}, {mp.nstr(max(xs),8)}]  mean x {mp.nstr(xb,8)}  class-sum x {mp.nstr(xc,8)}  [{time.time()-t0:.0f}s]", flush=True)
    res[nm] = (Ma, Mb, Mc)
    print(nm, "M (a) mean-of-mass", mp.nstr(Ma, 10), " (b) mean-of-fidelity", mp.nstr(Mb, 10), " (c) Hecke class sum", mp.nstr(Mc, 10), flush=True)
for i, lab in enumerate(("(a) mean of mass", "(b) mean of fidelity", "(c) Hecke class sum")):
    print("b(G)", lab, mp.nstr(res['G'][i] - res['bond.G'][i], 10))
print("b(G) production 0.1608843586 (K=6)")
