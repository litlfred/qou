#!/usr/bin/env python3
# polynomial_q_not_applicable: evaluates at q = q_0, numeric output.
"""Canonical |tr_M(β_atomic)| at q_0 via the chi-cache combiner.

Step 2 of [`docs/audits/2026-05-17-knot-fusion-step1-audit.md`](../../docs/audits/2026-05-17-knot-fusion-step1-audit.md)
from PR #681. The Step 1 audit found that the **operator-valued
Wenzl 1988 branching identity** for non-tensor canonical braids
already exists on main, along with parameterised compute pipeline
`per_irrep_pole_atom.py` and per-irrep χ caches
`chi-{atom}-h{n}.witness.json` for the proton, neutron, deuteron
(complete) and tritium / ³He / ⁴He (partial).

What was missing: a **Σ_λ y_λ(q_0) · χ^λ(β; q_0)** combiner that
turns those caches into canonical |tr_M(β_atomic)|. This script is
that ~50-line combiner.

## Recipe

For each atom (Z, N) with n = 3(Z + N):

  1. Load chi cache `chi-{atom}-h{n}.witness.json` — symbolic
     χ^λ_q(β_atomic(Z, N)) per partition λ ⊢ n.
  2. Substitute q = q_0 (mpmath 50 dps).
  3. Load y_λ(q_0) via `wedderburn_jones_markov.y_lambda_at(n, q_0)`
     — fast path through `y-lambda-at-q0.witness.json` (50 dps).
  4. Sum: `tr_M = Σ_λ y_λ · χ^λ`.
  5. Return |tr_M|.

This is the canonical |tr_M| consumed by:
  - the ρ_K overlay layer 4 in `atomic_mass_via_rho_k.py`
    (currently disabled pending this combiner — see #678 / #679)
  - cross-checks against Hoefsmit / markov_peel for D/T/³He
    (`cross_check_trM_wenzl_lr_1ppb.py`).

Output: `canonical-tr-m-via-chi-cache.witness.json`.
"""
from __future__ import annotations
def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)


import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import argparse
import json
import os
import sys
import time
from pathlib import Path

import mpmath as mp
import sympy as sp

from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps()

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from per_irrep_pole_atom import ATOMS, ATOM_ALIASES, parts_of  # noqa: E402
from q_parameter import Q as Q_0_FLOAT, Q_50_DIGIT_STR  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402



def _env_anchor() -> "str | None":
    """`QOU_Q0_ANCHOR`, normalised to the substrate's anchor vocabulary.

    The chi-cache filenames carry a `-{anchor}` suffix, and producer and
    consumer used to build it from the RAW env string. The substrate treats
    `ideal`, `muon` and `canonical` as one anchor (`resolve_q0_anchor`), and the
    corpus documents the muon run as `QOU_Q0_ANCHOR=ideal`, so that run wrote
    and looked for `-ideal` files while the committed muon caches are `-muon`.
    The consumer then fell back to the PROTON numeric cache for T/3He/4He (a
    straddle: proton chi with muon y) and to the GROUPED-word symbolic caches
    for p/n/D (2026-10-13, deuteron tr_M adjudication). Unrecognised values
    pass through unchanged; unset returns None.
    """
    raw = os.environ.get("QOU_Q0_ANCHOR")
    if not raw:
        return None
    from qou_substrate.witness import resolve_q0_anchor
    a = resolve_q0_anchor(__file__, env={"QOU_Q0_ANCHOR": raw})[0]
    return a if a in ("muon", "proton") else raw

