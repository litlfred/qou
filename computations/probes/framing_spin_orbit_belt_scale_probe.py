#!/usr/bin/env python3
"""85-dps SymPy + mpmath Zero-Fit Probe for `qou-7g4i` (`V^3` Bond Deficit) & `qou-frso` (Ribbon/Belt Spin-Orbit Scale).

Unifies and audits with zero fitted parameters (`free_parameters = 0`, 85-dps working precision, zero `float64`,
`q0_comparison` at both proton default `q_p` and muon comparison `q_mu`):

1. **`qou-7g4i` — First-Principles `V^3` Bond Deficit Closed Form & `0.0021 * E` Single-Bond Cap:**
   - Computes directly from the Iwahori-Hecke permutation-basis Ocneanu/Markov trace over `Q[z, h]`:
       `tr_3(V_0^3) = 1 + h^4 (z^2 - h z - 1)`,
       `tr_4(V_1^3 * V_0^3) = 1 + h^4 (2 + h^2) (z^2 - h z - 1)`.
   - Specializes to convention D (`z_D = q^3 / (q^2 + 1)`, `h = q - q^{-1}`), verifying
     `(h^2 + 4)(z_D^2 - h z_D - 1) = -(3 + h^2)` and
       `1 - r_2 = h^4 (1 + h^2) (3 + h^2) / (4 + h^2 - 3 h^4 - h^6)`,
     with `(1 - r_2) - (3/4) h^4 = h^6 (13 + 13 h^2 + 3 h^4) / (4(4 + h^2 - 3 h^4 - h^6))`.
   - Certifies at 85 dps that `1 - r_2(q_p) = 0.001502839367...`, `-ln(r_2(q_p)) = 0.001503969763...`,
     and `(1 - r_2)/r_2 = 0.001505101293... < 0.0021`, capping any single-bond energy `B_2 <= E * ln(1/r_2)`
     below `0.0021 * E` (`6.30 keV` at `E_0(q_0) = 4.186 MeV`, `3.43 keV` at `b_pair = 2.278 MeV`), and
     cross-checking the exact `A = 2, 3, 4` (`light-nuclei-a2-a3`, `light-nuclei-a3-all-pairs`,
     `he4-all-pairs-exact`) bond cells.

2. **`qou-frso` — Ribbon-Twist `2l + 1` Unification with `#10835`'s `2(l + 1)` Equatorial Belt & Scale Audit:**
   - Verifies over `Q[l]` that the Jones-Wenzl ribbon-twist Casimir difference
     `C(2l + 1) - C(2l - 1) = 4(2l + 1) = 2 * (m_l + m_{l-1})` unifies the spin-orbit `2l + 1` shape
     with `#10835`'s equatorial `q`-tetrahedron belt perimeter `m_l = 2(l + 1) = 2 j_+ + 1` (`[8, 10, 12, 14]`
     for `l = 3, 4, 5, 6`, closures `[2, 8, 20, 28, 50, 82, 126]`).
   - Computes the exact hexagonal projection `C / omega in (41/676, 4/53)` (`D / omega in (1/53, 11/430)`)
     of `InZeroFPSevenMagicGapChamber` (`cum <= 184`), verifying the Lean placement of bare Dirac
     `(q - 1)/2`, Turaev-Viro hinge `eta_TV(q)/2`, and Kenyon-weighted `rho_Q1(q) * (q - 1)/2`.
   - Benchmarks all 10 canonical zero-fit QOU energy carriers (including `#10835`'s 3D `q`-tetrahedral
     weights `w_3`, `w_2`, `b_pair`, Turaev-Viro hinge `[2]_q w_hinge`, `w_hinge`, Reeb surface Thomas
     scale `m_p hbar_q^2 A^{-2/3}`, `2 E_0(q_0) A^{-2/3}`, pion-Compton Nilsson, and unscaled 1D
     electronic carriers) against 15 experimental nuclear spin-orbit splittings (`l = 1..6`) and 7
     exact 85-dps AME2020 two-neutron magic shell gaps `Delta_{2n}`.

Lean companions (`0 sorry`, `0` custom axioms, `0` `R`/`C` imports):
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/LightNucleiV3BondDeficitClosedForm.lean`
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/FramingSpinOrbitBeltScaleBridge.lean`
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mpf  # noqa: E402

import codata_constants as cc  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, q_muon_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, q0_comparison  # noqa: E402
from tetrahedral_3d_electrical_stokes_binding_table_probe import (  # noqa: E402
    belt_magic_closure,
    compute_k2_slot1_invariants_85dps,
    equatorial_belt_len,
)

WORK_DPS = 85
SER_DPS = 65
set_compute_dps(WORK_DPS)

MAGIC_LIST = [2, 8, 20, 28, 50, 82, 126]
MAGIC_SET = set(MAGIC_LIST)


def fmt(val: mpf, digits: int = SER_DPS) -> str:
    """Format an `mpf` as an exact decimal string without `float64`."""
    return mp.nstr(val, digits)


def parse_ame2020_exact_85dps(mas20_path: Path) -> dict[tuple[int, int], tuple[str, int, mpf, bool]]:
    """Parse AME2020 fixed-width ASCII table directly into 85-dps `mpf` via string literals."""
    table: dict[tuple[int, int], tuple[str, int, mpf, bool]] = {}
    with mas20_path.open("r", encoding="utf-8") as fh:
        for line in fh:
            if len(line) < 100 or line[0] not in (" ", "0", "1"):
                continue
            try:
                n_val = int(line[4:9].strip())
                z_val = int(line[9:14].strip())
                a_val = int(line[14:19].strip())
                el = line[20:23].strip()
                bfield = line[54:67].strip()
                if not bfield or bfield == "*":
                    continue
                est = "#" in bfield
                b_per_a_kev = mpf(bfield.replace("#", ""))
                b_total_mev = b_per_a_kev * mpf(a_val) / mpf(1000)
                table[(z_val, n_val)] = (el, a_val, b_total_mev, est)
            except ValueError:
                continue
    return table


def eval_hecke_word_sympy(n_strands: int, letters: list[tuple[sp.Expr, int]], z_sym: sp.Symbol, h_sym: sp.Symbol) -> sp.Expr:
    """Exact permutation-basis Ocneanu/Markov trace over `Q[z, h]`, mirroring Lean `ME`."""

    def swap_at(w: tuple[int, ...], idx: int) -> tuple[int, ...]:
        lst = list(w)
        lst[idx], lst[idx + 1] = lst[idx + 1], lst[idx]
        return tuple(lst)

    def mul_gen(state: dict[tuple[int, ...], sp.Expr], idx: int) -> dict[tuple[int, ...], sp.Expr]:
        out: dict[tuple[int, ...], sp.Expr] = {}
        for perm, coef in state.items():
            w2 = swap_at(perm, idx)
            if perm[idx] < perm[idx + 1]:
                out[w2] = sp.expand(out.get(w2, sp.Integer(0)) + coef)
            else:
                out[perm] = sp.expand(out.get(perm, sp.Integer(0)) + coef * h_sym)
                out[w2] = sp.expand(out.get(w2, sp.Integer(0)) + coef)
        return out

    def tr_basis(m: int, perm: tuple[int, ...]) -> sp.Expr:
        if m == 0:
            return sp.Integer(1)
        m1 = m - 1
        if perm[m1] == m1:
            return tr_basis(m1, perm[:m1])
        b_idx = perm.index(m1)
        w_prime = perm
        for k in range(b_idx, m1):
            w_prime = swap_at(w_prime, k)
        c_gens = list(range(b_idx, m1 - 1))[::-1]
        exp_state: dict[tuple[int, ...], sp.Expr] = {w_prime[:m1]: sp.Integer(1)}
        for g in c_gens:
            exp_state = mul_gen(exp_state, g)
        return sp.expand(
            z_sym * sum(c * tr_basis(m1, p) for p, c in exp_state.items())
        )

    cur: dict[tuple[int, ...], sp.Expr] = {tuple(range(n_strands)): sp.Integer(1)}
    for b_coef, g_idx in letters:
        nxt = mul_gen(cur, g_idx)
        if b_coef != 0:
            for perm, coef in cur.items():
                nxt[perm] = sp.expand(nxt.get(perm, sp.Integer(0)) + b_coef * coef)
        cur = nxt
    return sp.expand(sum(c * tr_basis(n_strands, p) for p, c in cur.items()))


def twice_nilsson_levels(c_ribbon: mpf, d_ribbon: mpf, n_max: int = 7) -> list[tuple[mpf, int, int, int, bool]]:
    """Mirror `RibbonTwistSpinOrbitShapeAndWindow.twiceNilssonCentroidEnergy` (`omega = 1`)."""
    rows: list[tuple[mpf, int, int, int, bool]] = []
    two = mpf(2)
    for n_osc in range(n_max + 1):
        for ell in range(n_osc % 2, n_osc + 1, 2):
            flags = [True] if ell == 0 else [True, False]
            for aligned in flags:
                deg = 2 if ell == 0 else (2 * ell + 2 if aligned else 2 * ell)
                so_term = (
                    mpf(0)
                    if ell == 0
                    else (-mpf(2 * ell) * c_ribbon if aligned else mpf(2 * (ell + 1)) * c_ribbon)
                )
                e_twice = (
                    two * mpf(n_osc)
                    - (mpf(2 * ell * (ell + 1)) - mpf(n_osc * (n_osc + 3))) * d_ribbon
                    + so_term
                )
                rows.append((e_twice, deg, n_osc, ell, aligned))
    rows.sort(key=lambda r: r[0])
    return rows


def score_magic_closures(rows: list[tuple[mpf, int, int, int, bool]], upto: int) -> tuple[int, int, list[int]]:
    """Score top-7 energy gaps up to cumulative occupancy `upto` with zero selection bias."""
    cum = 0
    gaps: list[tuple[int, mpf]] = []
    for idx, (e_val, deg, _, _, _) in enumerate(rows):
        cum += deg
        if cum > upto:
            break
        gap = rows[idx + 1][0] - e_val if idx + 1 < len(rows) else mpf(0)
        gaps.append((cum, gap))
    top7 = sorted(c for c, _ in sorted(gaps, key=lambda g: -g[1])[:7])
    got = set(top7)
    return len(got & MAGIC_SET), len(got - MAGIC_SET), top7


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true", help="skip writing witness JSON")
    args = ap.parse_args()

    set_compute_dps(max(WORK_DPS, mp.mp.dps))
    one, two, three, four = mpf(1), mpf(2), mpf(3), mpf(4)

    # -----------------------------------------------------------------------
    # §1. Exact Symbolic Verification (`Q[z, h]` & `Q(q)`) for `qou-7g4i` & `qou-frso`
    # -----------------------------------------------------------------------
    z_s, h_s, q_s, l_s = sp.symbols("z h q ell", nonzero=True)
    v3_0 = [(sp.Integer(0), 0), (-h_s, 1)] * 3
    v3_1 = [(sp.Integer(0), 1), (-h_s, 2)] * 3

    t3_zh = eval_hecke_word_sympy(3, v3_0, z_s, h_s)
    t4_zh = eval_hecke_word_sympy(4, v3_1 + v3_0, z_s, h_s)

    diff_t3 = sp.expand(t3_zh - (1 + h_s**4 * (z_s**2 - h_s * z_s - 1)))
    diff_t4 = sp.expand(t4_zh - (1 + h_s**4 * (2 + h_s**2) * (z_s**2 - h_s * z_s - 1)))
    diff_sub = sp.expand((t3_zh - t4_zh) - (-h_s**4 * (1 + h_s**2) * (z_s**2 - h_s * z_s - 1)))

    hq_expr = q_s - 1 / q_s
    zd_expr = q_s**3 / (q_s**2 + 1)
    diff_convd_quad = sp.simplify((hq_expr**2 + 4) * (zd_expr**2 - hq_expr * zd_expr - 1) + (3 + hq_expr**2))

    r2_q = sp.cancel(t4_zh.subs({z_s: zd_expr, h_s: hq_expr}) / t3_zh.subs({z_s: zd_expr, h_s: hq_expr}))
    closed_omr2 = hq_expr**4 * (1 + hq_expr**2) * (3 + hq_expr**2) / (4 + hq_expr**2 - 3 * hq_expr**4 - hq_expr**6)
    diff_closed_omr2 = sp.simplify((1 - r2_q) - closed_omr2)

    omr2_h = h_s**4 * (1 + h_s**2) * (3 + h_s**2) / (4 + h_s**2 - 3 * h_s**4 - h_s**6)
    jet_rem_h = h_s**6 * (13 + 13 * h_s**2 + 3 * h_s**4) / (4 * (4 + h_s**2 - 3 * h_s**4 - h_s**6))
    diff_h4_h6_jet = sp.simplify((omr2_h - sp.Rational(3, 4) * h_s**4) - jet_rem_h)

    # `qou-frso` Casimir-belt identity: (2l+1)(2l+3) - (2l-1)(2l+1) = 4(2l+1) = 2*(2(l+1) + 2l)
    diff_casimir_belt = sp.expand(
        ((2 * l_s + 1) * (2 * l_s + 3) - (2 * l_s - 1) * (2 * l_s + 1))
        - 2 * (2 * (l_s + 1) + 2 * l_s)
    )
    belt_vs_intruder_deg = all(
        equatorial_belt_len(ell) == 2 * ell + 2 for ell in range(1, 13)
    )
    derived_belt_closures = [belt_magic_closure(k) for k in range(7)]

    # Exact hexagon vertices of `InZeroFPSevenMagicGapChamber(1, C, D)`
    c_var, d_var = sp.symbols("C D", real=True)
    facet_eqs = [
        12 * c_var + 5 * d_var - 1,
        8 * c_var + 18 * d_var - 1,
        -3 * c_var + 47 * d_var - 1,
        14 * c_var + 6 * d_var - 1,
        8 * c_var + 23 * d_var - 1,
        5 * c_var + 33 * d_var - 1,
    ]
    hex_verts: list[tuple[sp.Rational, sp.Rational]] = []
    for i in range(len(facet_eqs)):
        for j in range(i + 1, len(facet_eqs)):
            sol = sp.solve([facet_eqs[i], facet_eqs[j]], [c_var, d_var])
            if sol:
                cv, dv = sol[c_var], sol[d_var]
                if (
                    12 * cv + 5 * dv <= 1
                    and 8 * cv + 18 * dv <= 1
                    and -3 * cv + 47 * dv <= 1
                    and 14 * cv + 6 * dv >= 1
                    and 8 * cv + 23 * dv >= 1
                    and 5 * cv + 33 * dv >= 1
                ):
                    hex_verts.append((cv, dv))
    hex_verts = sorted(set(hex_verts), key=lambda p: (p[0], p[1]))
    c_min_hex = min(v[0] for v in hex_verts)
    c_max_hex = max(v[0] for v in hex_verts)
    d_min_hex = min(v[1] for v in hex_verts)
    d_max_hex = max(v[1] for v in hex_verts)

    assert diff_t3 == 0 and diff_t4 == 0 and diff_sub == 0
    assert diff_convd_quad == 0 and diff_closed_omr2 == 0 and diff_h4_h6_jet == 0
    assert diff_casimir_belt == 0 and belt_vs_intruder_deg and derived_belt_closures == MAGIC_LIST
    assert c_min_hex == sp.Rational(41, 676) and c_max_hex == sp.Rational(4, 53)
    assert d_min_hex == sp.Rational(1, 53) and d_max_hex == sp.Rational(11, 430)

    # -----------------------------------------------------------------------
    # §2. Cross-Check Existing Light-Nuclei (`A = 2, 3, 4`) & 36-Cell Witnesses
    # -----------------------------------------------------------------------
    w_a23 = json.loads(
        (REPO / "computations/probes/light_nuclei_a2_a3/light-nuclei-a2-a3.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )
    w_a3_all = json.loads(
        (REPO / "computations/probes/light_nuclei_a2_a3/light-nuclei-a3-all-pairs.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )
    w_he4_all = json.loads(
        (REPO / "computations/probes/light_nuclei_a2_a3/he4-all-pairs-exact.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )
    n_chain_rows = len(w_a23["rows"])
    n_a3_all_rows = len(w_a3_all.get("cells", w_a3_all.get("rows", [])))
    n_he4_all_rows = len(w_he4_all.get("cells", w_he4_all.get("rows", [])))

    # -----------------------------------------------------------------------
    # §3. Experimental Comparison Targets (Entered Strictly at Comparison Boundary)
    # -----------------------------------------------------------------------
    q_proton = q_at(WORK_DPS)
    q_muon = q_muon_at(WORK_DPS)

    m_e_mev = mpf(codata("electron mass energy equivalent in MeV").value_str)
    m_p_mev = mpf(codata("proton mass energy equivalent in MeV").value_str)
    m_pi_0 = mpf(str(cc.M_PI_0_MEV_VALIDATION))
    m_pi_pm = mpf(str(cc.M_PI_PM_MEV_VALIDATION))
    m_pi_iso = (two * m_pi_pm + m_pi_0) / three

    # 15 experimental nuclear spin-orbit doublet splittings across l = 1..6:
    #   - 11 doubly-magic +/- 1 doublets (`framing_spin_orbit_dirac_scale_probe.py`)
    #   - 4 canonical n_r = 0 heavy intruder splittings (`90Zr 1g`, `132Sn 1g`, `208Pb 1h`, `208Pb 1i`)
    #     from Bohr & Mottelson Vol. I Table 2-2 & Schwierz, Wiedenhover & Volya (2007), arXiv:0709.3525
    so_doublets = [
        ("15N_1p", 15, 0, 1, mpf("6.3238")),
        ("15O_1p", 15, 0, 1, mpf("6.1763")),
        ("17O_1d", 17, 0, 2, mpf("5.0848")),
        ("17F_1d", 17, 0, 2, mpf("4.9999")),
        ("41Ca_1f", 41, 0, 3, mpf("6.4700")),
        ("90Zr_1g_intruder", 90, 0, 4, mpf("6.5000")),
        ("132Sn_1g_intruder", 132, 0, 4, mpf("6.1200")),
        ("208Pb_1h_intruder", 208, 0, 5, mpf("5.5620")),
        ("208Pb_1i_intruder", 208, 0, 6, mpf("5.8400")),
        ("49Ca_2p", 49, 1, 1, mpf("2.0230")),
        ("91Zr_2d", 91, 1, 2, mpf("2.0420")),
        ("133Sn_2f", 133, 1, 3, mpf("2.0050")),
        ("207Pb_3p", 207, 2, 1, mpf("0.8977")),
        ("207Pb_2f", 207, 1, 3, mpf("1.7702")),
        ("209Pb_2g", 209, 1, 4, mpf("2.4910")),
    ]

    ame_table = parse_ame2020_exact_85dps(REPO / "computations/data/ame2020.mas20.txt")
    magic_gap_nuclei = [
        ("16O_N8", 8, 8, 1),
        ("40Ca_N20", 20, 20, 2),
        ("48Ca_N28", 20, 28, 3),
        ("56Ni_N28", 28, 28, 3),
        ("90Zr_N50", 40, 50, 4),
        ("132Sn_N82", 50, 82, 5),
        ("208Pb_N126", 82, 126, 6),
    ]

    wb = WitnessBuilder("framing-spin-orbit-belt-scale", engine="mpmath")
    wb.set_description(
        "85-dps SymPy + mpmath zero-fit derivation and benchmark for beans `qou-7g4i` and `qou-frso` "
        "(Lean companions `QOU/Nuclear/LightNucleiV3BondDeficitClosedForm.lean` and "
        "`QOU/Nuclear/FramingSpinOrbitBeltScaleBridge.lean`): "
        "(1) proves from first principles on the Hecke permutation-basis Ocneanu/Markov trace that "
        "1 - r_2 = h^4(1+h^2)(3+h^2)/(4+h^2-3h^4-h^6) = 0.001502839... and ln(1/r_2) = 0.001503970... < 0.0021, "
        "capping any single-bond readout B_2 < 0.0021*E; "
        "(2) unifies the Jones-Wenzl ribbon-twist 2l+1 Casimir spin-orbit shape with `#10835`'s "
        "2(l+1) equatorial q-tetrahedron belt perimeter across [2, 8, 20, 28, 50, 82, 126], certifies "
        "the exact (41/676, 4/53) hexagonal projection of InZeroFPSevenMagicGapChamber, and benchmarks "
        "all 10 parameter-free QOU energy carriers against 15 nuclear spin-orbit splittings and 7 "
        "AME2020 two-neutron magic shell gaps at both q_p and q_mu."
    )

    wb.add_assertion(
        name="qou_7g4i_symbolic_v3_traces_and_closed_form_exact",
        computed=str(
            int(diff_t3 == 0 and diff_t4 == 0 and diff_sub == 0 and diff_convd_quad == 0 and diff_closed_omr2 == 0 and diff_h4_h6_jet == 0)
        ),
        expected="1",
        tolerance="0",
        source="Exact Q[z, h] and Q(q) identity check for tr_3(V^3), tr_4(V_1^3 V_0^3), and 1 - r_2",
    )
    wb.add_assertion(
        name="qou_frso_casimir_belt_and_hexagon_projection_exact",
        computed=str(
            int(
                diff_casimir_belt == 0
                and belt_vs_intruder_deg
                and derived_belt_closures == MAGIC_LIST
                and c_min_hex == sp.Rational(41, 676)
                and c_max_hex == sp.Rational(4, 53)
            )
        ),
        expected="1",
        tolerance="0",
        source="C(2l+1)-C(2l-1) = 2(m_l + m_{l-1}), m_l = 2j_+ + 1, and hexagon C/omega in (41/676, 4/53)",
    )

    wb.add_data("symbolic_identities", {
        "tr3_V3_generic_zh": "1 + h^4 * (z^2 - h*z - 1)",
        "tr4_V3_two_bond_generic_zh": "1 + h^4 * (2 + h^2) * (z^2 - h*z - 1)",
        "convD_cleared_hecke_quadratic": "(h^2 + 4) * (z_D^2 - h*z_D - 1) = -(3 + h^2)",
        "one_minus_r2_closed_form": "h^4 * (1 + h^2) * (3 + h^2) / (4 + h^2 - 3*h^4 - h^6)",
        "one_minus_r2_h4_h6_jet": "(3/4)*h^4 + h^6*(13 + 13*h^2 + 3*h^4) / (4*(4 + h^2 - 3*h^4 - h^6))",
        "casimir_belt_identity": "(2*ell + 1)*(2*ell + 3) - (2*ell - 1)*(2*ell + 1) = 2*(equatorialBeltLen(ell) + equatorialBeltLen(ell - 1))",
        "zero_fp_chamber_c_over_omega_interval": [str(c_min_hex), str(c_max_hex)],
        "zero_fp_chamber_d_over_omega_interval": [str(d_min_hex), str(d_max_hex)],
        "zero_fp_chamber_vertices": [[str(v[0]), str(v[1])] for v in hex_verts],
        "light_nuclei_witness_cell_counts": {
            "chain_a2_a3_rows": n_chain_rows,
            "a3_all_pairs_cells": n_a3_all_rows,
            "he4_all_pairs_cells": n_he4_all_rows,
        },
    })

    pins_data: dict[str, object] = {}

    print("=" * 98)
    print("85-DPS ZERO-FIT `qou-7g4i` (V^3 BOND DEFICIT) & `qou-frso` (RIBBON/BELT SPIN-ORBIT SCALE) PROBE")
    print("=" * 98)
    print("  Symbolic Q[z,h] & Q(q) checks (tr_3, tr_4, conv-D, 1-r_2, Casimir=belt, hexagon) : PASS (0 diff)")
    print(f"  InZeroFPSevenMagicGapChamber (`cum <= 184`) exact projection : C/w in ({c_min_hex}, {c_max_hex}), D/w in ({d_min_hex}, {d_max_hex})")
    print()

    for pin_name, q_val in [("proton", q_proton), ("muon", q_muon)]:
        inv_q = one / q_val
        h_val = q_val - inv_q
        x_val = h_val**2
        hbar_q = one - inv_q
        qn = lambda m: (q_val**m - q_val ** (-m)) / h_val

        # --- Part A: `qou-7g4i` exact 85-dps `V^3` bond deficit & energy cap ---
        den_free = four + x_val - three * (x_val**2) - (x_val**3)
        den_bond = four + x_val - mpf(6) * (x_val**2) - mpf(5) * (x_val**3) - (x_val**4)
        num_def = (x_val**2) * (one + x_val) * (three + x_val)
        one_minus_r2 = num_def / den_free
        r2_val = den_bond / den_free
        ln_inv_r2 = -mp.log(r2_val)
        pade_upper = num_def / den_bond

        # `#10835` 3D q-tetrahedral & belt-hinge scales at `q_val`
        rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
        eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
        slot1 = compute_k2_slot1_invariants_85dps(q_val)
        q_m1_lin = (one + q_val) / (hbar_q**3)
        b_pair_mev = m_e_mev * q_m1_lin * slot1["b1_k2_markov"]
        w_face_mev = b_pair_mev * rho_q1
        w_tet_mev = b_pair_mev * (rho_q1**2)
        w_hinge_mev = w_tet_mev * eta_tv
        w_occ_mev = qn(2) * w_hinge_mev

        e0_mev = m_e_mev / (q_val * (q_val - one))
        v_reeb_mp_mev = m_p_mev * (hbar_q**2)
        v_dirac_mp_mev = m_p_mev * inv_q * (hbar_q**2)
        v_reeb_me_mev = m_e_mev * (hbar_q**2)
        hw00_pion_iso = two * (m_pi_iso**2) / m_p_mev

        # Single-bond `B_2` upper bounds across canonical energy units
        b2_cap_rows = []
        for u_name, e_unit in [
            ("E_0(q) = m_e/(q(q-1))", e0_mev),
            ("b_pair (#10835 K_2 slot-1)", b_pair_mev),
            ("w_tet = rho_Q1^2 * b_pair", w_tet_mev),
            ("m_p * hbar_q^2", v_reeb_mp_mev),
            ("m_p (bare nucleon rest mass)", m_p_mev),
        ]:
            b2_log = e_unit * ln_inv_r2
            b2_lin = e_unit * one_minus_r2
            b2_pade = e_unit * pade_upper
            b2_cap_rows.append({
                "energy_unit": u_name,
                "E_MeV": fmt(e_unit),
                "B2_linear_MeV": fmt(b2_lin),
                "B2_log_MeV": fmt(b2_log),
                "B2_pade_upper_MeV": fmt(b2_pade),
                "strictly_below_0p0021_E": bool(b2_log <= b2_pade < mpf("0.0021") * e_unit),
            })

        wb.add_assertion(
            name=f"pin_{pin_name}_v3_bond_deficit_below_0p0021",
            computed="1" if (mpf(0) < one_minus_r2 < ln_inv_r2 <= pade_upper < mpf("0.0021")) else "0",
            expected="1",
            tolerance="0",
            source=f"0 < 1 - r_2 < -ln(r_2) <= (1 - r_2)/r_2 < 21/10000 at {pin_name} pin",
        )

        # --- Part B: `qou-frso` dimensionless coupling placement (`upto = 140` vs `cum <= 184`) ---
        c_dirac_half = (q_val - one) / two
        c_tv_half = eta_tv / two
        c_kenyon = rho_q1 * c_dirac_half
        d_nilsson = mpf(11) / mpf(500)

        hits_d_140, fps_d_140, top_d_140 = score_magic_closures(
            twice_nilsson_levels(c_dirac_half, c_dirac_half / two), upto=140
        )
        hits_d_184, fps_d_184, top_d_184 = score_magic_closures(
            twice_nilsson_levels(c_dirac_half, c_dirac_half / two), upto=184
        )
        hits_k_184, fps_k_184, top_k_184 = score_magic_closures(
            twice_nilsson_levels(c_kenyon, d_nilsson), upto=184
        )

        wb.add_assertion(
            name=f"pin_{pin_name}_kenyon_dirac_inside_184_zero_fp_chamber",
            computed="1" if (hits_k_184 == 7 and fps_k_184 == 0 and top_k_184 == MAGIC_LIST) else "0",
            expected="1",
            tolerance="0",
            source=f"C_K = rho_Q1*(q-1)/2 with D = 11/500 achieves 7/7 (0 FP) up to cum <= 184 at {pin_name}",
        )

        # --- Part C: Zero-fit MeV spin-orbit carrier benchmark across all 15 doublets ---
        carriers = [
            (
                "C1_qtet_w3_A_neg1_3",
                "w_3(q) * (2l + 1) * A^{-1/3} [#10835 3D q-tetrahedron cell carrier]",
                lambda a_num, ell: w_tet_mev * mpf(2 * ell + 1) * (mpf(a_num) ** (-one / three)),
            ),
            (
                "C2_plaquette_w2_A_neg1_3",
                "w_2(q) * (2l + 1) * A^{-1/3} [#10835 2D Yekutieli plaquette carrier]",
                lambda a_num, ell: w_face_mev * mpf(2 * ell + 1) * (mpf(a_num) ** (-one / three)),
            ),
            (
                "C3_pair_bpair_A_neg1_3",
                "b_pair(q) * (2l + 1) * A^{-1/3} [#10835 1-skeleton pair carrier]",
                lambda a_num, ell: b_pair_mev * mpf(2 * ell + 1) * (mpf(a_num) ** (-one / three)),
            ),
            (
                "C4_belt_port_occlusion_unscaled",
                "[2]_q * w_hinge(q) * (2l + 1) [#10835 roof port-occlusion quantum, no A-factor]",
                lambda _a_num, ell: w_occ_mev * mpf(2 * ell + 1),
            ),
            (
                "C5_tv_hinge_unscaled",
                "w_hinge(q) * (2l + 1) = w_3 * eta_TV * (2l + 1) [#10835 bare TV hinge]",
                lambda _a_num, ell: w_hinge_mev * mpf(2 * ell + 1),
            ),
            (
                "C6_reeb_surface_mp_hbar2_A_neg2_3",
                "m_p * (1 - q^{-1})^2 * (2l + 1) * A^{-2/3} [Reeb/Thomas surface scaling]",
                lambda a_num, ell: v_reeb_mp_mev * mpf(2 * ell + 1) * (mpf(a_num) ** (-two / three)),
            ),
            (
                "C7_dirac_cross_mp_qinv_hbar2_A_neg2_3",
                "m_p * q^{-1} * (1 - q^{-1})^2 * (2l + 1) * A^{-2/3} [Dirac cross * Reeb surface]",
                lambda a_num, ell: v_dirac_mp_mev * mpf(2 * ell + 1) * (mpf(a_num) ** (-two / three)),
            ),
            (
                "C8_hadronic_2E0_A_neg2_3",
                "2 * E_0(q) * (2l + 1) * A^{-2/3} [Hadronic 2 m_e/(q(q-1)) surface scaling]",
                lambda a_num, ell: (two * e0_mev) * mpf(2 * ell + 1) * (mpf(a_num) ** (-two / three)),
            ),
            (
                "C9_pion_compton_nilsson_A_neg1_3",
                "((q - 1)/2) * (2 m_pi^2 / m_p) * (2l + 1) * A^{-1/3} [Pion-Compton Nilsson]",
                lambda a_num, ell: c_dirac_half * hw00_pion_iso * mpf(2 * ell + 1) * (mpf(a_num) ** (-one / three)),
            ),
            (
                "C10_bare_electronic_reeb_me_hbar2",
                "m_e * (1 - q^{-1})^2 * (2l + 1) [Unscaled 1D electronic Reeb square]",
                lambda _a_num, ell: v_reeb_me_mev * mpf(2 * ell + 1),
            ),
        ]

        carrier_scores: dict[str, object] = {}
        for c_key, c_desc, c_fn in carriers:
            rows_d = []
            errs_all: list[mpf] = []
            errs_nr0: list[mpf] = []
            errs_nr_pos: list[mpf] = []
            ratios_all: list[mpf] = []
            for d_tag, a_num, n_rad, ell, de_exp in so_doublets:
                pred = c_fn(a_num, ell)
                ratio_pm = pred / de_exp
                rel_err = (pred - de_exp) / de_exp
                errs_all.append(abs(rel_err))
                ratios_all.append(ratio_pm)
                if n_rad == 0:
                    errs_nr0.append(abs(rel_err))
                else:
                    errs_nr_pos.append(abs(rel_err))
                rows_d.append({
                    "doublet": d_tag,
                    "A": a_num,
                    "n_radial": n_rad,
                    "ell": ell,
                    "two_ell_plus_1": 2 * ell + 1,
                    "belt_len_2_ell_plus_2": 2 * (ell + 1),
                    "exp_MeV": fmt(de_exp),
                    "pred_MeV": fmt(pred),
                    "pred_over_meas": fmt(ratio_pm),
                    "rel_err_pct": fmt(rel_err * mpf(100)),
                })
            mare_all = mp.fsum(errs_all) / mpf(len(errs_all)) * mpf(100)
            mare_nr0 = mp.fsum(errs_nr0) / mpf(len(errs_nr0)) * mpf(100)
            mare_nr_pos = mp.fsum(errs_nr_pos) / mpf(len(errs_nr_pos)) * mpf(100)
            mean_ratio = mp.fsum(ratios_all) / mpf(len(ratios_all))
            carrier_scores[c_key] = {
                "formula": c_desc,
                "mean_pred_over_meas": fmt(mean_ratio),
                "mare_all_15_doublets_pct": fmt(mare_all),
                "mare_nodeless_nr0_9_doublets_pct": fmt(mare_nr0),
                "mare_radial_excited_nr_ge1_6_doublets_pct": fmt(mare_nr_pos),
                "doublets": rows_d,
            }

        # --- Part D: 7 AME2020 two-neutron magic shell gaps vs `#10835` equatorial belt lock ---
        shell_gap_rows = []
        belt_lock_errs_heavy: list[mpf] = []
        for tag, z_v, n_v, ell_intr in magic_gap_nuclei:
            _, a_v, b_0, est_0 = ame_table[(z_v, n_v)]
            _, _, b_m2, est_m2 = ame_table[(z_v, n_v - 2)]
            _, _, b_p2, est_p2 = ame_table[(z_v, n_v + 2)]
            delta_2n = (b_0 - b_m2) - (b_p2 - b_0)
            m_belt = equatorial_belt_len(ell_intr)
            belt_hoop_mev = mpf(m_belt) * w_hinge_mev
            rel_hoop = (belt_hoop_mev - delta_2n) / delta_2n
            if n_v >= 28:
                belt_lock_errs_heavy.append(abs(rel_hoop))
            shell_gap_rows.append({
                "nuclide": tag,
                "Z": z_v,
                "N": n_v,
                "A": a_v,
                "intruder_ell": ell_intr,
                "belt_len_m_ell": m_belt,
                "exp_Delta_2n_MeV": fmt(delta_2n),
                "belt_hoop_m_ell_w_hinge_MeV": fmt(belt_hoop_mev),
                "belt_hoop_over_meas": fmt(belt_hoop_mev / delta_2n),
                "belt_hoop_rel_err_pct": fmt(rel_hoop * mpf(100)),
                "experimental_non_estimated": not (est_0 or est_m2 or est_p2),
            })
        mare_belt_hoop_heavy = mp.fsum(belt_lock_errs_heavy) / mpf(len(belt_lock_errs_heavy)) * mpf(100)

        pins_data[pin_name] = {
            "q0": fmt(q_val),
            "h0": fmt(h_val),
            "hbar_q": fmt(hbar_q),
            "qou_7g4i_v3_bond_deficit": {
                "r2_ratio": fmt(r2_val),
                "one_minus_r2": fmt(one_minus_r2),
                "minus_ln_r2": fmt(ln_inv_r2),
                "pade_upper_one_minus_r2_over_r2": fmt(pade_upper),
                "cap_0p0021_margin": fmt(mpf("0.0021") - pade_upper),
                "single_bond_B2_by_energy_unit": b2_cap_rows,
            },
            "derived_3d_simplicial_and_dirac_scales_MeV": {
                "b_pair_MeV": fmt(b_pair_mev),
                "w_face_MeV": fmt(w_face_mev),
                "w_tet_MeV": fmt(w_tet_mev),
                "w_hinge_MeV": fmt(w_hinge_mev),
                "w_port_occlusion_MeV": fmt(w_occ_mev),
                "rho_Q1": fmt(rho_q1),
                "eta_TV": fmt(eta_tv),
                "E_0_MeV": fmt(e0_mev),
                "mp_hbar_q_sq_MeV": fmt(v_reeb_mp_mev),
                "me_hbar_q_sq_MeV": fmt(v_reeb_me_mev),
            },
            "dimensionless_closure_placement": {
                "c_dirac_half": fmt(c_dirac_half),
                "c_tv_half": fmt(c_tv_half),
                "c_kenyon_dirac_half": fmt(c_kenyon),
                "dirac_upto_140": {"hits": hits_d_140, "fps": fps_d_140, "top7": top_d_140},
                "dirac_upto_184": {"hits": hits_d_184, "fps": fps_d_184, "top7": top_d_184},
                "kenyon_dirac_upto_184": {"hits": hits_k_184, "fps": fps_k_184, "top7": top_k_184},
            },
            "spin_orbit_carrier_benchmarks": carrier_scores,
            "ame2020_magic_shell_gaps_vs_belt_hoop": {
                "mare_intruder_closures_N_ge_28_pct": fmt(mare_belt_hoop_heavy),
                "rows": shell_gap_rows,
            },
        }

        print(f"--- PIN: {pin_name.upper()} (q = {mp.nstr(q_val, 24)}) ---")
        print(
            f"  [qou-7g4i] 1 - r_2 = {mp.nstr(one_minus_r2, 16)} | "
            f"-ln(r_2) = {mp.nstr(ln_inv_r2, 16)} | (1-r_2)/r_2 = {mp.nstr(pade_upper, 16)} < 0.0021"
        )
        print(
            f"             B_2(E_0) = {mp.nstr(e0_mev * ln_inv_r2 * 1000, 6)} keV | "
            f"B_2(b_pair) = {mp.nstr(b_pair_mev * ln_inv_r2 * 1000, 6)} keV (vs 2H AME 2224.57 keV)"
        )
        print(
            f"  [qou-frso] Closure tests: Dirac<=140 -> {hits_d_140}/7 ({fps_d_140} FP) | "
            f"Dirac<=184 -> {hits_d_184}/7 ({fps_d_184} FP) | "
            f"Kenyon*Dirac<=184 -> {hits_k_184}/7 ({fps_k_184} FP)"
        )
        print("  Zero-fit spin-orbit carriers (15 doublets: 9 nodeless n_r=0 + 6 radial n_r>=1):")
        for c_key, _, _ in carriers:
            sc = carrier_scores[c_key]
            print(
                f"    {c_key:36s}: Pred/Meas = {mp.nstr(mpf(sc['mean_pred_over_meas']), 4):>6s} | "
                f"all-15 MARE = {mp.nstr(mpf(sc['mare_all_15_doublets_pct']), 4):>6s}% | "
                f"n_r=0 (9) = {mp.nstr(mpf(sc['mare_nodeless_nr0_9_doublets_pct']), 4):>6s}% | "
                f"n_r>=1 (6) = {mp.nstr(mpf(sc['mare_radial_excited_nr_ge1_6_doublets_pct']), 4):>6s}%"
            )
        print(
            f"  Equatorial belt lock m_l * w_hinge vs AME2020 Delta_2n (N=28,50,82,126): "
            f"MARE = {mp.nstr(mare_belt_hoop_heavy, 4)}%"
        )
        print()

    wb.add_data("pins", pins_data)
    wb.add_caveat(
        "Honest scope & S_leak separation (`qou-7g4i`, `qou-frso`): "
        "(1) `qou-7g4i`: The ruled 1-channel V^3 = (sigma sigma^{-1})^3 Markov ratio satisfies "
        "1 - r_2 = h^4(1+h^2)(3+h^2)/(4+h^2-3h^4-h^6) = 0.00150284 at q_p, so any single-bond readout "
        "B_2 <= E * ln(1/r_2) < 0.0021 * E stays at the keV scale unless multiplied by the activated "
        "Byers-Yang cubic loop-current factor q_0 M_1(q_0^{-1}) = (1+q_0)/hbar_q^3 and 3D q-tetrahedral "
        "simplicial face/cell weights (`#10827`, `#10835`); "
        "(2) `qou-frso`: The 2l+1 spin-orbit shape and its identity with the 2(l+1) equatorial belt "
        "perimeter are parameter-free theorems, whereas closure ordering holds across an open window "
        "C/omega in (41/676, 4/53) and leaves radial node (n_r >= 1 vs n_r = 0) matrix elements open: "
        "`#10835`'s 3D q-tetrahedral carrier w_3*(2l+1)*A^{-1/3} matches nodeless n_r = 0 spin-orbit "
        "splittings (including 1f, 1g, 1h, 1i intruders), while Reeb surface scaling "
        "m_p*(1-q^{-1})^2*(2l+1)*A^{-2/3} matches A >= 41 radial-node doublets."
    )

    if args.dry_run:
        print("Dry run complete; skipping witness write.")
        return 0

    out_path = wb.save(
        q0_comparison(
            muon=mp.nstr(q_muon, 50),
            proton=Q_50_DIGIT_STR,
            reason=(
                "evaluates the exact `qou-7g4i` V^3 bond deficit 1 - r_2 < 0.0021 and the `qou-frso` "
                "ribbon/equatorial-belt spin-orbit energy carriers against 15 nuclear spin-orbit "
                "splittings and 7 AME2020 magic shell gaps at both q_p and q_mu"
            ),
        )
    )
    print(f"Witness written to: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
