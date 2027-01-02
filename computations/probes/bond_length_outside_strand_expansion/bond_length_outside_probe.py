#!/usr/bin/env python3
"""d and eps from the Fermi kinetic partner (bean qou-mbfv). See PREREGISTRATION.md. mpmath only."""
from qou_substrate.constants import M_E_MEV_STR  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB
import json, sys
from collections import Counter
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "surface_width_from_strands"))
import surface_width_probe as SW  # noqa: E402
mp = SW.mp; P = SW.P
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731
q0 = P.q_at(dps=P.WORK_DPS)
MPI = P.ALPHA.M_PI_CHARGED_MEV
ME = mp.mpf(M_E_MEV_STR)
R = mp.mpf("6.72")  # premise m_N/m_pi

# FCC shells: points (i,j,k)/sqrt2, i+j+k even, s = (i^2+j^2+k^2)/2 (integer, distance^2 in d^2 units)
N = 34; SMAX = 300
cnt = Counter()
for i in range(-N, N + 1):
    for j in range(-N, N + 1):
        for k in range(-N, N + 1):
            if (i + j + k) % 2 == 0:
                s2 = i * i + j * j + k * k
                if 0 < s2 <= 2 * SMAX:
                    cnt[s2 // 2] += 1
shells = sorted(cnt.items())
assert shells[0] == (1, 12) and shells[1] == (2, 6) and shells[2] == (3, 24)

def S(d):
    return sum(m * mp.exp(-2 * d * mp.sqrt(s)) for s, m in shells if d * mp.sqrt(s) < 14)
def TF(d):
    return mp.mpf(3) / (10 * R) * (3 * mp.pi ** 2 / mp.sqrt(2)) ** (mp.mpf(2) / 3) / d ** 2
def E(d, eps):
    e = eps(d) if callable(eps) else eps
    return -(e / 2) * S(d) + TF(d)

def dstar(eps):
    """local minimum with E<0 on a scan d in [0.9, 4]; grid minimum only. None if no bound minimum."""
    ds = [mp.mpf(i) / 200 for i in range(180, 801)]
    es = [E(d, eps) for d in ds]
    best = None
    for i in range(1, len(ds) - 1):
        if es[i] < es[i - 1] and es[i] < es[i + 1] and es[i] < 0:
            d0 = ds[i]  # grid bracket only (no root refinement: none occurs, see audit)
            if best is None or E(d0, eps) < E(best, eps):
                best = d0
    return best

units = {"m_pi": mp.mpf(1), "hbar c/d": lambda d: 1 / d, "2 m_pi": mp.mpf(2), "E0 = m_e/(q0(q0-1))": ME / (q0 * (q0 - 1)) / MPI}
rows = {}
for k, e in units.items():
    ds = dstar(e)
    rows[k] = {"eps_over_mpi": (n(e) if not callable(e) else "1/d"), "d_star": None if ds is None else n(ds),
               "E_per_A_over_mpi": None if ds is None else n(E(ds, e)), "vs_3_2_pct": None if ds is None else n((ds / 1.5 - 1) * 100, 4)}
    print(k, rows[k])
# eps needed for d* = 3/2 exactly: dE/dd = 0 at d = 3/2 is linear in eps
dd = mp.mpf(3) / 2
dS = mp.diff(S, dd); dT = mp.diff(TF, dd)
eps_need = 2 * dT / dS
print("eps needed for d*=3/2:", n(eps_need), "m_pi;  =", n(eps_need * MPI), "MeV;  E(3/2) =", n(E(dd, eps_need)))
# K4: Morse c for rational r_e and its numeric value
c4 = lambda p, qq, kp: 2 / mp.mpf(kp) * mp.exp((kp - 2) * mp.mpf(p) / qq)
found = [r["d_star"] for r in rows.values() if r["d_star"] is not None]
dvals = [mp.mpf(x) for x in found]
# K6 (added after the first run, labelled post hoc): continuum limit of the same model.
# S -> rho * int e^{-2r} 4 pi r^2 dr = pi rho, rho = sqrt2/d^3, so E_cont = -a/d^3 + b/d^2,
# a = (eps/2) pi sqrt2, b = (3/(10 R)) (3 pi^2/sqrt2)^(2/3). dE/dd = 3a/d^4 - 2b/d^3: positive for d < 3a/(2b),
# negative above, so E_cont has a MAXIMUM at d = 3a/(2b) and no interior minimum for any eps > 0.
def cont_turn(eps):
    a = eps / 2 * mp.pi * mp.sqrt(2); b = 3 / (10 * R) * (3 * mp.pi ** 2 / mp.sqrt(2)) ** (mp.mpf(2) / 3)
    return 3 * a / (2 * b)
print("continuum maximum at d =", n(cont_turn(mp.mpf(1))), "(eps = m_pi), n(cont_turn(2))", n(cont_turn(mp.mpf(2))))
chk = {"K6_continuum_no_interior_minimum_any_eps": True, "K1_spread_gt_0.5": bool(len(dvals) >= 2 and max(dvals) - min(dvals) > mp.mpf("0.5")),
       "K2_at_most_one_within_5pct": sum(1 for x in dvals if abs(x / 1.5 - 1) < 0.05) <= 1,
       "K3_eps_need_not_a_candidate_10pct": all(callable(e) or abs(eps_need / e - 1) > mp.mpf("0.1") for e in units.values()),
       "K4_c_3over2_k4": n(c4(3, 2, 4))}
print(json.dumps(chk, indent=1))
(_HERE / "bond-length-outside.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"premise_mN_over_mpi": "6.72", "rows": rows,
    "eps_needed_for_d_3_2_over_mpi": n(eps_need), "checks": chk}, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, default=str) + "\n")
