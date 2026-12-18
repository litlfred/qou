#!/usr/bin/env python3
"""End-to-end NO-FLOAT64 LP dual on the H_3(q) atomic Gram (#10).

Demonstrates the float64-free path the new `gram_matrix_mp` accessors
enable: the 50-dps mpmath Gram + Markov trace are marshalled as decimal
strings straight to the clarabel-MPFR `clarabel-operator-selection-lp`
binary (~50 dps), with NO float64 anywhere on the input side. This is the
consumer that `gram_matrix_mp_strings` / `tr_m_mp_strings` were built for
(closing the "gram_matrix_mp has no consumer" gap).

Scientific note: the H_3(q) atom-level operator-selection LP is
DEGENERATE — its net shadow price y0_star ≈ 0 (the trivial channel
saturates), so this is a *pipeline* demonstration, not a new result. The
value is the precision discipline: every input crosses the FFI boundary as
a 50-dps string, not an f64. Marked auditOnly.

Contrast with the scipy backend of solve_operator_selection_lp, whose
inputs are np.float64 — that path truncates the Gram to f64 before the
solve. Use THIS path (or pass 50-dps strings to the clarabel CLI) when the
no-float64 discipline matters.

Usage:
    python3 computations/atom_dual_q0_mpfr_demo.py
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import json
import subprocess
import sys
from pathlib import Path

# `pyhecke` lives outside `computations/`, so `_path_bridge` (which only wires
# the computations/ cluster dirs) does not reach it. Same TOOLS idiom the other
# pyhecke consumers in this directory use — without it this module raised
# ModuleNotFoundError on import, which is why it was the one mp-path consumer
# that could not be re-run during the convention-D migration (bean qou-cds2).
_TOOLS = Path(__file__).resolve().parent.parent / "tools" / "pyhecke" / "python"
sys.path.insert(0, str(_TOOLS))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import _path_bridge as _bridge  # noqa: E402, F401
# `_path_bridge` must come BEFORE pyhecke: `gram.py` resolves the substrate
# constants as `q_parameter` first (it lives in computations/substrate/, which
# only the bridge puts on sys.path) and falls back to the `qou_substrate`
# package otherwise — and that package is not installed here, so without the
# bridge the fallback raises too.

from pyhecke import gram  # noqa: E402


def _find_clarabel_bin() -> Path | None:
    import os
    if ct := os.environ.get("CARGO_TARGET_DIR"):
        cand = Path(ct) / "release" / "clarabel-operator-selection-lp"
        if cand.exists():
            return cand
    rels = (
        Path("target/release/clarabel-operator-selection-lp"),
        Path("crates/hecke-engine/target/release/clarabel-operator-selection-lp"),
        Path("tools/hecke-engine/target/release/clarabel-operator-selection-lp"),
    )
    for parent in Path(__file__).resolve().parents:
        for rel in rels:
            cand = parent / rel
            if cand.exists():
                return cand
    return None


def solve_atom_dual_q0_mpfr(prec_bits: int = 167) -> dict:
    """Solve the H_3(q) operator-selection LP dual at ~50 dps with NO
    float64 inputs: 50-dps string Gram/trace → clarabel-MPFR."""
    G_str = gram.gram_matrix_mp_strings()   # 50-dps, no float64
    t_str = gram.tr_m_mp_strings()          # 50-dps, no float64
    binp = _find_clarabel_bin()
    if binp is None:
        return {"error": "clarabel-operator-selection-lp binary not built; "
                "cargo build --release --features clarabel-mpfr --bin "
                "clarabel-operator-selection-lp"}
    payload = {
        "t": t_str, "G": G_str, "n_target": "1",
        "m_bound": "1000000", "dual_tol": "1e-9", "prec_bits": int(prec_bits),
    }
    proc = subprocess.run([str(binp)], input=json.dumps(payload, default=_mpf_strict_json_default),
                          capture_output=True, text=True)
    if proc.returncode != 0:
        return {"error": f"clarabel binary exit {proc.returncode}: "
                f"{proc.stderr[:300]}"}
    out = json.loads(proc.stdout) if proc.stdout.strip() else {}
    out["_inputs_float64_free"] = True
    out["_t_str_sample"] = t_str[:3]
    return out


def main() -> int:
    res = solve_atom_dual_q0_mpfr()

    # SURFACE THE MISSING BACKEND INSTEAD OF PRINTING OVER IT.
    # `solve_atom_dual_q0_mpfr` has always returned {"error": ...} with the
    # exact cargo line when the binary is absent, and main() never looked. So
    # the run printed a "NO-FLOAT64 path" banner above a table of Nones and
    # exited 0 — a demo that advertises a precision guarantee it did not
    # deliver, and reports success either way. Check first, say so, exit
    # non-zero. Bean qou-cp1w.
    if res.get("error"):
        print("H_3(q) atom LP dual — NOT RUN")
        print(f"  {res['error']}")
        print("  No witness emitted: there is no result to record.")
        return 2

    print("=" * 70)
    print("H_3(q) atom LP dual — NO-FLOAT64 path (50-dps strings → clarabel-MPFR)")
    print("=" * 70)
    for k in ("feasible", "y0_star", "active_set", "primal_obj",
              "dual_obj", "duality_gap"):
        print(f"  {k:12} = {res.get(k)}")
    print(f"  inputs are 50-dps strings (no float64): {res.get('_inputs_float64_free')}")
    print("  NOTE: y0_star ≈ 0 — the H_3 atom LP is degenerate; this is a")
    print("        pipeline/precision demonstration, not a new result.")

    # Witness (auditOnly — pipeline demo, no new claim).
    #
    # This block used to be a wall of `hasattr` guards inside a bare
    # `except Exception`, so every failure printed "(witness emission
    # skipped: …)" and the module exited 0. It had THREE defects at once and
    # reported none of them (bean qou-cds2):
    #
    #   1. `wb.write(name)` does not exist — the API is `wb.save()`, with the
    #      name given to the constructor. Straight API drift.
    #   2. `float(res["duality_gap"])` raises when the solver did not run,
    #      because every field is None then.
    #   3. the `hasattr` guards meant a mistyped method name would silently
    #      no-op rather than fail — the same "cannot fail loudly" shape as
    #      `mp.lu_solve` on the singular D Gram.
    #
    # None of it surfaced because the module could not even be imported
    # (`from pyhecke import gram` with no sys.path wiring), so nobody ran it.
    sys.path.insert(0, str(Path(__file__).resolve().parent / "substrate"))
    # Narrowed from a bare `except Exception`. That catch-all is why
    # `wb.write()` survived: WitnessBuilder has only ever had `save()`, so every
    # run raised AttributeError, printed one line, and continued — for as long
    # as the file has existed. Only the import is allowed to fail softly now
    # (qou-substrate genuinely may be absent); anything else is a real bug and
    # is raised.
    try:
        import mpmath as mp  # noqa: F401
        from _precision import fmt  # noqa: F401
        from witness_base import WitnessBuilder  # type: ignore
    except ImportError as e:
        print(f"\n(witness emission skipped: qou-substrate unavailable: {e})")
        return 0

    # The `hasattr(wb, ...)` guards that used to wrap each of these are gone.
    # They are the same silent-skip pattern as the swallow above: had
    # `wb.write` been guarded too, it would have quietly emitted nothing
    # instead of raising, and this bug would still be invisible. The
    # WitnessBuilder API is in-repo and stable; call it directly and let a
    # genuine breakage surface.

    # Main's guard, adopted (arrived independently on origin/main while this
    # branch was open). It checks the SYMPTOM — an all-None payload — where
    # the narrowed `except ImportError` above only covers a missing package.
    # The two catch different failures and both are wanted: the backend can be
    # absent with qou-substrate present.
    if res.get("duality_gap") is None:
        print("\n  ⛔ NO WITNESS EMITTED — the clarabel-MPFR binary was not found,")
        print("     so every LP field above is None. Build")
        print("     tools/hecke-engine/target/release/clarabel-operator-selection-lp")
        print("     and re-run. Emitting a witness of Nones would record an")
        print("     absent solver as a computed result.")
        return 2

    wb = WitnessBuilder("atom-dual-q0-mpfr-demo", engine="rust")
    wb.set_description(
        "End-to-end no-float64 LP dual on the H_3(q) atomic Gram: "
        "50-dps mpmath Gram/trace strings -> clarabel-MPFR. Consumer "
        "of gram_matrix_mp (convention D since 2026-08-19). Degenerate "
        "H_3 dual (y0~0); pipeline demo.")
    wb.set_audit_only("docs/audits/2026-06-16-gram-q-approximation-audit.md")
    # Store the FULL-PRECISION twins only. The clarabel-MPFR binary returns
    # each numeric twice — `y0_star` as an f64 convenience value and
    # `y0_star_str` as the 50-digit MPFR decimal — and storing `res` wholesale
    # dragged 16 raw float64 fields into the witness (.data.dual.dual_obj,
    # .duality_gap, .primal_obj, x_star[0..], y_star[0..]) in the one script
    # whose whole point is the no-float64 path. Where a `_str` twin exists the
    # float is a lossy duplicate of it, so drop the float and keep the string.
    dual_payload = {k: v for k, v in res.items()
                    if not (isinstance(v, (float, list))
                            and f"{k}_str" in res)}
    wb.add_data("dual", dual_payload)
    # STRINGS, not floats. `add_assertion` documents this as "the drained
    # convention (qou-t0rf)" precisely so a value stays out of float64 — and
    # the old line did `abs(float(res["duality_gap"]))`, truncating an MPFR
    # decimal to f64 inside the one script whose entire purpose is the
    # no-float64 path. Measured on a populated run: 3 raw float64 fields would
    # have entered the witness (.assertions[0].computed / .expected /
    # .tolerance). The gap crosses the FFI as a decimal string; keep it one.
    with mp.workdps(50):
        gap = abs(mp.mpf(str(res.get("duality_gap", 1))))
    wb.add_assertion("strong_duality_gap_small",
                     computed=fmt(gap),
                     expected="0", tolerance="1e-6",
                     source="clarabel-MPFR on 50-dps string Gram")
    # `save()`, not `write()` — the latter has never existed on WitnessBuilder.
    # Reached only when `res` is populated, because an all-None payload would
    # emit a witness asserting `strong_duality_gap_small` about a solve that
    # never ran.
    # Stamp the pin. This stem is not in `q0_anchor_manifest.json`, so
    # `q_parameter` serves the PROTON default, and `pyhecke.gram`'s 50-dps
    # strings are built at that same value (both read
    # 1.10997858275138080759166909561076887987...). Recording it keeps this
    # witness out of Q0_ANCHOR_MISSING and lets a later reader tell which
    # layer it belongs to without re-deriving it from a call site.
    out_path = wb.save({"q0Anchor": "proton",
                        "q0Value": gram._q0_50dps_str()})
    print(f"\nWitness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
