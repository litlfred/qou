"""Q_beta: can one positive trace on H_3 close the epsilon (y3) gap and the C9-Lambda gap at once?

Preregistration: docs/audits/2026-12-04-qbeta-shared-trace-rule-preregistration.md (issue #11183).
Lean companion: QOU/Confinement/QBetaSharedTraceRule.lean (sorry-free).

For a block-weighted trace tau = y3 chi_(3) + y21 chi_(2,1) + y111 chi_(1^3) on H_3(q):
  tau(J)  = y3 - y111                    (epsilon route, QBetaChiralityReduction)
  tau_e   = q^3 y3 - q^-3 y111           (electron anchor, chi_(2,1)(s1 s2 s1) = 0)
so tau_e - q^3 tau(J) = (q^3 - q^-3) y111.

Exact part (sympy): the H_3 character values on s1 s2 s1, the identity above.
Numerical part (mpmath, 50 dps, proton pin): for each target pair (R1/R2 x order-zero/tower)
the unique (y3, y111) meeting both targets, and P4 (shared temperature).
Measured values (CODATA masses) appear only here, as comparison targets, never in the Lean.
Probe only: writes no witness, changes no row.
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

    # ---- exact: H_3 characters on the electron word -------------------------------------
    qs = sp.symbols("q", positive=True)
    S1 = sp.Matrix([[qs, 0], [1, -1 / qs]])
    S2 = sp.Matrix([[-1 / qs, 1], [0, qs]])
    checks.append(("2-dim rep satisfies braid + Hecke relations",
                   sp.simplify(S1 * S2 * S1 - S2 * S1 * S2) == sp.zeros(2)
                   and sp.simplify(S1**2 - (qs - 1 / qs) * S1 - sp.eye(2)) == sp.zeros(2)
                   and sp.simplify(S2**2 - (qs - 1 / qs) * S2 - sp.eye(2)) == sp.zeros(2)))
    checks.append(("chi_(2,1)(s1 s2 s1) = 0", sp.simplify((S1 * S2 * S1).trace()) == 0))
    y3s, y111s = sp.symbols("y3 y111")
    tauJs = y3s - y111s
    tauEs = qs**3 * y3s - qs**-3 * y111s
    checks.append(("tau_e - q^3 tau(J) = (q^3 - q^-3) y111",
                   sp.simplify(tauEs - qs**3 * tauJs - (qs**3 - qs**-3) * y111s) == 0))
    yDs = (qs**4 + 1) / (qs**2 + 1) ** 2
    checks.append(("ruled unit formula tau_e = q^3 (q^4+1)/(q^2+1)^2 is the y111 = 0 case",
                   sp.simplify(tauEs.subs({y3s: yDs, y111s: 0}) - qs**3 * yDs) == 0))

    # ---- numerical ------------------------------------------------------------------------
    q = mp.mpf(q_at(mp.dps))
    me = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
    mn = mp.mpf(codata("neutron mass energy equivalent in MeV").value_str)
    mpr = mp.mpf(codata("proton mass energy equivalent in MeV").value_str)
    Qexp = mn - mpr - me  # comparison only

    h, b2 = q - 1 / q, q + 1 / q
    E0 = me / (q * (q - 1))
    E0t = E0 / (1 - ((q - 1) / q) ** 2)
    x = 2 * mp.log(q)
    q2, q4, q6 = q**2, q**4, q**6
    tL = -(4 * q6 - 8 * q4 + 4 * q2 - 3) / q4
    tO = -2 * (3 * q6 - 5 * q4 + 3 * q2 - 2) / q4
    rel = {"R1": x, "R2": mp.log(tL / tO)}
    print("release/Lambda: R1 =", mp.nstr(rel["R1"], 12), " R2 =", mp.nstr(rel["R2"], 12))

    tauJ_need = {"order-zero": Qexp / (h * b2 / 2 * E0), "tower": Qexp / (h * b2 / 2 * E0t)}
    lam_need = {r: Qexp / rel[r] for r in rel}
    tauE_need = {r: mp.e ** (-me / lam_need[r]) for r in rel}
    for k, v in tauJ_need.items():
        print("tau(J) needed,", k, mp.nstr(v, 12))
    for r in rel:
        print("Lambda/m_e needed,", r, mp.nstr(lam_need[r] / me, 12), " tau_e needed", mp.nstr(tauE_need[r], 12))

    yD = (q4 + 1) / (q2 + 1) ** 2
    print("ruled trace: tau(J) = y_D =", mp.nstr(yD, 12), " tau_e =", mp.nstr(q**3 * yD, 12))

    rows = []
    all_neg = True
    for r in rel:
        for e, a in tauJ_need.items():
            b = tauE_need[r]
            y111 = (b - q**3 * a) / (q**3 - q**-3)
            y3 = a + y111
            y21 = (1 - y3 - y111) / 2
            rows.append((r, e, y3, y21, y111))
            all_neg = all_neg and y111 < 0
    print("\nP1 joint solutions (y3, y21, y111):")
    for r, e, y3, y21, y111 in rows:
        print(f"  {r} {e:10s}  y3={mp.nstr(y3, 8):>11s}  y21={mp.nstr(y21, 8):>11s}  y111={mp.nstr(y111, 8):>11s}")
    checks.append(("P1: every joint solution has y111 < 0", all_neg))

    # P2: each gap alone admits a positive trace (take y111 = 0)
    p2 = True
    for e, a in tauJ_need.items():
        p2 = p2 and 0 <= a <= 1  # y3 = a, y21 = (1-a)/2 >= 0
    for r in rel:
        y3 = tauE_need[r] / q**3
        p2 = p2 and 0 <= y3 <= 1
        print("P2 electron gap alone,", r, ": y3 =", mp.nstr(y3, 10), "y21 =", mp.nstr((1 - y3) / 2, 10), "y111 = 0")
    checks.append(("P2: each gap alone has a positive (y111 = 0) solution", p2))

    # P4 shared temperature
    ratio = mp.sinh(x) / x
    print("\nP4 sinh(x)/x =", mp.nstr(ratio, 12))
    checks.append(("P4: h[2]/2 = sinh(2 ln q)", abs(h * b2 / 2 - mp.sinh(x)) < mp.mpf(10) ** -45))
    kappa_eps = tauJ_need["order-zero"]
    kappa_R1 = lam_need["R1"] / E0
    print("needed common factor on E0: epsilon", mp.nstr(kappa_eps, 10), " R1", mp.nstr(kappa_R1, 10),
          " ratio", mp.nstr(kappa_R1 / kappa_eps, 12))
    checks.append(("P4: kappa_R1 / kappa_eps = sinh(x)/x", abs(kappa_R1 / kappa_eps - ratio) < mp.mpf(10) ** -40))

    print()
    for n, ok in checks:
        print("PASS" if ok else "FAIL", n)
    print(f"{sum(ok for _, ok in checks)}/{len(checks)}")
