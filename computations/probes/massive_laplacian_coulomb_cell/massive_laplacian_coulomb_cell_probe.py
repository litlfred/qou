"""Massive graph Laplacian as the nucleon charge cloud: what Coulomb cell c it fixes.
Pre-registered in preregistration.md (same directory). mpmath 50 dps, proton pin.
No measured value enters; lambda_bar_pi cancels in c. Conditional reading, scope (a)."""
from __future__ import annotations
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402

import json
import sys
from fractions import Fraction
from itertools import permutations, product
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP / "substrate", COMP):
    sys.path.insert(0, str(p))
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

def _refuse_raw(o):
    """Every value is serialised as a string first; a raw number reaching json is a bug."""
    raise TypeError(f"unserialised value of type {type(o).__name__}")


with mp.workdps(max(70, mp.mp.dps)):  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)
    q0 = mp.mpf(Q_50_DIGIT_STR)
    h = q0 - 1 / q0
    C_RULED = q0 ** 2                                   # owner ruling 2026-12-03 (unsigned holonomy), Conditional
    RHO_FCC = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2)))     # Wigner-Seitz radius / nn distance

    # 12 FCC nearest-neighbour vectors, nn distance 1
    NN = sorted({tuple(s * mp.mpf(x) / mp.sqrt(2) for s, x in zip(sg, v))
                 for v in set(permutations((1, 1, 0))) for sg in product((1, -1), repeat=3)})
    assert len({tuple(mp.nstr(c, 20) for c in e) for e in NN}) == 12
    DIRS = {"100": (1, 0, 0), "110": (1, 1, 0), "111": (1, 1, 1)}

    checks = []

    # P1: exact, rational q
    for qq in (Fraction(11, 10), Fraction(3, 2)):
        hh = qq - 1 / qq
        lam = qq ** 2
        checks.append(("P1 sigma^2 is the 1-D massive Laplacian, lam+1/lam = 2+h^2 (q=%s)" % qq,
                       lam + 1 / lam == 2 + hh ** 2))
    print("1-D chain decay 2 ln q0 =", mp.nstr(2 * mp.log(q0), 15), "; acosh(1+h^2/2) =",
          mp.nstr(mp.acosh(1 + h ** 2 / 2), 15))
    checks.append(("P1 chain kappa = 2 ln q0", abs(mp.acosh(1 + h ** 2 / 2) - 2 * mp.log(q0)) < mp.mpf(10) ** -45))


    def _decay_residual(k, m2, d):
        """sum_e (cosh(k n.e) - 1) - m^2 over the 12 FCC neighbours, n = d/|d|."""
        n = [mp.mpf(x) for x in d]
        nr = mp.sqrt(sum(x * x for x in n))
        n = [x / nr for x in n]
        return sum(mp.cosh(k * sum(a * b for a, b in zip(n, e))) - 1 for e in NN) - m2


    def kappa(m2, d):
        """Decay rate kappa(n) solving sum_e (cosh(kappa n.e) - 1) = m^2, in closed form.

        The projections n.e over the 12 FCC neighbours (nn distance 1) take few values, and
        the equation is a quadratic or linear in one cosh:
          100: n.e = +-1/sqrt2 (8 times), 0 (4)  ->  8(cosh(k/sqrt2) - 1) = m^2
          110: n.e = +-1 (2), +-1/2 (8), 0 (2)    ->  y = cosh(k/2): 4y^2 + 8y - 12 = m^2
          111: n.e = +-2/sqrt6 (6), 0 (6)         ->  6(cosh(2k/sqrt6) - 1) = m^2
        (was: mp.findroot from sqrt(m^2/2); bean qou-sdx5). The residual is asserted below."""
        if d == (1, 0, 0):
            k = mp.sqrt(2) * mp.acosh(1 + m2 / 8)
        elif d == (1, 1, 0):
            k = 2 * mp.acosh(mp.sqrt(16 + m2) / 2 - 1)
        elif d == (1, 1, 1):
            k = mp.sqrt(6) / 2 * mp.acosh(1 + m2 / 6)
        else:
            raise ValueError(f"no closed form recorded for direction {d}")
        assert abs(_decay_residual(k, m2, d)) < mp.mpf(10) ** -45 * max(1, m2)
        return k


    rows = {}
    print(f"\nrho_FCC = {mp.nstr(RHO_FCC, 12)}; h = {mp.nstr(h, 12)}; ruled c = q0^2 = {mp.nstr(C_RULED, 12)}")
    for arm, m2 in (("A m^2 = h^2", h ** 2), ("B m^2 = 6 h^2", 6 * h ** 2)):
        ks = {k: kappa(m2, d) for k, d in DIRS.items()}
        kmin = min(ks.values())
        for s in (1, 2):
            c = RHO_FCC * kmin / s
            rows[f"{arm}, s={s}"] = {"kappa_by_dir": {k: mp.nstr(v, 20) for k, v in ks.items()},
                                     "kappa_min": mp.nstr(kmin, 20), "c": mp.nstr(c, 20),
                                     "ruled_over_c": mp.nstr(C_RULED / c, 12)}
            print(f"{arm:14s} s={s}  kappa(100,110,111) = {', '.join(mp.nstr(v, 6) for v in ks.values())}"
                  f"  c = {mp.nstr(c, 8)}  q0^2/c = {mp.nstr(C_RULED / c, 6)}")
            checks.append((f"P4 {arm} s={s}: c below ruled q0^2 by >= 6x", C_RULED / c >= 6))
    kA = mp.mpf(rows["A m^2 = h^2, s=1"]["kappa_min"]); kB = mp.mpf(rows["B m^2 = 6 h^2, s=1"]["kappa_min"])
    checks.append(("P2 arm A kappa within 5% of 0.148", abs(kA / mp.mpf("0.148") - 1) < mp.mpf("0.05")))
    checks.append(("P3 arm B kappa within 5% of 0.362", abs(kB / mp.mpf("0.362") - 1) < mp.mpf("0.05")))

    # P5 diagnostic: lattice mass for c = q0^2 at s = 1 (slowest direction)
    k_need = C_RULED / RHO_FCC
    # slowest direction needs the largest m^2 to reach k_need; report the max as the requirement
    m2_need = max(sum(mp.cosh(k_need * sum(a * b for a, b in zip([mp.mpf(x) / mp.sqrt(sum(y * y for y in d)) for x in d], e))) - 1
                      for e in NN) for d in DIRS.values())
    print(f"\nDIAGNOSTIC: c = q0^2 needs kappa = {mp.nstr(k_need, 8)} per bond, m^2 = {mp.nstr(m2_need, 8)}"
          f" = {mp.nstr(m2_need / h ** 2, 6)} h^2")
    checks.append(("P5 needed m^2 > 200 h^2", m2_need / h ** 2 > 200))

    ok = sum(1 for _, v in checks if v)
    for name, v in checks:
        print(("PASS " if v else "FAIL ") + name)
    print(f"{ok}/{len(checks)} predictions held")

    out = {"description": "Massive graph Laplacian L+m^2 on the FCC nucleus lattice as the nucleon charge cloud; "
                          "Coulomb cell c it fixes vs ruled c = q0^2. Conditional reading, scope (a).",
           "q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR,
           "data": {"rho_fcc": mp.nstr(RHO_FCC, 30), "h": mp.nstr(h, 30), "c_ruled": mp.nstr(C_RULED, 30),
                    "rows": rows, "kappa_needed_for_ruled_c": mp.nstr(k_need, 20),
                    "m2_needed_over_h2": mp.nstr(m2_need / h ** 2, 20)},
           "checks": [{"name": n, "pass": bool(v)} for n, v in checks]}
    (HERE / "massive-laplacian-coulomb-cell.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=2, default=_refuse_raw) + "\n")
