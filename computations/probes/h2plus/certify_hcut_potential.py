#!/usr/bin/env python3
"""H_cut, part 1 (issue 16411): the potential corrections outside the C3 window, for every R.

Exact rationals. Proved here, for every R > 0 and the H2+ ground state psi (energy E = E_el(R)):

  (a) T := <-Delta/2> <= 7.  For 0 < s < 1, sT + V = sum_K [(s/2)(-Delta/2) - 1/r_K], and each
      bracket is a hydrogen problem of mass 2/s, bounded below by -1/s; so E >= (1 - s) T - 2/s.
      With E <= -1/2 (a 1s trial on one centre gives -1/2 - <1/r_other> < -1/2), s = 1/2 gives T <= 7.
  (b) <V^2> <= 2 <r_1^-2> + 2 <r_2^-2> <= 32 T <= 224, by Hardy: <r^-2> <= 4 <|grad psi|^2> = 8 T.
  (c) <(E - V)^2> = E^2 - 2E<V> + <V^2> <= E^2 + <V^2> <= 4 + 224 = 228, since E < 0, <V> < 0, E >= -2.
  (d) E_MV = -(alpha^2/2) <(E - V)^2> >= -114 alpha^2.  E_ad >= 0 and E_D >= 0 (both are sums of
      non-negative terms), so dU = E_ad + E_MV + E_D >= -delta with delta = 114 alpha^2.

Then the check, with the C3 Morse potential shifted down, M_s = M - DC (DC = 61/10000; M_s <= M <= U~
still holds, so every C3/C5.4c comparison stays valid):
  * on every C2 envelope cell outside the window, and for R < R_first, U~ - M_s > delta;
  * for R > R_last, U~ = E_el,lo(R_last) (Lieb-Simon monotonicity, cited in C3) and M_s < c - DC + D,
    so U~ - M_s > E_el,lo(R_last) - (c + D) + DC > delta.
So U~ + dU >= M_s on the whole half-line outside the window (M_s' <= M_s for the rescaled Morse of C5.4c).
The shift costs gap: the Kato-Temple step needs beta = E_{v+1}(M_s) above every certified level
lambda_{N,v}; that is checked against the C5.4c upper bounds (c54-levels.json).
"""
from __future__ import annotations

import json
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)
import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import certify_c2_envelope as ENV  # noqa: E402
import certify_c3_levels as C3  # noqa: E402
import certify_c3_lower as C3L  # noqa: E402

INP = json.loads((HERE / "h2plus-inputs.json").read_text())
ALPHA = F(INP["alpha_codata_2022"]["value"])
WIT = HERE / "h2plus-hcut-potential.witness.json"


def t_bound(s=F(1, 2), e_hi=F(-1, 2)):
    """T <= (e_hi + 2/s) / (1 - s)."""
    return (e_hi + 2 / s) / (1 - s)


def delta():
    T = t_bound()
    v2 = 32 * T
    ev2 = 4 + v2
    return T, v2, ev2, ALPHA * ALPHA * ev2 / 2


DC = F(61, 10000)


def margins():
    pts = ENV.load()
    Rs = [R for R, _ in pts]
    R_first, R_last = Rs[0], Rs[-1]
    off = None
    for R0, R1, (A, B), _ in ENV.cells(pts):
        if C3.A_ <= R0 and R1 <= C3.B_:
            continue
        g = C3L.qmin(A, B + 1, 1 / R1, 1 / R0) - max(C3L.morse_hi(R0), C3L.morse_hi(R1)) + DC
        off = g if off is None else min(off, g)
    x, small = F(1, 5), None
    while x < R_first:
        x1 = min(x + F(1, 100), R_first)
        g = 1 / x1 - 2 - max(C3L.morse_hi(x), C3L.morse_hi(x1)) + DC
        small = g if small is None else min(small, g)
        x = x1
    m0 = C3L.M_C + C3L.M_D * (C3L.exp_bounds(C3L.M_A * C3L.M_RE)[1] - 1) ** 2
    tiny = 3 - m0 + DC                                   # R < 1/5: U~ = 1/R - 2 >= 3 >= M(0) >= M(R)
    tail = pts[-1][1][0] / (R_last * R_last) - (C3L.M_C + C3L.M_D) + DC
    return R_first, R_last, off, small, tiny, tail


def gap_check():
    """E_{v+1}(M_s) > up_{N,v} for N, v in 0..2 (C5.4c upper bounds; the Morse levels are N-independent)."""
    tab = json.loads((HERE / "c54-levels.json").read_text())
    lv = lambda k: C3L.M_C - DC + C3L.M_A ** 2 / (2 * C3.MU) * (2 * C3L.M_L * (k + F(1, 2)) - (k + F(1, 2)) ** 2)  # noqa: E731
    worst = None
    for N in ("0", "1", "2"):
        ups = [F(u) for u in tab[N]["up"]]
        for v, u in enumerate(ups):
            g = lv(v + 1) - u
            worst = g if worst is None else min(worst, g)
    return worst


if __name__ == "__main__":
    T, v2, ev2, d = delta()
    R_first, R_last, off, small, tiny, tail = margins()
    gap = gap_check()
    proved = min(off, small, tiny, tail) > d and gap > 0
    from decimal import Decimal
    f = lambda x: str(Decimal(f"{Decimal(x.numerator) / Decimal(x.denominator):.6g}").normalize())  # noqa: E731  (display only; every comparison above is exact)
    out = {"computation": "h2plus-hcut-potential", "issue": 16411, "arithmetic": "exact rationals",
           "bounds": {"T_max": str(T), "V2_max": str(v2), "EminusV2_max": str(ev2),
                      "delta_Eh": f(d), "delta_exact": "114 alpha^2"},
           "window": [str(C3.A_), str(C3.B_)], "C2_range": [str(R_first), str(R_last)],
           "margins_Eh": {"envelope_cells_off_window": f(off), "R_in_[1/5,R_first]": f(small),
                          "R_below_1/5": f(tiny), "R_above_R_last": f(tail)},
           "morse_shift_Eh": str(DC), "temple_gap_min_Eh": f(gap),
           "theorem": "for every R > 0 outside the window, U~ + dU >= M_s (Morse shifted by DC), and the shifted Morse keeps the Kato-Temple gap above every certified level",
           "open": "the mass correction W_par outside the window (c >= c_min) is not covered here",
           "assertions": [{"name": "margin_exceeds_delta_everywhere_off_window", "passed": proved}]}
    out["allPassed"] = proved
    WIT.write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
        reason="reads no value of q0: certified H2+ asymptotic cut potential bounds in atomic units"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
    print(json.dumps(out, indent=2))
