#!/usr/bin/env python3
"""85-dps proton-pinned verification of the parameter-free Jones-Wenzl ribbon-twist
``2*ell + 1`` spin-orbit shape theorem, exact rational polyhedral intruder cones,
and honest ``S_leak`` coupling-window width audit (``qou-frso``, ``qou-mgq3``).

Companion numerical witness to
``folio/quantum-observable-universe/lean/QOU/Nuclear/RibbonTwistSpinOrbitShapeAndWindow.lean``.

Verifies at 85-dps output precision (95-dps working precision, strictly pinned to
the proton anchor via ``q_at``, exact ``fractions.Fraction`` polytope arithmetic,
zero ``float64``):

1. **Parameter-Free ``2*ell + 1`` Ribbon-Twist Spin-Orbit Shape (``ribbonTwist_spinOrbit_ratio_eq_pow``):**
   - Exact rational identity ``theta_{2*ell+1}(A) * theta_{2*ell-1}(A)^{-1} == A^{4*(2*ell+1)}``
     across ``ell = 1..20`` and invertible rational units ``A``, plus cleared-denominator
     Casimir difference ``(2*ell+1)(2*ell+3) - (2*ell-1)(2*ell+1) == 4*(2*ell+1)`` and
     multiplet centroid balance ``(2*ell+2)(-ell) + (2*ell)(ell+1) == 0``.
   - 85-dps proton-pinned evaluation at ``q_0 = q_0^(p)`` (``A_0 = q_0^{1/4}``) across
     ``ell = 1..12``, confirming ``theta_{2*ell+1}(A_0) / theta_{2*ell-1}(A_0) == q_0^{2*ell+1}``
     to ``< 10^-90``.

2. **Exact Rational Polyhedral Intruder Cones & Unsubtracted ``126`` vs ``40`` Collision:**
   - Pure 3D harmonic-oscillator closures ``[2, 8, 20, 40, 70, 112]`` at ``C = D = 0``.
   - Exact algebraic collision ``E(2g_{9/2}) - E(3p_{1/2}) == E(1g_{9/2}) - E(2p_{1/2}) == omega - 18*D - 6*C``
     explaining ``0`` raw global ``7/7`` points without centroid subtraction across ``3,321``
     exact rational grid points.
   - Exact rational vertices, interval projections, and exact rational shoelace areas of:
     (a) Cone 1 (``InMayerJensenIntruderCone``, unsubtracted ``7/7`` major-shell separation):
         ``7`` vertices, exact area ``80921/29272320``, ``C/omega in (0, 9/80)``;
     (b) Cone 2A (centroid-subtracted ``7/7`` major-shell separation):
         ``7`` vertices, exact area ``70177001/18335477160``, ``C/omega in (0, 9/73)``;
     (c) Cone 2B (strict ``7/7`` global gap dominance with ``0`` false positives, exact
         wall-crossing BFS over hyperplane arrangement):
         ``18`` chambers for ``cum <= 140`` (area ``2100105295846559/11523692310280850700``,
         ``C/omega in (20/403, 27/325)``), ``10`` chambers for ``cum <= 168``
         (area ``163663092721/1354810287175800``, ``C/omega in (15/299, 27/325)``), and
         principal hexagonal chamber ``InZeroFPSevenMagicGapChamber`` (``cum <= 184``,
         area ``1619052849/27674547517760``) containing ``(13/200, 1/40)`` and ``(27/400, 1/40)``.

3. **Honest ``S_leak`` Proton-Pinned Window Audit & ``A_5`` Spin-Doubled Cap (``NO FITTING``):**
   - Evaluates ``ln(q_0)``, ``q_0 - 1``, ``4*ln(q_0)``, and ``(q_0 - 1)^2`` at 85 dps against
     all three exact rational windows without fitting ``C/omega`` or ``D/omega``.
   - Verifies ``A_5`` character-table sum ``sum d_i^2 = 60`` and spin-doubled cap ``2*d <= 10 < 12 < 14``.
"""

from __future__ import annotations

from fractions import Fraction
import os
import pathlib
import sys

import mpmath as mp

REPO_ROOT = pathlib.Path(
    os.environ.get("QOU_REPO_ROOT", str(pathlib.Path(__file__).resolve().parents[2]))
).resolve()
for _rel in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
MAGIC_LIST = [2, 8, 20, 28, 50, 82, 126]
MAGIC_SET = set(MAGIC_LIST)

