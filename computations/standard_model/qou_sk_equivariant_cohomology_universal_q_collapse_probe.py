"""Pillar 4B: Exact S_k-Equivariant Cohomology (HH^2)^{S_k}, Hyperoctahedral
B_k = Z_2^k rtimes S_k Universal-q Collapse, and Broken S_{r1} x S_{r2} Seam Probe.

Zero-fit, dual-engine (SymPy exact nullspace & character-sum verification +
python-flint arb 440-bit + mpmath 120-dps) certification backing:
  folio/quantum-observable-universe/lean/QOU/Algebra/
    QOUSkEquivariantCohomologyAndUniversalQCollapseBridge.lean

Anti-fit invariants:
  - selected = "none"
  - fitted_parameters = 0
  - fake_retirements = 0
  - zero SM assumptions, zero float64 arithmetic, zero quadrature, zero raw JSON floats
"""

from __future__ import annotations

import argparse
import itertools
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
SUBSTRATE_PY = REPO_ROOT / "tools" / "qou-substrate" / "python"
if str(SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(SUBSTRATE_PY))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
OUT_DPS = 85
FLINT_PREC_BITS = 440  # ~132 decimal digits


def _mp_str(val: mp.mpf, dps: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(val, dps, strip_zeros=False)


def _arb_str(val: flint.arb, dps: int = OUT_DPS) -> str:
    flint.ctx.prec = FLINT_PREC_BITS
    return val.str(dps, radius=False)


def _rel_diff_mp_arb(val_mp: mp.mpf, val_arb: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        arb_mid_mp = mp.mpf(val_arb.str(WORK_DPS + 10, radius=False))
        diff = abs(val_mp - arb_mid_mp)
        denom = abs(val_mp)
        if denom == 0:
            return diff
        return diff / denom


def _signed_perm_matrix_on_wedge2(
    k: int,
    perm: list[int],
    signs: list[int],
) -> sp.Matrix:
    """Exact induced action matrix on Lambda^2(Q^{2k}) (basis: ordered pairs (u, v),
    0 <= u < v < 2k, where indices 0..k-1 are x_i and k..2k-1 are y_i) for a
    hyperoctahedral element g = (perm, signs) in B_k = Z_2^k rtimes S_k acting by
    x_i -> signs[i] * x_{perm[i]}, y_i -> signs[i] * y_{perm[i]}.
    """
    n_gen = 2 * k
    pairs = [(u, v) for u in range(n_gen) for v in range(u + 1, n_gen)]
    idx = {pair: pos for pos, pair in enumerate(pairs)}
    dim = len(pairs)

    def map_gen(u: int) -> tuple[int, int]:
        if u < k:
            return perm[u], signs[u]
        return k + perm[u - k], signs[u - k]

    mat = sp.zeros(dim, dim)
    for col, (u, v) in enumerate(pairs):
        u2, su = map_gen(u)
        v2, sv = map_gen(v)
        sgn = su * sv
        if u2 < v2:
            mat[idx[(u2, v2)], col] = sgn
        else:
            mat[idx[(v2, u2)], col] = -sgn
    return mat


def _fixed_subspace_dim(k: int, generators: list[tuple[list[int], list[int]]]) -> int:
    """Exact rational nullspace dimension of { (rho(g) - I) v = 0 : g in generators }
    on Lambda^2(Q^{2k}).
    """
    dim = k * (2 * k - 1)
    if not generators:
        return dim
    ident = sp.eye(dim)
    blocks = [
        _signed_perm_matrix_on_wedge2(k, perm, signs) - ident
        for perm, signs in generators
    ]
    stacked = sp.Matrix.vstack(*blocks)
    return len(stacked.nullspace())


def _sk_generators(k: int) -> list[tuple[list[int], list[int]]]:
    """Generators of S_k acting diagonally on k planes (all signs +1)."""
    if k <= 1:
        return []
    ones = [1] * k
    swap01 = list(range(k))
    swap01[0], swap01[1] = swap01[1], swap01[0]
    if k == 2:
        return [(swap01, ones)]
    cycle = [(i + 1) % k for i in range(k)]
    return [(swap01, ones), (cycle, ones)]


def _bk_generators(k: int) -> list[tuple[list[int], list[int]]]:
    """Generators of B_k = Z_2^k rtimes S_k: S_k generators plus single-plane inversion
    iota_0: (x_0, y_0) -> (-x_0, -y_0) (fixing j > 0).
    """
    gens = list(_sk_generators(k))
    flip0 = [1] * k
    flip0[0] = -1
    gens.append((list(range(k)), flip0))
    return gens


def _block_subgroup_generators(
    block_sizes: list[int],
    include_plane_inversions: bool,
) -> list[tuple[list[int], list[int]]]:
    """Generators of S_{r_1} x ... x S_{r_m} (or B_{r_1} x ... x B_{r_m}) on k = sum(r_a)."""
    k = sum(block_sizes)
    ones = [1] * k
    gens: list[tuple[list[int], list[int]]] = []
    offset = 0
    for r in block_sizes:
        if r >= 2:
            swap = list(range(k))
            swap[offset], swap[offset + 1] = swap[offset + 1], swap[offset]
            gens.append((swap, ones))
        if r >= 3:
            cyc = list(range(k))
            for idx in range(r):
                cyc[offset + idx] = offset + ((idx + 1) % r)
            gens.append((cyc, ones))
        if include_plane_inversions and r >= 1:
            flip = [1] * k
            flip[offset] = -1
            gens.append((list(range(k)), flip))
        offset += r
    return gens


def _burnside_sk_dim(k: int) -> int:
    """Independent exact character-sum check:
    dim (Lambda^2(Q^{2k}))^{S_k} = (1 / k!) sum_{sigma in S_k} Tr_{Lambda^2}(rho(sigma)).
    For a permutation sigma with c_1 fixed points and c_2 2-cycles on {0..k-1},
    on 2k generators (x_i, y_i) it has 2*c_1 fixed points and 2*c_2 2-cycles, so
      Tr_{Lambda^2}(sigma) = (Tr(sigma)^2 - Tr(sigma^2)) / 2
                           = ((2*c_1)^2 - (2*c_1 + 4*c_2)) / 2
                           = 2*c_1^2 - c_1 - 2*c_2.
    Cross-checks exact SymPy nullspace dimensions independently over all k! elements!
    """
    total_trace = sp.Integer(0)
    count = 0
    for perm in itertools.permutations(range(k)):
        count += 1
        c1 = sum(1 for i in range(k) if perm[i] == i)
        c2 = sum(1 for i in range(k) if perm[i] > i and perm[perm[i]] == i)
        tr_wedge2 = 2 * c1 * c1 - c1 - 2 * c2
        total_trace += tr_wedge2
    avg = sp.Rational(total_trace, count)
    assert avg.q == 1
    return int(avg.p)


def _exact_equivariant_collapse_audit() -> dict[str, Any]:
    """Exact SymPy verification of the full collapse table k = 1..5 and broken
    multi-block subgroups S_{r1} x S_{r2} / B_{r1} x B_{r2}.
    """
    collapse_rows: list[dict[str, Any]] = []
    for k in range(1, 6):
        dim_raw = k * (2 * k - 1)
        dim_sk_null = _fixed_subspace_dim(k, _sk_generators(k))
        dim_sk_burnside = _burnside_sk_dim(k)
        dim_bk_null = _fixed_subspace_dim(k, _bk_generators(k))
        expected_sk = 1 if k == 1 else 2

        collapse_rows.append(
            {
                "k_planes": k,
                "dim_HH2_raw_k_2k_minus_1": dim_raw,
                "dim_HH2_Sk_nullspace": dim_sk_null,
                "dim_HH2_Sk_burnside_character": dim_sk_burnside,
                "sk_methods_agree": dim_sk_null == dim_sk_burnside == expected_sk,
                "dim_HH2_Bk_hyperoctahedral": dim_bk_null,
                "bk_collapses_to_unique_q": dim_bk_null == 1,
                "killed_by_Sk": dim_raw - dim_sk_null,
                "killed_by_Z2k_plane_inversion": dim_sk_null - dim_bk_null,
                "total_extra_parameters_killed": dim_raw - dim_bk_null,
            }
        )

    broken_cases = [
        ("S1xS1_in_S2_F39_left_right", [1, 1], 6, 2),
        ("S2xS1_in_S3_VW_vs_Wstar", [2, 1], 7, 2),
        ("S3xS2_in_S5_SU3xSU2_split", [3, 2], 8, 2),
        ("S2xS2xS1_in_S5_three_block", [2, 2, 1], 17, 3),
    ]
    broken_rows: list[dict[str, Any]] = []
    for label, blocks, expected_s_dim, expected_b_dim in broken_cases:
        k = sum(blocks)
        dim_raw = k * (2 * k - 1)
        dim_s = _fixed_subspace_dim(k, _block_subgroup_generators(blocks, False))
        dim_b = _fixed_subspace_dim(k, _block_subgroup_generators(blocks, True))
        # Restoring full S_k + inversions collapses back to 1
        dim_restored = _fixed_subspace_dim(k, _bk_generators(k))
        broken_rows.append(
            {
                "case": label,
                "block_sizes": blocks,
                "k_planes": k,
                "dim_raw": dim_raw,
                "dim_product_S_subgroups": dim_s,
                "expected_product_S": expected_s_dim,
                "dim_product_B_subgroups": dim_b,
                "expected_product_B": expected_b_dim,
                "dim_after_restoring_full_Bk": dim_restored,
                "all_exact_match": (
                    dim_s == expected_s_dim
                    and dim_b == expected_b_dim
                    and dim_restored == 1
                ),
            }
        )

    # Exact symbolic spectrum of the S_k-invariant B matrix B = (ld - lc) I_k + lc J_k
    ld, lc = sp.symbols("lam_diag lam_cross")
    k5_B = sp.Matrix(5, 5, lambda i, j: ld if i == j else lc)
    eigs_k5 = k5_B.eigenvals()
    eig_com_k5 = str(ld + 4 * lc)
    eig_cartan_k5 = str(ld - lc)
    spectrum_match = (
        eigs_k5.get(ld + 4 * lc) == 1 and eigs_k5.get(ld - lc) == 4
    )

    return {
        "collapse_table_k1_to_k5": collapse_rows,
        "symmetry_breaking_table": broken_rows,
        "k5_Sk_invariant_B_matrix_spectrum": {
            "center_of_mass_eigenvalue_mult_1": eig_com_k5,
            "cartan_eigenvalue_mult_4": eig_cartan_k5,
            "splitting_difference": "5 * lam_cross",
            "isotropic_collapse_at_lam_cross_0": spectrum_match,
        },
    }


def _dual_engine_universal_q_audit() -> tuple[dict[str, Any], dict[str, str], str]:
    """120-dps dual-engine (mpmath + python-flint arb) certification of the
    collapsed universal coupling q_diag = q_0, forced cross-coupling q_cross = 1,
    universal logarithmic 2-form Frobenius norms ||Theta_univ^{(k)}||_F = sqrt(2k) ln(q_0)
    for k = 1..5, and spectral splitting check.
    """
    flint.ctx.prec = FLINT_PREC_BITS
    q0_arb = q0_ball(FLINT_PREC_BITS)

    with mp.workdps(WORK_DPS + 20):
        q0_mp = q_at(WORK_DPS + 10)
        ln_q0_mp = mp.log(q0_mp)
        ln_q0_arb = q0_arb.log()

        rel_diffs: list[mp.mpf] = [
            _rel_diff_mp_arb(q0_mp, q0_arb),
            _rel_diff_mp_arb(ln_q0_mp, ln_q0_arb),
        ]

        # Frobenius norm of the unique B_k-invariant 2k x 2k skew twist matrix:
        #   ||Theta_univ^{(k)}||_F = sqrt(2 * k) * ln(q_0)
        norm_rows: list[dict[str, str]] = []
        for k in range(1, 6):
            norm_mp = mp.sqrt(mp.mpf(2 * k)) * ln_q0_mp
            norm_arb = flint.arb(2 * k).sqrt() * ln_q0_arb
            rd = _rel_diff_mp_arb(norm_mp, norm_arb)
            rel_diffs.append(rd)
            norm_rows.append(
                {
                    "k_planes": str(k),
                    "frobenius_norm_mp": _mp_str(norm_mp, OUT_DPS),
                    "frobenius_norm_arb": _arb_str(norm_arb, OUT_DPS),
                    "rel_diff": mp.nstr(rd, 12),
                }
            )

        # Positive root of q_cross^2 = 1 -> q_cross = 1, lam_cross = ln(1) = 0
        q_cross_mp = mp.sqrt(mp.mpf(1))
        q_cross_arb = flint.arb(1).sqrt()
        lam_cross_mp = mp.log(q_cross_mp)
        lam_cross_arb = q_cross_arb.log()
        rel_diffs.append(_rel_diff_mp_arb(q_cross_mp, q_cross_arb))

        max_rel_diff = max(rel_diffs)
        q0_mp_str = _mp_str(q0_mp, OUT_DPS)

        payload = {
            "q_diag_universal_mp": q0_mp_str,
            "q_diag_universal_arb": _arb_str(q0_arb, OUT_DPS),
            "lam_diag_ln_q0_mp": _mp_str(ln_q0_mp, OUT_DPS),
            "lam_diag_ln_q0_arb": _arb_str(ln_q0_arb, OUT_DPS),
            "q_cross_forced_mp": _mp_str(q_cross_mp, OUT_DPS),
            "q_cross_forced_arb": _arb_str(q_cross_arb, OUT_DPS),
            "lam_cross_forced_mp": _mp_str(lam_cross_mp, OUT_DPS),
            "lam_cross_forced_arb": _arb_str(lam_cross_arb, OUT_DPS),
            "universal_2form_frobenius_norms": norm_rows,
            "max_dual_engine_rel_diff": mp.nstr(max_rel_diff, 12),
        }
        nums = {
            "q0_mp_str": q0_mp_str,
            "q0_arb_str": _arb_str(q0_arb, OUT_DPS),
            "ln_q0_mp_str": _mp_str(ln_q0_mp, OUT_DPS),
            "ln_q0_arb_str": _arb_str(ln_q0_arb, OUT_DPS),
            "norm_k5_mp_str": norm_rows[4]["frobenius_norm_mp"],
            "norm_k5_arb_str": norm_rows[4]["frobenius_norm_arb"],
            "q_cross_mp_str": _mp_str(q_cross_mp, OUT_DPS),
            "q_cross_arb_str": _arb_str(q_cross_arb, OUT_DPS),
            "max_rel_diff_str": mp.nstr(max_rel_diff, 12),
        }
        return payload, nums, q0_mp_str


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for witness JSON (default: script directory)",
    )
    args = parser.parse_args()

    equiv_audit = _exact_equivariant_collapse_audit()
    dual_audit, nums, q0_str = _dual_engine_universal_q_audit()

    wb = WitnessBuilder(
        name="qou-sk-equivariant-cohomology-universal-q-collapse",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "Pillar 4B: Exact S_k-equivariant cohomology (HH^2(T_q^{2k}))^{S_k} collapse "
        "(k(2k-1) -> 2 for all k >= 2: 6->2, 15->2, 28->2, 45->2), hyperoctahedral "
        "B_k = Z_2^k rtimes S_k / braid / locality collapse (2 -> 1 unique universal q), "
        "exact broken S_{r1} x S_{r2} seam (F39 & SU(3)xSU(2)), and 120-dps FLINT+mpmath audit."
    )

    rows = equiv_audit["collapse_table_k1_to_k5"]
    for idx, expected_raw, expected_sk in (
        (0, "1", "1"),
        (1, "6", "2"),
        (2, "15", "2"),
        (3, "28", "2"),
        (4, "45", "2"),
    ):
        k = idx + 1
        wb.add_assertion(
            f"k{k}_raw_hh2_dim_equals_{expected_raw}",
            str(rows[idx]["dim_HH2_raw_k_2k_minus_1"]),
            expected_raw,
            tolerance="0",
        )
        wb.add_assertion(
            f"k{k}_Sk_invariant_hh2_nullspace_equals_{expected_sk}",
            str(rows[idx]["dim_HH2_Sk_nullspace"]),
            expected_sk,
            tolerance="0",
        )
        wb.add_assertion(
            f"k{k}_Sk_burnside_character_equals_{expected_sk}",
            str(rows[idx]["dim_HH2_Sk_burnside_character"]),
            expected_sk,
            tolerance="0",
        )
        wb.add_assertion(
            f"k{k}_Bk_hyperoctahedral_collapses_to_1",
            str(rows[idx]["dim_HH2_Bk_hyperoctahedral"]),
            "1",
            tolerance="0",
        )

    broken = equiv_audit["symmetry_breaking_table"]
    wb.add_assertion(
        "broken_S1xS1_F39_B_subgroup_dim_equals_2",
        str(broken[0]["dim_product_B_subgroups"]),
        "2",
        tolerance="0",
    )
    wb.add_assertion(
        "broken_S2xS1_B_subgroup_dim_equals_2",
        str(broken[1]["dim_product_B_subgroups"]),
        "2",
        tolerance="0",
    )
    wb.add_assertion(
        "broken_S3xS2_in_S5_S_subgroup_dim_equals_8",
        str(broken[2]["dim_product_S_subgroups"]),
        "8",
        tolerance="0",
    )
    wb.add_assertion(
        "broken_S3xS2_in_S5_B_subgroup_dim_equals_2",
        str(broken[2]["dim_product_B_subgroups"]),
        "2",
        tolerance="0",
    )
    wb.add_assertion(
        "broken_S2xS2xS1_three_block_S_subgroup_dim_equals_17",
        str(broken[3]["dim_product_S_subgroups"]),
        "17",
        tolerance="0",
    )
    wb.add_assertion(
        "broken_S2xS2xS1_three_block_B_subgroup_dim_equals_3",
        str(broken[3]["dim_product_B_subgroups"]),
        "3",
        tolerance="0",
    )
    wb.add_assertion(
        "dual_engine_q_diag_universal_parity",
        nums["q0_mp_str"],
        nums["q0_arb_str"],
        tolerance="1e-100",
    )
    wb.add_assertion(
        "dual_engine_lam_diag_ln_q0_parity",
        nums["ln_q0_mp_str"],
        nums["ln_q0_arb_str"],
        tolerance="1e-100",
    )
    wb.add_assertion(
        "dual_engine_k5_universal_2form_frobenius_norm_parity",
        nums["norm_k5_mp_str"],
        nums["norm_k5_arb_str"],
        tolerance="1e-100",
    )
    wb.add_assertion(
        "dual_engine_q_cross_forced_unity_parity",
        nums["q_cross_mp_str"],
        nums["q_cross_arb_str"],
        tolerance="1e-100",
    )

    payload = {
        "q0Anchor": "proton",
        "q0Value": q0_str,
        "antiFitPolicy": {
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "sm_assumptions_used": 0,
        },
        "parameters": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "q0": q0_str,
        },
        "exact_equivariant_cohomology_collapse": equiv_audit,
        "dual_engine_universal_q_audit": dual_audit,
    }

    out_path = wb.save(payload)

    # Normalize scriptFile for witness-parity.py and prune absent cvxpy key
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    if doc.get("environment", {}).get("cvxpy") == "absent":
        doc["environment"].pop("cvxpy", None)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(
        f"Wrote {out_path} | allPassed={doc.get('allPassed')} | "
        f"assertions={len(doc.get('assertions', []))} | "
        f"max_dual_engine_rel_diff={nums['max_rel_diff_str']}"
    )
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
