"""N23 route 3: the centre projection (conditional expectation onto the centre). SHADOW ONLY.

At colour k the word acts on V_k^(x)n = (+)_J V_J (x) M_J. Averaging over conjugation, the limit
of the class sum, is the trace-preserving conditional expectation onto the centre of the
centraliser algebra:  E_Z(W) = (+)_J (t_J/d_J) 1_{M_J},  t_J = tr_{M_J} rho(W), d_J = dim M_J.
E_Z is unique (given the Markov trace) and E_Z(y W y^-1) = E_Z(W) for every y, so the chart
    x_k^Z = J_k(W)^2 / ([k+1]^n J_k(E_Z(W)^+ E_Z(W))),  J_k(E_Z^+ E_Z) = Sum_J [J+1] t_J^2/d_J,
is a conjugacy invariant with no presentation and no weighting choice. rho(sigma_g) is symmetric in
the fusion basis (orthogonal 6j matrices), so t_J(W^+) = t_J(W). Cauchy-Schwarz over channels with
Sum_J [J+1] d_J = [k+1]^n gives x^Z <= 1; and x^Z >= x^herm(W) since ||W_J||_F^2 >= t_J^2/d_J.
Run from computations/: python3 -I probes/meson_electron/n23_centre_projection_probe.py [K]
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
q = load_q_50dps()[0]; E.set_q(mp.nstr(q, 90)); H = E.Q() - 1/E.Q()
X = F2C.X
def to_mp(a): return mp.mpf(a.mid().str(60, radius=False))
br = lambda m: (q**m - q**-m)/(q - 1/q)
f = lambda x: slot_f_commring_mpf(x, q, 1/q, eps=mp.mpf(10)**-95)
tau = [br(k+1)/br(2)**k for k in range(K+1)]

def channel_traces(word, k, n):
    """{J: (d_J, A^n t_J)} with the J_hecke letter normalisation."""
    A, B = E.framing(k)
    letters = []
    for c, d, g in word:
        beta = arb(mp.nstr(d, 80)) / H * -1; alpha = 1 - beta
        letters.append((g, alpha * B, beta / B))
    out = {}
    for J, plist in E._paths(k, n).items():
        dJ = len(plist); t = E.qtrace.__wrapped__ if hasattr(E.qtrace, '__wrapped__') else None
        # trace on M_J alone: reuse qtrace on one block by dividing out [J+1] is not possible; recompute
        cols = None
        for g, cp, cm in letters:
            Lsp = E._sparse_pair(k, n, g)[J]; new = []
            for j in range(dJ):
                if cols is None:
                    from flint import arb_mat
                    v = arb_mat(dJ, 1)
                    for r, a, b in Lsp[j]: v[r, 0] = a * cp + b * cm
                else:
                    v = None
                    for r, a, b in Lsp[j]:
                        tt = cols[r] * (a * cp + b * cm); v = tt if v is None else v + tt
                new.append(v)
            cols = new
        tr = arb(dJ) if cols is None else sum((cols[i][i, 0] for i in range(dJ)), arb(0))
        out[J] = (dJ, to_mp(A ** n * tr))
    return out

pieces = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG,
          "bond.p": F2C.bond(0) + F2C.shifted(F2C.WP, 1),
          "bond.n": F2C.bond(0) + F2C.shifted(F2C.WN, 1),
          "bond.G": F2C.bond(0) + F2C.shifted(F2C.WG, 1)}
t0 = time.time(); MZ = {}; Mh = {}
for nm, w in pieces.items():
    sw = X.shift(w)[0]; n = X.strands(sw)
    cw = [(1, arb(mp.nstr(d, 80)), g) for c, d, g in sw]
    dag = [(1, arb(mp.nstr(d, 80)), g) for c, d, g in X.dag(sw) + sw]
    mz = mh = mp.mpf(0)
    for k in range(1, K+1):
        ch = channel_traces(sw, k, n)
        Jk = sum(br(J+1) * t for J, (d, t) in ch.items())
        Jchk = to_mp(E.J_hecke(cw, k, n, H))
        assert abs(Jk - Jchk) < mp.mpf(10)**-30 * (1 + abs(Jk)), (nm, k, Jk, Jchk)
        numZ = sum(br(J+1) * t**2 / d for J, (d, t) in ch.items())
        xZ = Jk**2 / (br(k+1)**n * numZ)
        xh = Jk**2 / (br(k+1)**n * to_mp(E.J_hecke(dag, k, n, H)))
        assert xh <= xZ * (1 + mp.mpf(10)**-30) and xZ <= 1 + mp.mpf(10)**-30
        mz += tau[k] * (f(xZ) - f(1)); mh += tau[k] * (f(xh) - f(1))
        print(f"{nm} k={k}: x_herm={mp.nstr(xh, 8)}  x_centre={mp.nstr(xZ, 8)}  [{time.time()-t0:.0f}s]", flush=True)
    MZ[nm] = mz; Mh[nm] = mh
    print(f"{nm}: M_herm={mp.nstr(mh, 10)}  M_centre={mp.nstr(mz, 10)}", flush=True)
for Y in ("p", "n", "G"):
    print(f"b({Y}) production(herm) {mp.nstr(Mh[Y] - Mh['bond.' + Y], 10)}   centre {mp.nstr(MZ[Y] - MZ['bond.' + Y], 10)}")
