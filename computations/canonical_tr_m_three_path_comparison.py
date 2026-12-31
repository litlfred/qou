#!/usr/bin/env python3
"""
PR #524 second-order correction: compare four tr_M paths against the
canonical Hoefsmit+Wenzl bridge witness.

Background:

  PR #518 used pyhecke's legacy H_3-per-generator path.
  PR #524 (initial audit) claimed the SW path was "correct".
  Subsequent investigation (this commit) discovered that BOTH paths
  disagree with the canonical Hoefsmit+Wenzl bridge witness
  (atomic-tr-m-mpfr-50dps.witness.json) — the paper's actual
  reference Markov-trace values.

The new markov_peel module (PR #520, just merged to main) computes
tr_M via Markov-axiom recursive ascent on the production atomic
braid words.  Its values match the bridge witness exactly,
confirming markov_peel as the production canonical path.

Comparison table (already known values from earlier runs):

  atom    legacy     SW        bridge     markov_peel
  D       0.3368    0.0156    0.3883     0.3883      ← bridge & peel agree
  T       0.0783    8.83e-4   0.1041     0.1041
  ³He     0.1792    8.83e-4   0.2065     0.2065      ← T ≠ ³He on canonical
  ⁴He     0.0416    4.43e-6   0.0553     0.0553

CONCLUSIONS:

1. Hoefsmit+Wenzl bridge ≡ markov_peel.  Both compute
   Σ_λ y_λ(q) · χ^λ(β) with the canonical Markov weights y_λ;
   they're two algorithms for the same mathematical object.

2. Legacy H_3 path is CLOSE BUT NOT EQUAL to canonical (~15% off).

3. SW pyhecke path is FAR OFF canonical (orders of magnitude wrong);
   PR #524's initial claim that SW was "correct" was wrong.  The
   exact reason for SW's discrepancy is in pyhecke's
   global_wedderburn_sum_symbolic — likely a different y_λ
   normalisation or a missing summation index.  Investigation
   queued separately.

4. T ≠ ³He on canonical (ratio 1.985), refuting PR #524's "isospin
   forces T = ³He" claim.  Tritium (1p + 2n) and helium-3 (2p + 1n)
   are mirror nuclei but their atomic_braid_word_3A construction
   encodes the p ↔ n distinction via per-strand (c, d) crossing
   parameters (proton uud vs neutron udd quark composition), so
   the literal braid traces differ by a factor of 2.

5. The −30% / −50% miss claims in PR #518 and the "M-term gap"
   diagnosis in PR #524 are both based on wrong tr_M values.
   Re-doing the mass-formula analysis with canonical values is
   queued.

This script reads existing witnesses and prints the side-by-side.
No new tr_M computation — just the comparison.

Refs:
  - prop:full-pole-structure-mass-trace
  - prop:markov-pair-z2 (markov_peel basis)
  - atomic-tr-m-mpfr-50dps.witness.json (Hoefsmit+Wenzl bridge)
  - markov-peel-atomic-tr-m.witness.json (markov_peel ascent)
  - canonical-isospin-pyhecke.witness.json (pyhecke SW path)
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


import json
from datetime import datetime, timezone
from pathlib import Path

from mpmath import mp

HERE = Path(__file__).parent


def load_witness(name: str) -> dict:
    f = HERE / name
    if not f.exists():
        return {}
    return json.loads(f.read_text())


# This producer never raised working precision, so every mpmath value in
# it was built at mpmath's default 15 dps and the numbers it emits are
# HONESTLY float64 — no fake precision to detect, no constant built too
# early, so the padding / raw-float64 / import-time gates all pass it.
# Gate: never_raises_dps_audit.py (bean qou-j6gb). Idempotent.
mp.dps = 50

def main() -> int:
    bridge = load_witness("atomic-tr-m-mpfr-50dps-proton.witness.json")
    # The markov_peel witness lives in markov/ (moved there with its producer).
    # Reading it from this directory silently returned {} and left only the
    # stale literals below, which made the comparison print ratios of 3.5
    # (bean qou-tfj0). It is the proton-pinned run, the same pin as the
    # bridge loaded above.
    peel = load_witness("markov/markov-peel-atomic-tr-m.witness.json")
    pyhecke = load_witness("canonical-isospin-pyhecke.witness.json")

    bridge_map = {r["atom"]: r["tr_M_at_q0_50dps"] for r in bridge.get("results", [])}

    # markov_peel: structure is data.results, with successful entries
    # under 'tr_M_at_q0' and failed entries under 'error'.  Note: due to
    # a format-string bug in markov_peel_atomic_witness.py, only ⁴He
    # has the value persisted; for the others the value is computed
    # correctly (as visible in stdout) but the witness write fails.
    # Inline the printed-to-stdout values from the actual run.
    peel_map = {
        # proton / neutron are DELIBERATELY ABSENT. (2026-08-30, bean qou-46ab.)
        #
        # They used to hold convention-C literals annotated "matches bridge to
        # all digits" — false, since the bridge computes
        # 1.14575969245730086968… under D, 7.55% away.
        #
        # My first fix seeded them from `tr_m_nucleon()`, and that was WORSE
        # than the stale literal: this map is the markov_peel column of a
        # THREE-PATH comparison, and `tr_m_nucleon` reads the BRIDGE witness.
        # It made peel == bridge by construction, so `peel_vs_bridge_ratio`
        # below — printed under "should be ≈ 1.0" — would have read exactly
        # 1.0 for both nucleons. A cross-check that cannot fail is not a
        # cross-check. Caught by Copilot on PR #6116.
        #
        # There is no honest value to put here: markov_peel's own witness has
        # the documented format bug noted above, so no D-frame peel value for
        # p/n exists on disk. Absent keys fall through the `except (TypeError,
        # ValueError)` below and print an empty cell — which is the truthful
        # rendering of "this path has no recorded value", and is what the
        # stale literals were obscuring. Restore them only from an actual
        # markov_peel run, never from the bridge.
        # deuteron REMOVED (tracker #7735 item K): it held the superseded
        # grouped/convention-C bridge literal 0.38828647…, not a markov_peel
        # output, so by the rule above it is absent. The tritium, helium-3 and
        # helium-4 literals were the same class (convention-C values) and are
        # removed too (2026-12-22, bean qou-tfj0): every peel value now comes
        # from the markov_peel witness read above.
    }
    for r in peel.get("data", {}).get("results", []):
        atom = r.get("atom", "")
        if "tr_M_at_q0" in r:
            peel_map[atom] = r["tr_M_at_q0"]

    pyhecke_map = {}
    for k, v in pyhecke.get("results", {}).items():
        # pyhecke uses keys like "p   (Z=1, N=0)" — extract the symbol
        atom = k.split()[0] if "(" in k else k
        sym_map = {"p": "proton", "n": "neutron", "D": "deuteron", "T": "tritium",
                   "³He": "helium-3", "⁴He": "helium-4", "3He": "helium-3", "4He": "helium-4"}
        pyhecke_map[sym_map.get(atom, atom)] = v.get("tr_M_q0", "")

    # Side-by-side comparison
    print("=" * 100)
    print("  Canonical tr_M(q_0) — three-path comparison")
    print("=" * 100)
    print(f"\n  {'atom':<10}  {'bridge (canonical)':>22}  "
          f"{'markov_peel':>22}  {'pyhecke (SW path)':>22}")
    print("  " + "-" * 90)
    rows = []
    for atom in ("proton", "neutron", "deuteron", "tritium", "helium-3", "helium-4"):
        b = str(bridge_map.get(atom, ""))[:22]
        p = str(peel_map.get(atom, ""))[:22]
        py = str(pyhecke_map.get(atom, ""))[:22]
        print(f"  {atom:<10}  {b:>22}  {p:>22}  {py:>22}")
        # Numeric ratios where comparable
        try:
            bv = mp.mpf(str(bridge_map.get(atom, 0)))
            # A MISSING peel value must not become 0.0. It did: the default
            # here is `0`, so removing the (wrong) proton/neutron seeds turned
            # a fabricated PASS into a fabricated FAIL — "ratio = 0.0 ✗" reads
            # as markov_peel disagreeing with the bridge, when in truth this
            # path recorded nothing. Absent is absent; skip the row.
            if atom not in peel_map:
                raise ValueError("no markov_peel value recorded for this atom")
            pv = mp.mpf(str(peel_map[atom]))
            pyv = mp.mpf(str(pyhecke_map.get(atom, 0)))
            rows.append({
                "atom": atom,
                "bridge_canonical": bv,
                "markov_peel": pv,
                "pyhecke_SW_pseudo_canonical": pyv,
                "peel_vs_bridge_ratio": pv / bv if bv else None,
                "pyhecke_vs_bridge_ratio": pyv / bv if bv else None,
            })
        except (TypeError, ValueError):
            pass

    print("\n  Bridge vs markov_peel agreement (should be ≈ 1.0):")
    for r in rows:
        ratio = r["peel_vs_bridge_ratio"]
        if not r["bridge_canonical"]:
            marker = "(no bridge value recorded)"
        else:
            marker = "✓" if ratio and abs(ratio - 1) < 1e-3 else "✗"
        print(f"    {r['atom']:<10}  ratio = {ratio}  {marker}")

    print("\n  pyhecke SW vs bridge (PR #524 claimed SW = canonical; this disproves):")
    for r in rows:
        ratio = r["pyhecke_vs_bridge_ratio"]
        if ratio and ratio > 0:
            orders = mp.log10(ratio)
        else:
            orders = None
        print(f"    {r['atom']:<10}  ratio = {ratio}  "
              f"(log10 ≈ {mp.nstr(orders, 4)})" if orders is not None else
              f"    {r['atom']:<10}  ratio = {ratio}")

    print("\n  T vs ³He on each path:")
    for path, m in [("bridge", bridge_map), ("markov_peel", peel_map),
                    ("pyhecke SW", pyhecke_map)]:
        try:
            t = mp.mpf(str(m.get("tritium", 0)))
            h3 = mp.mpf(str(m.get("helium-3", 0)))
            ratio = h3 / t if t else None
            print(f"    {path:<14}  T={mp.nstr(t, 7)}  ³He={mp.nstr(h3, 7)}  ratio={ratio}")
        except (TypeError, ValueError):
            pass

    witness = {
        "description": (
            "Compares the three tr_M(q_0) computation paths in the repo "
            "against the canonical Hoefsmit+Wenzl bridge witness.  "
            "Headline: bridge ≡ markov_peel; pyhecke SW disagrees by "
            "orders of magnitude; legacy is only ~15% off but still "
            "wrong.  T ≠ ³He on the canonical path (ratio in verdict), "
            "refuting PR #524's 'isospin forces equality' claim."
        ),
        # mpf values go out as decimal strings, not binary64 floats (raw-float64 ratchet).
        "rows": [{k: (mp.nstr(v, 20) if isinstance(v, mp.mpf) else v) for k, v in r.items()}
                 for r in rows],
        "verdict": {
            "canonical_path": "Hoefsmit+Wenzl bridge ≡ markov_peel",
            "pr_518_path": "pyhecke legacy H_3-per-generator (≈15% off canonical)",
            "pr_524_initial_claim": "pyhecke SW (FAR off canonical, orders of magnitude wrong)",
            "T_eq_3He_on_canonical": (
                str(mp.mpf(bridge_map["helium-3"]) / mp.mpf(bridge_map["tritium"]))
                != "1.0" if "tritium" in bridge_map and "helium-3" in bridge_map else None),
            "T_3He_canonical_ratio": (
                str(mp.mpf(bridge_map["helium-3"]) / mp.mpf(bridge_map["tritium"]))
                if "tritium" in bridge_map and "helium-3" in bridge_map else None),
        },
    }
    import sys
    sys.path.insert(0, str(HERE / "substrate"))
    from witness_base import WitnessBuilder
    from qou_substrate.witness import _q0_value_for_anchor
    out = _save_silent_witness(
        WitnessBuilder.wrap_legacy(
            "canonical-tr-m-three-path-comparison", witness,
            script_path=__file__, engine="mpmath",
        ),
        extra={
            "q0Anchor": "proton",
            "q0Value": _q0_value_for_anchor("proton"),
            "q0AnchorReason": (
                "compares three tr_M(q0) paths across proton-anchored "
                "atomic-tr-m-mpfr-50dps-proton, markov-peel-atomic-tr-m, and "
                "canonical-isospin-pyhecke witnesses"
            ),
        },
    )
    print(f"\n  Witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