def _load_numerical_chi_cache(atom_name: str, n: int) -> dict | None:
    """Load the numerical χ^λ@q_0 cache built by
    `chi_at_q0_via_hoefsmit_mpfr.py`, if present. Returns None when
    the numerical cache is absent (callers fall back to the symbolic
    path).

    Pin-specific (qou-wgaw / qou-3zby, 2026-08-30): the numerical cache is
    computed at ONE fixed q_0, so a single un-suffixed file cannot serve both
    the proton and muon pins without a straddle. Prefer the runtime-anchor file
    `chi-{atom}-h{n}-at-q0-50dps-{anchor}.witness.json`, falling back to the
    legacy un-suffixed (proton) file. Proton runs resolve to the legacy file and
    are unaffected; the muon L1 cross-check now loads a MUON-pinned cache.
    """
    # Runtime anchor: the QOU_Q0_ANCHOR env is the reliable signal (default
    # proton). anchor_of_q0() is NOT usable here — it returns None for the
    # muon Q_50_DIGIT_STR (the 2022-CODATA value ...56427390..., which differs
    # from the frozen canonical muon ...5573347... at the 13th digit).
    _anchor = _env_anchor() or "proton"
    candidates = []
    if _anchor and _anchor != "proton":
        candidates.append(HERE / f"chi-{atom_name}-h{n}-at-q0-50dps-{_anchor}.witness.json")
    candidates.append(HERE / f"chi-{atom_name}-h{n}-at-q0-50dps.witness.json")
    for path in candidates:
        if path.exists():
            return json.loads(path.read_text())
    return None


def _load_chi_cache(atom_name: str, n: int) -> tuple[dict[tuple, str], bool, int]:
    """Load symbolic χ^λ cache for `atom_name` at H_n.

    Returns (cache, partial, total_partitions). Caller decides how
    to handle partial caches.
    """
    path = HERE / f"chi-{atom_name}-h{n}.witness.json"
    if not path.exists():
        raise FileNotFoundError(
            f"chi cache not found: {path.name}. Run "
            f"`per_irrep_pole_atom.py {atom_name}` to build it."
        )
    d = json.loads(path.read_text())
    cached_str = {tuple(e["partition"]): e["chi_q_symbolic"]
                  for e in d.get("chi_lambda_symbolic", [])}
    partial = bool(d.get("partial", False)) or len(cached_str) < len(parts_of(n))
    return cached_str, partial, len(parts_of(n))


