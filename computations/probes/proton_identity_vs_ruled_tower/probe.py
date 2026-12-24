#!/usr/bin/env python3
"""Proton identity vs the ruled mass-tower bound. Preregistration: PREREGISTRATION.md (this folder).

Scope (b) diagnostic: the bound is the Lean theorem QOU.MassTheory.MTower.ProtonTowerBound.mass_ratio_le;
this script only evaluates both sides. mpmath 60 dps, closed forms, no fit. Nothing measured enters
except q0, the proton pin, read from q_parameter (the calibration point itself).
"""
import sys
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
import _path_bridge  # noqa: F401,E402
from q_parameter import vol_4_1_at, q_at  # noqa: E402

DPS = 60


def qi(q, n):
    return (q**n - q**(-n)) / (q - 1/q)


def fbor(q):                                   # as in probes/rgb_twelve_test/rgb_twelve_probe.py
    h = q - 1/q
    tr = (4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)
    return abs(tr) * qi(q, 3) * qi(q, 2) / q**3


def identity(q, vol):                          # m_p/m_e from the proton identity
    return 2 * vol / (1 - 1/q)**2 * fbor(q) - 12


def f_unit(q):                                 # U = m_e / f_U
    return q**2 * (q**2 - 1) / (q**4 + 1)


def f_one(q):
    """f(1) = h Σ_m ln(1 + q^-(2m+1)), by the production Lean-backed slot evaluator
    (one divided-power series, certified tail; `_divided_power_commring.slot_f_commring_mpf`)."""
    from _divided_power_commring import slot_f_commring_mpf
    return slot_f_commring_mpf(mp.mpf(1), q, 1 / q, eps=mp.mpf(10) ** -(mp.mp.dps + 5))


def ratio(q, vol, sharp=True):
    bound = qi(q, 2)**2 - 1
    if sharp:
        bound *= f_one(q)
    return identity(q, vol) * f_unit(q) / bound


def main():
    with mp.workdps(DPS):
        vol = vol_4_1_at(DPS)
        q0 = q_at(DPS)
        print("q0", mp.nstr(q0, 30))
        print("identity m_p/m_e at q0", mp.nstr(identity(q0, vol), 20))
        print("identity in units U", mp.nstr(identity(q0, vol) * f_unit(q0), 20))
        print("f(1) at q0", mp.nstr(f_one(q0), 20), " [2]^2-1", mp.nstr(qi(q0, 2)**2 - 1, 20))
        print("R(q0) vs f(1)([2]^2-1):", mp.nstr(ratio(q0, vol), 12))
        print("R(q0) vs [2]^2-1 (C<=1):", mp.nstr(ratio(q0, vol, False), 12))
        mu = vol / (1 - 1/q0)**2
        print("T1c muon: Vol/hbar^2 =", mp.nstr(mu, 15), " in U:", mp.nstr(mu * f_unit(q0), 12),
              " R_mu =", mp.nstr(mu * f_unit(q0) / (f_one(q0) * (qi(q0, 2)**2 - 1)), 12))
        best = None
        for i in range(1, 601):
            q = 1 + mp.mpf(i) / 200            # q in (1, 4]
            r = ratio(q, vol, False)
            if best is None or r < best[1]:
                best = (q, r)
        print("grid min of R (C<=1) on (1,4]:", mp.nstr(best[1], 12), "at q =", mp.nstr(best[0], 6))
        for q in (mp.mpf('1.01'), mp.mpf('1.5'), mp.mpf(2), mp.mpf(3), mp.mpf(4)):
            print("  q", q, "R", mp.nstr(ratio(q, vol, False), 8))




def window():
    """Where |R| <= 1 (C <= 1): a grid of step 1e-4 on [1.5, 1.9]. Also the grid cell where
    tr_M(beta_Bor) changes sign (the identity is -12 there)."""
    with mp.workdps(30):
        vol = vol_4_1_at(30)
        inside, runs, prev, zero_cell = False, [], None, None
        for i in range(15000, 19001):
            q = mp.mpf(i) / 10000
            h = q - 1/q
            tr = (4 + h**2 - 3*h**4 - h**6) / (h**2 + 4)
            if prev is not None and prev * tr <= 0:
                zero_cell = (q - mp.mpf(1) / 10000, q)
            prev = tr
            ok = abs(ratio(q, vol, False)) <= 1
            if ok and not inside:
                runs.append([q, q])
            if ok:
                runs[-1][1] = q
            inside = ok
        print("tr_M(beta_Bor) changes sign in q in [", mp.nstr(zero_cell[0], 6), ",", mp.nstr(zero_cell[1], 6), "]")
        for a, b in runs:
            print("|R| <= 1 on q in [", mp.nstr(a, 6), ",", mp.nstr(b, 6), "] (grid)")

if __name__ == "__main__":
    main()
    window()
