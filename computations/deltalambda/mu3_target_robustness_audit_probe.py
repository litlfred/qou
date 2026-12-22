#!/usr/bin/env python3
"""mu3_target_robustness_audit_probe.py — RED-TEAM audit of the A=3 magnitude
target μ₃ ≈ +0.4708 (the numerator of r* = μ₃/c₃ ≈ 1.585 that ROUTE 1-4 chase).

QUESTION (meta / sanity-check, ROUTE 5): is μ₃ a robust STRUCTURAL constant worth
deriving, or a residual-DECOMPOSITION ARTIFACT whose value drifts under reasonable
re-choices of (a) which A=3 isotope + isospin correction, (b) the subtracted
"model" ladder ρ_grad convention, (c) the moment-extraction method?

TRACE OBJECT AND CONVENTION (owner ruling 2026-12-22, "Signed cyclic, rerun under D",
bean qou-8jq2; preregistered in `mu3-signed-trace-rerun.prereg.md`).  μ₃ involves no
trace.  The denominator c₃ of r* = μ₃/c₃ does: it used to be the literal 0.297 MeV
(#4364; |χ| per-block sum, convention-C-era weights, float64).  c₃ is now computed LIVE as
the H₉ cabled-Borromean cluster on the **signed cyclic Markov trace**
tr_M = Σ_λ y_λ χ_λ with **convention-D** weights (z = z_D = q³/(q²+1)), at the muon pin of
the canonical μ₃ here, gated against the production tr_M (`_mu3_signed_trace`).  So the
"r* ≈ 1.585" above and the [1.50, 1.71] band below are LEGACY; the live r* and band are
computed, printed and recorded, and the legacy values are kept as `legacy_*`.

This probe DERIVES nothing new and wires nothing.  It only re-runs the canonical
μ₃ recipe under a matrix of defensible convention choices and reports the SPREAD.
A structural constant is stable under such re-choices; an artifact drifts.

Canonical recipe (from deltalambda_kappa_interface_residual_simplex_probe.py #4320):
    ρ_grad(A) = [A]_q! / [2]_q!           (subtracted graded "model" baseline)
    ρ_strong(A) = B_strong(A) / B(²H)     (isospin/Coulomb-corrected AME target)
    M(A) = ρ_strong(A) − ρ_grad(A)
    simplex solve over C(A,k):  μ₂ = M(2),  μ₃ = M(3) − 3μ₂,  μ₄ = M(4) − 6μ₂ − 4μ₃
Because the 3×3 counts matrix [[1,0,0],[3,1,0],[6,4,1]] is UNIT-triangular and
M(2)=0 by the deuteron self-reference, μ₃ = M(3) EXACTLY — μ₃ is a single-isotope
residual re-labelled, NOT a statistical moment of a distribution.  There is no
"raw-central-moment vs Richardson vs cumulant" freedom: 3 points, 3 unknowns,
exact invertible solve.  Axis (c) therefore collapses; the only live knobs are
(a) ρ_strong(3) and (b) ρ_grad(3).
"""
import json
import hashlib
import subprocess
from pathlib import Path
import mpmath as mp
# Path bridge: keeps flat-namespace imports working from this cluster
# subdirectory. The bridge module puts every other cluster subdir on
# sys.path so cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)
from q_parameter import Q_50_DIGIT_STR, Q_MP, q_at, q_muon_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
import _mu3_signed_trace as ST  # noqa: E402

set_compute_dps(85)

