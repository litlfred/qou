"""binding_depth_stratified_derived_alpha_probe.py — falsifiability probe:
does the FRAMEWORK-DERIVED H_3 α_k assignment improve the depth-stratified
binding tower?

CONTEXT (2026-07-02 Step-9b gap survey, docs/workplans/2026-07-02-step9b-
gap-approaches.md). The production tower (binding_depth_stratified*.py)
uses the empirical assignment

    α_0 = α_1 = α_3 = 1,  α_2 = z²,  α_{k≥4} = m_e·8G
    (canonical_status = "canonical-with-empirical-assignment")

but the framework's own Markov-pairing derivation α_k = tr_M(r_k)
(prop:alpha-k-derivation-procedure; explicit-alpha-k-h3.md; machine chains
alpha-k-h3-{0..3}.derivation.json) gives at H_3:

    α_0 = 1,  α_1 = 0,  α_2 = z²,  α_3 = h·z² + z = z(1 + q^{1/2} − q^{−1/2})

i.e. the production tower silently overrides two of the four derived
values. This probe evaluates the SAME Φ_k pipeline (LR-decomposed free
chi, cached atom chi witnesses — helpers carried over from the retired binding_depth_stratified_lr)
under both assignments and reports the 4-atom ratio table + max/min
variance for each.

HYPOTHESIS CLASS (formalize-first §3.3: cheap + decisive, so run it):
H-DA: "the tower's undershoot is (partly) caused by the empirical
assignment overriding the derived α_1, α_3." Either outcome is a
permanent audit datum:
  - derived assignment improves ⇒ the empirical override was a bug;
  - derived assignment degrades ⇒ scope-limited negative — the derived
    H_3 α_k, extended by partition-depth to H_{3A} and inserted into
    the additive tower ALONE, does not close the undershoot (consistent
    with the "no A-scale slot" structural diagnosis in
    docs/audits/2026-06-09-binding-canonical-default-depth-stratified.md).

NOTE the extension caveat: the derivation lives at H_3 (GB-filtration
depth of reduced words); reusing its values at partition-depth k of
H_{3A} is itself a hypothesis, recorded as such in the witness. The
α_{k≥4} = m_e·8G plateau is kept in both assignments (the derivation
supplies no k≥4 values).

Exploratory probe — audit-only witness, NOT wired into production.

Ref: prop:alpha-k-derivation-procedure
Ref: `plancherel-term-7-formulation` (retired; record docs/audits/2026-10-11-retired-label-records.md §E)
Ref: docs/audits/2026-06-09-binding-canonical-default-depth-stratified.md
"""

from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))

import _path_bridge  # noqa: F401, E402
import mpmath as mp

from _precision import set_compute_dps, fmt, fmt_datum
set_compute_dps(85)
from witness_base import WitnessBuilder
from codata_constants import M_E_MEV
from q_parameter import Q_MP as Q0
import ast  # noqa: E402
import json  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION)
from mass_at_3A_proper import dim_q, qfac  # noqa: E402
from lr_coefficients import get_lr_table  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402

# The helpers below were imported from binding_depth_stratified_lr, which the
# owner retired to fsh-guts on 2026-12-22 (it rests on the fitted
# E_0_CALIBRATION). None of them uses that constant, so they are carried here
# verbatim, except that q is now the 50-digit string rather than the float Q.
COMP = _Path(__file__).resolve().parents[1]
B_AME = {
    "D":   AME_B_DEUTERON_MEV_VALIDATION,
    "T":   AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
}
ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He")}
CHI_FILES = {
    "p":   "chi-proton-h3-at-q0-50dps.witness.json",
    "n":   "chi-neutron-h3-at-q0-50dps.witness.json",
    "D":   "chi-deuteron-h6-at-q0-50dps.witness.json",
    "T":   "chi-tritium-h9-at-q0-50dps.witness.json",
    "3He": "chi-helium-3-h9-at-q0-50dps.witness.json",
    "4He": "chi-helium-4-h12-at-q0-50dps.witness.json",
}


def load_chi_dict(species: str) -> tuple[int, dict]:
    """Load (n_strands, chi_dict) for species.

    chi_dict: {partition_tuple → mpmath.mpf chi value}.
    """
    w = json.loads((COMP / CHI_FILES[species]).read_text())
    n_strands = int(w["n_strands"])
    chi_dict = {}
    for p in w["by_partition"]:
        lam = p["partition"]
        if isinstance(lam, str):
            lam = ast.literal_eval(lam)
        lam_tup = tuple(lam)
        chi_dict[lam_tup] = mp.mpf(str(p["chi_lambda"]))
    return n_strands, chi_dict

