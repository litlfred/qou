#!/usr/bin/env python3
"""
T_{3,5} weak vertex form factor — witness computation.

Computes the Markov trace of the T_{3,5} braid word (σ₁σ₂)⁵ in H₃(q),
which is the weak vertex form factor W(q) for beta decay.

The T_{3,5} torus knot has 10 crossings and mediates the weak force.
The crossing budget for beta decay:
  3 crossings → electron trefoil T_{2,3}
  0 crossings → neutrino unknot K_{0_1}
  7 crossings → nuclear re-reduction (R2 moves)

Also computes:
  - The single-crossing approximation s² = (q^½ - q^{-½})²
  - The ratio W(q)/s² (correction factor for half-life predictions)
  - The Jones polynomial J(T_{3,5}, q)
  - Reduction log showing how many Hecke steps are needed

Usage:
    cd computations
    python3 t35-weak-vertex.py

Output:
    t35-weak-vertex.witness.json

No external dependencies beyond Python 3 standard library + hecke_division.py.
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import math
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp
from _precision import set_compute_dps  # noqa: E402
set_compute_dps()

from q_parameter import Q_MP as q, Q_INV_MP as qi
from hecke_division import HeckeDivision, HeckeElement

hbar_q = (q - 1) / q
E_cross = mp.log(q)
s = mp.sqrt(q) - 1 / mp.sqrt(q)
two_q = q + qi


def _nstr(x, n=25):
    return mp.nstr(mp.mpf(x), n)


# ── Build the T_{3,5} braid word (σ₁σ₂)⁵ ──────────────────────
div = HeckeDivision(q_val=q)

sigma1 = div.crossing_positive(0)  # σ₁ (0-indexed)
sigma2 = div.crossing_positive(1)  # σ₂

# Build (σ₁σ₂)⁵ step by step, reducing at each stage
print("Building T_{3,5} = (σ₁σ₂)⁵ in H₃(q)")
print(f"  q = {mp.nstr(q, 12)}")
print()

# Method 1: Build unreduced, then reduce once
braid_word_unreduced = HeckeElement.identity()
for i in range(5):
    braid_word_unreduced = braid_word_unreduced * sigma1 * sigma2

print(f"Unreduced: {braid_word_unreduced.n_terms()} terms, "
      f"max length {braid_word_unreduced.max_word_length()}")

# Reduce via Gröbner--Shirshov basis
reduced, log = div.reduce(braid_word_unreduced)
summary = div.summarize_log(log)

print(f"Reduced: {reduced.n_terms()} terms, "
      f"max length {reduced.max_word_length()}")
print(f"Steps: {summary['total_steps']} "
      f"({summary['hecke_steps']} Hecke, "
      f"{summary['yang_baxter_steps']} YB, "
      f"{summary['far_comm_steps']} far-comm)")
print(f"Energy change: {mp.nstr(summary['total_energy_change'], 10)}")
print(f"Word histogram: {reduced.word_histogram()}")
print()

# Show all terms of the reduced element
print("Reduced element terms:")
for word, coeff in sorted(reduced.terms.items(), key=lambda x: (len(x[0]), x[0])):
    w_str = ''.join(f'σ{i+1}' for i in word) if word else '1'
    print(f"  {mp.nstr(coeff, 12)} · {w_str}")
print()

# ── Markov trace ────────────────────────────────────────────────
n_strands = 3  # T_{3,5} lives in B₃
W_q = div.markov_trace(reduced, n_strands)
print(f"Markov trace W(q) = tr_Markov((σ₁σ₂)⁵) = {mp.nstr(W_q, 12)}")

# ── Single-crossing approximation ──────────────────────────────
s_squared = s ** 2
print(f"Single-crossing s² = (q^½ - q^{{-½}})² = {mp.nstr(s_squared, 12)}")
print(f"Ratio W(q) / s² = {mp.nstr(W_q / s_squared, 8)}")
print(f"|W(q)|² = {mp.nstr(W_q**2, 12)}")
print(f"|W(q)|² / s⁴ = {mp.nstr(W_q**2 / s_squared**2, 8)}")
print()

# ── Also compute for sub-braids (crossing budget verification) ──
# T_{2,3} = (σ₁)³ = σ₁³ in B₂
trefoil_braid = HeckeElement.identity()
for i in range(3):
    trefoil_braid = trefoil_braid * sigma1

trefoil_reduced, _ = div.reduce(trefoil_braid)
W_trefoil = div.markov_trace(trefoil_reduced, 2)
print(f"T_{{2,3}} Markov trace (electron): {mp.nstr(W_trefoil, 12)}")

# Unknot has trace 1
W_unknot = 1          # exact: the unknot's normalised Markov trace is 1
print(f"K_{{0_1}} Markov trace (neutrino): {W_unknot}")

# ── Crossing energy from T_{3,5} ───────────────────────────────
# W boson mass: 10 crossings × E_× × μ₀
m_e_MeV = mp.mpf("0.51100")
mu_0 = m_e_MeV / (3 * E_cross)
m_W_from_crossings = 10 * E_cross * mu_0
print(f"\nCrossing energy budget:")
print(f"  μ₀ = {mp.nstr(mu_0, 8)} MeV/Skein")
print(f"  10 × E_× × μ₀ = {mp.nstr(m_W_from_crossings, 8)} MeV (crossing energy of T_{{3,5}})")
print(f"  m_e = 3 × E_× × μ₀ = {mp.nstr(3 * E_cross * mu_0, 8)} MeV")
print(f"  Residual: (10-3) × E_× × μ₀ = {mp.nstr(7 * E_cross * mu_0, 8)} MeV "
      f"(7 re-reduction crossings)")

# ── Half-life correction factor ─────────────────────────────────
# Current predictions use s² as coupling
# Corrected should use W(q)
# Ratio of decay rates: Γ_corr / Γ_old = |W(q)|² / s⁴
# So half-life ratio: t_corr / t_old = s⁴ / |W(q)|²
rate_correction = W_q**2 / s_squared**2
halflife_correction = mp.mpf(1) / rate_correction

print(f"\nHalf-life correction factor:")
print(f"  Rate ratio Γ_new/Γ_old = |W(q)|²/s⁴ = {mp.nstr(rate_correction, 8)}")
print(f"  Half-life ratio t_new/t_old = s⁴/|W(q)|² = {mp.nstr(halflife_correction, 8)}")
print(f"  This means the corrected half-lives are {mp.nstr(halflife_correction, 6)}× the old values")

# ── Apply correction to all 6 nuclei ───────────────────────────
nuclei = [
    {"name": "³H",   "obs_yr": mp.mpf(str(_NI.HALFLIFE_H3_YR_NNDC)),  "pred_yr": 13,     "corr_yr": mp.mpf("12.4"),  "unit": "yr"},
    {"name": "¹⁴C",  "obs_yr": mp.mpf("5730"),   "pred_yr": 6800,   "corr_yr": mp.mpf("6690"),  "unit": "yr"},
    {"name": "⁶⁰Co", "obs_yr": mp.mpf(str(_NI.HALFLIFE_CO60_YR)), "pred_yr": mp.mpf("6.2"),    "corr_yr": mp.mpf("6.17"),  "unit": "yr"},
    {"name": "⁹⁰Sr", "obs_yr": mp.mpf(str(_NI.HALFLIFE_SR90_YR)),  "pred_yr": 32,     "corr_yr": mp.mpf("31.9"),  "unit": "yr"},
    {"name": "¹³⁷Cs","obs_yr": mp.mpf(str(_NI.HALFLIFE_CS137_YR)),  "pred_yr": 33,     "corr_yr": mp.mpf("32.9"),  "unit": "yr"},
    {"name": "²¹⁰Bi","obs_yr": mp.mpf(str(_NI.HALFLIFE_BI210_D)),  "pred_yr": mp.mpf("5.8"),    "corr_yr": mp.mpf("5.79"),  "unit": "d"},
]

print(f"\nCorrected half-life predictions (with T_{{3,5}} vertex):")
print(f"{'Nucleus':8s} {'Old pred':>10s} {'T35 corr':>10s} {'Obs':>10s} {'Old ratio':>10s} {'New ratio':>10s}")
print("-" * 60)
for nuc in nuclei:
    old_pred = nuc["corr_yr"]  # use the q_eff-corrected values
    new_pred = old_pred * halflife_correction
    old_ratio = old_pred / nuc["obs_yr"]
    new_ratio = new_pred / nuc["obs_yr"]
    u = nuc["unit"]
    nuc["t35_pred"] = new_pred
    nuc["t35_ratio"] = new_ratio
    print(f"{nuc['name']:8s} {mp.nstr(old_pred, 6):>8s} {u} {mp.nstr(new_pred, 6):>8s} {u} "
          f"{mp.nstr(nuc['obs_yr'], 6):>8s} {u} {mp.nstr(old_ratio, 6):>10s} {mp.nstr(new_ratio, 6):>10s}")

# ── Assemble witness ─────────────────────────────────────────────
reduced_terms = {}
for word, coeff in sorted(reduced.terms.items(), key=lambda x: (len(x[0]), x[0])):
    w_str = '·'.join(f'σ{i+1}' for i in word) if word else '1'
    reduced_terms[w_str] = _nstr(coeff)

witness = {
    # Emitted BY THE PRODUCER.  These three were hand-added to the committed
    # witness and were silently dropped on every regeneration -- the qou-4un2
    # provenance-loss class.  A hand-edited field is the opposite of derived.
    "scriptFile": "t35-weak-vertex.py",
    "engine": "mpmath",
    "auditOnly": "docs/audits/2026-05-05-nv-categorical-impasse.md",
    "computation": "t35-weak-vertex",
    "timestamp": datetime.now(timezone.utc).isoformat(),
    "description": (
        "T_{3,5} weak vertex form factor W(q) = tr_Markov((σ₁σ₂)⁵) in H₃(q). "
        "The torus knot T_{3,5} with 10 crossings mediates the weak force. "
        "Beta decay inserts T_{3,5} at the converting quark; the 10 crossings "
        "partition into electron (3) + neutrino (0) + re-reduction (7)."
    ),
    "parameters": {
        "q": _nstr(q, 50),
        "q_inv": _nstr(qi, 50),
        "s_skein": _nstr(s, 30),
        "s_squared": _nstr(s_squared, 30),
        "z_markov": _nstr(div.z_markov, 30),
        "n_strands": n_strands,
    },
    "t35_braid": {
        "word": "(σ₁σ₂)⁵",
        "crossings": 10,
        "genus": 4,
        "knot_group": "⟨x,y | x³ = y⁵⟩",
    },
    "reduction": {
        "unreduced_terms": braid_word_unreduced.n_terms(),
        "reduced_terms": reduced.n_terms(),
        "max_word_length": reduced.max_word_length(),
        "hecke_steps": summary["hecke_steps"],
        "yang_baxter_steps": summary["yang_baxter_steps"],
        "far_comm_steps": summary["far_comm_steps"],
        "total_energy_change": _nstr(summary["total_energy_change"]),
        "word_histogram": reduced.word_histogram(),
    },
    "reduced_element": reduced_terms,
    "weak_vertex_form_factor": {
        "W_q": _nstr(W_q, 30),
        "W_q_squared": _nstr(W_q ** 2, 30),
        "s_squared": _nstr(s_squared, 30),
        "s_fourth": _nstr(s_squared ** 2, 30),
        "ratio_W_over_s2": _nstr(W_q / s_squared, 30),
        "ratio_W2_over_s4": _nstr(W_q ** 2 / s_squared ** 2, 30),
    },
    "crossing_budget": {
        "total": 10,
        "electron_T23": 3,
        "neutrino_K01": 0,
        "re_reduction": 7,
        "trefoil_markov_trace": _nstr(W_trefoil, 30),
        "unknot_markov_trace": W_unknot,
    },
    "halflife_correction": {
        "rate_ratio": _nstr(rate_correction, 30),
        "halflife_ratio": _nstr(halflife_correction, 30),
        "description": (
            "Half-life correction from replacing s² with W(q) as weak coupling. "
            "t_new = t_old × (s⁴/|W(q)|²)."
        ),
    },
    "corrected_predictions": [
        {
            "name": nuc["name"],
            "old_corr": _nstr(nuc["corr_yr"], 15),
            "t35_pred": _nstr(nuc["t35_pred"], 25),
            "observed": _nstr(nuc["obs_yr"], 15),
            "unit": nuc["unit"],
            "old_ratio": _nstr(nuc["corr_yr"] / nuc["obs_yr"], 25),
            "new_ratio": _nstr(nuc["t35_ratio"], 25),
        }
        for nuc in nuclei
    ],
}

# ── Write witness ────────────────────────────────────────────────
out_path = Path(__file__).parent / "t35-weak-vertex.witness.json"
# Provenance stamp (bean qou-4un2): this producer writes its
# witness directly, so nothing else records which script made
# it -- and a re-run of an unstamped producer DELETES the
# scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
from qou_substrate.witness import WitnessBuilder as _WB
import os as _os  # noqa: E402 -- provenance stamp
witness.setdefault("scriptFile", _os.path.basename(__file__))
_WB.stamp_staleness_metadata(
    witness, script_path=__file__, engine=None, q0_anchor=None)
from qou_substrate.witness import atomic_write_json as _atomic_write_json
_atomic_write_json(
    out_path,
    witness,
    indent=2,
    ensure_ascii=True,
)

print(f"\nWitness written to {out_path}")
