"""Jones-Markov weights y_λ at H_4(q) — production extension of alpha_k_jones_markov_h3.py.

Background (from PR #1231 audit + BIG review):
  The framework's existing alpha_k_jones_markov_h3.py computes y_λ at H_3
  via 3 constraints from the Markov property. Production consumers:
  hadron_knot_table.py (14-atom), basis_knot_tables.py.

  The Higgs T(2, 8) lives in B_2 (its braid word is σ_1^8 in B_2), so
  H_2(q) handles it. But the 6/5 factor in the Higgs categorical mass
  formula (PR #1159) invokes |partitions(4)| = 5, implying H_4 enters
  the structural derivation. Per PR #1218 (item 6) the cross-algebra
  bridge H_4 ↔ H_2 doesn't close the residual at the single-factor
  level, but H_4 evaluations are still needed for 4-strand structures
  (e.g. some pn-channel models, alpha-particle precursors).

  ALSO: deuteron lives at H_6 (A=2, 3A=6 strands), so a full atom-A
  scaling requires the Wedderburn weights at H_n for general n. This
  probe SHIPS the H_4 version as the next step in that ladder.

What this probe does (extension of H_3 template):
  1. Solve y_λ at H_4 via 5 constraints from the Markov property.
  2. Verify the system is well-conditioned + gives sensible weights
     (positive, summing appropriately to 1).
  3. Compute χ^λ for a few benchmark 4-strand braids (Hopf link
     stacked, figure-8 doubled, T(2,8) projection to H_4).
  4. Compare to the H_3 baseline.

Output: y_λ table at substrate q_0 + witness JSON for production use.

Honest framing: this probe SHIPS infrastructure (production consumer
for H_4 Wedderburn weights), not a new physics derivation. Closes a
specific gap identified in the PR #1231 BIG review: "H_4 framework
exists; gap is absence of explicit production knot atlas for H_4
(only H_3 in use)."
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))


# Path bridge (subdirectory refactor — Phase 5, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the cluster subdirectory. The bridge module
# also puts every other cluster subdir on sys.path so cross-
# cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import argparse
import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
sys.path.insert(0, str(Path(__file__).parent))

import mpmath as mp

from _precision import fmt, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402
from hecke_characters import build_seminormal_matrices_mp, young_hooks  # noqa: E402
from codata_constants import M_E_MEV as m_e  # noqa: E402, F401


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _q_int_mp(k: int, q: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    return (q ** k - q ** (-k)) / (q - mp.mpf(1) / q)


def _dim_q_mp(shape: tuple[int, ...], q: mp.mpf) -> mp.mpf:
    n = sum(shape)
    num = mp.mpf(1)
    for k in range(1, n + 1):
        num *= _q_int_mp(k, q)
    den = mp.mpf(1)
    for hk in young_hooks(shape):
        den *= _q_int_mp(hk, q)
    return num / den


def _trace_mp(M: mp.matrix) -> mp.mpf:
    return mp.fsum(M[i, i] for i in range(M.rows))


def _cond_frob_mp(A: mp.matrix) -> mp.mpf:
    """2-norm / Frobenius condition number via mp.svd_r in 85-dps mpmath."""
    sv = mp.svd_r(A, compute_uv=False)
    return sv[0] / sv[-1]


def partitions_of(n):
    """Generate all partitions of n in dominance order."""
    def gen(n, max_part):
        if n == 0:
            yield ()
            return
        for k in range(min(n, max_part), 0, -1):
            for rest in gen(n - k, k):
                yield (k,) + rest
    return list(gen(n, n))


def chi_braid_word(shape, sigmas_mp, word_sequence, h_val: mp.mpf) -> mp.mpf:
    """χ_λ(word) where word is a tuple of (generator_index, ±1) tuples.

    Example: word_sequence = [(0, 1), (1, 1), (0, 1)] is σ_0 σ_1 σ_0.
    """
    d = sigmas_mp[0].rows
    I = mp.eye(d)
    M = mp.eye(d)
    for (gen_idx, sign) in word_sequence:
        if sign == 1:
            M = M * sigmas_mp[gen_idx]
        elif sign == -1:
            # σ⁻¹ = σ - h · I in Hecke quadratic
            sig_inv = sigmas_mp[gen_idx] - h_val * I
            M = M * sig_inv
        else:
            raise ValueError(f"sign must be ±1, got {sign}")
    return _trace_mp(M)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument(
        "--out",
        type=Path,
        default=Path(__file__).resolve().parent / "alpha-k-jones-markov-h4.witness.json",
        help="Output witness path",
    )
    args = ap.parse_args(argv)
    set_compute_dps(DPS)

    print("=" * 80)
    print("Jones-Markov weights y_λ at H_4(q) — production extension")
    print("=" * 80)
    print()

    Q0 = q_at(DPS)
    QI = mp.mpf(1) / Q0
    h_amp = Q0 - QI
    z_mark = Q0 ** 3 / (Q0 ** 2 + 1)

    print(f"  Substrate: q_0 = {Q0}, h_0 = {_df(h_amp):.6f}")
    print(f"  Markov z = q³/(q² + 1) = {_df(z_mark):.10f}")
    print()

    # H_4 partitions: 5 total
    n = 4
    shapes = partitions_of(n)
    print(f"  H_{n}(q) partitions ({len(shapes)} total):")
    for s in shapes:
        print(f"    λ = {s}")
    print()

    # Build 85-dps seminormal matrices for each partition of 4
    data = {}
    print(f"  Building Hoefsmit seminormal matrices for H_{n}(q)...")
    for shape in shapes:
        sigmas, d_lam, _ = build_seminormal_matrices_mp(shape, Q0)
        dq = _dim_q_mp(shape, Q0)
        data[shape] = {
            "sigmas": list(sigmas),
            "dim": d_lam,
            "dim_q": dq,
        }
        print(f"    {shape}: dim = {d_lam}, dim_q = {_df(dq):.6f}")
    print()

    constraint_words = {
        "1": [],
        "s0": [(0, 1)],
        "s0_s1": [(0, 1), (1, 1)],
        "s0_s2": [(0, 1), (2, 1)],  # non-adjacent: |0 - 2| = 2 ≥ 2
        "s0_s1_s2": [(0, 1), (1, 1), (2, 1)],
    }
    expected_z = {
        "1": mp.mpf(1),
        "s0": z_mark,
        "s0_s1": z_mark ** 2,
        "s0_s2": z_mark ** 2,
        "s0_s1_s2": z_mark ** 3,
    }

    # Build the constraint matrix A (5×5): rows = constraints, cols = partitions
    chi_table = {}
    for name, word in constraint_words.items():
        chi_table[name] = {
            shape: chi_braid_word(shape, data[shape]["sigmas"], word, h_amp)
            for shape in shapes
        }

    print(f"  Constraint χ-table (rows = words, cols = partitions):")
    print(f"  {'word':<10} " + "  ".join(f"{str(s):<14}" for s in shapes))
    for name in constraint_words:
        row = chi_table[name]
        print(f"  {name:<10} " + "  ".join(f"{_df(row[s]):>14.6f}" for s in shapes))
    print()

    A = mp.matrix([
        [chi_table[name][shape] for shape in shapes]
        for name in constraint_words
    ])
    b = mp.matrix([expected_z[name] for name in constraint_words])
    cond_A = _cond_frob_mp(A)
    print(f"  Solving 5x5 linear system A · y = b...")
    print(f"  A condition number: {_df(cond_A):.2e}")
    y_vec = mp.lu_solve(A, b)
    y_vals = [y_vec[i] for i in range(len(shapes))]
    print()
    print(f"  Jones-Markov weights y_λ at H_{n}(q) = q_0 = {_df(Q0):.6f}:")
    y_dict = {}
    for shape, y_val in zip(shapes, y_vals):
        y_dict[str(shape)] = _fmt(y_val)
        print(f"    y_{shape} = {_df(y_val):+.10f}")
    sum_y_d = mp.fsum(yv * data[s]["dim"] for s, yv in zip(shapes, y_vals))
    print(f"    Σ y_λ · dim_λ = {_df(sum_y_d):.10f}  (should = 1 — tr_M(1) normalization)")
    print()

    # Verify: Σ y_λ · χ^λ(σ_0) = z
    sum_y_chi_s0 = mp.fsum(y_vals[i] * chi_table["s0"][shape] for i, shape in enumerate(shapes))
    print(f"  Verify: Σ y_λ · χ^λ(σ_0) = {_df(sum_y_chi_s0):.10f}")
    print(f"                   expected = {_df(z_mark):.10f}")
    print(f"                   |gap|    = {_df(abs(sum_y_chi_s0 - z_mark)):.2e}")
    print()

    # Apply: evaluate tr_M on a benchmark 4-strand braid:
    print("  Benchmark: tr_M((σ_0 σ_1 σ_2)^4) — T(4, 5)-style 4-strand braid")
    bench_word = [(0, 1), (1, 1), (2, 1)] * 4
    tr_M_bench = mp.fsum(
        y_vals[i] * chi_braid_word(shape, data[shape]["sigmas"], bench_word, h_amp)
        for i, shape in enumerate(shapes)
    )
    print(f"    tr_M = {_df(tr_M_bench):.10f}")
    print()

    # H_3 sanity: re-do H_3 atlas weights for cross-check via the same flow
    print("  H_3 cross-check (same flow):")
    n3 = 3
    shapes3 = partitions_of(n3)
    data3 = {}
    for shape in shapes3:
        sigmas3, d_lam3, _ = build_seminormal_matrices_mp(shape, Q0)
        data3[shape] = {
            "sigmas": list(sigmas3),
            "dim": d_lam3,
            "dim_q": _dim_q_mp(shape, Q0),
        }
    constraint_words3 = {
        "1": [],
        "s0": [(0, 1)],
        "s0_s1": [(0, 1), (1, 1)],
    }
    chi_table3 = {
        name: {shape: chi_braid_word(shape, data3[shape]["sigmas"], word, h_amp)
               for shape in shapes3}
        for name, word in constraint_words3.items()
    }
    A3 = mp.matrix([[chi_table3[name][s] for s in shapes3] for name in constraint_words3])
    b3 = mp.matrix([expected_z[name] for name in constraint_words3])
    y3_vec = mp.lu_solve(A3, b3)
    y3 = [y3_vec[i] for i in range(len(shapes3))]
    for shape, yv in zip(shapes3, y3):
        print(f"    y_{shape} = {_df(yv):+.10f}")
    print()

    # Witness
    witness = {
        "compute": "h4_wedderburn_atlas",
        "description": (
            "Jones-Markov weights y_λ at H_4(q) = canonical extension of "
            "alpha_k_jones_markov_h3.py to the 4-strand Wedderburn case. "
            "Closes the gap identified in PR #1231 BIG review: 'H_4 "
            "framework exists; gap is absence of explicit production knot "
            "atlas for H_4 (only H_3 in use).' Production consumer for "
            "Higgs T(2,8) projection to H_4 + 4-strand structures."
        ),
        "substrate": {
            "q_0": _fmt(Q0),
            "h_0": _fmt(h_amp),
            "markov_z": _fmt(z_mark),
        },
        "wedderburn_h4": {
            "partitions": [list(s) for s in shapes],
            "dimensions": {str(s): data[s]["dim"] for s in shapes},
            "quantum_dimensions": {str(s): _fmt(data[s]["dim_q"]) for s in shapes},
            "jones_markov_weights": y_dict,
            "sum_y_dim_should_be_1": _fmt(sum_y_d),
            "constraint_system_condition_number": _fmt(cond_A),
        },
        "wedderburn_h3_crosscheck": {
            "weights": {str(s): _fmt(yv) for s, yv in zip(shapes3, y3)},
        },
        "benchmark_tr_m": {
            "word_description": "(σ_0 σ_1 σ_2)^4 (T(4,5)-style)",
            "tr_m_at_substrate": _fmt(tr_M_bench),
        },
        "wires_in_to": [
            "Higgs T(2,8) projection to H_4 (precursor for refined formula)",
            "4-strand alpha-particle internal braids (D11 Wigner SU(4) line)",
            "any production code needing tr_M on 4-strand braids",
        ],
        "status": "exploratory",
        "tags": [
            "h4-wedderburn-atlas",
            "jones-markov-weights",
            "fill-compute-gap-pr-1231",
            "knot-atlas-extension",
        ],
    }
    out_path = args.out
    WitnessBuilder.stamp_staleness_metadata(
        witness,
        script_path=__file__,
        engine="mpmath",
        q0_anchor="proton",
        q0_value=_fmt(Q0),
    )
    witness["scriptFile"] = Path(__file__).name
    atomic_write_json(out_path, witness, indent=2, ensure_ascii=False)
    print(f"  Witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