# ── the two q₀ pins, BOTH read by name (bean qou-9ugp, 2026-09-04) ──────────
# Axis (b) of this audit is the muon-vs-proton pin swing, so this producer is an
# (E1) explicit comparison and legitimately reads both. Two things were wrong
# with how it read them, and the second is the one that matters:
#
#   Q0_MUON was the 70-digit literal "1.109978595557334719899763220483225026656
#   20840878015368660798114614493" -- the RETIRED self-certified muon pin A,
#   superseded 2026-08-22 (fca08de7d2) by the CODATA-2022 lepton-ratio
#   derivation (+0.0769 ppb).
#
#   Q0_PROTON was mp.mpf("1.10997859"), commented "~identical to 8 sig figs;
#   the pin swing is ~11.5 ppb". That literal IS NOT THE PROTON PIN. The proton
#   pin is 1.1099785827513808...; 1.10997859 sits +6.53 ppb above it, between
#   the two anchors. So the "muon vs proton" swing this probe measured was
#   5.007 ppb -- 43% of the 11.537 ppb it claimed in the comment beside it. A
#   truncated literal named for an anchor is not that anchor.
Q0_MUON = q_muon_at(85)
Q0_PROTON = q_at(85)

# ── AME2020 connected binding energies (MeV), from codata_constants registry ──
B_AME = {
    "2H":  AME_B_DEUTERON_MEV_VALIDATION,
    "3H":  AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
}
# Coulomb energy of the A=3 mirror (³He), two standard models (from #3990):
_COULOMB_MIRROR_W = json.loads(
    (Path(__file__).resolve().parent / "deltalambda-coulomb-mirror-split.witness.json").read_text(
        encoding="utf-8"
    )
)
E_C_3HE_SPHERE = mp.mpf(str(_COULOMB_MIRROR_W["data"]["E_C_3He_uniform_sphere_MeV"]))
E_C_3HE_PAIR   = mp.mpf(str(_COULOMB_MIRROR_W["data"]["E_C_3He_pairwise_MeV"]))

B_D = B_AME["2H"]


def qint_unbalanced(n, q):
    """[n]_q = 1 + q + ... + q^{n-1}  (the recipe's convention)."""
    return sum(q ** k for k in range(n))


def qint_balanced(n, q):
    """[n]_q = (q^n − q^{-n})/(q − q^{-1})  (the Hecke/skein convention, AGENTS §7a)."""
    return (q ** n - q ** (-n)) / (q - q ** (-1))


def rho_grad3(q, conv):
    """ρ_grad(3) = [3]_q!/[2]_q! = [3]_q under the chosen q-integer convention."""
    return conv(3, q)


# ── the canonical value, reproduced exactly ─────────────────────────────────
rho_strong3_canonical = B_AME["3H"] / B_D                    # triton, "Coulomb-free mirror"
rho_grad3_canonical = rho_grad3(Q0_MUON, qint_unbalanced)    # unbalanced [3]_q
mu3_canonical = rho_strong3_canonical - rho_grad3_canonical
C3_LEGACY = mp.mpf("0.297")      # #4364 literal: |χ| sum, convention-C era, float64 -- LEGACY
_E0_MUON = mp.mpf(str(M_E_MEV)) / (Q0_MUON * (Q0_MUON - 1))
_dps_keep = mp.mp.dps
_BORR = ST.borromean_c3(Q0_MUON, _E0_MUON, ST.chis_at(Q0_MUON))  # signed cyclic tr_M, conv. D
mp.mp.dps = _dps_keep
assert _BORR["prod_ok"], "signed-D c₃ must match the production tr_M on every word"
C3_borromean = _BORR["mean_signed"]                          # canonical c₃ (MeV), live, 0-fit
r_star_canonical = mu3_canonical / C3_borromean
r_star_legacy = mu3_canonical / C3_LEGACY