def canonical_tr_m(atom_name: str, Z: int, N: int) -> dict[str, object]:
    """Compute |tr_M(β_atomic(Z, N))| at q_0 via Σ_λ y_λ · χ^λ.

    Prefers the numerical χ^λ@q_0 cache (built by
    `chi_at_q0_via_hoefsmit_mpfr.py`) when present — it's
    pre-computed end-to-end as |tr_M(q_0)| = Σ y_λ · χ^λ at 50 dps,
    so the consumer just reads the value with the per-λ breakdown.
    Falls back to the symbolic chi cache (slower, partial-aware)
    when the numerical cache is missing.
    """
    # Normalize short aliases ("D" → "deuteron", "3He" → "helium-3", …)
    # to the canonical ATOMS key the chi caches are written under: the
    # producer (chi_at_q0_via_hoefsmit_mpfr.py) keys cache files by the
    # full name, so a short-alias caller would otherwise miss
    # (chi-D-h6 vs chi-deuteron-h6). Idempotent on canonical names.
    atom_name = ATOM_ALIASES.get(atom_name, atom_name)
    n = 3 * (Z + N)

    # Fast path: numerical χ^λ@q_0 cache (one mpf per partition, built by
    # chi_at_q0_via_hoefsmit_mpfr.py). The cache stores χ^λ only — NOT the
    # central weights y_λ, the per-λ contributions, or the summed tr_M — so
    # the consumer combines them here per the docstring recipe (steps 3-4):
    # load y_λ(q_0) and sum Σ_λ y_λ · χ^λ. This is faster than the symbolic
    # path below (the cached χ are already numeric — no sympify/subst) while
    # producing the identical return schema.
    numerical = _load_numerical_chi_cache(atom_name, n)
    if numerical is not None:
        # Pin-straddle guard (qou-wgaw / L1, 2026-08-30). The numerical χ cache
        # is precomputed at ONE fixed q_0 (recorded in `q0Value`). Combining its
        # χ with runtime-pinned y_λ when the two pins differ is a layer straddle:
        # the muon L1 cross-check read the PROTON-pinned cache (built 2026-08-10)
        # while y_λ resolved to the muon pin, giving |tr_M| that missed the
        # markov_peel/Hoefsmit value by 7.84e-8 on the proton (2.9e-7 at ⁴He) —
        # the sole reason L1 (1 ppQ) read red. On a pin mismatch, drop to the
        # symbolic path (evaluates χ at the runtime q_0, verified to reproduce
        # markov_peel to 3e-50) — but ONLY when the symbolic cache is COMPLETE:
        # a partial symbolic cache (T / ³He / ⁴He) would be a larger error than
        # the straddle, so for those the complete numerical cache is kept (their
        # real fix is to regenerate the numerical χ cache at the runtime pin).
        _cache_q0 = numerical.get("q0Value") or numerical.get("q_0")
        if _cache_q0 is not None and abs(
            mp.mpf(str(_cache_q0)) - mp.mpf(Q_50_DIGIT_STR)
        ) > mp.mpf("1e-40"):
            try:
                _, _sym_partial, _ = _load_chi_cache(atom_name, n)
                if not _sym_partial:
                    numerical = None
            except FileNotFoundError:
                pass
    if numerical is not None:
        q_0 = mp.mpf(Q_50_DIGIT_STR)  # 50-dps q, not f64-quantised
        n_total = numerical.get("n_partitions_total", len(numerical["by_partition"]))
        n_used = numerical.get("n_partitions", len(numerical["by_partition"]))
        is_partial = bool(numerical.get("partial", False)) or n_used < n_total

        t0 = time.time()
        y_lams = y_lambda_at(n, q_0)
        t_y = time.time() - t0

        t0 = time.time()
        tr_m = mp.mpf(0)
        per_lambda = []
        for entry in numerical["by_partition"]:
            raw = entry["partition"]
            # The numerical cache serialises the partition as a JSON
            # string ("[6]"); the symbolic cache uses a list. Accept both.
            lam = tuple(json.loads(raw)) if isinstance(raw, str) else tuple(raw)
            if lam not in y_lams:
                continue
            chi_val = mp.mpf(entry["chi_lambda"])
            y_val = mp.mpf(str(y_lams[lam]))
            contrib = y_val * chi_val
            tr_m += contrib
            per_lambda.append({
                "partition": list(lam),
                "y_lambda_at_q0": str(y_val),
                "chi_lambda_at_q0": str(chi_val),
                "contribution": str(contrib),
            })
        t_sum = time.time() - t0

        return {
            "atom": atom_name,
            "Z": Z,
            "N": N,
            "n_strands": n,
            "partitions_total": n_total,
            "partitions_used": n_used,
            "partial_cache": is_partial,
            "source": "numerical_chi_cache",
            "q_0_50dps": str(q_0),
            "tr_M_q0": str(tr_m),
            "abs_tr_M_q0": str(abs(tr_m)),
            "y_lambda_load_time_sec": f"{t_y:.3f}",
            "tr_m_sum_time_sec": f"{t_sum:.3f}",
            "per_lambda": per_lambda,
        }

    # Slow path: symbolic chi cache (used when the numerical builder
    # has not run for this atom yet).
    q = sp.Symbol("q", positive=True)

    chi_cache, partial, n_total = _load_chi_cache(atom_name, n)
    n_used = len(chi_cache)

    t0 = time.time()
    q_0 = mp.mpf(Q_50_DIGIT_STR)  # 50-dps q, not f64-quantised
    y_lams = y_lambda_at(n, q_0)
    t_y = time.time() - t0

    t0 = time.time()
    tr_m = mp.mpf(0)
    per_lambda = []
    q_0_sp = sp.Float(str(q_0), 50)
    for lam_str, chi_sym_str in chi_cache.items():
        lam = tuple(lam_str)
        if lam not in y_lams:
            continue
        chi_expr = sp.sympify(chi_sym_str)
        # Substitute every free symbol (the cache uses its own `q`
        # symbol identity) with the 50-dps q_0 value in a single
        # `.subs(dict)` call (faster than iterative; per Gemini
        # review on PR #682).
        chi_val_sp = chi_expr.subs(
            {sym: q_0_sp for sym in chi_expr.free_symbols}
        )
        chi_val = mp.mpf(str(sp.N(chi_val_sp, 50)))
        y_val = mp.mpf(str(y_lams[lam]))
        contrib = y_val * chi_val
        tr_m += contrib
        per_lambda.append({
            "partition": list(lam),
            "y_lambda_at_q0": str(y_val),
            "chi_lambda_at_q0": str(chi_val),
            "contribution": str(contrib),
        })
    t_sum = time.time() - t0

    return {
        "atom": atom_name,
        "Z": Z,
        "N": N,
        "n_strands": n,
        "partitions_total": n_total,
        "partitions_used": n_used,
        "partial_cache": partial,
        "source": "symbolic_chi_cache",
        "q_0_50dps": str(q_0),
        "tr_M_q0": str(tr_m),
        "abs_tr_M_q0": str(abs(tr_m)),
        "y_lambda_load_time_sec": f"{t_y:.3f}",
        "tr_m_sum_time_sec": f"{t_sum:.3f}",
        "per_lambda": per_lambda,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n", 1)[0])
    parser.add_argument(
        "atoms", nargs="*",
        help="Atom names or aliases (default: every atom with a complete "
             "or partial chi cache). One of: " + ", ".join(ATOMS),
    )
    parser.add_argument("--full-tables", action="store_true",
                        help="Print per-partition contribution tables.")
    args = parser.parse_args()

    start_time = time.monotonic()

    # Default: scan for any chi-*.witness.json that exists.
    if not args.atoms:
        atoms = []
        for atom_name, (Z, N) in ATOMS.items():
            n = 3 * (Z + N)
            if (HERE / f"chi-{atom_name}-h{n}.witness.json").exists():
                atoms.append(atom_name)
    else:
        atoms = [ATOM_ALIASES.get(a, a) for a in args.atoms]

    print("=" * 84)
    print(" Canonical |tr_M(β_atomic)| at q_0 via Σ_λ y_λ · χ^λ chi-cache combiner")
    print(f" q_0 = {Q_0_FLOAT}")
    print("=" * 84)
    print(f"  {'atom':>9} {'A':>3} {'n':>3} {'parts':>10} {'|tr_M|':>20} {'time':>7}")
    print("  " + "-" * 70)

    results = []
    for atom_name in atoms:
        if atom_name not in ATOMS:
            print(f"  skipping unknown atom: {atom_name}")
            continue
        Z, N = ATOMS[atom_name]
        t_atom = time.time()
        try:
            r = canonical_tr_m(atom_name, Z, N)
        except FileNotFoundError as e:
            print(f"  {atom_name:>9}  cache missing: {str(e)[:50]}")
            continue
        elapsed = time.time() - t_atom
        cov = f"{r['partitions_used']}/{r['partitions_total']}"
        if r["partial_cache"]:
            cov += "*"
        print(f"  {atom_name:>9} {Z+N:>3} {r['n_strands']:>3} "
              f"{cov:>10} {float(r['abs_tr_M_q0']):>20.12g} "
              f"{elapsed:>6.1f}s")
        if args.full_tables:
            for row in r["per_lambda"]:
                print(f"    λ={tuple(row['partition'])!s:>15}  "
                      f"y={float(row['y_lambda_at_q0']):+.6e}  "
                      f"χ={float(row['chi_lambda_at_q0']):+.6e}  "
                      f"y·χ={float(row['contribution']):+.6e}")
        results.append(r)

    print()

    # PER-ANCHOR OUTPUT. This cache is read by 7 consumers, and they do not
    # want the same pin: `cross_check_trM_1ppb` is declared `ideal_muon` and
    # carries an explicit guard refusing a proton-pinned cache, while the
    # producer itself and the other five readers are proton (declared or by
    # default). One file cannot serve both -- writing the muon value into the
    # single canonical name would break five readers to satisfy one, and
    # leaving it proton-only leaves the muon reader unable to run at all.
    #
    # That is not hypothetical: the 2026-08-19 q0 migration re-pinned this
    # cache to proton (`1fead8dd49`, `4326460a44`), and `cross_check_trM_1ppb`
    # has been unable to run since -- its guard correctly refuses rather than
    # mixing pins ("else peel/chi-cache color-weighting is mixed-pin", audit
    # 2026-07-18-avg-color-delta-q0-pin-mismatch.md). Bean qou-wn6d.
    #
    # PROTON KEEPS THE CANONICAL NAME, so every existing consumer is untouched
    # and no committed reference has to change; the muon run writes a suffixed
    # companion. Same shape as `tr_m_wenzl_bridge_mpfr._Y_LAMBDA_BY_ANCHOR`.
    #
    # The anchor is DERIVED from the q0 actually in force, not read from the
    # environment variable that set it -- a value cannot disagree with itself,
    # whereas an env read can be out of step with what `q_parameter` bound at
    # import.
    # The two pins were recognised by HARDCODED PREFIXES, and the muon one was
    # "1.10997859555" -- the SUPERSEDED value A. When fca08de7d2 moved the muon
    # anchor to the live CODATA-2022 derivation C ("1.10997859564"), this guard
    # stopped recognising its own muon layer and the producer refused to run AT
    # ALL under QOU_Q0_ANCHOR=ideal:
    #     "q_0 = 1.1099785956427390466817… is neither the muon nor the proton
    #      pin; refusing to guess which cache name this run belongs under."
    # The guard's INTENT is right (never guess which cache a run belongs to);
    # only its references were frozen. Resolve them from the anchors instead,
    # so this follows the next CODATA revision the way the anchor does.
    # Bean qou-3f7a.
    from qou_substrate.witness import _q0_value_for_anchor  # noqa: E402
    _q = str(Q_50_DIGIT_STR)
    _muon_ref = str(_q0_value_for_anchor("muon") or "")
    _proton_ref = str(_q0_value_for_anchor("proton") or "")
    _N = 14  # shortest prefix that separates the two pins
    if _muon_ref and _q[:_N] == _muon_ref[:_N]:
        _witness_name = "canonical-tr-m-via-chi-cache-muon"
    elif _proton_ref and _q[:_N] == _proton_ref[:_N]:
        _witness_name = "canonical-tr-m-via-chi-cache"
    else:
        raise SystemExit(
            f"q_0 = {_q[:24]}… matches neither the muon anchor "
            f"({_muon_ref[:24]}…) nor the proton anchor ({_proton_ref[:24]}…); "
            "refusing to guess which cache name this run belongs under.")

    builder = WitnessBuilder.wrap_legacy(
        _witness_name,
        {
            "description": (
                "Canonical |tr_M(β_atomic(Z, N))| at q_0 computed as "
                "Σ_λ y_λ(q_0) · χ^λ(β; q_0), the ~50-line combiner "
                "called out by `docs/audits/2026-05-17-knot-fusion-"
                "step1-audit.md` (PR #681). Consumes the symbolic "
                "χ^λ chi-cache from `per_irrep_pole_atom.py` and the "
                "50-dps `y_lambda_at(n, q_0)` table. Partial chi "
                "caches yield truncated traces (`partitions_used < "
                "partitions_total`); downstream consumers should check "
                "`partial_cache` before using the result for the 1ppb "
                "comparison."
            ),
            "parameters": {
                "q_0_50dps": Q_50_DIGIT_STR,
                "atoms_evaluated": [r["atom"] for r in results],
            },
            "results": results,
        },
        script_path=__file__,
        engine="mpmath",
        start_time=start_time,
    )
    out = _save_silent_witness(builder)
    print(f"  Witness: {Path(out).name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