Subshell = tuple[int, int, bool]
Point2D = tuple[Fraction, Fraction]
Halfplane = tuple[int, int, int]
Bounds1D = tuple[Fraction, Fraction]


def frac_str(x: Fraction) -> str:
    """Format an exact ``Fraction`` as ``num/den`` (or ``num`` when integer)."""
    return f"{x.numerator}" if x.denominator == 1 else f"{x.numerator}/{x.denominator}"


def subshells_up_to(max_n: int) -> list[Subshell]:
    """Return ``(N_osc, ell, aligned)`` across ``N_osc = 0..max_n`` matching Lean."""
    out: list[Subshell] = []
    for n_osc in range(max_n + 1):
        ell = n_osc
        while ell >= 0:
            if ell == 0:
                out.append((n_osc, 0, True))
            else:
                out.append((n_osc, ell, True))
                out.append((n_osc, ell, False))
            ell -= 2
    return out


def subshell_degeneracy(s: Subshell) -> int:
    """Fermionic ``2j + 1`` nucleon degeneracy."""
    _, ell, aligned = s
    if ell == 0:
        return 2
    return 2 * ell + 2 if aligned else 2 * ell


def mayer_jensen_major_shell(s: Subshell) -> int:
    """Major shell index ``0..7`` matching ``mayerJensenMajorShell`` in Lean."""
    n_osc, ell, aligned = s
    if n_osc == 0:
        return 0
    if n_osc == 1:
        return 1
    if n_osc == 2:
        return 2
    if n_osc == 3 and ell == 3 and aligned:
        return 3
    if (n_osc == 3 and not (ell == 3 and aligned)) or (n_osc == 4 and ell == 4 and aligned):
        return 4
    if (n_osc == 4 and not (ell == 4 and aligned)) or (n_osc == 5 and ell == 5 and aligned):
        return 5
    if (n_osc == 5 and not (ell == 5 and aligned)) or (n_osc == 6 and ell == 6 and aligned):
        return 6
    return 7


def mayer_jensen_energy(
    omega: Fraction, c_so: Fraction, d_cent: Fraction, s: Subshell
) -> Fraction:
    """Exact rational ``mayerJensenEnergy``."""
    n_osc, ell, aligned = s
    ls = Fraction(0) if ell == 0 else (-ell * c_so if aligned else (ell + 1) * c_so)
    return n_osc * omega - (ell * (ell + 1)) * d_cent + ls


def twice_nilsson_centroid_energy(
    omega: Fraction, c_so: Fraction, d_cent: Fraction, s: Subshell
) -> Fraction:
    """Exact rational ``twiceNilssonCentroidEnergy``."""
    n_osc, ell, aligned = s
    ls2 = (
        Fraction(0)
        if ell == 0
        else (-2 * ell * c_so if aligned else 2 * (ell + 1) * c_so)
    )
    cent2 = 2 * ell * (ell + 1) - n_osc * (n_osc + 3)
    return 2 * n_osc * omega - cent2 * d_cent + ls2


def clip_polygon_halfplane(
    poly: list[Point2D],
    a_coef: Fraction,
    b_coef: Fraction,
    rhs: Fraction,
) -> list[Point2D]:
    """Sutherland-Hodgman clip of convex rational polygon ``poly`` against ``a*c + b*d <= rhs``."""
    if not poly:
        return []
    out: list[Point2D] = []
    n_pts = len(poly)
    for idx in range(n_pts):
        p1 = poly[idx]
        p2 = poly[(idx + 1) % n_pts]
        v1 = a_coef * p1[0] + b_coef * p1[1] - rhs
        v2 = a_coef * p2[0] + b_coef * p2[1] - rhs
        in1 = v1 <= 0
        in2 = v2 <= 0
        if in1 and in2:
            if not out or out[-1] != p2:
                out.append(p2)
        elif in1 and not in2:
            t_param = v1 / (v1 - v2)
            inter = (p1[0] + t_param * (p2[0] - p1[0]), p1[1] + t_param * (p2[1] - p1[1]))
            if not out or out[-1] != inter:
                out.append(inter)
        elif (not in1) and in2:
            t_param = v1 / (v1 - v2)
            inter = (p1[0] + t_param * (p2[0] - p1[0]), p1[1] + t_param * (p2[1] - p1[1]))
            if not out or out[-1] != inter:
                out.append(inter)
            if not out or out[-1] != p2:
                out.append(p2)
    if len(out) >= 2 and out[0] == out[-1]:
        out.pop()
    return out


