#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy identities and dual-engine 120/115/85-dps FLINT+mpmath genus ladder for F36 (1/alpha_tree(g; q) = q [2g+1]_q [2g+2]_q), F3 Markov neutrino ratio, and the simultaneous g=4 Bring-surface fourfold uniqueness lock across g = 1..6.
"""Dual-engine 120/115/85-dps witness probe for Generic-Genus F36 & Simultaneous Bring g=4 Lock.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.GenericGenusF36FineStructureAndSimultaneousBringLockBridge`:
  1. Generic genus-g electromagnetic torus-knot coupling 1/alpha_tree(g; q) = q [2g+1]_q [2g+2]_q
     across g = 1..6, verifying classical limits (2g+1)(2g+2) = 12, 30, 56, 90, 132, 182 and
     unique corridor landing in [100, 180] at Bring genus g = 4 (137.03... at canonical q_0).
  2. F3 Markov neutrino ratio R_nu = 16 h^2 / [2]_q^2 = 16 (q^2 - 1)^2 / (q^2 + 1)^2 at q_0.
  3. Simultaneous fourfold g = 4 Bring-surface uniqueness lock combining N12 (2g - 2 = 6),
     F1 (|W(C_g)| = 384), F2 (2(2g - 1) = 14 = dim G_2), and F36 (1/alpha_tree in [100, 180]).

Zero numerical quadrature, zero fitted parameters (`fitted_parameters = 0`),
zero model selection (`selected = "none"`), zero premature retirements
(`fake_retirements = 0`), zero raw JSON floats.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

_THIS = Path(__file__).resolve()
_REPO_ROOT = _THIS.parents[2]
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_REPO_ROOT / "scripts"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
MP_DPS = 115
OUT_DPS = 85

flint.ctx.dps = WORK_DPS


def _arb_mid_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(12, radius=False)


def _rel_diff_mp(a_str_cmp: str, b_mp: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_str_cmp)
        denom = abs(b_mp)
        if denom == 0:
            return abs(a_mp - b_mp)
        return abs(a_mp - b_mp) / denom


def _cheb_u(n: int, x):
    """Evaluate Chebyshev U_n(x) = [n]_q at x = q + 1/q."""
    if n == 0:
        return x * 0
    if n == 1:
        return x * 0 + 1
    u0 = x * 0
    u1 = x * 0 + 1
    for _ in range(2, n + 1):
        u0, u1 = u1, x * u1 - u0
    return u1


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    q, m_s, x_s = sp.symbols("q M x")
    qi = 1 / q
    xq = q + qi
    hq = q - qi

    def cheb_sp(n: int, arg):
        u0, u1 = sp.Integer(0), sp.Integer(1)
        if n == 0:
            return u0
        if n == 1:
            return u1
        for _ in range(2, n + 1):
            u0, u1 = u1, sp.expand(arg * u1 - u0)
        return u1

    def cheb_scaled_sp(n: int, m_val, big_x):
        u0, u1 = sp.Integer(0), sp.Integer(1)
        if n == 0:
            return u0
        if n == 1:
            return u1
        for _ in range(2, n + 1):
            u0, u1 = u1, sp.expand(big_x * u1 - m_val**2 * u0)
        return u1

    r_nu = 16 * hq**2 / xq**2

    checks: dict[str, str] = {
        "f36_classical_g3_eq_56": str(
            sp.simplify(cheb_sp(7, sp.Integer(2)) * cheb_sp(8, sp.Integer(2)) - 56)
        ),
        "f36_classical_g4_eq_90": str(
            sp.simplify(cheb_sp(9, sp.Integer(2)) * cheb_sp(10, sp.Integer(2)) - 90)
        ),
        "f36_classical_g5_eq_132": str(
            sp.simplify(cheb_sp(11, sp.Integer(2)) * cheb_sp(12, sp.Integer(2)) - 132)
        ),
        "cheb_scaled_law_n9": str(
            sp.simplify(cheb_scaled_sp(9, m_s, m_s * x_s) - m_s**8 * cheb_sp(9, x_s))
        ),
        "cheb_scaled_law_n10": str(
            sp.simplify(cheb_scaled_sp(10, m_s, m_s * x_s) - m_s**9 * cheb_sp(10, x_s))
        ),
        "hx_lo_110_factorization": str(
            sp.simplify(q * (110 * xq - 221) - (10 * q - 11) * (11 * q - 10))
        ),
        "hx_hi_700_factorization": str(
            sp.simplify(q * (700 * xq - 1409) - (25 * q - 28) * (28 * q - 25))
        ),
        "f3_markov_q3_sub_3_form": str(
            sp.simplify(xq**2 * r_nu - 16 * (cheb_sp(3, xq) - 3))
        ),
        "f3_markov_positive_exponent_form": str(
            sp.simplify((q**2 + 1) ** 2 * r_nu - 16 * (q**2 - 1) ** 2)
        ),
        "fourfold_bring_g4_integers": str(
            sp.simplify(
                (2 * sp.Integer(4) - 2 - 6) ** 2
                + (2**4 * sp.factorial(4) - 384) ** 2
                + (2 * (2 * sp.Integer(4) - 1) - 14) ** 2
            )
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Compute the full g = 1..6 F36 torus-knot coupling ladder & F3 ratio in FLINT + mpmath."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    qi_arb = flint.arb(1) / q_arb
    x0_arb = q_arb + qi_arb
    h0_arb = q_arb - qi_arb

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        x0_mp = q_mp + qi_mp
        h0_mp = q_mp - qi_mp

    records: dict[str, dict[str, str]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)

    def _record(name: str, a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel, max_rad
        with mp.workdps(MP_DPS):
            a_str_out = _arb_mid_str(a_val, OUT_DPS)
            a_str_cmp = _arb_mid_str(a_val, MP_DPS)
            r_str = _arb_rad_str(a_val)
            m_str = mp.nstr(m_val, OUT_DPS)
            rd = _rel_diff_mp(a_str_cmp, m_val)
            if rd > max_rel:
                max_rel = rd
            rel_rad = a_val.rad() / abs(a_val.mid()) if a_val.mid() != 0 else a_val.rad()
            if rel_rad > max_rad:
                max_rad = rel_rad
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }

    _record("q0", q_arb, q_mp)

    # F3 Markov neutrino ratio at canonical q_0
    rnu_arb = flint.arb(16) * h0_arb**2 / x0_arb**2
    with mp.workdps(MP_DPS):
        rnu_mp = mp.mpf(16) * h0_mp**2 / x0_mp**2
    _record("f3_markov_neutrino_ratio_Rnu", rnu_arb, rnu_mp)

    # F36 generic-genus g = 1..6 ladder + simultaneous fourfold g=4 Bring check
    genus_table: dict[str, dict[str, object]] = {}
    alpha_by_g_mp: dict[int, mp.mpf] = {}
    weyl_ord = 1
    corridor_genera: list[int] = []
    fourfold_genera: list[int] = []

    for g in range(1, 7):
        weyl_ord *= 2 * g
        u1_arb = _cheb_u(2 * g + 1, x0_arb)
        u2_arb = _cheb_u(2 * g + 2, x0_arb)
        ainv_arb = q_arb * u1_arb * u2_arb

        with mp.workdps(MP_DPS):
            u1_mp = _cheb_u(2 * g + 1, x0_mp)
            u2_mp = _cheb_u(2 * g + 2, x0_mp)
            ainv_mp = q_mp * u1_mp * u2_mp

        alpha_by_g_mp[g] = ainv_mp
        _record(f"f36_alphaInvTree_g{g}", ainv_arb, ainv_mp)

        in_corr = bool(mp.mpf(100) <= ainv_mp <= mp.mpf(180))
        n12_ok = (2 * g - 2) == 6
        f1_ok = weyl_ord == 384
        f2_ok = (2 * (2 * g - 1)) == 14
        if in_corr:
            corridor_genera.append(g)
        if in_corr and n12_ok and f1_ok and f2_ok:
            fourfold_genera.append(g)

        genus_table[f"g={g}"] = {
            "g": g,
            "knotPair": f"([{2 * g + 1}]_q, [{2 * g + 2}]_q)",
            "classicalLimit": (2 * g + 1) * (2 * g + 2),
            "alphaInvTreeAtQ0": _arb_mid_str(ainv_arb, 24),
            "inAtomicCorridor100to180": in_corr,
            "n12Euler2gSub2": 2 * g - 2,
            "f1WeylCOrder": weyl_ord,
            "f2SeesawIndex": 2 * (2 * g - 1),
            "allFourBringLocks": (in_corr and n12_ok and f1_ok and f2_ok),
        }

    with mp.workdps(MP_DPS):
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        q0_bracket_ok = bool(mp.mpf("1.10") <= q_mp <= mp.mpf("1.12"))
        strict_mono_ok = bool(
            alpha_by_g_mp[1]
            < alpha_by_g_mp[2]
            < alpha_by_g_mp[3]
            < alpha_by_g_mp[4]
            < alpha_by_g_mp[5]
            < alpha_by_g_mp[6]
        )
        unique_g4_ok = corridor_genera == [4] and fourfold_genera == [4]

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "genusLadderTable": genus_table,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRelRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRelRadiusBelow1e112": rad_ok,
            "q0InsideBracket110to112": q0_bracket_ok,
            "f36StrictGenusMonotonicity1to6": strict_mono_ok,
            "uniqueBringG4CorridorAndFourfoldLock": unique_g4_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generic-Genus F36 Fine-Structure Coupling & Simultaneous Bring g=4 Lock Probe"
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Run all checks and print summary without writing witness JSON.",
    )
    args = parser.parse_args()

    sym = run_symbolic_identities()
    dual = run_dual_engine_witness()

    assertions = [
        (
            "sympy_all_ten_f36_f3_bring_identities_zero_defect",
            bool(sym["allZero"]),
            f"count={sym['count']}",
        ),
        (
            "dual_engine_flint_vs_mpmath_below_1e110",
            bool(dual["checks"]["dualEngineAgreeBelow1e110"]),
            f"maxRelDiff={dual['maxRelDiffFlintVsMpmath']}",
        ),
        (
            "flint_certified_rel_radius_below_1e112",
            bool(dual["checks"]["flintRelRadiusBelow1e112"]),
            f"maxFlintRelRad={dual['maxFlintRelRad']}",
        ),
        (
            "q0_inside_pure_ring_bracket_110_to_112",
            bool(dual["checks"]["q0InsideBracket110to112"]),
            "1.10 <= q_0 <= 1.12",
        ),
        (
            "f36_strict_genus_monotonicity_across_g_1_to_6",
            bool(dual["checks"]["f36StrictGenusMonotonicity1to6"]),
            "1/alpha_tree(1) < ... < 1/alpha_tree(6)",
        ),
        (
            "unique_bring_g4_atomic_corridor_and_fourfold_lock",
            bool(dual["checks"]["uniqueBringG4CorridorAndFourfoldLock"]),
            "g = 4 uniquely satisfies N12, F1, F2, and F36 in [100, 180]",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Generic-Genus F36 & Bring Lock Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRelRad: {dual['maxFlintRelRad']}")
    print(f"  F3 R_nu(q_0) = {dual['quantities']['f3_markov_neutrino_ratio_Rnu']['flintMid'][:14]}")
    for lbl, row in dual["genusLadderTable"].items():
        print(
            f"  {lbl}: class={row['classicalLimit']:3d} 1/a_tree={row['alphaInvTreeAtQ0'][:12]} "
            f"corr={str(row['inAtomicCorridor100to180']):5s} N12={row['n12Euler2gSub2']:2d} "
            f"Weyl={row['f1WeylCOrder']:5d} F2={row['f2SeesawIndex']:2d} 4fold={row['allFourBringLocks']}"
        )

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "generic-genus-f36-bring-lock",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "witnesses for Generic-Genus F36 Fine-Structure Coupling 1/alpha_tree(g; q), "
            "F3 Markov Neutrino Ratio, and Simultaneous g=4 Bring-Surface Fourfold Uniqueness Lock."
        )
    )
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("selected", "none")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("workDpsFlint", WORK_DPS)
    wb.add_parameter("workDpsMpmath", MP_DPS)
    wb.add_parameter("outputDps", OUT_DPS)

    wb.add_data("symbolicIdentities", sym)
    wb.add_data("dualEngine", dual)

    for name, ok, detail in assertions:
        wb.add_assertion(
            name,
            "1" if ok else "0",
            "1",
            "0",
            source=detail,
        )

    out_path = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates generic-genus F36 and Bring g=4 lock witnesses at canonical "
            "proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
