#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical-only output.
"""
Nucleus real-SDP with bar-fold symmetry reduction — generalizes the
deuteron Phase B (PR #1582) to higher A via the §7b bar-involution.

The deuteron finding (`deuteron_real_sdp.py`): at q_0 the Frobenius Gram
diag(tr_M(P_λ)) is indefinite, and every negative-norm block is the
conjugate λ↦λ' of a positive block with the q-trace sign flipped — the
bar-involution (q↦q⁻¹) / Type-B-folding signature.  That symmetry is the
key to pushing the (3A)! compute wall higher: instead of carrying all
p(3A) blocks, fold conjugate pairs and solve the bounded operator-
selection program on the positive-norm representative subspace.

This script generalizes that to ANY nucleus for which a per-partition
character witness exists, keyed by `--atom`:

  deuteron : iterative-lp-dual-h6-deuteron.witness.json   (H_6,  11 blocks)
  he3      : chi-helium-3-h9-at-q0-50dps.witness.json      (H_9,  30 blocks)
  he4      : chi-helium-4-h12-at-q0-50dps.witness.json     (H_12, partial)

For each it:
  1. Assembles cost t_λ = y_λ·χ^λ and Frobenius diag g_λ = tr_M(P_λ)=y_λ·dim.
  2. Runs the bar-fold symmetry analysis (conjugate pairing + sign flips).
  3. Solves the bounded operator-selection LP on the positive-norm
     subspace (the fold representatives) via the canonical pyhecke dual
     entry point — primal + dual + strong-duality gap.
  4. Reports the reduction ratio  |positive-norm blocks| / |all blocks|.

Output: nucleus-real-sdp-<atom>.witness.json
"""
from __future__ import annotations

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
_sys.path.insert(0, str(_Path(__file__).resolve().parent))
import _path_bridge as _bridge  # noqa: F401,E402

import argparse
import json
import math
from pathlib import Path

import mpmath as mp
import numpy as np

HERE = Path(__file__).parent
import sys

sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent.parent / "tools" / "pyhecke" / "python"))

from pyhecke.lp_dual_solver import solve_operator_selection_lp  # noqa: E402
from murnaghan_nakayama import dim_specht  # noqa: E402
from nucleus_sdp_assembly import cost_gram_from_arrays  # noqa: E402
from _precision import set_compute_dps, fmt as _fmt  # noqa: E402

set_compute_dps()

# ── Nucleus registry ────────────────────────────────────────────────────
# A nucleus is (Z, N); strand count n = 3·A = 3·(Z+N). The cost has two
# factors per Wedderburn block λ ⊢ n:
#   * y_λ  — the Wenzl weight d_q(λ)²/[n]_q!.  Depends ONLY on (n, q_0),
#            NOT on the nucleus → resolved generically from a Wenzl source
#            keyed by n (`wenzl-y-lambda-h{n}.witness.json` etc.).
#   * χ_λ  — the per-nucleus character χ^λ(β_K).  Nucleus-specific → comes
#            from a per-nucleus character witness.
# To add a nuclide: append (Z, N, chi_source). y_λ is automatic if a Wenzl
# source for that n exists; otherwise the run reports the missing source.
NUCLEI = {
    # A=1 nucleons (n=3, complete H_3 table). χ witnesses carry inline
    # 50-dps y_λ + χ_λ in `by_partition`, so the bar-fold solve runs with
    # zero recompute — the smallest shell of the per-nucleus census.
    "proton":   dict(Z=1, N=0, chi="chi-proton-h3-at-q0-50dps.witness.json"),
    "neutron":  dict(Z=0, N=1, chi="chi-neutron-h3-at-q0-50dps.witness.json"),
    "deuteron": dict(Z=1, N=1, chi="iterative-lp-dual-h6-deuteron.witness.json"),
    "he3":      dict(Z=2, N=1, chi="chi-helium-3-h9-at-q0-50dps.witness.json"),
    "tritium":  dict(Z=1, N=2, chi="chi-tritium-h9-at-q0-50dps.witness.json"),
    # He-4: full 77-partition table (existing infra) + Wenzl y_λ for n=12.
    "he4":      dict(Z=2, N=2, chi="chi-lambda-he4-full-partition-table.witness.json"),
}