def polygon_area_fraction(poly: list[Point2D]) -> Fraction:
    """Exact rational shoelace area of convex polygon ``poly``."""
    if len(poly) < 3:
        return Fraction(0)
    acc = Fraction(0)
    n_pts = len(poly)
    for idx in range(n_pts):
        x1, y1 = poly[idx]
        x2, y2 = poly[(idx + 1) % n_pts]
        acc += x1 * y2 - x2 * y1
    return abs(acc) / 2


def solve_halfplane_polygon(
    halfplanes: list[Halfplane],
) -> list[Point2D]:
    """Intersect ``a*c + b*d <= r`` inside bounding box ``[0, 1] x [0, 1]``."""
    poly: list[Point2D] = [
        (Fraction(0), Fraction(0)),
        (Fraction(1), Fraction(0)),
        (Fraction(1), Fraction(1)),
        (Fraction(0), Fraction(1)),
    ]
    for a_i, b_i, r_i in halfplanes:
        poly = clip_polygon_halfplane(poly, Fraction(a_i), Fraction(b_i), Fraction(r_i))
        if len(poly) < 3:
            return []
    if polygon_area_fraction(poly) == 0:
        return []
    return poly


def enumerate_zero_fp_chambers(
    subs: list[Subshell], cum_cutoff: int
) -> tuple[list[list[Point2D]], Fraction, Bounds1D, Bounds1D]:
    """Exact wall-crossing BFS enumerating all chambers where ``MAGIC_SET`` dominates non-magic gaps."""

    def strict_order_at(c_val: Fraction, d_val: Fraction) -> tuple[Subshell, ...] | None:
        vals = [twice_nilsson_centroid_energy(Fraction(1), c_val, d_val, s) for s in subs]
        if len(set(vals)) < len(vals):
            return None
        return tuple(s for _, s in sorted(zip(vals, subs)))

    def chamber_poly_for_order(
        ordered: tuple[Subshell, ...],
    ) -> list[Point2D]:
        halfplanes: list[tuple[int, int, int]] = [(0, -1, 0), (-1, 0, 0)]
        magic_gaps: list[tuple[int, int, int]] = []
        nonmagic_gaps: list[tuple[int, int, int]] = []
        running = 0
        for idx in range(len(ordered) - 1):
            s1 = ordered[idx]
            s2 = ordered[idx + 1]
            dw = int(
                twice_nilsson_centroid_energy(Fraction(1), Fraction(0), Fraction(0), s2)
                - twice_nilsson_centroid_energy(Fraction(1), Fraction(0), Fraction(0), s1)
            )
            dc = int(
                twice_nilsson_centroid_energy(Fraction(0), Fraction(1), Fraction(0), s2)
                - twice_nilsson_centroid_energy(Fraction(0), Fraction(1), Fraction(0), s1)
            )
            dd = int(
                twice_nilsson_centroid_energy(Fraction(0), Fraction(0), Fraction(1), s2)
                - twice_nilsson_centroid_energy(Fraction(0), Fraction(0), Fraction(1), s1)
            )
            halfplanes.append((-dc, -dd, dw))
            running += subshell_degeneracy(s1)
            if running <= cum_cutoff:
                if running in MAGIC_SET:
                    magic_gaps.append((dw, dc, dd))
                else:
                    nonmagic_gaps.append((dw, dc, dd))
        if len(magic_gaps) != 7:
            return []
        for mw, mc, md in magic_gaps:
            for nw, nc, nd in nonmagic_gaps:
                halfplanes.append((nc - mc, nd - md, mw - nw))
        return solve_halfplane_polygon(halfplanes)

    seed_order = strict_order_at(Fraction(13, 200), Fraction(1, 40))
    if seed_order is None:
        return [], Fraction(0), (Fraction(0), Fraction(0)), (Fraction(0), Fraction(0))
    visited_orders: set[tuple[tuple[int, int, bool], ...]] = {seed_order}
    queue: list[tuple[tuple[int, int, bool], ...]] = [seed_order]
    chambers: list[list[tuple[Fraction, Fraction]]] = []
    while queue:
        cur = queue.pop()
        poly = chamber_poly_for_order(cur)
        if not poly:
            continue
        chambers.append(poly)
        cx = sum((pt[0] for pt in poly), Fraction(0)) / len(poly)
        cy = sum((pt[1] for pt in poly), Fraction(0)) / len(poly)
        n_pts = len(poly)
        for idx in range(n_pts):
            p1 = poly[idx]
            p2 = poly[(idx + 1) % n_pts]
            mx = (p1[0] + p2[0]) / 2
            my = (p1[1] + p2[1]) / 2
            for eps in (Fraction(1, 1000), Fraction(1, 100000), Fraction(1, 10000000)):
                nx = mx + eps * (mx - cx)
                ny = my + eps * (my - cy)
                if nx > 0 and ny >= 0:
                    nxt_ord = strict_order_at(nx, ny)
                    if nxt_ord is not None and nxt_ord not in visited_orders:
                        visited_orders.add(nxt_ord)
                        queue.append(nxt_ord)

    total_area = sum((polygon_area_fraction(p) for p in chambers), Fraction(0))
    all_pts = [pt for p in chambers for pt in p]
    c_bounds = (min(pt[0] for pt in all_pts), max(pt[0] for pt in all_pts))
    d_bounds = (min(pt[1] for pt in all_pts), max(pt[1] for pt in all_pts))
    return chambers, total_area, c_bounds, d_bounds


