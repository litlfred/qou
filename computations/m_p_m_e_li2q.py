"""
m_p_m_e_li2q.py — m_p/m_e under symmetric Li_2^q instead of compact q-dilog Φ_q.

Tests whether replacing the legacy compact q-dilog Φ_q with symmetric Li_2^q
in mass_endomorphism.py's mass-tower formula preserves the m_p/m_e ≈
1836 (CODATA) prediction. If yes, full Faddeev deprecation is safe;
if no, downstream impact must be tracked separately.

The mass-tower formula (per mass_endomorphism.py:114, mass_from_tower):

    𝔪 = |∏ V̂_i| + Σ_i F(|V̂_i|) + Σ_{i<j} z² F(|V̂_i V̂_j|)

where F is the q-dilog. We compare F = Phi_q (Faddeev, legacy) vs
F = Li_2^q (symmetric, per ident:mass-endomorphism-tower SUPERSEDED
banner).

Ref: ident:mass-endomorphism-tower (SUPERSEDED banner: Li_2^q replaces Φ_q)
Ref: docs/audits/2026-05-19-faddeev-audit-pr801.md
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

import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from _precision import set_compute_dps  # noqa: E402 — raise dps before any mpmath value
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp

from witness_base import WitnessBuilder
from _li_2_q_util import li_2_q
from q_parameter import Q as Q0, Q_INV as QI0
from mass_endomorphism import (
    Phi_q, additive_wedderburn_volumes,
    electron_cross, proton_cross, neutron_cross,
)


def mass_from_tower_F(vols, F_func):
    """𝔪 = |∏ V| + Σ F(|V|) + Σ_{i<j} z² F(|V_i V_j|), with F = q-dilog."""
    n = len(vols)
    z_mark = Q0**3 / (Q0**2 + 1)
    desc = 1.0
    for v in vols:
        desc *= v["full"]
    desc = abs(desc)
    single = sum(F_func(abs(v["full"])) for v in vols)
    cross = 0.0
    for i in range(n):
        for j in range(i + 1, n):
            cross += z_mark ** 2 * F_func(abs(vols[i]["full"] * vols[j]["full"]))
    return desc, single, cross, desc + single + cross


# This producer never raised working precision, so every mpmath value in
# it was built at mpmath's default 15 dps and the numbers it emits are
# HONESTLY float64 — no fake precision to detect, no constant built too
# early, so the padding / raw-float64 / import-time gates all pass it.
# Gate: never_raises_dps_audit.py (bean qou-j6gb). Idempotent.
set_compute_dps()

def Li_2_q_f64(z_val: float) -> float:
    """f64 wrapper around mpmath li_2_q for direct comparison with Phi_q."""
    return float(li_2_q(mp.mpf(z_val), mp.mpf(Q0), mp.mpf(QI0)))


def main() -> int:
    builder = WitnessBuilder("m-p-m-e-li2q")
    builder.set_description(
        "Re-derives m_p/m_e under symmetric Li_2^q (replacing Faddeev "
        "Φ_q per ident:mass-endomorphism-tower SUPERSEDED banner). "
        "Compares to legacy Faddeev result and CODATA 1836.152."
    )

    electron_vols = additive_wedderburn_volumes(2, electron_cross)
    proton_vols = additive_wedderburn_volumes(3, proton_cross)
    neutron_vols = additive_wedderburn_volumes(3, neutron_cross)

    print(f"{'particle':<10} {'q-dilog':<10} {'desc':>8} {'single':>12} {'cross':>14} {'total':>14} {'m/m_e':>10}")
    results = {}
    for F_name, F_func in (("Phi_q", Phi_q), ("Li_2_q", Li_2_q_f64)):
        results[F_name] = {}
        for label, vols in (("electron", electron_vols),
                             ("proton", proton_vols),
                             ("neutron", neutron_vols)):
            desc, sgl, cross, total = mass_from_tower_F(vols, F_func)
            results[F_name][label] = {
                "desc": desc, "single": sgl, "cross": cross, "total": total
            }
            print(f"  {label:<10} {F_name:<10} {desc:>8.4f} {sgl:>12.2f} "
                  f"{cross:>14.2f} {total:>14.2f}")

        e_total = results[F_name]["electron"]["total"]
        p_total = results[F_name]["proton"]["total"]
        n_total = results[F_name]["neutron"]["total"]
        mp_me = p_total / e_total
        mn_me = n_total / e_total
        results[F_name]["m_p/m_e"] = mp_me
        results[F_name]["m_n/m_e"] = mn_me
        results[F_name]["m_n/m_p"] = n_total / p_total
        codata_mp_me = _NI.M_P_OVER_M_E_CODATA2022
        codata_mn_me = _NI.M_N_OVER_M_E_CODATA2022
        err_mp = abs(mp_me - codata_mp_me) / codata_mp_me * 100
        err_mn = abs(mn_me - codata_mn_me) / codata_mn_me * 100
        results[F_name]["err_pct_mp_me"] = err_mp
        results[F_name]["err_pct_mn_me"] = err_mn
        print(f"  m_p/m_e ({F_name}) = {mp_me:.4f}  (CODATA 1836.152, err {err_mp:.2f}%)")
        print(f"  m_n/m_e ({F_name}) = {mn_me:.4f}  (CODATA 1838.684, err {err_mn:.2f}%)")
        print()

    builder.add_data("results", results)
    builder.add_data("phi_q_err_mp_me_pct", results["Phi_q"]["err_pct_mp_me"])
    builder.add_data("li2q_err_mp_me_pct", results["Li_2_q"]["err_pct_mp_me"])

    if results["Li_2_q"]["err_pct_mp_me"] < results["Phi_q"]["err_pct_mp_me"]:
        verdict = (f"Li_2^q better: {results['Li_2_q']['err_pct_mp_me']:.2f}% "
                   f"vs Φ_q {results['Phi_q']['err_pct_mp_me']:.2f}%. "
                   "Safe to deprecate Φ_q for m_p/m_e tower.")
    elif results["Li_2_q"]["err_pct_mp_me"] < 5:
        verdict = (f"Li_2^q acceptable: {results['Li_2_q']['err_pct_mp_me']:.2f}% "
                   f"vs Φ_q {results['Phi_q']['err_pct_mp_me']:.2f}%. "
                   "Acceptable deprecation (no major regression).")
    else:
        verdict = (f"Li_2^q WORSE: {results['Li_2_q']['err_pct_mp_me']:.2f}% "
                   f"vs Φ_q {results['Phi_q']['err_pct_mp_me']:.2f}%. "
                   "Faddeev deprecation may require refining the formula "
                   "(structural change beyond F-substitution).")
    builder.add_data("verdict", verdict)
    print(f"  Verdict: {verdict}")

    # `codata_mp_me_loaded` was `computed=1836.152, expected=1836.152` (bean
    # `qou-26f2`) — the same literal on both sides under `tolerance=1e-10`,
    # which made it read like a precision check on a loaded constant. Nothing
    # is loaded: `codata_mp_me` is a local literal a few lines above, so this
    # compared a hardcoded number to a copy of itself.
    #
    # The real fix is to check that literal against the corpus CODATA registry
    # (`qou-mass/src/qou_mass/_internal/codata_constants.py`), which would make
    # drift detectable. That is a dependency change rather than a drain — the
    # registry does not import cleanly from here as it stands — so the value
    # is recorded as data and the wiring left to that work.
    builder.add_data("codata_mp_me_reference", {
        "value": _NI.M_P_OVER_M_E_CODATA2022,
        "source": "CODATA 2022",
        "loaded_from_registry": False,
        "note": "local literal; wiring this to qou-mass's codata_constants "
                "would make drift detectable",
    })
    # Lean SDP-uniqueness cross-reference (PR #1537/#1542/#1554).
    builder.add_data("lean_uniqueness_ref", {
        "proton": "qou:QOU.BraidKnot.PeriodicTableUniqueness.h_uniqueness_closed",
        "electron": "qou:QOU.BraidKnot.nucleus_uniqueness_closed (lepton — n/a; no nucleus)",
        "framework_doc":
            "folio/quantum-observable-universe/lean/QOU/BraidKnot/NucleusEmptySDPUniqueness.lean",
        "note": (
            "These theorems certify T_w uniqueness at the abstract empty-constraint SDP level (PR #1537/#1542 parameterised module). Workplan: docs/workplans/2026-05-31-witness-lean-uniqueness-ref-wiring.md."
        ),
    })

    _save_silent_witness(builder)
    return 0


if __name__ == "__main__":
    sys.exit(main())