# Wenzl y_λ sources keyed by strand count n (existing infra, q_0-pinned).
# Generic: any nucleus at strand count n reuses the same y_λ table.
YLAMBDA_SOURCES = {
    12: "wenzl-y-lambda-h12.witness.json",
}



def conjugate_partition(part: tuple[int, ...]) -> tuple[int, ...]:
    if not part:
        return ()
    return tuple(sum(1 for r in part if r > j) for j in range(part[0]))


def sanitize_nan(val):
    if isinstance(val, dict):
        return {k: sanitize_nan(v) for k, v in val.items()}
    if isinstance(val, list):
        return [sanitize_nan(x) for x in val]
    if isinstance(val, float) and not math.isfinite(val):
        return None
    if isinstance(val, mp.mpf):
        # Kept a JSON number for existing readers; the full-precision value
        # rides alongside as a `<key>_str` field (bean qou-lpf6).
        return float(val)
    return val


def _norm(part) -> tuple[int, ...]:
    """Normalize a partition (list or '(a, b)' string) to a tuple."""
    if isinstance(part, str):
        return tuple(int(p) for p in part.strip("()[]").split(",") if p.strip())
    return tuple(int(x) for x in part)


def extract_chi(data: dict) -> dict[tuple, float]:
    """Pull {partition: χ^λ} from any of the per-nucleus witness schemas.

    Handles: deuteron's `chi_lambda_beta_D_at_q0` dict, the
    `by_partition` list (he3/he4-partial), and the full-table
    `per_partition_chi_lambda` list (he4-full).  Schema-agnostic so new
    nuclei drop in without a per-atom loader branch.
    """
    if "chi_lambda_beta_D_at_q0" in data:
        return {_norm(k): mp.mpf(v) for k, v in data["chi_lambda_beta_D_at_q0"].items()}
    for container in ("by_partition", "per_partition_chi_lambda", "per_partition"):
        if container in data and isinstance(data[container], list):
            out = {}
            for e in data[container]:
                p = _norm(e["partition"])
                # chi field name varies across schemas
                for ck in ("chi_lambda", "chi_lambda_he4", "chi", "chi_lambda_at_q0"):
                    if ck in e:
                        out[p] = mp.mpf(e[ck])
                        break
            if out:
                return out
    raise KeyError("no recognized χ container in witness")


def resolve_y_lambda(parts: list[tuple], n: int, chi_data: dict) -> dict[tuple, float]:
    """y_λ for every block, generic in (n, q_0) — NOT nucleus-specific.

    Order of resolution:
      1. inline in the χ witness (deuteron `y_lambda_at_q0`, or a
         `by_partition` list carrying `y_lambda`), else
      2. the Wenzl source for strand count n (`YLAMBDA_SOURCES[n]`).
    Raises if neither covers all blocks — the run then reports exactly
    which y_λ source is missing for that n.
    """
    # (1) inline
    if "y_lambda_at_q0" in chi_data:
        ydict = {_norm(k): mp.mpf(v) for k, v in chi_data["y_lambda_at_q0"].items()}
        if all(p in ydict for p in parts):
            return ydict
    for container in ("by_partition", "per_partition"):
        if container in chi_data and isinstance(chi_data[container], list) \
                and all("y_lambda" in e for e in chi_data[container]):
            ydict = {_norm(e["partition"]): mp.mpf(e["y_lambda"])
                     for e in chi_data[container]}
            if all(p in ydict for p in parts):
                return ydict
    # (2) Wenzl source by n
    src = YLAMBDA_SOURCES.get(n)
    if src and (HERE / src).exists():
        wdata = json.loads((HERE / src).read_text())
        wdata = wdata.get("data", wdata)
        wlist = wdata.get("per_partition", [])
        ydict = {_norm(e["partition"]): mp.mpf(e["y_lambda"]) for e in wlist}
        if all(p in ydict for p in parts):
            return ydict
    raise KeyError(
        f"no y_λ source covers all {len(parts)} blocks at n={n}; "
        f"add a Wenzl source to YLAMBDA_SOURCES[{n}]"
    )