# ============================================================================
# AXIS (a): which A=3 "strong binding" enters ρ_strong(3)?
# ============================================================================
Bstrong3_choices = {
    "triton_3H_direct (canonical)":      B_AME["3H"],                       # Z=1, no pp Coulomb
    "3He + E_C(sphere)":                 B_AME["3He"] + E_C_3HE_SPHERE,     # isospin-restore ³He
    "3He + E_C(pair)":                   B_AME["3He"] + E_C_3HE_PAIR,
    "mean(3H, 3He+E_C_sphere)":          (B_AME["3H"] + B_AME["3He"] + E_C_3HE_SPHERE) / 2,
    "3He raw (NO Coulomb corr.)":        B_AME["3He"],                      # physically wrong but "reasonable-looking"
    "mean(3H, 3He raw)":                 (B_AME["3H"] + B_AME["3He"]) / 2,
}
axis_a = {}
for name, Bs in Bstrong3_choices.items():
    rs3 = Bs / B_D
    mu3 = rs3 - rho_grad3_canonical               # hold ladder = canonical (unbalanced [3]_q at q₀)
    axis_a[name] = {
        "B_strong3_MeV": mp.nstr(Bs, 8),
        "rho_strong3": mp.nstr(rs3, 8),
        "mu3": mp.nstr(mu3, 6),
        "r_star = mu3/c3": mp.nstr(mu3 / C3_borromean, 5),
        "vs_canonical_mu3": mp.nstr(mu3 / mu3_canonical, 5),
    }

# isospin-corrected-strong sub-family only (the physically defensible set)
strong_family = ["triton_3H_direct (canonical)", "3He + E_C(sphere)", "3He + E_C(pair)",
                 "mean(3H, 3He+E_C_sphere)"]
mu3_family = [Bstrong3_choices[n] / B_D - rho_grad3_canonical for n in strong_family]
axis_a_family_spread = max(mu3_family) / min(mu3_family)
r_band = (min(mu3_family) / C3_borromean, max(mu3_family) / C3_borromean)
r_band_legacy = (min(mu3_family) / C3_LEGACY, max(mu3_family) / C3_LEGACY)
_band = f"[{mp.nstr(r_band[0], 3)},{mp.nstr(r_band[1], 3)}]"
_rs = mp.nstr(r_star_canonical, 4)

# ============================================================================
# AXIS (b): the subtracted "model" ladder ρ_grad(3) convention.
# For A=3, ρ_grad(3) = [3]_q!/[2]_q! = [3]_q. Two sub-questions:
#   (b1) the q-integer convention (balanced vs unbalanced) — is it FREE or PINNED?
#   (b2) the q₀ pin (muon vs proton).
# FAIRNESS PIN (checked against damping_nonmonotone_wall_probe / #4300): ρ_grad =
# [A]_q! is the "q-scaled COINVARIANT GRADED DIMENSION". By Chevalley the graded
# dimension of the S_A coinvariant algebra is ∏_{k=1}^A [k]_q with the GAUSSIAN
# (unbalanced) [k]_q = 1+q+...+q^{k-1}.  So the unbalanced convention is *forced*
# by ρ_grad's categorical meaning — the "balanced" row below is recorded for
# transparency but is NOT a legitimate re-choice (it would not be a graded
# dimension). Its swing is therefore an illustration of sensitivity, not evidence
# of a free knob.
# ============================================================================
axis_b = {}
for name, (conv, q, legit) in {
    "unbalanced [3]_q @ q0_muon (CANONICAL, pinned)": (qint_unbalanced, Q0_MUON, "pinned-correct"),
    "balanced [3]_q @ q0_muon (NOT a graded dim)":    (qint_balanced,   Q0_MUON, "illegitimate"),
    "unbalanced [3]_q @ q0_proton":                   (qint_unbalanced, Q0_PROTON, "pinned-correct"),
    "classical A=3 (q->1: [3]=3)":                    (lambda n, q: mp.mpf(n), Q0_MUON, "limit-only"),
}.items():
    rg3 = rho_grad3(q, conv)
    mu3 = rho_strong3_canonical - rg3             # hold ρ_strong = canonical triton
    axis_b[name] = {
        "rho_grad3": mp.nstr(rg3, 8),
        "mu3": mp.nstr(mu3, 6),
        "r_star = mu3/c3": mp.nstr(mu3 / C3_borromean, 5),
        "vs_canonical_mu3": mp.nstr(mu3 / mu3_canonical, 5),
        "legitimacy": legit,
    }

