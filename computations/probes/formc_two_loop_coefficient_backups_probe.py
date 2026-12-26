#!/usr/bin/env python3
"""Form C two-loop coefficient: preregistered backups B1, B2 and the germ illustration.

Preregistration: docs/audits/2026-12-13-formc-two-loop-coefficient-preregistration.md
(written and pushed before this script ran). Bean qou-aemx / qou-l4t2.

Reports, at the proton pin q0 and 80 dps, three weight-3 slots in the Form C cubic
    (c2 - H h^2) a^3 + H a^2 + T a - 1 = 0,  c2 = H * delta / (8 pi):
  C   delta   = zeta(3) - Li3(q^-2)                      (Form C, as scored)
  B1  delta_CS = delta - (pi^2/6) t + t^3/12, t = 2 log q (planar Chern-Simons /
       resolved-conifold genus-0 free energy, Gopakumar-Vafa hep-th/9811131 sec 3.1,
       real t, framing term dropped)
  B2  delta_L = zeta(3) - L3(q^-2), L3(u) = Li3 - log u Li2 + (1/3) log^2 u Li1
       (Zagier's single-valued trilogarithm on (0,1))
NONE is selected. CODATA enters only in the comparison column. Also prints
(zeta(2) x - delta(x)) / x^2 for x -> 0: it grows like (1/2) log(1/x), the
non-C^2 germ proved in QOU/Transcendental/MassTheory/FormCDefectNoSecondOrderGerm.lean.
"""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp
from mpmath import mpf

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402

set_compute_dps(80)


def qb(n: int, q: mpf) -> mpf:
    return (q ** n - q ** (-n)) / (q - mpf(1) / q)


def solve_cubic(c3, c2, c1, c0, init):
    a = init
    for _ in range(60):
        f = c3 * a ** 3 + c2 * a ** 2 + c1 * a + c0
        fp = 3 * c3 * a ** 2 + 2 * c2 * a + c1
        s = f / fp
        a -= s
        if abs(s) < mpf("1e-85"):
            break
    return a


def delta_b3(q):
    return mp.zeta(3) - mp.polylog(3, q ** (-2))


def main() -> int:
    q = q_at(80)
    rec = _codata.codata("inverse fine-structure constant")
    codata = mpf(rec.value_str)
    sig_ppb = mpf(rec.uncertainty_str) / codata * mpf(10) ** 9

    h2 = (q - 1 / q) ** 2
    T = q * qb(9, q) * qb(10, q) + mpf(2) / (3 * mp.pi)
    H = qb(2, q) / (8 * mp.pi)
    aB = solve_cubic(-H * h2, H, T, mpf(-1), 1 / T)

    t = 2 * mp.log(q)
    u = q ** (-2)
    d_C = delta_b3(q)
    d_B1 = d_C - mp.pi ** 2 / 6 * t + t ** 3 / 12
    L3 = mp.polylog(3, u) - mp.log(u) * mp.polylog(2, u) + mp.log(u) ** 2 / 3 * (-mp.log(1 - u))
    d_B2 = mp.zeta(3) - L3

    rows = {}
    residuals = {}
    for name, d in (("C_formc", d_C), ("B1_planar_cs", d_B1), ("B2_zagier_L3", d_B2)):
        c2 = H * d / (8 * mp.pi)
        a = solve_cubic(c2 - H * h2, H, T, mpf(-1), aB)
        residuals[name] = abs((c2 - H * h2) * a ** 3 + H * a ** 2 + T * a - 1)
        inv = 1 / a
        r = (inv - codata) / codata * mpf(10) ** 9
        rows[name] = {"delta": fmt(d, 60), "alpha_inv": fmt(inv, 60),
                      "comparison_ppb": fmt(r, 30), "comparison_sigma": fmt(r / sig_ppb, 30)}
        print(f"{name:14s} delta={mp.nstr(d, 15):>22s}  1/a={mp.nstr(inv, 16)}  "
              f"cmp={mp.nstr(r, 6)} ppb ({mp.nstr(r / sig_ppb, 4)} sigma)")

    germ = []
    print("\n x            (zeta(2)x - delta)/x^2     (1/2)log(1/x)")
    for k in range(1, 9):
        x = mpf(10) ** (-k)
        d = delta_b3(mp.exp(x / 2))
        ratio = (mp.zeta(2) * x - d) / x ** 2
        germ.append({"x": fmt(x, 20), "ratio": fmt(ratio, 30), "half_log_inv_x": fmt(mp.log(1 / x) / 2, 30)})
        print(f" 1e-{k}   {mp.nstr(ratio, 15):>22s}   {mp.nstr(mp.log(1 / x) / 2, 15)}")

    wb = WitnessBuilder("formc-two-loop-coefficient-backups", engine="mpmath")
    wb.set_description(
        "Preregistered backups for the Form C two-loop slot (qou-aemx): planar Chern-Simons "
        "(B1) and Zagier single-valued L3 (B2) beside Form C, at the proton pin, 80 dps. "
        "Reported only; none selected; CODATA only in the comparison column. Germ table "
        "illustrates the Lean theorem no_second_order_germ.")
    wb.add_data("slots", rows)
    wb.add_data("germ_table", germ)
    for name, residual in residuals.items():
        wb.add_assertion(f"{name}_solves_the_cubic", fmt(residual, 20), "0", "1e-70")
    from qou_substrate.constants import Q_50_DIGIT_STR  # q0 stamp (qou-3f7a)
    wb.save(extra={"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
