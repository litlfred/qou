#!/usr/bin/env python3
"""Chirality × topology binding probe (EXPLORATORY).

Crosses the two structural axes that the prior probes left separate:

  • CHANNEL / chirality (from hecke_channel_binding_probe.py, PR #2461/#2467):
    each inter-nucleon crossing carries Hecke channels sym(+q) / std / alt(−q⁻¹).
    The **alternating (Pauli)** channel correctly makes pp & nn UNBOUND
    (no diproton / dineutron); the **std** channel is the genuine Jones–Markov
    tr_M (PR #2481) and is what the production kernel uses.

  • TOPOLOGY (from merged PR #2343): production B_sym is EXACTLY the LINEAR
    CHAIN  B_sym = α·[(Z−1)L_pp + L_pn + (N−1)L_nn]  (adjacent bonds only),
    NOT the complete graph the chirality probe tabulated.

The prior chirality probe applied ONE channel UNIFORMLY on the COMPLETE GRAPH.
This probe fills the missing cells: {chain, complete} × {std-uniform, Pauli-mixed},
where the **Pauli-mixed** assignment is the physically-forced one —
  pp → alt (identical p's, antisymmetric ⇒ unbound),
  nn → alt (identical n's ⇒ unbound),
  pn → std (the bound Jones–Markov channel).

ZERO free parameters: per-bond channel values are derived at q₀ (reused from
hecke_channel_binding_probe.channels); only the combinatorial bond COUNT
(topology) and the forced Pauli channel ASSIGNMENT vary. Derive-or-refute,
no fit (the deuteron f_pn=0.588 magnitude is owner-gated to the s5-so3
keystone and is NOT chased here), no production rewire.

Because it is pure closed-form arithmetic (no per-knot trace), it runs for ALL
isotopes with no p(3A) partition wall.

Output: chirality-topology-binding.witness.json
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

import time as _time  # noqa: E402 — wall-clock anchor for witness durationMs
_T0 = _time.monotonic()

import json
import sys
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

# Path bridge: keeps flat-namespace imports working from this cluster
# subdirectory. The bridge module puts every other cluster subdir on
# sys.path so cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402

set_compute_dps(85)

# Reuse the canonical channel construction (no duplication) — PR #2461/#2481.
from hecke_channel_binding_probe import channels, BONDS, E0, Q0  # noqa: E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)

# Low isotopes (closed form ⇒ no feasibility wall; extend freely).
NUC = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He", "6Li", "7Li")}
AME_SIG = {"D": 8, "T": 8, "3He": 9, "4He": 9, "6Li": 7, "7Li": 7}
AME_B = {
    "D": mp.mpf(fmt_datum(AME_B_DEUTERON_MEV_VALIDATION, 8)),
    "T": mp.mpf(fmt_datum(AME_B_TRITIUM_MEV_VALIDATION, 8)),
    "3He": mp.mpf(fmt_datum(AME_B_HE3_MEV_VALIDATION, 9)),
    "4He": mp.mpf(fmt_datum(AME_B_HE4_MEV_VALIDATION, 9)),
    "6Li": mp.mpf("31.99464"),
    "7Li": mp.mpf("39.24454"),
}

# Per-bond channel values f_bond^channel at q₀ (derived; reused).
CHVALS = {b: channels(c, d) for b, (c, d) in BONDS.items()}

# Pauli-forced per-bond channel assignment: identical-nucleon pairs are
# antisymmetric (alt = Pauli = unbound); the p-n pair takes the bound std channel.
PAULI = {"pp": "alt", "nn": "alt", "pn": "std"}
PAULI_SYM = {"pp": "alt", "nn": "alt", "pn": "sym"}


def _bond_E(channel, bond):
    """Per-bond binding in `channel`: E₀·ln(1/f) iff BOUND (0 < f < 1), else 0.

    Bound requires a positive sub-unity suppression 0 < f < 1. A negative channel
    value (the alt eigenvalue −q⁻¹ < 0) is the antisymmetric/Pauli channel and is
    UNBOUND — which is the whole physical point (no diproton/dineutron). NB this is
    stricter than hecke_channel_binding_probe's `|f| for f<0` magnitude rule, which
    spuriously binds pp in alt (|−0.901|<1); the strict form here matches that
    audit's own *prose* ("f_pp<0 antibound") and is the correct Pauli treatment.
    """
    f = CHVALS[bond][channel]
    return E0 * mp.log(1 / f) if 0 < f < 1 else mp.mpf(0)


def _counts(Z, N, topology):
    if topology == "chain":         # production: adjacent bonds only (A−1 total)
        return {"pp": max(Z - 1, 0), "pn": 1 if (Z and N) else 0, "nn": max(N - 1, 0)}
    return {"pp": comb(Z, 2), "pn": Z * N, "nn": comb(N, 2)}   # complete graph


def binding(Z, N, topology, assignment):
    """assignment is either a channel name (uniform) or a per-bond dict (mixed)."""
    cnt = _counts(Z, N, topology)
    if isinstance(assignment, str):
        chan = {b: assignment for b in cnt}
    else:
        chan = assignment
    return sum(cnt[b] * _bond_E(chan[b], b) for b in cnt)


def _rms_mp(model) -> mp.mpf:
    es = [model[nm] - AME_B[nm] for nm in NUC]
    return mp.sqrt(sum(e * e for e in es) / mp.mpf(len(es)))


def _rms(model):
    return _df(_rms_mp(model))


def main() -> int:
    print(f"\n  CHIRALITY × TOPOLOGY binding probe   α = E₀ = {_df(E0):.6f} MeV   "
          f"q₀ = {_df(Q0):.10f}")
    print("  per-bond channel f at q₀:  " + "  ".join(
        f"{b}[std={_df(CHVALS[b]['std']):.3f} alt={_df(CHVALS[b]['alt']):.3f}]"
        for b in ("pp", "pn", "nn")))
    print("  Pauli assignment = {pp→alt(unbound), nn→alt(unbound), pn→std(bound)}; "
          "no fit, no rewire.\n")

    # the four (topology × assignment) cells + the two reference uniform-std cells
    models = {
        "std·chain  (=merged B_sym)": ("chain", "std"),
        "std·complete (all-pairs)":   ("complete", "std"),
        "Pauli·chain":                ("chain", PAULI),
        "Pauli·complete":             ("complete", PAULI),
        "Pauli-sym·complete":         ("complete", PAULI_SYM),
    }

    print("### Binding B (MeV) by (assignment · topology)  vs AME")
    hdr = "| nuc | A | AME_B | " + " | ".join(models) + " |"
    print(hdr)
    print("|" + "---|" * (3 + len(models)))
    computed = {k: {} for k in models}
    for nm, (Z, N) in NUC.items():
        row = [f"| {nm} | {Z+N} | {_df(AME_B[nm]):.2f} "]
        for k, (topo, asg) in models.items():
            b = binding(Z, N, topo, asg)
            computed[k][nm] = b
            row.append(f"| {_df(b):.2f} ")
        print("".join(row) + "|")

    print("\n### Accuracy ratio AME_B / B_model  (1.00 = perfect; >1 under-binds)")
    print("| nuc | " + " | ".join(models) + " |")
    print("|" + "---|" * (1 + len(models)))
    for nm in NUC:
        row = [f"| {nm} "]
        for k in models:
            b = computed[k][nm]
            row.append(f"| {_df(AME_B[nm]/b):.2f} " if b > 0 else "| ∞ ")
        print("".join(row) + "|")

    print("\n### RMS error vs AME (MeV, lower = better)")
    for k in models:
        print(f"  {k:<28} RMS = {_rms(computed[k]):6.2f}")

    # ⁴He residual under the best physical model = the α-cluster 4-body term
    best = "Pauli·complete"
    he4_resid_mp = AME_B["4He"] - computed[best]["4He"]
    he4_resid = _df(he4_resid_mp)
    print(f"\n  ⁴He residual under {best}: {he4_resid:+.2f} MeV "
          f"(= the irreducible 4-body α-cluster term, cf. PR #2343 §α-unit)")

    witness = {
        "computation": "chirality-topology-binding",
        "description": "Chirality (Hecke channel) × bond-count topology binding probe. "
                       "Crosses the Pauli-channel assignment (pp/nn→alt unbound, pn→std) "
                       "with chain vs complete-graph topology. Exploratory, no fit, no rewire.",
        "engine": "mpmath", "dps": 85,
        "q0": fmt(Q0), "E0_MeV": fmt(E0),
        "channel_values_at_q0": {b: {c: fmt(v) for c, v in CHVALS[b].items()} for b in CHVALS},
        "pauli_assignment": PAULI,
        "models": {k: {nm: fmt(computed[k][nm]) for nm in NUC} for k in models},
        "ame_B_MeV": {nm: fmt_datum(AME_B[nm], AME_SIG[nm]) for nm in NUC},
        "rms_MeV": {k: fmt(_rms_mp(computed[k])) for k in models},
        "he4_alpha_cluster_residual_MeV": fmt(he4_resid_mp),
        "discipline": "EXPLORATORY — derive-or-refute, zero free parameters, no production rewire.",
    }
    import os as _os, sys as _sys  # noqa: E402 — P30 rollup (bean cmiy)
    _sys.path.insert(0, str(HERE.parent / "substrate"))
    from witness_base import WitnessBuilder  # noqa: E402 — P30 rollup (bean cmiy)
    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from qou_substrate.witness import _check_raw_float64, atomic_write_json  # noqa: E402
    _wb = WitnessBuilder.wrap_legacy(
        "chirality-topology-binding", witness,
        script_path=__file__, engine="mpmath", start_time=_T0,
        output_dir=str(HERE.parent),
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    _payload.update({"q0Anchor": "proton",
         "q0Value": Q_50_DIGIT_STR,
         "q0AnchorReason": (
            'Experimental (proton) pin, the standing default. Q0 = Q_MP, '
            'imported transitively via hecke_channel_binding_probe, and Q_MP '
            'DOES track QOU_Q0_ANCHOR. '
            'CORRECTED 2026-08-26 (bean qou-1c4y). This previously declared '
            '`independent`, on the stated ground that running under '
            'QOU_Q0_ANCHOR=muon and =proton and diffing the witness showed '
            '"the only non-ephemeral leaves that differ are q0Anchor and '
            'q0Value THEMSELVES -- every substantive field is byte-identical". '
            'That experiment was re-run and REFUTES the claim: 43 '
            'non-ephemeral leaves differ, among them /E0_MeV and every entry '
            'of /channel_values_at_q0 for pp, nn and pn. Those are physics '
            'fields, not labels, so `independent` was false and the committed '
            'witness held the MUON value for q0. '
            'The CONCLUSION is unaffected: Pauli-complete is the best model '
            'under both anchors and the RMS values move by ~1e-8 relative, '
            'consistent with the 11.5 ppb muon-proton separation -- a '
            'correctness/hygiene re-pin, not a results-changing one, exactly '
            'as qou-1c4y predicts for this class. '
            'The earlier `muon` label was indeed a false claim; the fix is '
            'the honest pin, not a claim of independence.'
         )})
    _payload.pop("allPassed", None)
    _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    out = atomic_write_json(_out_path, _payload)
    print(f"\n  witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