# the q-integer-convention swing alone (balanced vs unbalanced) — RECORDED but the
# balanced convention is categorically illegitimate for a graded dimension, so this
# is NOT a live degree of freedom:
mu3_unbal = rho_strong3_canonical - qint_unbalanced(3, Q0_MUON)
mu3_bal   = rho_strong3_canonical - qint_balanced(3, Q0_MUON)
qconv_swing = mu3_bal / mu3_unbal
# q₀-pin swing (muon vs proton), the one genuinely-live axis-(b) knob:
mu3_muon   = rho_strong3_canonical - qint_unbalanced(3, Q0_MUON)
mu3_proton = rho_strong3_canonical - qint_unbalanced(3, Q0_PROTON)
qpin_swing = mu3_proton / mu3_muon

# ============================================================================
# AXIS (c): the "moment-extraction method". SHOW it is not a moment at all.
# 3 data points → 3 coefficients via a UNIT-triangular matrix ⇒ exact solve,
# μ₃ = M(3) identically. No raw/Richardson/cumulant freedom exists.
# ============================================================================
M2 = mp.mpf(0)                                             # deuteron self-reference forces it
M3 = mu3_canonical                                         # = ρ_strong(3) − ρ_grad(3)
mu3_from_solve = M3 - 3 * M2
axis_c = {
    "is_statistical_moment": False,
    "reason": "3 isotopes (A=2,3,4) pin 3 coefficients via unit-triangular counts "
              "matrix det=1 ⇒ EXACT invertible relabel, not a fit/moment. No "
              "residual, no over-determination, no method freedom.",
    "mu3_equals_M3_identically": bool(abs(mu3_from_solve - M3) < mp.mpf("1e-40")),
    "mu3 = M(3) = rho_strong(3) - rho_grad(3)": mp.nstr(M3, 8),
    "cancellation_structure": {
        "rho_strong3": mp.nstr(rho_strong3_canonical, 8),
        "rho_grad3":   mp.nstr(rho_grad3_canonical, 8),
        "mu3":         mp.nstr(mu3_canonical, 6),
        "mu3_as_fraction_of_operands": mp.nstr(mu3_canonical / rho_strong3_canonical, 4),
        "note": "μ₃ is a ~12% residual of two O(3.4) numbers ⇒ a catastrophic-"
                "cancellation object: small absolute perturbations to EITHER operand "
                "move μ₃ by a large RELATIVE amount (condition number ≈ "
                + mp.nstr(rho_strong3_canonical / mu3_canonical, 4) + ").",
    },
}

# condition number: d(mu3)/mu3 per d(operand)/operand
condition_number = rho_strong3_canonical / mu3_canonical

