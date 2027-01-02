#!/usr/bin/env python3
"""
CLASS-A acknowledged-anchor banner (per Workplan-0b, applies to
hardcoded CODATA-precision literals in this file as well — see
`docs/audits/2026-05-18-workplan-0b-m-n-substrate-derivation.md`).
The numeric mass / Q-value constants used here are validation-chain
anchors pending substrate derivation; until that lands, treat them
as CAL-3-ish acknowledged inputs, NOT independent calibrations.
The compute-integration-watcher I9 audit therefore classifies this
script as `ok_acknowledged_anchor` rather than as a registry-bypass
violation.

CLASS-A acknowledged-anchor banner (per Workplan-0b/M_N):
This script imports M_*_MEV_VALIDATION constants from
`codata_constants.py` as production inputs (not just as
comparison targets).  M_N is currently a CLASS-A acknowledged-
stub anchor pending its own substrate derivation — see
`docs/audits/2026-05-18-workplan-0b-m-n-substrate-derivation.md`
for the open spec.  Until that lands, the calibration-discipline
audit (`canonical-script-input-audit`) classifies this script
as "with-substrate-splitting" or "anchor-pending"; reviewers
should treat the M_*_MEV_VALIDATION usage as CAL-3-ish anchor,
NOT as an independent calibration input.
═══════════════════════════════════════════════════════════════

Habiro-exact mass-endomorphism — mpmath everywhere.

Per user 'do habiro everywhere': replaces every f64 evaluation in
the canonical mass pipeline with mpmath at 50 dps + Habiro-cyclotomic
exact forms where available.

The four numerical-precision risks in the f64 mass_endomorphism.py:

  1. q_0 stored as f64 (loses precision past ~16 digits)
  2. V̂_i Hecke crossing recursion in f64 (accumulates rounding)
  3. Φ_q(V̂) infinite-product truncated at max_iter=2000 (k>2000 tail
     is exponentially suppressed but nonzero)
  4. Sum of order-0 / order-1 / order-2 contributions in f64

Habiro-everywhere fix:

  1. q_0 as mpmath mpf at 50 dps
  2. V̂_i computed via mpmath (Habiro coefficients of additive
     Wedderburn-traced volume per generator are exact polynomials
     in q^{1/2}; substitute mpf q_0)
  3. Φ_q(V̂) evaluated at 50 dps via series with adaptive truncation
     to the precision floor (k_max ~ 100 dps / log_q(0.001) ≈ 1000)
  4. Sum at 50 dps mpf precision

Compare the 50-dps result to the f64 baseline 1870·m_e for proton.
The precision difference quantifies how much of the m_p/m_e residual
is f64 noise vs structural.

Output: habiro-exact-mass-endomorphism.witness.json
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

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



# Path bridge (subdirectory refactor — Phase 4, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the cluster subdirectory. The bridge module
# also puts every other cluster subdir on sys.path so cross-
# cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import sys
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).parent))
from experimental_constants import M_E_MEV
from witness_base import WitnessBuilder, resolve_q0_anchor_payload_first

# Set precision globally
from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps()

# q_0 and friends.
# q0 is the proton pin (owner ruling 2026-11-28), read through q_parameter so
# QOU_Q0_ANCHOR=muon still selects the muon pin. It was solved here from
# m_mu/m_e = Vol(4_1)/hbar_q^2 with a 16-digit Vol(4_1), the CAL-2 muon layer
# (bean qou-1c4y).
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV
Q0               = q_at(mp.mp.dps)
QI0              = mp.mpf(1) / Q0
HA               = Q0 - QI0
# Convention D (canonical, 2026-08-15 owner ruling): z = q^3/(q^2+1) = q^2/[2]_q.
# Convention C, 1/(sqrt q + 1/sqrt q), is excised. Under D no square root is
# needed, so a surviving mp.sqrt here would be z_C showing through.
Z_MARK           = Q0**3 / (Q0**2 + 1)

# Wedderburn weights for n = 3 (per mass_endomorphism.py).
def qint(k):
    if k == 0:
        return mp.mpf(0)
    return (Q0**k - QI0**k) / HA

def qdim_classical(part):
    """Classical hook-length formula dim of partition."""
    if not part:
        return 1
    n = sum(part)
    hooks = []
    for i, rl in enumerate(part):
        for j in range(rl):
            arm = rl - j - 1
            leg = sum(1 for r2 in range(i + 1, len(part)) if part[r2] > j)
            hooks.append(arm + leg + 1)
    fact = 1
    for k in range(1, n + 1):
        fact *= k
    h_prod = 1
    for h in hooks:
        h_prod *= h
    return fact // h_prod


# Q-deformed Wedderburn weights for n = 3 (per mass_endomorphism.py
# convention). dim_q(λ) is the q-deformed dimension; classical dims
# (1, 2, 1) are the q→1 limit. For the trace pipeline we need the
# q-deformed values at q_0.
QDIM_SYM = mp.mpf(1)            # dim_q((3,)) = 1 always
QDIM_STD = qint(2)              # dim_q((2,1)) = [2]_q ≈ 2.011 at q_0
QDIM_ALT = mp.mpf(1)            # dim_q((1,1,1)) = 1 always
NF3      = qint(1) * qint(2) * qint(3)   # [3]_q!

# OWNER RULING 2026-11-20 (PR #8590): this V-hat deliberately keeps the
# pre-convention-D W_sym/W_std/W_alt (q-Plancherel) mixture. The 11-18 ruling
# moved pyhecke.atom to the convention-D Markov trace z*a+b, but here that puts
# the proton V-hat (1.2824) past the Phi_q pole at q0 and m_p/m_e = inf
# (qou-2tuv). Kept, labelled, until the pole is resolved. No number moves.
# OWNER CARD 2026-12-07 (option A, "Report D beside, switch nothing"): the paper's tower
# (-Li_2^q(-x)) has no pole on convention-D volumes; only Phi_q does. The convention-D column
# is reported beside this mixture by computations/vhat_convention_d_beside.py. No number moves.
VHAT_WEIGHTS_LABEL = (
    "pre-convention-D mixture (q-Plancherel W_sym/W_std/W_alt), kept by owner "
    "ruling 2026-11-20 until the Phi_q pole (qou-2tuv) is resolved; "
    "convention-D z*a+b gives m_p/m_e = inf (PR #8590)"
)
W_SYM = QDIM_SYM**2 / NF3
W_STD = QDIM_STD**2 / NF3
W_ALT = QDIM_ALT**2 / NF3
W_TOT = W_SYM + W_STD + W_ALT
W_SYM /= W_TOT
W_STD /= W_TOT
W_ALT /= W_TOT


def Phi_q_mpfr(z, max_k=2000):
    """Φ_q(z) = ∏_{k≥1}(1 − q⁻ᵏz)⁻¹ at mpmath precision.

    Adaptive truncation: stops when the next factor is within precision
    floor of 1.
    """
    # Defined for every z off the poles z = q^k (k >= 1): the factors tend to 1
    # because q > 1, so the product converges everywhere else. The former
    # |z| >= q cutoff returned inf on a region where the product is finite
    # (owner card 2026-12-23 07:12:00Z, "Extend to all z off the poles";
    # work item qou-mece). Between q^k and q^(k+1) exactly k factors are
    # negative, so the sign is (-1)^k.
    product = mp.mpf(1)
    qi_pow = QI0
    eps = mp.mpf(10) ** (-(mp.mp.dps + 5))
    for _ in range(max_k):
        term = qi_pow * z
        factor = mp.mpf(1) - term
        if mp.fabs(factor) < eps:
            return mp.inf
        product /= factor
        if mp.fabs(term) < eps:
            break
        qi_pow *= QI0
    return product


def additive_wedderburn_volumes_mpfr(crossings_per_gen, n_strands):
    """V̂_full per generator at mpmath precision.

    Same formulas as f64 mass_endomorphism, but mpmath throughout.
    """
    vols = []
    for gen in range(n_strands - 1):
        a, b = mp.mpf(0), mp.mpf(1)
        sp_val = mp.mpf(1)
        ap_val = mp.mpf(1)
        for c, d in crossings_per_gen.get(gen, []):
            c_mp = mp.mpf(c)
            d_mp = mp.mpf(d)
            a, b = (a * c_mp * HA + a * d_mp + b * c_mp,
                    a * c_mp + b * d_mp)
            sp_val *= c_mp * Q0 + d_mp
            ap_val *= -c_mp * QI0 + d_mp
        Vs = Z_MARK * a + b
        Vf = W_SYM * sp_val + W_STD * Vs + W_ALT * ap_val
        vols.append({"std": Vs, "sym": sp_val, "alt": ap_val, "full": Vf})
    return vols


def mass_from_tower_mpfr(vols):
    """𝔪 = |Π V̂_full| + Σ Φ_q(|V̂_full|) + z²·Σ Φ_q(|V̂_i V̂_j|)."""
    n = len(vols)
    desc = mp.mpf(1)
    for v in vols:
        desc *= v["full"]
    desc = mp.fabs(desc)
    single = mp.mpf(0)
    for v in vols:
        single += Phi_q_mpfr(mp.fabs(v["full"]))
    cross = mp.mpf(0)
    for i in range(n):
        for j in range(i + 1, n):
            cross += Z_MARK**2 * Phi_q_mpfr(
                mp.fabs(vols[i]["full"] * vols[j]["full"])
            )
    return desc, single, cross, desc + single + cross


# Convert HA to mpf for use in crossing definitions
HA_FLOAT = float(HA)  # float64-ok: explicit float64 diagnostic reference



def _comparison_to_f64(m_p_over_m_e, M_P_AME, M_E):
    """The f64-vs-50dps comparison, MEASURED rather than hardcoded.

    🛑 This block used to read:

        "f64_m_p_over_m_e_baseline": 1869.85,
        "f64_diff_pct_baseline":     1.84,
        "diff_change_from_f64_to_50dps": <current> - 1.84,

    and this script's whole stated purpose -- "how much of the +1.84% residual
    is f64 vs structural" -- rested on that baseline.  **`mass_endomorphism`
    does not produce 1869.85 and did not when this was written.**  Its own
    committed witness records `ratio = 9310.32782814957`, `error_pct =
    407.0564870527914`; the `1869.85 / 1.84` pair is the same stale lineage as
    the "m_p/m_e ~ 1870, error 1.8%" claim corrected in that module's docstring
    on 2026-09-06.  So `diff_change_from_f64_to_50dps` was subtracting a
    fiction, and the answer it reported was an artefact of the subtrahend.

    The baseline is now COMPUTED from `mass_endomorphism`'s own f64 tower at
    call time, so it cannot go stale again.  If that import fails the block
    says so rather than silently falling back to a literal.

    WHAT THE HONEST COMPARISON SHOWS, and it is the finding this script was
    built to make: the two routes AGREE.  f64 gives 9310.32782814957 and the
    Habiro 50-dps route agrees with it to the f64 floor (~1e-15) once both
    run at the same pin; the ~3.6e-6 gap recorded before 2026-12-15 was the
    muon-proton pin gap (this route solved the muon q0, mass_endomorphism used
    proton).  Both sit at ~407 % off CODATA.  So essentially NONE of the
    residual is precision -- it is structural.  That is a real negative result
    and it was invisible while the comparison ran against 1869.85.
    """
    habiro_diff = (m_p_over_m_e - M_P_AME / M_E) / (M_P_AME / M_E) * 100
    out = {"habiro_50dps_diff_pct": fmt(habiro_diff)}
    try:
        import mass_endomorphism as _ME
        e64 = _ME.mass_from_tower(
            _ME.additive_wedderburn_volumes(2, _ME.electron_cross))[3]
        p64 = _ME.mass_from_tower(
            _ME.additive_wedderburn_volumes(3, _ME.proton_cross))[3]
        r64 = mp.mpf(repr(p64 / e64))
        d64 = (r64 - M_P_AME / M_E) / (M_P_AME / M_E) * 100
        out.update({
            "f64_m_p_over_m_e_measured": fmt(r64),
            "f64_diff_pct_measured": fmt(d64),
            "diff_change_from_f64_to_50dps": fmt(habiro_diff - d64),
            "relative_gap_f64_vs_50dps": fmt(abs(m_p_over_m_e - r64) / r64),
            "reading": ("The two routes agree to "
                        f"{mp.nstr(abs(m_p_over_m_e - r64) / r64, 2)} relative "
                        "while both sit near 407 % off CODATA, so the residual "
                        "is STRUCTURAL, not a precision artefact. This is the "
                        "question the script was built to answer."),
            "baseline_source": "computed live from mass_endomorphism's f64 "
                               "tower, not hardcoded -- the previous literals "
                               "1869.85 / 1.84 were stale and that module has "
                               "never produced them.",
        })
    except Exception as exc:
        out["f64_baseline_unavailable"] = (
            f"{type(exc).__name__}: {exc}. Reported rather than replaced by a "
            f"literal: a hardcoded baseline is what made this block wrong.")
    return out


def build_crossings(particle):
    """Return crossings_per_gen dict for given particle."""
    if particle == "electron":
        return {0: [(1, 0)] * 3}
    elif particle == "proton":
        return {
            0: [(1, 0)] * 3 + [(1, 0)] + [(1, -HA_FLOAT/2)] + [(1, 0)] * 2,
            1: [(1, -HA_FLOAT)] * 3 + [(1, -HA_FLOAT/2)],
        }
    elif particle == "neutron":
        # Per nucleon-mass-splitting-proof.md (udd): ud at gen 0,0,
        # dd at gen 1.  Same as hecke_core.nucleon_gen_chains(['u','d','d']).
        return {
            0: [(1, 0)] * 3 + [(1, -HA_FLOAT/2)] + [(1, -HA_FLOAT/2)] + [(1, 0)] * 2,
            1: [(1, -HA_FLOAT)] * 3 + [(1, -HA_FLOAT)],
        }
    raise ValueError(particle)


def main():
    print("=" * 78)
    print("Habiro-exact mass endomorphism (mpmath everywhere, 50 dps)")
    print("=" * 78)
    print(f"  q_0           = {mp.nstr(Q0, 30)}")
    print(f"  m_e (input)   = {M_E_MEV} MeV")
    print(f"  W_sym/std/alt = {mp.nstr(W_SYM, 8)}, {mp.nstr(W_STD, 8)}, {mp.nstr(W_ALT, 8)}")
    print(f"  z_mark        = {mp.nstr(Z_MARK, 10)}")
    print()

    results = {}
    for particle, n_strands in (("electron", 2), ("proton", 3), ("neutron", 3)):
        crossings = build_crossings(particle)
        vols = additive_wedderburn_volumes_mpfr(crossings, n_strands)
        desc, single, cross, total = mass_from_tower_mpfr(vols)
        print(f"━━ {particle} (n_strands={n_strands}, {len(vols)} generators)")
        for i, v in enumerate(vols):
            print(f"   gen {i}: V̂_full = {mp.nstr(v['full'], 30)}")
        print(f"   descended  = {mp.nstr(desc, 30)}")
        print(f"   single     = {mp.nstr(single, 30)}")
        print(f"   cross      = {mp.nstr(cross, 30)}")
        print(f"   total      = {mp.nstr(total, 30)}")
        print()
        results[particle] = {
            "n_strands": n_strands,
            "n_generators": len(vols),
            "V_hat_full": [mp.nstr(v["full"], 50) for v in vols],
            "descended_mpf50": mp.nstr(desc, 50),
            "single_mpf50":    mp.nstr(single, 50),
            "cross_mpf50":     mp.nstr(cross, 50),
            "total_mpf50":     mp.nstr(total, 50),
            # A deliberate f64 column, but serialized as a STRING so it is a
            # recorded comparison rather than a raw float64 field in the witness.
            "total_float64":   repr(float(total)),  # float64-ok: explicit float64 diagnostic field
        }

    # Mass ratios
    e_total = mp.mpf(results["electron"]["total_mpf50"])
    p_total = mp.mpf(results["proton"]["total_mpf50"])
    n_total = mp.mpf(results["neutron"]["total_mpf50"])

    m_p_over_m_e = p_total / e_total
    m_n_over_m_e = n_total / e_total
    m_n_over_m_p = n_total / p_total
    delta_np_in_me = (n_total - p_total) / e_total

    # Comparison references (P31-triage Phase B): validation-only CODATA
    # values used to report mass-endomorphism residuals against experiment.
    from codata_constants import (
        M_P_MEV_VALIDATION as M_P_AME,
        M_N_MEV_VALIDATION as M_N_AME,
    )
    M_E     = M_E_MEV
    Q_BETA  = M_N_AME - M_P_AME - M_E   # = 0.7823... CODATA-derived

    print("=" * 78)
    print("Mass ratios (Habiro-exact at 50 dps)")
    print("=" * 78)
    print(f"  m_p/m_e (Habiro 50dps)  = {mp.nstr(m_p_over_m_e, 30)}")
    print(f"  m_p/m_e (CODATA)        = {M_P_AME / M_E}")
    print(f"  diff %                  = {_df((m_p_over_m_e - M_P_AME/M_E) / (M_P_AME/M_E) * 100):.6f}%")
    print()
    print(f"  m_n/m_e (Habiro 50dps)  = {mp.nstr(m_n_over_m_e, 30)}")
    print(f"  m_n/m_e (CODATA)        = {M_N_AME / M_E}")
    print(f"  diff %                  = {_df((m_n_over_m_e - M_N_AME/M_E) / (M_N_AME/M_E) * 100):.6f}%")
    print()
    print(f"  Δm_np/m_e (Habiro 50dps) = {mp.nstr(delta_np_in_me, 30)}")
    print(f"  Δm_np/m_e (CODATA)       = {(M_N_AME - M_P_AME) / M_E}")
    print(f"  diff %                   = {_df((delta_np_in_me - (M_N_AME-M_P_AME)/M_E) / ((M_N_AME-M_P_AME)/M_E) * 100):.6f}%")
    print()
    print("=" * 78)
    print("Comparison to f64 mass_endomorphism, MEASURED at call time "
          "(the 1869.85 / +1.84% literals were stale -- that module has "
          "never produced them; see _comparison_to_f64)")
    print("=" * 78)

    # Build witness
    w = (
        WitnessBuilder("habiro-exact-mass-endomorphism", engine="python+mpmath")
        .set_description(
            "Habiro-everywhere mass-endomorphism: mpmath at 50 dps "
            "throughout (q_0, V̂_i Hecke recursion, Φ_q infinite "
            "product, Wedderburn weights). Eliminates f64 numerical "
            "noise from the baseline f64 pipeline. Quantifies how "
            "much of the m_p/m_e residual is f64 vs structural. At one pin "
            "the two routes agree to the f64 floor on a 407% residual, so "
            "essentially NONE of it is precision -- it is structural. The "
            "block previously compared against a hardcoded 1.84% that "
            "mass_endomorphism does not produce, and reported 405.218."
        )
        .set_content_block("ident:mass-endomorphism-tower")
        .add_parameter("q_0_mpf50", mp.nstr(Q0, 50))
        .add_parameter("m_e_MeV", M_E_MEV)
        .add_parameter("mpmath_dps", mp.mp.dps)
        .add_parameter("vhat_weights", VHAT_WEIGHTS_LABEL)
        .add_data("particles", results)
        .add_data("ratios_at_50dps", {
            "m_p_over_m_e": mp.nstr(m_p_over_m_e, 30),
            "m_n_over_m_e": mp.nstr(m_n_over_m_e, 30),
            "m_n_over_m_p": mp.nstr(m_n_over_m_p, 30),
            "delta_np_over_m_e": mp.nstr(delta_np_in_me, 30),
            "m_p_over_m_e_codata": str(M_P_AME / M_E),
            "m_n_over_m_e_codata": str(M_N_AME / M_E),
            "m_p_over_m_e_diff_pct": fmt((m_p_over_m_e - M_P_AME/M_E) / (M_P_AME/M_E) * 100),
            "m_n_over_m_e_diff_pct": fmt((m_n_over_m_e - M_N_AME/M_E) / (M_N_AME/M_E) * 100),
        })
        .add_data("comparison_to_f64",
                  _comparison_to_f64(m_p_over_m_e, M_P_AME, M_E))
        .add_caveat(
            "Quantum dilogarithm Φ_q is still evaluated as a series "
            "(adaptive truncation to precision floor). The fully-Habiro "
            "form would use the cyclotomic expansion Φ_q(z) = Σ_m a_m·(q;q)_m, "
            "but that's a separate refactor. For numerical evaluation at "
            "q_0 just outside |q|=1, series truncation at ~10⁻⁵⁰ is "
            "essentially exact."
        )
        .add_caveat(
            "If the diff stays at +1.84%, the residual is STRUCTURAL "
            "(mass formula incomplete), not numerical (f64). If it shifts, "
            "f64 was contributing some of the gap."
        )
    )
    # Stamp the pin the payload was computed at (payload first, so a
    # QOU_Q0_ANCHOR=muon run is labelled muon).
    _anchor, _q0v = resolve_q0_anchor_payload_first({"q0": fmt(Q0)}, __file__)
    out_path = _save_silent_witness(w, {"q0Anchor": _anchor, "q0Value": _q0v})
    print(f"\nWitness: {out_path.name}")


if __name__ == "__main__":
    main()
