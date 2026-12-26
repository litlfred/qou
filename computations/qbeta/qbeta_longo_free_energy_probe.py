"""Q_beta: Longo's sector free energy F = T log(d_final/d_initial) as the release rule.

Preregistration: docs/audits/2026-12-04-qbeta-longo-free-energy-preregistration.md (issue #11183).
Literature: Longo, CMP 186 (1997), gr-qc/9605073, eqs. (0.4)-(0.5).

Release Q = T * ln(D_L / D_Omega), with quantum (statistical) dimensions d(V_j) = [2j+1]_q.
Readings D1 ([2]^2), D2 ([3]), D3 (1), controls D1^2, D2^2 (index d^2 instead of d).
Temperatures T: m_e, ruled unit m_e/(-ln tau_e), order-zero E0 = m_e/(q(q-1)).
Y1 (exact, sympy): Longo's dimension-weighted state on V^{x3} is the convention-D Markov trace.
CODATA masses enter only as comparison targets. Probe only: writes no witness.
"""
import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
for _p in (_HERE.parents[1], _HERE.parents[2] / "tools" / "qou-substrate" / "python"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402

with mp.workdps(max(50, mp.dps)):
    checks = []

    # ---- Y1: dimension-weighted state on V^{x3} = convention-D weights --------------------
    qs = sp.symbols("q", positive=True)


    def qint_s(n):
        return (qs**n - qs**-n) / (qs - 1 / qs)


    # V^{x3} = V_{3/2} + 2 V_{1/2}; Hecke blocks (3) <-> spin 3/2, (2,1) <-> spin 1/2, (1^3) absent.
    # Markov weight of a block = d(V_j) / d(V)^3 (state = quantum trace / quantum dimension).
    y3_longo = qint_s(4) / qint_s(2) ** 3
    y21_longo = qint_s(2) / qint_s(2) ** 3
    yD = (qs**4 + 1) / (qs**2 + 1) ** 2
    checks.append(("Y1: y3 = [4]/[2]^3 = (q^4+1)/(q^2+1)^2 = y_D", sp.simplify(y3_longo - yD) == 0))
    checks.append(("Y1: normalised, y3 + 2 y21 = 1", sp.simplify(y3_longo + 2 * y21_longo - 1) == 0))
    zD = qs**3 / (qs**2 + 1)
    checks.append(("Y1: tr(s) = q y3 + (q - 1/q) y21 = z_D",
                   sp.simplify(qs * y3_longo + (qs - 1 / qs) * y21_longo - zD) == 0))

    # ---- release readings ---------------------------------------------------------------------
    q = mp.mpf(q_at(mp.dps))
    me = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
    mn = mp.mpf(codata("neutron mass energy equivalent in MeV").value_str)
    mpr = mp.mpf(codata("proton mass energy equivalent in MeV").value_str)
    Qexp = mn - mpr - me  # comparison only


    def qint(n):
        return (q**n - q**-n) / (q - 1 / q)


    tau_e = q**3 * (q**4 + 1) / (q**2 + 1) ** 2
    temps = {"m_e": me, "ruled unit m_e/(-ln tau_e)": me / (-mp.log(tau_e)), "E0 order-zero": me / (q * (q - 1))}
    dims = {"D1 [2]^2": qint(2) ** 2, "D2 [3]": qint(3), "D3 1": mp.mpf(1),
            "D1^2 [2]^4 (control)": qint(2) ** 4, "D2^2 [3]^2 (control)": qint(3) ** 2}

    print("Q_exp =", mp.nstr(Qexp, 12), "MeV")
    cells = []
    for dn, D in dims.items():
        lnD = mp.log(D)
        need = Qexp / lnD / me if lnD != 0 else None
        print(f"\n{dn}: ln D = {mp.nstr(lnD, 10)}; T needed = {mp.nstr(need, 8) if need else 'none'} m_e")
        for tn, T in temps.items():
            Q = T * lnD
            err = (Q / Qexp - 1) * 100
            cells.append((dn, tn, Q, err))
            print(f"   T = {tn:28s} Q = {mp.nstr(Q, 8):>12s} MeV  {mp.nstr(err, 6):>10s} %")

    nonzero = [c for c in cells if c[2] != 0]
    within1 = [c for c in nonzero if abs(c[3]) < 1]
    within10 = [c for c in nonzero if abs(c[3]) < 10]
    print("\ncells within 1 %:", len(within1), " within 10 %:", len(within10), "of", len(nonzero))

    # chance of >=1 hit within +-1 % by luck, log-uniform over the observed spread of Q
    lo = min(mp.log(c[2]) for c in nonzero)
    hi = max(mp.log(c[2]) for c in nonzero)
    p1 = (mp.log(mp.mpf("1.01")) - mp.log(mp.mpf("0.99"))) / (hi - lo)
    chance = 1 - (1 - p1) ** len(nonzero)
    print("log spread", mp.nstr(hi - lo, 6), " per-cell p(1 %) =", mp.nstr(p1, 4), " P(>=1 hit) =", mp.nstr(chance, 4))
    checks.append(("P0: no cell within 1 %", len(within1) == 0))

    print()
    for n, ok in checks:
        print("PASS" if ok else "FAIL", n)
    print(f"{sum(ok for _, ok in checks)}/{len(checks)}")