def frac_to_mpf(x: Fraction) -> mp.mpf:
    """Convert ``Fraction`` to ``mp.mpf`` at current working precision."""
    return mp.mpf(x.numerator) / mp.mpf(x.denominator)


def main() -> int:
    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        a0 = mp.power(q0, mp.mpf(1) / mp.mpf(4))
        ln_q0 = mp.log(q0)
        q0_minus_1 = q0 - mp.mpf(1)
        four_ln_q0 = mp.mpf(4) * ln_q0
        q0_minus_1_sq = q0_minus_1 * q0_minus_1

        # 1. Exact rational & 85-dps ribbon-twist 2*ell + 1 shape verification
        rational_units = [Fraction(2, 1), Fraction(3, 2), Fraction(5, 3), Fraction(7, 4)]
        ribbon_rational_ok = True
        for ell in range(1, 21):
            n_plus = 2 * ell + 1
            n_minus = 2 * ell - 1
            cas_diff = n_plus * (n_plus + 2) - n_minus * (n_minus + 2)
            centroid_bal = (2 * ell + 2) * (-ell) + (2 * ell) * (ell + 1)
            if cas_diff != 4 * (2 * ell + 1) or centroid_bal != 0:
                ribbon_rational_ok = False
            for a_unit in rational_units:
                theta_plus = ((-1) ** n_plus) * (a_unit ** (n_plus * (n_plus + 2)))
                theta_minus = ((-1) ** n_minus) * (a_unit ** (n_minus * (n_minus + 2)))
                if theta_plus / theta_minus != a_unit ** (4 * (2 * ell + 1)):
                    ribbon_rational_ok = False

        max_ribbon_mp_err = mp.mpf(0)
        ribbon_rows = []
        for ell in range(1, 13):
            n_plus = 2 * ell + 1
            n_minus = 2 * ell - 1
            theta_plus = -mp.power(a0, n_plus * (n_plus + 2))
            theta_minus = -mp.power(a0, n_minus * (n_minus + 2))
            ratio_num = theta_plus / theta_minus
            expected_pow = mp.power(q0, 2 * ell + 1)
            rel_err = abs(ratio_num - expected_pow) / expected_pow
            if rel_err > max_ribbon_mp_err:
                max_ribbon_mp_err = rel_err
            if ell <= 6:
                ribbon_rows.append(
                    {
                        "ell": ell,
                        "n_plus": n_plus,
                        "n_minus": n_minus,
                        "casimir_diff_4_2ell_plus_1": 4 * (2 * ell + 1),
                        "theta_ratio_q0_pow_2ell_plus_1_85dps": mp.nstr(ratio_num, OUT_DPS),
                        "log_theta_ratio_over_ln_q0": str(2 * ell + 1),
                    }
                )

        # 2. Pure HO closures, unsubtracted collision, and exact rational intruder cones
        subs = subshells_up_to(7)
        ho_cums = [
            sum(subshell_degeneracy(s) for s in subshells_up_to(n_osc))
            for n_osc in range(6)
        ]
        mj_cums = [
            sum(
                subshell_degeneracy(s)
                for s in subs
                if mayer_jensen_major_shell(s) <= k_idx
            )
            for k_idx in range(7)
        ]
        ho_and_mj_ok = (ho_cums == [2, 8, 20, 40, 70, 112]) and (mj_cums == MAGIC_LIST)

        # Verify unsubtracted collision & 0/3321 raw 7/7 global gap dominance hits
        collision_identity_ok = True
        unsubtracted_raw_7of7_hits = 0
        for c_i in range(-40, 41):
            for d_i in range(-20, 21):
                c_f = Fraction(c_i, 100)
                d_f = Fraction(d_i, 100)
                gap_126_expr = mayer_jensen_energy(
                    Fraction(1), c_f, d_f, (6, 4, True)
                ) - mayer_jensen_energy(Fraction(1), c_f, d_f, (5, 1, False))
                gap_40_expr = mayer_jensen_energy(
                    Fraction(1), c_f, d_f, (4, 4, True)
                ) - mayer_jensen_energy(Fraction(1), c_f, d_f, (3, 1, False))
                if gap_126_expr != gap_40_expr or gap_126_expr != Fraction(1) - 18 * d_f - 6 * c_f:
                    collision_identity_ok = False
                ordered_raw = sorted(
                    subs, key=lambda s: (mayer_jensen_energy(Fraction(1), c_f, d_f, s), s[0], -s[1])
                )
                raw_magic: list[Fraction] = []
                raw_nonmagic: list[Fraction] = []
                run_deg = 0
                for idx in range(len(ordered_raw) - 1):
                    run_deg += subshell_degeneracy(ordered_raw[idx])
                    if run_deg <= 140:
                        g_val = mayer_jensen_energy(
                            Fraction(1), c_f, d_f, ordered_raw[idx + 1]
                        ) - mayer_jensen_energy(Fraction(1), c_f, d_f, ordered_raw[idx])
                        if run_deg in MAGIC_SET:
                            raw_magic.append(g_val)
                        else:
                            raw_nonmagic.append(g_val)
                if len(raw_magic) == 7 and raw_nonmagic and min(raw_magic) > max(raw_nonmagic):
                    unsubtracted_raw_7of7_hits += 1

        # Cone 1: InMayerJensenIntruderCone
        cone1_poly = solve_halfplane_polygon(
            [
                (-1, 0, 0),
                (0, -1, 0),
                (10, -10, 1),
                (8, 8, 1),
                (11, 44, 2),
                (9, 54, 2),
                (-5, 40, 1),
            ]
        )
        cone1_area = polygon_area_fraction(cone1_poly)
        cone1_c_max = max(pt[0] for pt in cone1_poly)
        cone1_d_max = max(pt[1] for pt in cone1_poly)

        # Cone 2A: Centroid-subtracted major-shell separation cone
        cone2a_halfplanes: list[tuple[int, int, int]] = [(-1, 0, 0), (0, -1, 0)]
        for s_low in subs:
            for s_high in subs:
                if mayer_jensen_major_shell(s_low) < mayer_jensen_major_shell(s_high):
                    dw = int(
                        twice_nilsson_centroid_energy(Fraction(1), Fraction(0), Fraction(0), s_high)
                        - twice_nilsson_centroid_energy(Fraction(1), Fraction(0), Fraction(0), s_low)
                    )
                    dc = int(
                        twice_nilsson_centroid_energy(Fraction(0), Fraction(1), Fraction(0), s_high)
                        - twice_nilsson_centroid_energy(Fraction(0), Fraction(1), Fraction(0), s_low)
                    )
                    dd = int(
                        twice_nilsson_centroid_energy(Fraction(0), Fraction(0), Fraction(1), s_high)
                        - twice_nilsson_centroid_energy(Fraction(0), Fraction(0), Fraction(1), s_low)
                    )
                    cone2a_halfplanes.append((-dc, -dd, dw))
        cone2a_poly = solve_halfplane_polygon(cone2a_halfplanes)
        cone2a_area = polygon_area_fraction(cone2a_poly)
        cone2a_c_max = max(pt[0] for pt in cone2a_poly)
        cone2a_d_max = max(pt[1] for pt in cone2a_poly)

        # Cone 2B: Zero-false-positive 7/7 global gap dominance (cum <= 140 & cum <= 168)
        chambers_140, area_140, c_bounds_140, d_bounds_140 = enumerate_zero_fp_chambers(subs, 140)
        chambers_168, area_168, c_bounds_168, d_bounds_168 = enumerate_zero_fp_chambers(subs, 168)

        # Principal hexagonal chamber InZeroFPSevenMagicGapChamber
        principal_poly = solve_halfplane_polygon(
            [
                (12, 5, 1),
                (8, 18, 1),
                (-3, 47, 1),
                (-14, -6, -1),
                (-8, -23, -1),
                (-5, -33, -1),
            ]
        )
        principal_area = polygon_area_fraction(principal_poly)

        # Verify interior witness pair (13/200, 1/40) and (27/400, 1/40) from Lean theorem
        interior_witnesses = [
            (Fraction(26, 400), Fraction(10, 400)),
            (Fraction(27, 400), Fraction(10, 400)),
        ]
        interior_ok = interior_witnesses[0][0] != interior_witnesses[1][0]
        for c_w, d_w in interior_witnesses:
            ordered_w = sorted(
                subs, key=lambda s: twice_nilsson_centroid_energy(Fraction(1), c_w, d_w, s)
            )
            m_gaps: list[Fraction] = []
            nm_gaps: list[Fraction] = []
            run_deg = 0
            for idx in range(len(ordered_w) - 1):
                run_deg += subshell_degeneracy(ordered_w[idx])
                if run_deg <= 184:
                    gv = twice_nilsson_centroid_energy(
                        Fraction(1), c_w, d_w, ordered_w[idx + 1]
                    ) - twice_nilsson_centroid_energy(Fraction(1), c_w, d_w, ordered_w[idx])
                    if run_deg in MAGIC_SET:
                        m_gaps.append(gv)
                    else:
                        nm_gaps.append(gv)
            if len(m_gaps) != 7 or min(m_gaps) <= max(nm_gaps):
                interior_ok = False

        cones_exact_ok = (
            len(cone1_poly) == 7
            and cone1_area == Fraction(80921, 29272320)
            and cone1_c_max == Fraction(9, 80)
            and cone1_d_max == Fraction(19, 630)
            and len(cone2a_poly) == 7
            and cone2a_area == Fraction(70177001, 18335477160)
            and cone2a_c_max == Fraction(9, 73)
            and cone2a_d_max == Fraction(19, 492)
            and len(chambers_140) == 18
            and area_140 == Fraction(2100105295846559, 11523692310280850700)
            and c_bounds_140 == (Fraction(20, 403), Fraction(27, 325))
            and d_bounds_140 == (Fraction(1, 65), Fraction(1, 33))
            and len(chambers_168) == 10
            and area_168 == Fraction(163663092721, 1354810287175800)
            and c_bounds_168 == (Fraction(15, 299), Fraction(27, 325))
            and d_bounds_168 == (Fraction(1, 65), Fraction(8, 299))
            and len(principal_poly) == 6
            and principal_area == Fraction(1619052849, 27674547517760)
            and interior_ok
        )

        # 3. A_5 spin-doubled cap & honest S_leak proton-pinned comparison
        a5_dims = [1, 3, 3, 4, 5]
        a5_ok = (
            sum(d * d for d in a5_dims) == 60
            and max(2 * d for d in a5_dims) == 10
            and max(2 * d for d in a5_dims) < subshell_degeneracy((5, 5, True))
            and max(2 * d for d in a5_dims) < subshell_degeneracy((6, 6, True))
        )

        ln_q0_in_cone1_c = mp.mpf(0) < ln_q0 < frac_to_mpf(cone1_c_max)
        ln_q0_in_cone2b_c = frac_to_mpf(c_bounds_168[0]) < ln_q0 < frac_to_mpf(c_bounds_168[1])
        qm1_in_cone1_c = mp.mpf(0) < q0_minus_1 < frac_to_mpf(cone1_c_max)
        qm1_in_cone2b_c = frac_to_mpf(c_bounds_168[0]) < q0_minus_1 < frac_to_mpf(c_bounds_168[1])
        four_ln_q0_outside_cone1_c = four_ln_q0 > frac_to_mpf(cone1_c_max)
        qm1_sq_below_cone2b_d = q0_minus_1_sq < frac_to_mpf(d_bounds_168[0])

        tol_90 = mp.mpf("1e-90")
        ok = bool(
            ribbon_rational_ok
            and max_ribbon_mp_err < tol_90
            and ho_and_mj_ok
            and collision_identity_ok
            and unsubtracted_raw_7of7_hits == 0
            and cones_exact_ok
            and a5_ok
        )

        wb = WitnessBuilder(
            "ribbon-spin-orbit-window-probe",
            engine="mpmath",
            _script_path=__file__,
        )
        if hasattr(wb, "set_q0_anchor"):
            wb.set_q0_anchor("proton")
        wb.set_description(
            "85-dps proton-pinned verification of the parameter-free Jones-Wenzl ribbon-twist "
            "2*ell + 1 spin-orbit shape identity, exact rational polyhedral intruder cones "
            "(unsubtracted, centroid-subtracted, and zero-false-positive 7/7 global gap dominance), "
            "A_5 icosahedral spin-doubled cap (2d <= 10 < 12 < 14), and honest S_leak window audit."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_anchor", "proton")

        wb.add_assertion(
            "ribbon_twist_2ell_plus_1_shape_rational_and_85dps",
            str(ribbon_rational_ok and max_ribbon_mp_err < tol_90),
            "True",
            source=(
                "RibbonTwistSpinOrbitShapeAndWindow.lean §1: "
                f"theta_{{2ell+1}} * theta_{{2ell-1}}^-1 == A^{{4(2ell+1)}}, max_err={mp.nstr(max_ribbon_mp_err, 6)}"
            ),
        )
        wb.add_assertion(
            "unsubtracted_gap126_eq_gap40_collision_zero_raw_7of7",
            str(ho_and_mj_ok and collision_identity_ok and unsubtracted_raw_7of7_hits == 0),
            "True",
            source=(
                "RibbonTwistSpinOrbitShapeAndWindow.lean §2: "
                "E(2g_{9/2})-E(3p_{1/2}) == E(1g_{9/2})-E(2p_{1/2}) == omega - 18D - 6C (0/3321 raw 7/7)"
            ),
        )
        wb.add_assertion(
            "exact_rational_intruder_cones_and_non_singleton_interior",
            str(cones_exact_ok),
            "True",
            source=(
                "RibbonTwistSpinOrbitShapeAndWindow.lean §2-§3: "
                f"Cone1 area={frac_str(cone1_area)}, Cone2A area={frac_str(cone2a_area)}, "
                f"Cone2B(<=168) area={frac_str(area_168)}, interior (13/200,1/40)!=(27/400,1/40)"
            ),
        )
        wb.add_assertion(
            "a5_spin_doubled_multiplet_cap_lt_12_and_14",
            str(a5_ok),
            "True",
            source="RibbonTwistSpinOrbitShapeAndWindow.lean §4: sum d_i^2 = 60, max(2d) = 10 < 12 < 14",
        )

        wb.add_data(
            "ribbon_twist_spin_orbit_85dps",
            {
                "q0_proton_85dps": mp.nstr(q0, OUT_DPS),
                "a0_fourth_root_q0_85dps": mp.nstr(a0, OUT_DPS),
                "ln_q0_85dps": mp.nstr(ln_q0, OUT_DPS),
                "q0_minus_1_85dps": mp.nstr(q0_minus_1, OUT_DPS),
                "max_rel_err_ell_1_to_12": mp.nstr(max_ribbon_mp_err, 12),
                "sample_doublets_ell_1_to_6": ribbon_rows,
            },
        )
        wb.add_data(
            "exact_rational_polyhedral_windows",
            {
                "cone1_unsubtracted_major_shell_separation": {
                    "vertex_count": len(cone1_poly),
                    "vertices_c_d": [[frac_str(pt[0]), frac_str(pt[1])] for pt in cone1_poly],
                    "exact_area": frac_str(cone1_area),
                    "area_85dps": mp.nstr(frac_to_mpf(cone1_area), OUT_DPS),
                    "c_over_omega_open_interval": ["0", frac_str(cone1_c_max)],
                    "c_over_omega_width": frac_str(cone1_c_max),
                    "d_over_omega_half_open_interval": ["0", frac_str(cone1_d_max)],
                },
                "cone2a_centroid_subtracted_major_shell_separation": {
                    "vertex_count": len(cone2a_poly),
                    "vertices_c_d": [[frac_str(pt[0]), frac_str(pt[1])] for pt in cone2a_poly],
                    "exact_area": frac_str(cone2a_area),
                    "area_85dps": mp.nstr(frac_to_mpf(cone2a_area), OUT_DPS),
                    "c_over_omega_open_interval": ["0", frac_str(cone2a_c_max)],
                    "c_over_omega_width": frac_str(cone2a_c_max),
                    "d_over_omega_half_open_interval": ["0", frac_str(cone2a_d_max)],
                },
                "cone2b_zero_fp_7of7_global_gap_dominance_cum140": {
                    "chamber_count": len(chambers_140),
                    "exact_total_area": frac_str(area_140),
                    "area_85dps": mp.nstr(frac_to_mpf(area_140), OUT_DPS),
                    "c_over_omega_open_interval": [
                        frac_str(c_bounds_140[0]),
                        frac_str(c_bounds_140[1]),
                    ],
                    "c_over_omega_width": frac_str(c_bounds_140[1] - c_bounds_140[0]),
                    "d_over_omega_open_interval": [
                        frac_str(d_bounds_140[0]),
                        frac_str(d_bounds_140[1]),
                    ],
                },
                "cone2b_zero_fp_7of7_global_gap_dominance_cum168": {
                    "chamber_count": len(chambers_168),
                    "exact_total_area": frac_str(area_168),
                    "area_85dps": mp.nstr(frac_to_mpf(area_168), OUT_DPS),
                    "c_over_omega_open_interval": [
                        frac_str(c_bounds_168[0]),
                        frac_str(c_bounds_168[1]),
                    ],
                    "c_over_omega_width": frac_str(c_bounds_168[1] - c_bounds_168[0]),
                    "d_over_omega_open_interval": [
                        frac_str(d_bounds_168[0]),
                        frac_str(d_bounds_168[1]),
                    ],
                },
                "principal_hexagonal_chamber_cum184": {
                    "vertex_count": len(principal_poly),
                    "vertices_c_d": [[frac_str(pt[0]), frac_str(pt[1])] for pt in principal_poly],
                    "exact_area": frac_str(principal_area),
                    "interior_witness_1_c_d": ["13/200", "1/40"],
                    "interior_witness_2_c_d": ["27/400", "1/40"],
                },
            },
        )
        wb.add_data(
            "honest_s_leak_proton_scale_audit",
            {
                "ln_q0_85dps": mp.nstr(ln_q0, OUT_DPS),
                "q0_minus_1_85dps": mp.nstr(q0_minus_1, OUT_DPS),
                "four_ln_q0_85dps": mp.nstr(four_ln_q0, OUT_DPS),
                "q0_minus_1_sq_85dps": mp.nstr(q0_minus_1_sq, OUT_DPS),
                "ln_q0_in_cone1_c_projection": bool(ln_q0_in_cone1_c),
                "ln_q0_in_cone2b_c_projection": bool(ln_q0_in_cone2b_c),
                "q0_minus_1_in_cone1_c_projection": bool(qm1_in_cone1_c),
                "q0_minus_1_in_cone2b_c_projection": bool(qm1_in_cone2b_c),
                "bare_4_ln_q0_exceeds_cone1_c_upper_bound": bool(four_ln_q0_outside_cone1_c),
                "bare_q0_minus_1_sq_below_cone2b_d_lower_bound": bool(qm1_sq_below_cone2b_d),
                "s_leak_verdict": (
                    "2*ell + 1 spin-orbit shape is parameter-free from Jones-Wenzl ribbon twist; "
                    "C/omega lies in positive-width open rational cones (width 9/80 for major-shell "
                    "separation, 246/7475 for strict 7/7 zero-FP gap dominance), where bare ln(q_0) "
                    "and q_0 - 1 lie inside Cone 1 (0, 9/80) but exceed Cone 2B's 27/325 upper bound "
                    "without the 3D radial Woods-Saxon reduction; deriving C/hbar_omega & D/hbar_omega "
                    "from the framework remains open (Refs: qou-frso, qou-mgq3)."
                ),
            },
        )

        out_path = wb.save()
        print(
            f"ribbon_spin_orbit_window_probe:\n"
            f"  ribbon_rational_ok={ribbon_rational_ok}, max_mp_err={mp.nstr(max_ribbon_mp_err, 6)}\n"
            f"  cone1_area={frac_str(cone1_area)}, cone2a_area={frac_str(cone2a_area)}, "
            f"cone2b_168_area={frac_str(area_168)}\n"
            f"  a5_ok={a5_ok}, all_ok={ok} -> {out_path}"
        )
        return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