results = {
    "canonical": {
        "rho_strong3_triton": mp.nstr(rho_strong3_canonical, 8),
        "rho_grad3_unbalanced": mp.nstr(rho_grad3_canonical, 8),
        "mu3": mp.nstr(mu3_canonical, 8),
        "c3_borromean_signed_D_MeV": mp.nstr(C3_borromean, 20),
        "c3_borromean_by_isotope_MeV": {k: mp.nstr(_BORR[k]["c3_signed"], 20)
                                        for k in ("T", "3He")},
        "c3_borromean_abs_D_reference_MeV": mp.nstr(_BORR["mean_abs_D"], 20),
        "c3_production_tr_M_ok": bool(_BORR["prod_ok"]),
        "c3_pin": "muon (same pin as the canonical mu3 here)",
        "r_star": mp.nstr(r_star_canonical, 6),
        "r_star_band_isospin_family": [mp.nstr(r_band[0], 6), mp.nstr(r_band[1], 6)],
        "legacy_c3_borromean_4364": mp.nstr(C3_LEGACY, 6),
        "legacy_r_star": mp.nstr(r_star_legacy, 6),
        "legacy_r_star_band_isospin_family": [mp.nstr(r_band_legacy[0], 6),
                                              mp.nstr(r_band_legacy[1], 6)],
        "condition_number_mu3": mp.nstr(condition_number, 5),
    },
    "axis_a_isotope_isospin": axis_a,
    "axis_a_strong_family_spread_max_over_min": mp.nstr(axis_a_family_spread, 5),
    "axis_b_ladder_convention": axis_b,
    "axis_b_qinteger_balanced_vs_unbalanced_swing_ILLEGITIMATE": mp.nstr(qconv_swing, 5),
    "axis_b_q0_pin_muon_vs_proton_swing_LIVE": mp.nstr(qpin_swing, 8),
    "axis_c_moment_method": axis_c,
    "verdict": {
        "mu3_is_a_decomposition_artifact": False,
        "mu3_is_well_posed_to_3_sigfigs": False,
        "mu3_is_well_posed_at_~10pct": True,
        "classification": "scope-(a) WELL-POSED-AT-~10%%, NOT-3-SIG-FIG. After the "
            "fairness checks, μ₃ is NOT a free-floating decomposition artifact: (i) its "
            "SIGN (+) is corpus-PROVED robust — it holds for BOTH raw and isospin-"
            "corrected AME, and the required correction is non-monotone so it cannot be "
            "a damping (#4300 / DampingNonMonotoneWall); (ii) the subtracted ladder's "
            "q-integer convention is PINNED (coinvariant graded dimension ⇒ Gaussian/"
            "unbalanced, not free); (iii) the q₀ pin (muon vs proton) is not a lever "
            "(identical to 7 sf; swing 1.0000001x -- and that is measured against the "
            "REAL proton pin, where the superseded 1.10997859 literal gave "
            "1.00000004x); (iv) within the isospin-corrected-strong isotope "
            f"family μ₃ varies only ~±8% (0.445–0.509 ⇒ r* ∈ {_band} on the signed-D c₃; "
            "legacy [1.50,1.71] on c₃ = 0.297). What is NOT "
            "well-posed is the 3-sig-fig VALUE: μ₃ is a condition-number-≈8 residual "
            "(12% of two O(3.4) operands), so the ±8% isospin-correction band is "
            "irreducible and 0.4708 over-states precision — the honest target is "
            f"r* ≈ {mp.nstr(r_star_canonical, 3)} ± ~{mp.nstr((r_band[1] - r_band[0]) / 2, 1)} "
            "(legacy 1.6 ± 0.1 on c₃ = 0.297).",
        "what_IS_robust": "μ₂ = 0 (FORCED, deuteron self-reference, Lean-proved); "
            "sign(μ₃)=+ and sign(μ₄)=− (corpus-proved, raw+corrected); the ≥3-body "
            "purity; the unbalanced graded-dimension convention; order-of-magnitude "
            "μ₃ ≈ 0.47 ± 0.04.",
        "what_is_soft": f"the 3-sig-fig value 0.4708 and hence r*={_rs} to 4 sf — a "
            "condition-number-8 residual with an irreducible ~±8% isospin-correction "
            "band; NOT a high-precision (sub-%) target and never will be.",
        "advice_to_siblings": "The cross-channel hunt IS justified — the target (sign + "
            "O(1) magnitude) is a real structural fact, not an artifact. BUT: score a "
            f"derived c₃ by SIGN and by landing r* within the {_band} band (~±8%), "
            f"NOT by matching {_rs} to 3 sig figs. A mechanism tuned to reproduce {_rs} "
            "exactly would be over-fitting the isospin-correction convention inside a "
            "12%-residual — the residual simply cannot carry 3 sig figs of meaning.",
    },
}

# ── console report ──────────────────────────────────────────────────────────
print("=== μ₃ TARGET ROBUSTNESS AUDIT (ROUTE 5, red-team) ===")
print(f"canonical: μ₃ = ρ_strong(3) − ρ_grad(3) = {mp.nstr(rho_strong3_canonical,7)} "
      f"− {mp.nstr(rho_grad3_canonical,7)} = {mp.nstr(mu3_canonical,6)}")