def load_cost(atom: str):
    """Return (parts, y, chi, dims, meta) for the nucleus — generic resolver."""
    spec = NUCLEI[atom]
    Z, N = spec["Z"], spec["N"]
    n = 3 * (Z + N)
    raw = json.loads((HERE / spec["chi"]).read_text())
    data = raw.get("data", raw)

    chi_map = extract_chi(data)
    parts = sorted(chi_map.keys(), key=lambda p: (-sum(p), p))
    y_map = resolve_y_lambda(parts, n, data)

    chi = np.array([chi_map[p] for p in parts], dtype=object)
    y = np.array([y_map[p] for p in parts], dtype=object)
    dims = [dim_specht(p) for p in parts]

    # full table = all p(n) partitions present?  (completeness, not the old
    # "partial" flag that just meant the upstream witness was truncated)
    n_partitions_total = num_partitions(n)
    complete = (len(parts) == n_partitions_total)
    meta = {
        "n_strands": n, "Z": Z, "N": N, "A": Z + N,
        "partial": not complete,
        "n_partitions": len(parts),
        "n_partitions_total": n_partitions_total,
    }
    return parts, y, chi, dims, meta


def num_partitions(n: int) -> int:
    """p(n) via Euler's pentagonal recurrence (no sympy dependency)."""
    p = [1] + [0] * n
    for i in range(1, n + 1):
        k, total = 1, 0
        while True:
            g1 = k * (3 * k - 1) // 2
            g2 = k * (3 * k + 1) // 2
            if g1 > i and g2 > i:
                break
            sign = -1 if k % 2 == 0 else 1
            if g1 <= i:
                total += sign * p[i - g1]
            if g2 <= i:
                total += sign * p[i - g2]
            k += 1
        p[i] = total
    return p[n]


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--atom", choices=sorted(NUCLEI), default="he3")
    args = ap.parse_args()
    atom = args.atom

    parts, y, chi, dims, meta = load_cost(atom)
    keys = [str(tuple(p)) for p in parts]
    n_blocks = len(parts)

    # cost t_λ = y_λ·χ^λ + Frobenius Gram g_λ = y_λ·dim via the shared core.
    _cg = cost_gram_from_arrays(keys, parts, dims, y, chi)
    t, frob_diag, tr_M = _cg.t, _cg.frob_diag, _cg.tr_M

    # ── bar-fold symmetry analysis ──────────────────────────────────────
    idx_of = {p: i for i, p in enumerate(parts)}
    trM_of = {p: float(frob_diag[i]) for i, p in enumerate(parts)}
    self_conj, sign_flip_pairs, conj_pairs = [], [], 0
    seen = set()
    for p in parts:
        c = conjugate_partition(p)
        if c == p:
            self_conj.append(str(p))
        if c in trM_of and frozenset((p, c)) not in seen and p != c:
            seen.add(frozenset((p, c)))
            conj_pairs += 1
            if (trM_of[p] < 0) != (trM_of[c] < 0):
                sign_flip_pairs.append([str(p), str(c)])
    conjugates_present = all(conjugate_partition(p) in idx_of for p in parts)

    # ── bounded solve on the positive-norm (fold representative) subspace ─
    pos = [i for i, g in enumerate(frob_diag) if g > 0.0]
    pos_keys = [keys[i] for i in pos]
    t_pos = t[pos]
    G_pos = np.diag(frob_diag[pos])
    n_target_pos = t_pos.sum()
    # Pinned, not `auto`: `auto` picks clarabel-MPFR or scipy-f64 by whether
    # the Rust binary happens to be built, so the same script yields different
    # numbers on different boxes. Bean `qou/ftuv`.
    lp = solve_operator_selection_lp(t_pos, G_pos, n_target_pos,
                                     backend="clarabel")
    lp_d = lp.to_dict()
    _gap = lp_d.get("duality_gap")
    bounded = (_gap is not None and abs(float(_gap)) < 1e-6
               and bool(lp_d.get("feasible", True)))
    active = [pos_keys[i] for i in lp_d.get("active_set", []) if i < len(pos_keys)]

    reduction = len(pos) / n_blocks if n_blocks else float("nan")

    witness = {
        "engine": "nucleus_real_sdp_barfold",
        "engineVersion": "0.1.0",
        "computation": (
            f"{atom} real-SDP with bar-fold symmetry reduction — bounded "
            "positive-norm-subspace operator-selection. operator-selection-lp / lp-dual."
        ),
        "scriptFile": "nucleus_real_sdp.py",
        "lean_uniqueness_ref": f"qou:QOU.BraidKnot.{atom}_uniqueness_closed",
        "data": {
            "atom": atom,
            "n_strands": meta["n_strands"],
            "n_blocks": n_blocks,
            "partial_character_table": meta["partial"],
            "conjugates_all_present": conjugates_present,
            "tr_M": tr_M,
            "tr_M_str": _fmt(tr_M),
            # bar-fold symmetry
            "negative_norm_blocks": [keys[i] for i, g in enumerate(frob_diag) if g < 0],
            "self_conjugate_blocks": self_conj,
            "conjugate_pairs": conj_pairs,
            "sign_flip_conjugate_pairs": sign_flip_pairs,
            "barfold_reduction_ratio": reduction,
            "barfold_representatives": pos_keys,
            # bounded subspace solve (primal + dual)
            "positive_norm_subspace_solve": {
                "n_target": n_target_pos,
                "n_target_str": _fmt(n_target_pos),
                "bounded": bounded,
                "strong_duality_holds": bounded,
                "active_blocks": active,
                # THE PRIMAL. Omitted until now, and the omission was not
                # cosmetic: with no x* a reader cannot recompute the objective,
                # `lp_dual_backend_inference_audit.py` cannot infer which
                # solver produced the record (it normalises the gap by
                # max|x*|), and `duality_gap_residuals` -- the instantiation of
                # QOU.Mathlib.LPDuality.duality_gap_decomposition -- has no
                # certificate to verify. Six witnesses of this producer were
                # the largest single group in that blind spot (bean qou-dke6).
                "x_star": lp_d.get("x_star"),
                "y0_star": lp_d.get("y0_star"),
                "y_star": lp_d.get("y_star"),
                "active_set": lp_d.get("active_set"),
                "primal_obj": lp_d.get("primal_obj"),
                "dual_obj": lp_d.get("dual_obj"),
                "duality_gap": lp_d.get("duality_gap"),
                # `lp_d` is a to_dict() and carries the companions; mirroring
                # the numbers up without them is what left these bare.
                **{_sk: lp_d[_sk] for _sk in
                   ("x_star_str", "y0_star_str", "y_star_str",
                    "primal_obj_str", "dual_obj_str", "duality_gap_str",
                    "residual_primal_str", "residual_dual_str",
                    "gap_recomputed_str") if _sk in lp_d},
                **{_k: lp_d[_k] for _k in ("backend", "precision_bits")
                   if _k in lp_d},
            },
            "note": (
                "Full real SDP needs Phase B color-flavor constraints (LR "
                "branching H_{3A} ⊃ (H_3)^Z×(H_3)^N); this is the bar-fold "
                "symmetry-reduced bounded baseline. Partial character tables "
                "cannot close the fold (conjugates absent) — see "
                "conjugates_all_present."
            ),
        },
    }
    out = HERE / f"nucleus-real-sdp-{atom}.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. The q0 anchor is INHERITED:
    # this producer runs no q0 arithmetic itself, but every chi input it
    # consumes is a q0-evaluated witness and all of them declare
    # q0Anchor: "proton" -- stamping "independent" here misled the pin
    # audits (Copilot review, PR #6129).
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    witness.setdefault(
        "q0AnchorReason",
        "inherited: no q0 arithmetic in this producer; all chi inputs "
        "(NUCLEI[*]['chi']) are q0-evaluated witnesses declaring "
        "q0Anchor='proton'")
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor="proton")
    from qou_substrate.witness import atomic_write_json as _atomic
    _atomic(out, sanitize_nan(witness), indent=2)

    print(f"{atom}: {n_blocks} blocks @ H_{meta['n_strands']}  "
          f"(partial table: {meta['partial']}, conjugates present: {conjugates_present})")
    print(f"  tr_M = {tr_M:.10f}")
    print(f"  bar-fold: {len(self_conj)} self-conj, {conj_pairs} conj-pairs, "
          f"{len(sign_flip_pairs)} sign-flipping")
    print(f"  reduction: {len(pos)}/{n_blocks} = {reduction:.3f} (positive-norm representatives)")
    print(f"  subspace solve — bounded: {bounded}  active: {len(active)} blocks")
    print(f"  wrote {out.name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