def compose_lr(chi_left: dict, chi_right: dict,
                n_left: int, n_right: int) -> dict:
    """Compose two chi dictionaries via Littlewood-Richardson.

    Returns chi for the disjoint Hecke product at H_{n_left + n_right}:
        χ^λ(β_left · β_right) = Σ_{μ⊢n_left, ν⊢n_right} c^λ_{μν}
                                    · χ^μ(β_left) · χ^ν(β_right)
    """
    lr_table = get_lr_table(n_left, n_right)
    out: dict[tuple, mp.mpf] = {}
    for (mu, nu, lam), c in lr_table.items():
        if mu not in chi_left or nu not in chi_right:
            continue
        contrib = mp.mpf(c) * chi_left[mu] * chi_right[nu]
        out[lam] = out.get(lam, mp.mpf(0)) + contrib
    return out

def free_chi_for_atom(atom: str) -> dict:
    """Compute χ^λ(T_constit^K) at H_{3A} via iterated LR-composition.

    Arrangement [p_1, ..., p_Z, n_1, ..., n_N] of nucleon braids.
    """
    Z, N = ZN[atom]
    _, chi_p = load_chi_dict("p")
    _, chi_n = load_chi_dict("n")

    # Iteratively compose nucleon-by-nucleon
    chi_running = None
    n_running = 0
    sequence = ['p'] * Z + ['n'] * N
    for k, flavor in enumerate(sequence):
        chi_k = chi_p if flavor == 'p' else chi_n
        if chi_running is None:
            chi_running = dict(chi_k)
            n_running = 3
        else:
            chi_running = compose_lr(chi_running, chi_k, n_running, 3)
            n_running += 3
    return chi_running

def phi_k_from_dict(chi_dict: dict, n_strands: int, k: int) -> mp.mpf:
    """Φ_k = Σ_{λ⊢n_strands, depth(λ)=k} ~w_λ · log|χ^λ · dim_q λ|.

    Skips partitions not present in chi_dict (e.g. for ⁴He's partial
    witness — only 24 / 77 partitions cached, the high-weight ones).
    """
    total = mp.mpf(0)
    q50 = mp.mpf(Q_50_DIGIT_STR)  # 50-digit q, not the 17-digit float (qou-09lg)
    qfact = qfac(n_strands, q50)
    for lam, chi in chi_dict.items():
        if len(lam) - 1 != k:
            continue
        dq = dim_q(lam, q50)
        magnitude = mp.fabs(chi) * dq
        if magnitude < mp.mpf("1e-30"):
            continue
        weight = mp.mpf(str(dq * dq)) / qfact
        total += weight * mp.log(magnitude)
    return total

AME_SIG = {"D": 8, "T": 8, "3He": 9, "4He": 9}


def alpha_k_production(k: int) -> mp.mpf:
    """Production empirical assignment (as in the retired binding_depth_stratified_lr.alpha_k)."""
    z_mark = Q0**3 / (Q0**2 + 1)
    if k in (0, 1, 3):
        return mp.mpf(1)
    if k == 2:
        return z_mark ** 2
    return mp.mpf(str(M_E_MEV)) * 8 * mp.catalan


def alpha_k_derived(k: int) -> mp.mpf:
    """Framework-derived H_3 assignment α_k = tr_M(r_k) for k ≤ 3
    (explicit-alpha-k-h3.md): α_0=1, α_1=0, α_2=z², α_3=h·z²+z.
    k≥4 keeps the production m_e·8G plateau (no derived value exists)."""
    z_mark = Q0**3 / (Q0**2 + 1)
    h = Q0 - 1 / Q0
    if k == 0:
        return mp.mpf(1)
    if k == 1:
        return mp.mpf(0)
    if k == 2:
        return z_mark ** 2
    if k == 3:
        return h * z_mark ** 2 + z_mark
    return mp.mpf(str(M_E_MEV)) * 8 * mp.catalan


ASSIGNMENTS = {
    "production_empirical": alpha_k_production,
    "derived_h3_markov_pairing": alpha_k_derived,
}


