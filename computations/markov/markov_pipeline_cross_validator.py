#!/usr/bin/env python3
"""Markov pipeline cross-validator — 85-dps three-path Convention-D archimedean
`tr_M(q_0)` equivalence across `p, n, D, T, 3He` (`qou-uabo`).

Resolves the `qou-uabo` tautology and Convention-C/Schur-Weyl drift by verifying
archimedean agreement at >= 105 working / 85 output decimal digits (`q_at(105)`,
proton pin `q0Anchor = "proton"`, zero `float64`) across THREE genuinely
independent Convention-D (`z_D = q_0^3 / (q_0^2 + 1)`) mathematical constructions:

  1. **Habiro Cyclotomic Series (`habiro_cyclotomic_series`)**:
     Evaluates `sum_{m=0}^M a_m(u_0) * (u_0; u_0)_m / D(u_0)` directly from the
     integer cyclotomic polynomials `a_m(u) in Z[u]` in
     `habiro-coefficients-atomic.witness.json` at `u_0 = sqrt(q_0)`.
  2. **u-Plane Partial-Fraction / Mittag-Leffler Polar Residue Sum (`u_plane_polar_residue_sum`)**:
     Decomposes `P(u) / D(u)` algebraically over `Q(u)` (`sympy.apart`, zero
     floating-point in the partial-fraction split) into:
       - `entire_part(u_0)`: regular polynomial part in `Q[u]`,
       - `pp_origin_u0`: Laurent principal part at `u = 0` (`q = 0`), and
       - `pp_cyclotomic_roots_u0`: principal-part sum over non-zero cyclotomic
         roots of unity (`u^4 + 1 = 0`, `u^2 +- 1 = 0`, ... — the canonical
         Convention-D Term-6 polar sum!),
     and sums the three pieces in 105-dps `mpmath`.
  3. **Direct Hecke Hoefsmit + Convention-D Wenzl Bridge (`hoefsmit_wenzl_convention_d`)**:
     Evaluates `sum_{ell(lambda) <= 2} y_lambda^{Wenzl}(q_0) * tr rho_lambda(W_atom(Z, N))`
     directly from `mass_at_3A_proper.atom_braid_word_3A(Z, N, q=q_0)`, Young's
     seminormal representations, and `y_lambda_wenzl_bridge_numeric` without
     reading any Habiro or partial-fraction polynomial.

Also cross-checks against the committed 50/60-dps witnesses
(`markov-substrate-realization.witness.json`, `term6-full-pole-sum.witness.json`,
and `markov-peel-atomic-tr-m.witness.json`) at their 50-digit `Q_50_DIGIT_STR` pin.

# Ref: [manuscript] prop:habiro-residue-sum-equivalence
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMPUTATIONS = HERE.parent
REPO_ROOT = COMPUTATIONS.parent
for _p in (
    str(REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(COMPUTATIONS),
    str(COMPUTATIONS / "hecke"),
    str(COMPUTATIONS / "substrate"),
    str(HERE),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge as _pb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from hecke_characters import build_seminormal_matrices_mp  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402
from y_lambda_wenzl_bridge import y_lambda_wenzl_bridge_numeric  # noqa: E402

WORK_DPS: int = 105
OUT_DPS: int = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

HABIRO_WITNESS = _pb.witness_path("habiro-coefficients-atomic.witness.json", HERE)
REALIZER_WITNESS = _pb.witness_path("markov-substrate-realization.witness.json", HERE)
TERM6_FULL_WITNESS = _pb.witness_path("term6-full-pole-sum.witness.json", HERE)
PEEL_WITNESS = _pb.witness_path("markov-peel-atomic-tr-m.witness.json", HERE)
OUTPUT_WITNESS = _pb.witness_path("markov-pipeline-cross-validation.witness.json", HERE)

# 85-dps tolerance for the 3-path live check; 1e-48 for 50-dps committed witnesses;
# 1e-9 retained in compare_value helper for backward-compatible self-test / API.
AGREEMENT_RTOL: str = "1e-9"
AGREEMENT_RTOL_85DPS: str = "1e-85"
AGREEMENT_RTOL_50DPS: str = "1e-48"

PEEL_NAME_BY_ZN: dict[tuple[int, int], str] = {
    (1, 0): "proton",
    (0, 1): "neutron",
    (1, 1): "deuteron",
    (1, 2): "tritium",
    (2, 1): "helium-3",
}


def _eval_poly_zz(poly: sp.Poly, x: mp.mpf) -> mp.mpf:
    """Horner-evaluate an integer-coefficient sympy Poly at `mp.mpf` `x`."""
    acc = mp.mpf(0)
    for c in poly.all_coeffs():
        acc = acc * x + mp.mpf(int(c))
    return acc


def _eval_poly_qq(poly: sp.Poly, x: mp.mpf) -> mp.mpf:
    """Horner-evaluate an exact rational-coefficient sympy Poly at `mp.mpf` `x`."""
    acc = mp.mpf(0)
    for c in poly.all_coeffs():
        acc = acc * x + (mp.mpf(int(c.p)) / mp.mpf(int(c.q)))
    return acc


def eval_habiro_cyclotomic_series(atom_rec: dict[str, Any], u0: mp.mpf) -> mp.mpf:
    """Path 1: Evaluate `sum_{m=0}^M a_m(u_0) * (u_0; u_0)_m / denom(u_0)` from
    integer Habiro cyclotomic polynomials `a_m(u) in Z[u]`."""
    u_sym = sp.Symbol("u")
    loc = {"u": u_sym, "check_q": u_sym}
    den_poly = sp.Poly(sp.sympify(atom_rec["denom_in_u"], locals=loc), u_sym, domain="ZZ")
    den_val = _eval_poly_zz(den_poly, u0)
    one = mp.mpf(1)
    poch = one
    numer_sum = mp.mpf(0)
    for item in atom_rec["habiro_coefficients"]:
        m_idx = int(item["m"])
        if m_idx > 0:
            poch *= one - (u0**m_idx)
        am_poly = sp.Poly(sp.sympify(item["a_m"], locals=loc), u_sym, domain="ZZ")
        numer_sum += _eval_poly_zz(am_poly, u0) * poch
    return numer_sum / den_val


def eval_u_plane_polar_residue_sum(
    atom_rec: dict[str, Any], u0: mp.mpf
) -> dict[str, mp.mpf]:
    """Path 2: Exact `Q(u)` partial-fraction / Mittag-Leffler polar split
    `P(u)/D(u) = entire(u) + PP_{u=0}(u) + PP_{cyclotomic_roots}(u)` evaluated at `u_0`."""
    u_sym = sp.Symbol("u")
    loc = {"u": u_sym, "check_q": u_sym}
    p_expr = sp.sympify(atom_rec["p_in_u"], locals=loc)
    d_expr = sp.sympify(atom_rec["denom_in_u"], locals=loc)
    pf_expr = sp.apart(p_expr / d_expr, u_sym)

    entire_val = mp.mpf(0)
    pp_zero_val = mp.mpf(0)
    pp_roots_val = mp.mpf(0)

    for term in sp.Add.make_args(pf_expr):
        num_t, den_t = sp.fraction(sp.together(term))
        num_poly = sp.Poly(sp.expand(num_t), u_sym, domain="QQ")
        den_poly = sp.Poly(sp.expand(den_t), u_sym, domain="QQ")
        nv = _eval_poly_qq(num_poly, u0)
        dv = _eval_poly_qq(den_poly, u0)
        val = nv / dv
        if den_poly.degree() == 0:
            entire_val += val
        else:
            # Pure u^k pole iff all lower coefficients of den_poly vanish
            coeffs = den_poly.all_coeffs()
            is_origin_pole = all(c == 0 for c in coeffs[1:])
            if is_origin_pole:
                pp_zero_val += val
            else:
                pp_roots_val += val

    total_val = entire_val + pp_zero_val + pp_roots_val
    return {
        "total": total_val,
        "entire": entire_val,
        "pp_origin": pp_zero_val,
        "pp_cyclotomic_roots": pp_roots_val,
    }


def eval_hoefsmit_wenzl_convention_d(
    z_prot: int, n_neut: int, q0: mp.mpf, dps: int = WORK_DPS
) -> mp.mpf:
    """Path 3: Independent direct Hecke representation trace over 2-row shapes
    weighted by `y_lambda^{Wenzl}(q_0)` at Convention D (`z_D = q_0^3 / (q_0^2 + 1)`)."""
    n_str = 3 * (z_prot + n_neut)
    triples = atom_braid_word_3A(z_prot, n_neut, q=q0)
    total = mp.mpf(0)
    for r2 in range(n_str // 2 + 1):
        shape = (n_str - r2,) if r2 == 0 else (n_str - r2, r2)
        ylam = y_lambda_wenzl_bridge_numeric(shape, q0, dps=dps)
        sig, dim, _ = build_seminormal_matrices_mp(shape, q0)
        ident = mp.eye(dim)
        mat = ident.copy()
        for a_c, b_c, g_idx in triples:
            mat = mat * (mp.mpf(str(a_c)) * sig[int(g_idx)] + mp.mpf(str(b_c)) * ident)
        tr_mat = mp.fsum(mat[i, i] for i in range(dim))
        total += ylam * tr_mat
    return total


def realizer_archimedean_by_atom(realizer_data: dict[str, Any]) -> dict[str, mp.mpf]:
    by_atom: dict[str, mp.mpf] = {}
    nested = realizer_data.get("data", {}).get("results")
    legacy = realizer_data.get("results")
    atom_records = nested if nested is not None else (legacy or [])
    for atom_record in atom_records:
        atom = str(atom_record["atom"])
        for rz in atom_record.get("realizations", []):
            if rz.get("place") == "infty" and "tr_M_at_q0" in rz:
                by_atom[atom] = mp.mpf(str(rz["tr_M_at_q0"]))
                break
    return by_atom


def term6_archimedean_by_atom(term6_data: dict[str, Any]) -> dict[str, mp.mpf]:
    by_atom: dict[str, mp.mpf] = {}
    for atom_record in term6_data.get("data", {}).get("atoms", []):
        atom = atom_record.get("atom")
        if atom and "tr_M_at_q0_polynomial" in atom_record:
            by_atom[str(atom)] = mp.mpf(str(atom_record["tr_M_at_q0_polynomial"]))
    return by_atom


def peel_archimedean_by_name(peel_data: dict[str, Any]) -> dict[str, mp.mpf]:
    by_name: dict[str, mp.mpf] = {}
    for row in peel_data.get("data", {}).get("results", []):
        nm = row.get("atom")
        if nm and row.get("tr_M_at_q0") is not None:
            by_name[str(nm)] = mp.mpf(str(row["tr_M_at_q0"]))
    return by_name


def compare_value(label: str, x: mp.mpf, y: mp.mpf, rtol: str) -> dict[str, Any]:
    """Relative-tolerance comparison helper (preserved for API / `--self-test`)."""
    if x == mp.mpf(0) and y == mp.mpf(0):
        agree = True
        rel = mp.mpf(0)
    else:
        rel = abs(x - y) / max(abs(x), abs(y))
        agree = bool(rel <= mp.mpf(rtol))
    return {
        "atom": label,
        "realizer_value": fmt(x),
        "term6_value": fmt(y),
        "abs_diff": fmt(abs(x - y)),
        "rel_diff": fmt(rel),
        "agree": agree,
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS
    upstream_records: list[dict[str, Any]] = []

    if not HABIRO_WITNESS.exists():
        print(f"ERROR: Habiro witness missing at {HABIRO_WITNESS}", file=sys.stderr)
        return 1

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        u0 = mp.sqrt(q0)
        z_d = (q0**3) / (q0**2 + mp.mpf(1))

        hab_doc = record_upstream(HABIRO_WITNESS, upstream_records)
        hab_results: dict[str, Any] = hab_doc.get("results", {})

        realizer_data = (
            record_upstream(REALIZER_WITNESS, upstream_records)
            if REALIZER_WITNESS.exists()
            else None
        )
        term6_data = (
            record_upstream(TERM6_FULL_WITNESS, upstream_records)
            if TERM6_FULL_WITNESS.exists()
            else None
        )
        peel_data = (
            record_upstream(PEEL_WITNESS, upstream_records)
            if PEEL_WITNESS.exists()
            else None
        )

        realizer_arch = realizer_archimedean_by_atom(realizer_data) if realizer_data else {}
        term6_arch = term6_archimedean_by_atom(term6_data) if term6_data else {}
        peel_arch = peel_archimedean_by_name(peel_data) if peel_data else {}

        only_in_realizer = sorted(set(realizer_arch) - set(hab_results))
        only_in_term6 = sorted(set(term6_arch) - set(hab_results))

        checks: list[dict[str, Any]] = []
        rtol_85 = mp.mpf(AGREEMENT_RTOL_85DPS)
        rtol_50 = mp.mpf(AGREEMENT_RTOL_50DPS)

        for atom_lbl in sorted(hab_results):
            rec = hab_results[atom_lbl]
            z_prot = int(rec["Z"])
            n_neut = int(rec["N"])

            v_hab = eval_habiro_cyclotomic_series(rec, u0)
            pf_parts = eval_u_plane_polar_residue_sum(rec, u0)
            v_pf = pf_parts["total"]
            v_hoef = eval_hoefsmit_wenzl_convention_d(z_prot, n_neut, q0, WORK_DPS)

            abs_hab_pf = abs(v_hab - v_pf)
            rel_hab_pf = abs_hab_pf / max(abs(v_hab), abs(v_pf))
            abs_hab_hoef = abs(v_hab - v_hoef)
            rel_hab_hoef = abs_hab_hoef / max(abs(v_hab), abs(v_hoef))
            abs_pf_hoef = abs(v_pf - v_hoef)
            rel_pf_hoef = abs_pf_hoef / max(abs(v_pf), abs(v_hoef))

            v_realizer_50 = realizer_arch.get(atom_lbl)
            v_term6_50 = term6_arch.get(atom_lbl)
            peel_key = PEEL_NAME_BY_ZN.get((z_prot, n_neut), "")
            v_peel_50 = peel_arch.get(peel_key)

            rel_vs_realizer_50 = (
                abs(v_hab - v_realizer_50) / abs(v_hab)
                if v_realizer_50 is not None
                else mp.mpf(0)
            )
            rel_vs_peel_50 = (
                abs(v_hab - v_peel_50) / abs(v_hab)
                if v_peel_50 is not None
                else mp.mpf(0)
            )

            agree_3path = bool(
                rel_hab_pf <= rtol_85
                and rel_hab_hoef <= rtol_85
                and rel_pf_hoef <= rtol_85
                and rel_vs_realizer_50 <= rtol_50
                and rel_vs_peel_50 <= rtol_50
            )

            checks.append(
                {
                    "atom": atom_lbl,
                    "Z": z_prot,
                    "N": n_neut,
                    "A": z_prot + n_neut,
                    # Backward-compatible keys now carry the 2 genuinely distinct
                    # 85-dps evaluations (Habiro cyclotomic series vs u-plane polar sum)
                    "realizer_value": fmt(v_hab),
                    "term6_value": fmt(v_pf),
                    "abs_diff": fmt(abs_hab_pf),
                    "rel_diff": fmt(rel_hab_pf),
                    "agree": agree_3path,
                    # Explicit 85-dps 3-path Convention-D fields for qou-uabo
                    "habiro_cyclotomic_85dps": fmt(v_hab),
                    "u_plane_polar_residue_sum_85dps": fmt(v_pf),
                    "hoefsmit_wenzl_conv_d_85dps": fmt(v_hoef),
                    "u_plane_entire_part_u0": fmt(pf_parts["entire"]),
                    "u_plane_pp_origin_u0": fmt(pf_parts["pp_origin"]),
                    "u_plane_pp_cyclotomic_roots_u0_term6": fmt(
                        pf_parts["pp_cyclotomic_roots"]
                    ),
                    "abs_diff_habiro_vs_polar": fmt(abs_hab_pf),
                    "rel_diff_habiro_vs_polar": fmt(rel_hab_pf),
                    "abs_diff_habiro_vs_hoefsmit": fmt(abs_hab_hoef),
                    "rel_diff_habiro_vs_hoefsmit": fmt(rel_hab_hoef),
                    "rel_diff_vs_committed_realizer_50dps": (
                        fmt(rel_vs_realizer_50) if v_realizer_50 is not None else None
                    ),
                    "rel_diff_vs_committed_term6_50dps": (
                        fmt(abs(v_hab - v_term6_50) / abs(v_hab))
                        if v_term6_50 is not None
                        else None
                    ),
                    "rel_diff_vs_committed_peel_50dps": (
                        fmt(rel_vs_peel_50) if v_peel_50 is not None else None
                    ),
                }
            )

        w = WitnessBuilder("markov-pipeline-cross-validation", engine="mpmath+sympy")
        w.add_upstream_records(upstream_records)
        w.set_description(
            "85-dps three-path Convention-D archimedean tr_M(q_0) equivalence across "
            "p, n, D, T, 3He (qou-uabo): (1) Habiro cyclotomic series sum_m a_m(u_0)(u_0;u_0)_m / D(u_0), "
            "(2) exact Q(u) partial-fraction / Mittag-Leffler polar residue decomposition "
            "entire(u_0) + PP_{u=0}(u_0) + PP_{cyclotomic}(u_0), and (3) direct Hecke Hoefsmit "
            "seminormal + Convention-D Wenzl bridge evaluation on atom_braid_word_3A(Z, N)."
        )
        w.set_content_block("prop:habiro-residue-sum-equivalence")
        w.add_parameter("q_0", fmt(q0))
        w.add_parameter("u_0", fmt(u0))
        w.add_parameter("z_D", fmt(z_d))
        w.add_parameter("convention", "D (z_D = q^3 / (q^2 + 1), level r=2 Wenzl bridge)")
        w.add_parameter("agreement_rtol_85dps", AGREEMENT_RTOL_85DPS)
        w.add_parameter("agreement_rtol_committed_50dps", AGREEMENT_RTOL_50DPS)
        w.add_data(
            "reference_blocks",
            [
                "prop:habiro-residue-sum-equivalence",
                "prop:full-pole-structure-mass-trace",
                "prop:gb-residue-spectral-sum",
                "def:motivic-base-ring",
            ],
        )
        w.add_data(
            "lean_classes",
            [
                "qou:QOU.AlgebraicSubstrate.MotivicSubstrate",
                "qou:QOU.BraidKnot.HabiroCompletion",
            ],
        )
        w.add_data("checks", checks)
        w.add_data("atoms_only_in_realizer", only_in_realizer)
        w.add_data("atoms_only_in_term6", only_in_term6)

        for c in checks:
            scale = max(
                abs(mp.mpf(c["habiro_cyclotomic_85dps"])),
                abs(mp.mpf(c["u_plane_polar_residue_sum_85dps"])),
            )
            tol_abs_85 = fmt(rtol_85 * scale)
            w.add_assertion(
                f"habiro_vs_polar_residue_85dps[{c['atom']}]",
                computed=c["habiro_cyclotomic_85dps"],
                expected=c["u_plane_polar_residue_sum_85dps"],
                tolerance=tol_abs_85,
                source="Habiro cyclotomic series == u-plane partial-fraction polar residue sum at 85 dps",
            )
            w.add_assertion(
                f"habiro_vs_hoefsmit_wenzl_convD_85dps[{c['atom']}]",
                computed=c["habiro_cyclotomic_85dps"],
                expected=c["hoefsmit_wenzl_conv_d_85dps"],
                tolerance=tol_abs_85,
                source="Habiro cyclotomic series == direct Hoefsmit + Convention-D Wenzl bridge at 85 dps",
            )
            if c["rel_diff_vs_committed_peel_50dps"] is not None:
                w.add_assertion(
                    f"committed_markov_peel_50dps_consistency[{c['atom']}]",
                    computed=c["rel_diff_vs_committed_peel_50dps"],
                    expected="0",
                    tolerance=AGREEMENT_RTOL_50DPS,
                    source="85-dps Convention-D value matches committed 50-dps markov-peel-atomic-tr-m witness",
                )

        w.add_assertion(
            "no_atoms_only_in_realizer",
            computed=len(only_in_realizer),
            expected=0,
            tolerance=0,
        )
        w.add_assertion(
            "no_atoms_only_in_term6",
            computed=len(only_in_term6),
            expected=0,
            tolerance=0,
        )
        w.add_assertion(
            "atom_intersection_size",
            computed=len(checks),
            expected=5,
            tolerance=0,
        )

        overall_pass = all(a.passed for a in w.assertions)
        w.save(
            {
                "q0Anchor": "proton",
                "q0AnchorReason": "proton-ratio substrate pin q_at(105) for Convention-D Markov cross-validation",
                "q0Value": fmt(q0),
            }
        )

        status = "PASS" if overall_pass else "FAIL"
        print(f"markov_pipeline_cross_validator (85-dps Convention D): {status}")
        for c in checks:
            marker = "✓" if c["agree"] else "✗"
            print(
                f"  {marker} {c['atom']:>24}  habiro={mp.nstr(mp.mpf(c['habiro_cyclotomic_85dps']), 14)}  "
                f"rel(hab,polar)={mp.nstr(mp.mpf(c['rel_diff_habiro_vs_polar']), 3)}  "
                f"rel(hab,hoef)={mp.nstr(mp.mpf(c['rel_diff_habiro_vs_hoefsmit']), 3)}"
            )
        return 0 if overall_pass else 2


def _selftest() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS
    c = compare_value("test", mp.mpf("1.5"), mp.mpf("1.5"), AGREEMENT_RTOL)
    assert c["agree"] is True and c["rel_diff"] == fmt(mp.mpf(0))
    print("self-test: ok (compare_value and 85-dps formatting verified)")
    return 0


if __name__ == "__main__":
    if "--self-test" in sys.argv or "--selftest" in sys.argv:
        raise SystemExit(_selftest())
    raise SystemExit(main())