print(f"           c₃ = {mp.nstr(C3_borromean, 10)} MeV (signed cyclic tr_M, convention D, live;"
      f" legacy |χ| literal 0.297 gave r* = {mp.nstr(r_star_legacy, 5)})")
print(f"           r* = μ₃/c₃ = {mp.nstr(mu3_canonical,6)}/{mp.nstr(C3_borromean,4)} "
      f"= {mp.nstr(r_star_canonical,5)}")
print(f"           condition number ≈ {mp.nstr(condition_number,4)} "
      f"(μ₃ is a {mp.nstr(100*mu3_canonical/rho_strong3_canonical,3)}% residual of O(3.4) operands)")
print()
print("── AXIS (a) isotope / isospin choice for ρ_strong(3) ──")
for name, d in axis_a.items():
    print(f"  {name:34s}  μ₃={d['mu3']:>9s}  r*={d['r_star = mu3/c3']:>7s}  "
          f"({d['vs_canonical_mu3']}× canonical)")
print(f"  → isospin-corrected-strong FAMILY spread (max/min) = {mp.nstr(axis_a_family_spread,4)}")
print()
print("── AXIS (b) subtracted ladder ρ_grad(3) convention ──")
for name, d in axis_b.items():
    print(f"  {name:46s}  μ₃={d['mu3']:>9s}  r*={d['r_star = mu3/c3']:>7s}  "
          f"[{d['legitimacy']}]")
print(f"  → balanced-vs-unbalanced swing = {mp.nstr(qconv_swing,4)}× but balanced is "
      f"ILLEGITIMATE (ρ_grad = coinvariant graded dim ⇒ Gaussian/unbalanced forced)")
print(f"  → q0-pin (muon vs proton) swing = {mp.nstr(qpin_swing,8)}× (NOT a lever)")
print()
print("── AXIS (c) 'moment method' ──")
print(f"  statistical moment? {axis_c['is_statistical_moment']}  "
      f"(μ₃ = M(3) identically, exact 3×3 solve — no method freedom)")
print()
print("VERDICT:", results["verdict"]["classification"])

# ── witness ──────────────────────────────────────────────────────────────────
out = Path(__file__).resolve().parent / "mu3-target-robustness-audit.witness.json"
this = Path(__file__).resolve()
witness = {
    "schema": "witness/v1",
    "producer": str(this.relative_to(this.parents[2])),
    "description": "RED-TEAM robustness audit of the A=3 magnitude target μ₃≈+0.4708 "
        f"(numerator of r*=μ₃/c₃≈{_rs}, with c₃={mp.nstr(C3_borromean, 5)} MeV computed live on "
        "the signed cyclic Markov trace tr_M = Σ y_λ χ_λ, convention D; legacy r*≈1.585 on "
        "the |χ| literal c₃=0.297). μ₃ = ρ_strong(3) − ρ_grad(3) = B(³H)/B(²H) − "
        "[3]_q is a ~12% residual of two O(3.4) numbers (condition number ≈8), and μ₃ "
        "= M(3) EXACTLY (unit-triangular 3×3 solve, μ₂=0 forced) — NOT a statistical "
        "moment, so there is no raw/Richardson/cumulant method freedom. FINDINGS after "
        "fairness checks: (a) within the isospin-corrected-strong isotope family μ₃ is "
        f"stable ±~8% (0.445–0.509 ⇒ r*∈{_band}); it only collapses to 0.127 under "
        "the physically-inconsistent raw-³He (no-Coulomb) choice, which is not "
        "defensible. (b) the q-integer convention is PINNED: ρ_grad=[A]_q! is the "
        "coinvariant graded dimension ⇒ Gaussian/unbalanced is forced by Chevalley, so "
        "the 1.63× balanced swing is NOT a legitimate re-choice; the q₀ pin (muon vs "
        "proton) is not a lever (identical to 7sf, swing 1.0000001x). (c) sign(μ₃)=+/sign(μ₄)=− are "
        "corpus-PROVED robust (#4300 / DampingNonMonotoneWall — holds raw+corrected, "
        "non-monotone ⇒ not a damping). VERDICT scope-(a): μ₃ is NOT a decomposition "
        "artifact — its sign, ≥3-body purity, and O(1) magnitude are well-posed "
        "structural facts and the cross-channel hunt is JUSTIFIED. What is NOT well-"
        f"posed is the 3-sig-fig VALUE 0.4708 / r*={_rs}: a condition-number-8 residual "
        f"with an irreducible ±8% isospin-correction band, honest target r*≈"
        f"{mp.nstr(r_star_canonical, 3)}±{mp.nstr((r_band[1] - r_band[0]) / 2, 1)}. "
        f"Siblings should score by sign + landing in {_band}, NOT by matching {_rs} "
        "to 3 sf (that would over-fit the isospin convention). Nothing wired.",
    "scriptHash": hashlib.sha256(this.read_bytes()).hexdigest()[:16],
    "results": results,
    "trace_object": ST.TRACE_OBJECT,
    "trace_convention": ST.TRACE_CONVENTION,
    "trace": ST.stamp(Q0_MUON),
}
try:
    witness["scriptCommitSha"] = subprocess.check_output(
        ["git", "log", "-1", "--format=%H", "--", str(this)],
        cwd=this.parent, text=True).strip() or "uncommitted"