def evaluate(alpha_fn) -> dict:
    out = {}
    for atom in ("D", "T", "3He", "4He"):
        Z, N = ZN[atom]
        n_strands, chi_atom = load_chi_dict(atom)
        chi_free = free_chi_for_atom(atom)
        chi_atom_full = {lam: chi_atom.get(lam, mp.mpf(0))
                         for lam in chi_free.keys()}
        B = mp.mpf(0)
        per_depth = {}
        for k in range(n_strands):
            delta = (phi_k_from_dict(chi_free, n_strands, k)
                     - phi_k_from_dict(chi_atom_full, n_strands, k))
            ak = alpha_fn(k)
            B += ak * delta
            if mp.fabs(delta) > mp.mpf("1e-12"):
                per_depth[k] = {"alpha_k": fmt(ak), "delta_phi": fmt(delta),
                                "contrib": fmt(ak * delta)}
        ratio = B / B_AME[atom]
        out[atom] = {
            "Z": Z, "N": N, "A": Z + N,
            "B_MeV": fmt(B), "B_AME_MeV": fmt_datum(B_AME[atom], AME_SIG[atom]),
            "ratio_pred_over_AME": fmt(ratio),
            "per_depth": per_depth,
        }
    return out


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("binding-depth-stratified-derived-alpha-probe",
                             output_dir=HERE)
    builder.set_description(
        "Falsifiability probe: depth-stratified tower under the "
        "production empirical α_k assignment (α_1=α_3=1) vs the "
        "framework-derived H_3 Markov-pairing assignment (α_1=0, "
        "α_3=h·z²+z per prop:alpha-k-derivation-procedure). Same Φ_k "
        "pipeline (LR free chi + cached atom chi). Audit-only; not "
        "wired. Extension of H_3 GB-depth values to H_{3A} "
        "partition-depth is itself a recorded hypothesis."
    )
    z_mark = Q0**3 / (Q0**2 + 1)
    h = Q0 - 1 / Q0
    builder.add_parameter("alpha_3_derived", fmt(h * z_mark ** 2 + z_mark))
    builder.add_parameter("alpha_1_derived", "0")

    summary = {}
    for name, fn in ASSIGNMENTS.items():
        res = evaluate(fn)
        ratios = [abs(mp.mpf(r["ratio_pred_over_AME"])) for r in res.values()]
        mom = max(ratios) / min(ratios) if min(ratios) > 0 else mp.inf
        summary[name] = {
            "per_atom": res,
            "ratios": {a: r["ratio_pred_over_AME"] for a, r in res.items()},
            "max_over_min_abs": fmt(mom) if mp.isfinite(mom) else "inf",
        }
        print(f"\n== {name} ==")
        for a, r in res.items():
            print(f"  {a:<5} B={mp.nstr(mp.mpf(r['B_MeV']), 6):>9}  "
                  f"ratio={mp.nstr(mp.mpf(r['ratio_pred_over_AME']), 5):>7}")
        print(f"  max/min |ratio| = {mp.nstr(mom, 6)}")

    prod = summary["production_empirical"]
    der = summary["derived_h3_markov_pairing"]
    improved_variance = mp.mpf(der["max_over_min_abs"]) < mp.mpf(prod["max_over_min_abs"])
    improved_closure = all(
        abs(1 - mp.mpf(der["ratios"][a])) < abs(1 - mp.mpf(prod["ratios"][a]))
        for a in der["ratios"]
    )
    if improved_variance and improved_closure:
        verdict = ("DERIVED ASSIGNMENT IMPROVES both variance and closure — "
                   "the empirical override (α_1=α_3=1) was masking the "
                   "derived structure; escalate to production review.")
    elif improved_variance or improved_closure:
        verdict = ("MIXED — derived assignment improves "
                   + ("variance" if improved_variance else "closure")
                   + " only; scope-limited: neither assignment closes the "
                   "additive tower (consistent with the no-A-slot diagnosis).")
    else:
        verdict = ("SCOPE-LIMITED NEGATIVE — the derived H_3 α_k, extended "
                   "by partition-depth and inserted into the additive tower "
                   "alone, does not improve the undershoot. Constrains this "
                   "combination only; does NOT exclude the derived α_k as "
                   "an ingredient of a different (multiplicative / A-scaled) "
                   "assembly.")
    print(f"\nVerdict: {verdict}")

    builder.add_data("assignments", summary)
    builder.add_data("derived_improves_variance", improved_variance)
    builder.add_data("derived_improves_closure_all_atoms", improved_closure)
    builder.add_data("verdict", verdict)
    builder.add_assertion(
        "production_baseline_reproduced_D",
        computed=prod["ratios"]["D"],
        expected="0.2728",
        tolerance="0.01",
        unit="B_pred/B_AME (D)",
        source="binding-depth-stratified-rust.witness.json regen 2026-06-22",
    )
    builder.save(extra={"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    return 0


if __name__ == "__main__":
    sys.exit(main())
