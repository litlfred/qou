#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical χ^λ at q = q_0, not symbolic.
"""Numerical per-irrep χ^λ_q(β_atomic) cache at q_0 (50 dps).

Optimization of the symbolic chi cache emitted by
`per_irrep_pole_atom.py` for callers that only need the canonical
|tr_M| at q_0 (e.g. `canonical_tr_m_via_chi_cache.py`,
`cross_check_trM_1ppb.py`'s third path). The symbolic cache
remains the source of truth for pole-order analysis
(`prop:per-nucleon-shift-additive-linearity` via q → u²
substitution); this script provides the **numerical-only**
counterpart, built **~100× faster** by skipping the symbolic poly
arithmetic.

The per-λ χ^λ values are extracted from the existing
[`tr_M_via_wenzl_bridge_mpfr`](./tr_m_wenzl_bridge_mpfr.py) call
with `return_breakdown=True`. That function already computes
χ^λ(β; q_0) in the Hoefsmit seminormal basis at 50 dps for every
λ ⊢ n; we just expose the per-λ table.

Per-atom timing (single-thread, mpmath @ 50 dps):
  - proton/neutron (H_3, 3 partitions): seconds
  - deuteron (H_6, 11 partitions): seconds
  - tritium / ³He (H_9, 30 partitions): minutes
  - ⁴He (H_12, 77 partitions): tens of minutes — feasible

Output: `chi-{atom}-h{n}-at-q0-50dps.witness.json` — separate from
the symbolic `chi-{atom}-h{n}.witness.json`. The `canonical_tr_m_via_chi_cache.py`
combiner prefers the numerical cache when present.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import hashlib
import os

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import argparse
import json
import sys
import time
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps()
mp.mp.dps = max(mp.mp.dps, 80)

from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from per_irrep_pole_atom import ATOMS, ATOM_ALIASES, parts_of  # noqa: E402
from q_parameter import Q as Q_0_FLOAT, Q_50_DIGIT_STR, q_at  # noqa: E402
from y_lambda_su_n import y_lambda_su_n  # noqa: E402
from tr_m_wenzl_bridge_mpfr import (  # noqa: E402
    anchor_of_q0,
    _build_seminormal_matrices_mpf,
    _chi_lambda_of_word_mpf,
    _load_y_lambda,
    load_y_lambda_for_q0,
    tr_M_via_wenzl_bridge_mpfr,
)
from witness_base import WitnessBuilder  # noqa: E402


def _save_partial(out_path: Path, payload: dict) -> None:
    """Atomic incremental save — write to a temp file, then rename
    so an interrupt mid-write can't leave the witness corrupted.
    """
    tmp = out_path.with_suffix(out_path.suffix + ".partial")
    tmp.write_text(json.dumps(payload, indent=2, ensure_ascii=False, default=_mpf_strict_json_default))
    tmp.replace(out_path)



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

def build_chi_cache_at_q0(
    atom_name: str, Z: int, N: int, q_str: str, *, dps: int = 80,
    incremental: bool = True, fresh: bool = False,
) -> dict:
    """Return per-λ χ^λ(β_atomic(Z, N); q_0) at 50 dps.

    When ``incremental=True`` (default), loops over partitions of n
    one at a time, building Hoefsmit seminormal matrices at q = q_0
    numerically and computing the per-partition χ. Each completed
    partition is **persisted to disk immediately** via
    `chi-{atom}-h{n}-at-q0-50dps.witness.json`, so a SIGTERM /
    timeout / OOM mid-loop preserves the work done so far.
    Re-running picks up where it left off.

    When ``incremental=False``, falls through to a single call to
    `tr_M_via_wenzl_bridge_mpfr(return_breakdown=True)` — faster for
    small atoms (no per-iteration JSON write overhead) but loses all
    work on interrupt. Used by tests and the cheap-atom default.
    """
    n = 3 * (Z + N)
    word = atom_braid_word_3A(Z, N)
    # Upgrade the color-weighted p-n crossing's δ from the word's f64 value
    # to full mpf precision. atom_braid_word_3A casts δ=_avg_color_delta()
    # to float (mass_at_3A_proper L300); the seminormal χ slow path would
    # then carry only ~f64 precision in the δ term, capping inter-method
    # agreement with markov_peel at ~1.5e-15·(#crossings). markov_peel
    # re-derives δ symbolically (exact), so we restore the exact mpf
    # d = −h·(½ − δ/4) here to match it. Distinct from the color-blind
    # −h/2 by ~7e-5, so a 1e-9 match window is unambiguous. A=1 atoms have
    # no inter-nucleon crossing → no match → word unchanged.
    n_colour_weighted = 0
    try:
        # δ from the closed form at THIS q₀, not from `_avg_color_delta()`.
        #
        # That accessor evaluates δ at the float64 `q_parameter.Q`, so it
        # reaches only ~5e-16 relative — its own docstring says so, and
        # AGENTS.md §"q₀ anchor convention" directs deep-1ppQ callers to
        # `flavor_split_leading(local_q0_50dps)` instead, the same closed form
        # taking q as an argument.
        #
        # It is a small term and it still dominated the floor: δ enters as
        # −h·(½ − δ/4), so the δ/4 piece is ~6.9e-4 of the offset and a 1e-16
        # error in δ lands at ~7e-20 on the result. Measured — with exact
        # crossings but this accessor still in place, deuteron, tritium and
        # helium-3 all sat at exactly 3.476e-20, the same value for three
        # different atoms, which is the signature of a shared input rather
        # than anything atom-specific. A=1 atoms have no p-n crossing, never
        # touch δ, and reached ~1e-50 in the same run.
        from _li_2_q_util import flavor_split_leading
        with mp.workdps(dps):
            _qm = mp.mpf(q_str)
            _hm = _qm - mp.mpf(1) / _qm
            _cw_d = -_hm * (mp.mpf(1) / mp.mpf(2) - flavor_split_leading(_qm) / mp.mpf(4))
            _tol_match = mp.mpf("1e-9")
            n_colour_weighted = sum(
                1 for (_, d, _) in word
                if abs(mp.mpf(str(d)) - _cw_d) < _tol_match
            )
            _exact = [mp.mpf(0), -_hm, -_hm / mp.mpf(2), _cw_d]

            def _upgrade(d):
                d_mp = mp.mpf(str(d))
                for exact in _exact:
                    if abs(d_mp - exact) < _tol_match:
                        return exact
                return d_mp

            word = [(mp.mpf(str(c)), _upgrade(d), g) for (c, d, g) in word]
    except Exception:
        pass  # import miss / unexpected shape → leave word as-is
    # Derive the convention label from the word instead of asserting it. Both
    # payloads below used to hardcode "averaged-crossings" while this block
    # installs the colour-weighted p-n crossing — so every A>=2 cache shipped a
    # label contradicting its own numbers, which
    # `chi_convention_from_values_audit` then had to detect by recomputation
    # (deuteron, tritium, helium-3 all MISLABELLED). Repairing the witnesses
    # without repairing this would have been undone by the next rebuild; this
    # run regressed helium-4's one correct label exactly that way.
    #
    # A=1 atoms have no inter-nucleon crossing, so nothing is substituted and
    # colour-blind is the honest label for them — which is why this is counted
    # rather than assumed from the atom.
    convention = ("colour-weighted-averaged-crossing" if n_colour_weighted
                  else "averaged-crossings")
    t0 = time.time()

    if not incremental:
        result = tr_M_via_wenzl_bridge_mpfr(
            word, n, q_str, dps=dps, return_breakdown=True,
        )
        elapsed = time.time() - t0
        return {
            "atom": atom_name,
            "Z": Z, "N": N,
            "dps": dps,
            "n_strands": n,
            "n_partitions": result["n_partitions_used"],
            "n_partitions_total": len(list(parts_of(n))),
            "partial": result["n_partitions_used"] < len(list(parts_of(n))),
            "convention": convention,
            # wall clock, not a measurement: string keeps raw float64 out of
            # the witness and stops per-run jitter rewriting the file
            "compute_time_sec": f"{elapsed:.2f}",
            "tr_M_at_q0": result["tr_M"],
            "by_partition": result["by_partition"],
        }

    # Incremental path — partition-by-partition with per-step save.
    #
    # OFF-ANCHOR q GETS ITS OWN FILE (2026-08-23, bean `qou-8chw`). The cache
    # path used to be `…-at-q0-50dps.witness.json` for EVERY q, so whatever q
    # was evaluated last owned a file whose name says q₀. The "q0 CHANGED"
    # branch below discards and recomputes — correct for the returned value —
    # and then writes the new q's χ into the q₀-named file.
    #
    # That was survivable while the only two reachable q were the muon and
    # proton pins, both arguably "q₀". It stopped being survivable the moment
    # the BAR IMAGE became reachable: `tr_m_wenzl_bridge_mpfr` used to raise on
    # 1/q₀, and now computes it, so an ordinary probe evaluating at 1/q₀
    # rewrote `chi-deuteron-h6-at-q0-50dps.witness.json` to hold
    # q_0_50dps = 0.90091828… — observed, on eight caches at once, in the run
    # that prompted this. A later consumer reading a file named `at-q0` would
    # have got bar-image χ with nothing in the filename to say so.
    #
    # An unblock that converts a loud crash into silent cache poisoning is a
    # net loss, so the path now carries the q whenever it is off-anchor. The
    # two anchors keep their existing filenames untouched — no migration, no
    # change for any current consumer.
    #
    # WHY A HASH AND NOT THE EXISTING `-at-qinv-` NAME. The corpus already has
    # a bar-image convention, `chi-{atom}-h{n}-at-qinv-50dps.witness.json`,
    # written by `chi_at_q_inv_via_native_mpfr.py` with 8 tracked files and
    # several consumers. Reusing it here looked tidier and would have been the
    # same defect again: that producer's schema is NOT this one's — it keys the
    # modulus as `q_inv_50dps_str` and carries a full `_provenance` / `engine` /
    # `scriptHash` block, where this incremental cache writes `q_0_50dps`,
    # `partial` and `tr_M_at_q0`. Writing this shape into those filenames would
    # hand every `at-qinv` consumer a file missing the field it reads. Checked
    # before choosing, not after.
    # Env-first anchor: anchor_of_q0() returns None for the muon Q_50_DIGIT_STR
    # (2022-CODATA ...56427390... vs frozen canonical ...5573347...), so it
    # cannot be relied on to distinguish muon from proton. QOU_Q0_ANCHOR is the
    # intent signal (default proton).
    _anchor = _env_anchor() or anchor_of_q0(q_str)
    if _anchor is None:
        _tag = hashlib.sha256(str(q_str).strip().encode()).hexdigest()[:8]
        out_path = HERE / f"chi-{atom_name}-h{n}-at-q{_tag}-50dps.witness.json"
    else:
        # Pin-specific filename (qou-wgaw / qou-3zby): a single un-suffixed cache
        # cannot serve both pins without a straddle. Proton keeps the legacy
        # un-suffixed name (backward compatible); other anchors (muon) get a
        # `-{anchor}` suffix, matching `_load_numerical_chi_cache`'s preference.
        _sfx = "" if _anchor == "proton" else f"-{_anchor}"
        out_path = HERE / f"chi-{atom_name}-h{n}-at-q0-50dps{_sfx}.witness.json"
    already: dict[tuple, dict] = {}
    if out_path.exists():
        existing = json.loads(out_path.read_text())
        # Resume ONLY from a cache computed at this same q₀.
        #
        # This used to resume unconditionally, so re-running at a different
        # anchor kept the PREVIOUS anchor's χ values and stamped the new q₀
        # over them — a witness whose label and contents disagree, which is
        # the defect the whole `q0Anchor` apparatus exists to prevent.
        #
        # Measured: migrating tritium / helium-3 / neutron to proton
        # "completed" in 0.25s, 0.12s and 0.00s, and the dual-path audit then
        # read 2.14e-07 / 2.83e-07 / 8.15e-08 against a proton peel — versus
        # 1e-16 for the two atoms genuinely recomputed. A stale cache wearing
        # a fresh label is indistinguishable by inspection; only the
        # cross-check caught it.
        prev_q = str(existing.get("q_0_50dps", "")).strip()
        prev_dps = int(existing.get("dps") or 0)
        # `--fresh` is the repair path for a cache ALREADY relabelled. The q0
        # check above compares against the stored q0, so a witness that was
        # wrongly stamped with the new anchor looks consistent and resumes
        # its stale values forever. Nothing in the file can reveal that; only
        # recomputation can.
        if fresh:
            print(f"    --fresh: discarding "
                  f"{len(existing.get('by_partition', []))} cached "
                  f"partition(s) and recomputing from scratch")
        elif prev_q and not str(q_str).strip().startswith(prev_q[:48]):
            print(f"    q0 CHANGED ({prev_q[:22]}… -> {str(q_str)[:22]}…): "
                  f"discarding {len(existing.get('by_partition', []))} cached "
                  f"partition(s) and recomputing")
        elif prev_dps < dps:
            print(f"    dps UPGRADED ({prev_dps} -> {dps}): discarding "
                  f"{len(existing.get('by_partition', []))} cached "
                  f"partition(s) and recomputing at {dps} dps")
        else:
            for entry in existing.get("by_partition", []):
                already[tuple(entry["partition"])] = entry
            if already:
                print(f"    resume: {len(already)} partition(s) already cached")

    with mp.workdps(dps + 10):
        q = mp.mpf(q_str)
        # y_λ at the SAME layer and full working precision (`dps >= 80` exceeds
        # the 70-dps serialized `y-lambda-mpfr-proton-witness.json`, so compute
        # Convention-D `y_lambda_su_n(n, q, 2)` directly at full precision when
        # `dps > 70`, falling back to `load_y_lambda_for_q0` otherwise).
        if dps > 70 and _anchor in (None, "proton", "muon"):
            y_table = {tuple(k): v for k, v in y_lambda_su_n(n, q, 2).items()}
        else:
            y_table = load_y_lambda_for_q0(n, q_str)
        shapes = list(parts_of(n))
        per_partition: list[dict] = []
        running_total = mp.mpf(0)

        # FAST PATH (gap-1 fix, PR-wire-native-chi-incremental):
        # before grinding O(d³) per-partition mpmath matmuls, ask Rust
        # for χ_λ over ALL uncached partitions in one batch call.
        # Falls through to the legacy per-partition loop below if the
        # native path is unavailable or rejects the word.  Pre-FFI
        # validation (gap-3) keeps a panic from aborting the process;
        # a warning on fallback (gap-2) surfaces the bypass instead of
        # silently grinding the slow path.
        rust_chi: dict[tuple, mp.mpf] = {}
        _part_dim = None  # pre-imported partition_dimension when fast path fires
        # Precompute shape tuples once (avoid building tuple(s) twice per shape).
        shape_tuples = [tuple(s) for s in shapes]
        uncached_shapes = [s for s in shape_tuples if s not in already]
        if uncached_shapes:
            try:
                from pyhecke_native import (
                    chi_lambda_all_partitions_mpfr as _rust_chi_all,
                )
                # Translate Python `(c, d, g0)` Hecke-factor word to
                # Rust's `(sign, g1)` enum, matching tr_m_wenzl_bridge.
                # `d_` and h are float64; the three expected values
                # 0, -h ≈ -0.20, -h/2 ≈ -0.10 are gap-separated by
                # ~0.1 at substrate q_0, so a 1e-12 tolerance is
                # comfortably above float64 ulp noise (~1e-15) and
                # well below the inter-class gap.  Replaces the prior
                # `round(_, 9)`-as-dict-key pattern, which would have
                # collided in the q → 1 limit where h → 0.
                h_mp = q - mp.mpf(1) / q
                tol = mp.mpf("1e-12")
                word_signed: list[tuple[int, int]] = []
                avg_shifts: list[str] = []
                for c_, d_, g_ in word:
                    c_mp = c_ if isinstance(c_, mp.mpf) else mp.mpf(str(c_))
                    if abs(c_mp - mp.mpf(1)) > tol:
                        raise ValueError(
                            f"native chi path requires c==1, got c={c_}")
                    d_val = d_ if isinstance(d_, mp.mpf) else mp.mpf(str(d_))
                    if abs(d_val) < tol:
                        sgn = 1
                        avg_shifts.append("")
                    elif abs(d_val + h_mp) < tol:
                        sgn = -1
                        avg_shifts.append("")
                    else:
                        sgn = 0
                        avg_shifts.append(
                            mp.nstr(-d_val, dps + 10, strip_zeros=False))
                    g1 = int(g_) + 1
                    # Pre-FFI validation — Rust panics on out-of-range gen,
                    # and pyo3 PanicException is BaseException (not catchable
                    # by `except Exception`).  Reject in Python first.
                    if not (1 <= g1 <= n - 1):
                        raise ValueError(
                            f"gen σ_{g1} out of range 1..{n-1} for H_{n}")
                    word_signed.append((sgn, g1))
                _t0 = time.time()
                # None => the native default h/2, bit-identical to the
                # previous four-argument call.
                # All-empty => the native default h/2 everywhere, which is
                # bit-identical to the previous four-argument call.
                rust_out = _rust_chi_all(
                    n, word_signed, q_str, dps,
                    None if not any(avg_shifts) else avg_shifts,
                )
                rust_chi = {tuple(lam): mp.mpf(chi_s)
                            for lam, chi_s in rust_out}
                # Pre-import partition_dimension once for the per-partition
                # loop below — avoids the hot-path re-import overhead.
                try:
                    from pyhecke.wedderburn import partition_dimension as _pd
                    _part_dim = _pd
                except ImportError:
                    _part_dim = None
                print(f"    native batch: {len(rust_chi)} χ_λ via "
                      f"chi_lambda_all_partitions_mpfr in "
                      f"{time.time() - _t0:.1f}s")
            except BaseException as e:
                # Catch BaseException so pyo3's PanicException (subclass of
                # BaseException, not Exception) falls through to the
                # warning + slow-path fallback instead of aborting the
                # process.  KeyboardInterrupt / SystemExit must still
                # propagate (otherwise Ctrl-C and `sys.exit()` would be
                # silently absorbed).
                if isinstance(e, (KeyboardInterrupt, SystemExit)):
                    raise
                import warnings
                warnings.warn(
                    f"native chi path bypassed "
                    f"({type(e).__name__}: {e}); falling back to O(d^3) "
                    f"pure-mpmath per-partition loop — n={n} will be "
                    f"SLOW.  Build the pyhecke-native wheel or check "
                    f"the word encoding.",
                    RuntimeWarning,
                    stacklevel=2,
                )
                rust_chi = {}

        for shape_t in shape_tuples:
            if shape_t in already:
                per_partition.append(already[shape_t])
                running_total += mp.mpf(already[shape_t]["contribution"])
                continue
            t_part = time.time()
            chi: mp.mpf | None = rust_chi.get(shape_t)
            if chi is None:
                sigmas, dim_built = _build_seminormal_matrices_mpf(shape_t, q)
                if dim_built == 0:
                    continue
                chi = _chi_lambda_of_word_mpf(sigmas, dim_built, word, q=q)
                dim = dim_built
            else:
                # Need dim_λ for the entry payload; use pre-imported
                # partition_dimension (hook-length formula) when the fast
                # path was active.  Falls through to Hoefsmit build only
                # if the import was unavailable.
                if _part_dim is not None:
                    dim = int(_part_dim(shape_t))
                else:
                    sigmas, dim = _build_seminormal_matrices_mpf(shape_t, q)
                    if dim == 0:
                        continue
            y_lam = y_table.get(shape_t)
            if y_lam is None:
                continue
            contrib = y_lam * chi
            running_total += contrib
            entry = {
                "partition": list(shape_t),
                "dim": dim,
                "y_lambda": mp.nstr(y_lam, dps + 2),
                "chi_lambda": mp.nstr(chi, dps + 2),
                "contribution": mp.nstr(contrib, dps + 2),
                "compute_time_sec": f"{time.time() - t_part:.2f}",
            }
            per_partition.append(entry)
            # Incremental save (atomic rename — interrupt-safe).
            payload = {
                "computation": f"chi-{atom_name}-h{n}-at-q0-50dps",
                "description": (
                    f"Numerical χ^λ_q(β_atomic({Z}, {N})) = {atom_name} per "
                    f"partition λ ⊢ {n}, evaluated at q = q_0 at {dps} dps via "
                    f"the Hoefsmit seminormal basis. Built incrementally — "
                    f"each completed partition is persisted immediately, so "
                    f"a SIGTERM/timeout mid-loop preserves work done so far. "
                    f"Re-running picks up cached partitions and computes the "
                    f"remaining ones."
                ),
                "convention": convention,
                "q_0_50dps": Q_50_DIGIT_STR,
                "q_0_dps_str": mp.nstr(q, dps + 2),
                "dps": dps,
                "n_strands": n,
                "atom": atom_name,
                "Z": Z, "N": N,
                "n_partitions": len(per_partition),
                "n_partitions_total": len(shapes),
                "partial": len(per_partition) < len(shapes),
                "compute_time_sec_so_far": f"{time.time() - t0:.2f}",
                "tr_M_at_q0": mp.nstr(running_total, dps + 2),
                "by_partition": per_partition,
            }
            _save_partial(out_path, payload)
            print(f"    λ={shape_t!s:20} dim={dim:>3}  "
                  f"+{entry['compute_time_sec']:>5}s  "
                  f"({len(per_partition)}/{len(shapes)})")

    elapsed = time.time() - t0
    return {
        "atom": atom_name,
        "Z": Z, "N": N,
        "dps": dps,
        "q_0_dps_str": mp.nstr(q, dps + 2),
        "n_strands": n,
        "n_partitions": len(per_partition),
        "n_partitions_total": len(shapes),
        "partial": len(per_partition) < len(shapes),
        "convention": convention,
        "compute_time_sec": f"{elapsed:.2f}",
        "tr_M_at_q0": mp.nstr(running_total, dps + 2),
        "by_partition": per_partition,
    }


def save_witness(record: dict) -> Path:
    """Persist the per-atom numerical cache as
    `chi-{atom}-h{n}-at-q0-50dps.witness.json`."""
    atom_name = record["atom"]
    n = record["n_strands"]
    # Pin-specific filename (qou-wgaw / qou-3zby): proton keeps the legacy
    # un-suffixed name; other anchors (muon) get a `-{anchor}` suffix. Env-first
    # (anchor_of_q0 returns None for the muon Q_50_DIGIT_STR).
    _anchor = _env_anchor() or anchor_of_q0(
        record.get("q_0_50dps", Q_50_DIGIT_STR))
    _sfx = "" if _anchor in (None, "proton") else f"-{_anchor}"
    out = HERE / f"chi-{atom_name}-h{n}-at-q0-50dps{_sfx}.witness.json"
    rec_dps = int(record.get("dps", 80))
    payload = {
        "computation": f"chi-{atom_name}-h{n}-at-q0-50dps",
        "description": (
            f"Numerical χ^λ_q(β_atomic({record['Z']}, {record['N']})) "
            f"= {atom_name} per partition λ ⊢ {n}, evaluated at q = q_0 "
            f"at {rec_dps} decimal places via the Hoefsmit seminormal basis. "
            f"Companion to the symbolic chi-{atom_name}-h{n}.witness.json "
            f"emitted by per_irrep_pole_atom.py; this numerical cache is "
            f"used by canonical_tr_m_via_chi_cache.py and the 3-way "
            f"1ppb cross-check (cross_check_trM_1ppb.py) when full "
            f"symbolic data is not yet available. ~100× faster to build "
            f"than the symbolic counterpart (no sympy poly arithmetic)."
        ),
        "convention": record["convention"],
        "producer": Path(__file__).name,
        "n_partitions_total": record["n_partitions_total"],
        "partial": record["partial"],
        "q_0_50dps": Q_50_DIGIT_STR,
        "q_0_dps_str": record.get("q_0_dps_str", Q_50_DIGIT_STR),
        "dps": rec_dps,
        "n_strands": n,
        "atom": atom_name,
        "Z": record["Z"], "N": record["N"],
        "n_partitions": record["n_partitions"],
        "compute_time_sec": record["compute_time_sec"],
        "tr_M_at_q0": record["tr_M_at_q0"],
        # The `y_lambda` column below is the Markov/Wenzl weight at this q₀
        # (`load_y_lambda_for_q0`, convention D) — NOT the quantum Plancherel
        # measure. Declared so a reader need not infer it (y_lambda conflation
        # audit, check D).
        "weight_family": "markov_y_lambda_convention_D",
        "by_partition": record["by_partition"],
    }
    # Stamp provenance rather than hand-rolling it. `WitnessBuilder` was
    # already imported here and never used, so a rebuild wrote no `scriptHash`
    # and no `q0Anchor` at all — the committed file carried
    # `q0Anchor: "ambiguous"` from a one-off audit fix, and regenerating
    # silently DROPPED it. Losing the anchor label is worse than the stale one
    # it replaced, and it is precisely what `witness_regen_classify` refused
    # the rebuild for. `resolve_q0_anchor` reports "proton" for this script,
    # which is both correct and an improvement on "ambiguous".
    WitnessBuilder.stamp_staleness_metadata(
        payload, script_path=__file__, engine="python+mpmath")
    atomic_write_json(out, payload, indent=2, ensure_ascii=False)
    return out


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n", 1)[0])
    parser.add_argument(
        "atoms", nargs="*",
        help="Atoms to build (default: tritium, helium-3 — the ones with "
             "partial symbolic caches). One of: " + ", ".join(ATOMS),
    )
    parser.add_argument("--dps", type=int, default=80)
    parser.add_argument(
        "--fresh", action="store_true",
        help="Ignore any cached partitions and recompute from scratch. Use "
             "when a cache may already have been stamped with the CURRENT q0 "
             "while holding values computed at a different one — the resume "
             "check compares stored-vs-current q0, so it cannot see that.")
    args = parser.parse_args()

    if not args.atoms:
        atoms = ["tritium", "helium-3"]
    else:
        atoms = [ATOM_ALIASES.get(a, a) for a in args.atoms]

    mp.mp.dps = args.dps
    # Evaluate at full `args.dps` proton-pin precision (`q_at(args.dps)`) when on
    # the default proton anchor, falling back to `Q_50_DIGIT_STR` if muon env is set.
    if _env_anchor() in (None, "proton") and args.dps > 50:
        with mp.workdps(args.dps + 10):
            q_str = mp.nstr(q_at(args.dps + 10), args.dps + 4)
    else:
        q_str = Q_50_DIGIT_STR
    print("=" * 80)
    print(f" Building numerical χ^λ caches at q_0 ({args.dps} dps)")
    print(f" q_0 = {q_str}")
    print("=" * 80)
    print(f"  {'atom':>9}  {'n':>3}  {'n_partitions':>14}  {'tr_M(q_0)':>22}  {'time':>10}")
    print("  " + "-" * 70)

    for atom_name in atoms:
        if atom_name not in ATOMS:
            print(f"  {atom_name}: not in ATOMS, skip")
            continue
        Z, N = ATOMS[atom_name]
        try:
            record = build_chi_cache_at_q0(atom_name, Z, N, q_str,
                                           dps=args.dps, fresh=args.fresh)
        except Exception as exc:  # noqa: BLE001
            print(f"  {atom_name:>9}  ERROR  {type(exc).__name__}: {exc}")
            continue
        out_path = save_witness(record)
        n_parts = record["n_partitions"]
        tr_m_short = record["tr_M_at_q0"][:22]
        print(f"  {atom_name:>9}  {record['n_strands']:>3}  "
              f"{n_parts:>14}  {tr_m_short:>22}  "
              f"{record['compute_time_sec']:>9}s")
    print()
    return 0


if __name__ == "__main__":
    sys.exit(main())