except Exception:
    witness["scriptCommitSha"] = "uncommitted"
# Provenance stamp (bean qou-4un2): this producer writes its
# witness directly, so nothing else records which script made
# it -- and a re-run of an unstamped producer DELETES the
# scriptFile a downstream pass had added.
#
# q0_anchor was `False`, i.e. "this witness carries no q0-dependent field".
# That was never true: rho_grad3 is [3]_q!/[2]_q! evaluated at q0, mu3 is
# rho_strong3 minus it, and axis (b) evaluates the pair at TWO pins and
# publishes their ratio as axis_b_q0_pin_muon_vs_proton_swing_LIVE. A producer
# whose stated subject is the pin swing cannot be pin-independent
# (bean qou-9ugp).
import os as _os  # noqa: E402 -- provenance stamp
from qou_substrate.witness import (WitnessBuilder as _WB,
                                   apply_q0_comparison,
                                   atomic_write_json)
witness.setdefault("scriptFile", _os.path.basename(__file__))
_reason = (
    "Axis (b) of this red-team audit IS the q0 pin swing: rho_grad3 and mu3 are "
    "evaluated at BOTH the ideal-CAL-2 (muon) and experimental (proton) pins and "
    "their ratio is published as axis_b_q0_pin_muon_vs_proton_swing_LIVE. Both "
    "legs are read by name -- muon from q_parameter.q_muon_at(70), proton from "
    "q_parameter.Q_50_DIGIT_STR. This is a comparison, not a layer straddle "
    "(bean qou-9ugp).")
assert _reason.isascii(), "q0AnchorReason must be pure ASCII (json.dump ensure_ascii)"
# Set the comparison stamp BEFORE stamp_staleness_metadata: that helper only
# writes q0Anchor/q0Value when q0Anchor is absent, so declaring `comparison`
# first stops it also resolving a single-anchor q0Value that would contradict
# the q0Values pair.
apply_q0_comparison(witness,muon=mp.nstr(Q0_MUON, 50, strip_zeros=False),
                      proton=mp.nstr(Q0_PROTON, 50, strip_zeros=False),
                      reason=_reason)
_WB.stamp_staleness_metadata(
    witness, script_path=__file__, engine=None, q0_anchor=None)
atomic_write_json(out, witness, indent=2)
print(f"\nwitness -> {out.name}")
