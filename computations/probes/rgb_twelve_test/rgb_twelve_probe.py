#!/usr/bin/env python3
"""RGB colour-sector test of the 12 in m_p = 2(m_mu F_Bor - 6 m_e).

Preregistration: docs/audits/2026-12-06-rgb-colour-sector-twelve.md (commit 148c04b57ea).
Scope (a). mpmath only, `with mp.workdps(N):`, no root finder, no quadrature; every
quantity is a closed form. CODATA 2022 enters only as the labelled target inputs.
"""
import sys
from fractions import Fraction as Fr
from itertools import permutations
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
import _path_bridge  # noqa: F401,E402
from q_parameter import (vol_4_1_at, MASS_RATIO_MU_E_STR, MASS_RATIO_MU_E_ERR,  # noqa: E402
                         MASS_RATIO_P_E_STR, MASS_RATIO_P_E_ERR, q_at)

DPS = 60


def qi(q, n):
    return (q**n - q**(-n)) / (q - 1/q)


def fbor(q):
    h = q - 1/q
    tr = (4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)
    return abs(tr) * qi(q, 3) * qi(q, 2) / q**3


def mmu(q, vol):                      # m_mu/m_e from the muon formula
    return vol / (1 - 1/q)**2


def X(q, vol, rp):                    # (2 m_mu F - m_p)/m_e
    return 2*mmu(q, vol)*fbor(q) - rp


def qmu(R, vol):
    return 1 / (1 - mp.sqrt(vol/R))


def geometry():
    out = {}
    e = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    v = [tuple(Fr(c) - Fr(1, 3) for c in ei) for ei in e]
    dot = lambda a, b: sum(x*y for x, y in zip(a, b))
    n2 = dot(v[0], v[0])
    out["G1_equal_norms"] = all(dot(x, x) == n2 for x in v)
    out["G1_dot_over_norm2"] = str(dot(v[0], v[1]) / n2)       # -1/2 => 120 degrees
    out["G1_sum_zero"] = all(sum(x[i] for x in v) == 0 for i in range(3))
    perms = list(permutations(range(3)))
    act = lambda p, w: tuple(w[p[i]] for i in range(3))
    wt3 = set(v)
    out["G2_3_orbit_size"] = len({act(p, v[0]) for p in perms})
    out["G2_3_closed"] = all(act(p, w) in wt3 for p in perms for w in wt3)
    roots = {tuple(a - b for a, b in zip(x, y)) for x in v for y in v if x != y}
    r0 = next(iter(roots))
    out["G2_roots"] = len(roots)
    out["G2_root_orbit_size"] = len({act(p, r0) for p in perms})
    wts = [tuple(a - b for a, b in zip(x, y)) for x in v for y in v]   # weights of 3 x 3bar
    zero = (Fr(0),)*3
    out["G2_3x3bar_zero_mult"] = sum(1 for w in wts if w == zero)
    out["G2_adjoint_zero_mult"] = out["G2_3x3bar_zero_mult"] - 1
    out["G2_3x3bar_total"] = len(wts)
    out["G3_orders"] = {"2*|S3|": 2*6, "4*|Z3|": 4*3, "|A4|=|V4|*3": 4*3}
    return out


def main():
    mp.mp.prec  # read only; precision is set only via workdps below
    with mp.workdps(DPS):
        vol = vol_4_1_at(DPS)
        R = mp.mpf(MASS_RATIO_MU_E_STR)
        sR = mp.mpf(str(MASS_RATIO_MU_E_ERR))
        rp = mp.mpf(MASS_RATIO_P_E_STR)
        srp = mp.mpf(str(MASS_RATIO_P_E_ERR))
        q_m = qmu(R, vol)
        q_p = q_at(DPS)
        Xm = X(q_m, vol, rp)
        Xp = X(q_p, vol, rp)
        # sigma_X: R-term via q_mu(R +- sR) (closed form), plus the m_p/m_e term
        sX_R = abs(X(qmu(R + sR, vol), vol, rp) - X(qmu(R - sR, vol), vol, rp)) / 2
        sX = mp.sqrt(sX_R**2 + srp**2)
        h = q_m - 1/q_m
        hb2 = (1 - 1/q_m)**2
        t3 = qi(q_m, 3)
        t4 = qi(q_m, 4)
        t2 = qi(q_m, 2)
        fact3 = t3*t2
        cands = {
            "N1..N7 integers (all = 12)": mp.mpf(12),
            "Q1 4[3]": 4*t3,
            "Q2 3[4]": 3*t4,
            "Q3 2[3]!": 2*fact3,
            "Q4 2[3]+([3]^2-[3])": 2*t3 + (t3**2 - t3),
            "Q5 [3]^2+[3]": t3**2 + t3,
            "Q6 ([3]^2-1)+[3]+1": (t3**2 - 1) + t3 + 1,
            "Q7 ([3]^2-1)+4": (t3**2 - 1) + 4,
            "Q9 12*3/[3]": 12*3/t3,
            "Q10 12*[3]/3": 12*t3/3,
        }
        rows = []
        for name, c in cands.items():
            d = c - Xm
            rows.append({"cand": name, "value": mp.nstr(c, 14), "minus_X": mp.nstr(d, 6),
                         "in_sigma": mp.nstr(d/sX, 6), "hit_2sigma": bool(abs(d) <= 2*sX),
                         "sign_below_12": bool(c < 12)})
        sizes = {"deficit_rel": mp.nstr((12 - Xm)/12, 8), "h^2": mp.nstr(h**2, 6),
                 "hbar_q^2": mp.nstr(hb2, 6),
                 "q_p/q_m - 1": mp.nstr(q_p/q_m - 1, 6)}
        res = {"q_mu": mp.nstr(q_m, 20), "q_p": mp.nstr(q_p, 20),
               "X(q_p)": mp.nstr(Xp, 14), "X(q_mu)": mp.nstr(Xm, 14),
               "deficit_12_minus_X": mp.nstr(12 - Xm, 10), "sigma_X": mp.nstr(sX, 6),
               "sigma_X_from_R": mp.nstr(sX_R, 6), "sigma_X_from_mp": mp.nstr(srp, 6),
               "owner_value": "11.99955224", "geometry": geometry(), "cands": rows,
               "sizes": sizes}
    import json
    (HERE / "rgb_twelve_probe.out.json").write_text(json.dumps(res, indent=1, default=str))
    print(json.dumps(res, indent=1, default=str))


main()
