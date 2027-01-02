# archimedean_by_design: numpy.linalg float64 eigenvalue
#   decomposition of the 6×6 H_3 transfer matrix. Numerical
#   eigen-extraction at 6×6 is float64 territory; substrate
#   precision is the q-arithmetic input, not the eigensolve.
"""
CLASS-A diagnostic banner (per `local/production-vs-exploratory-discipline`).

The `c_S` surface-correction coefficient is FITTED to a single
isotope (⁴He, Z=N=2) and the residuals on ¹²C and ⁴⁰Ca are
reported as cross-checks.  This is a single-isotope fit, not a
calibration — c_S is a placeholder for the non-abelian Stokes
derivation referenced in `prop:wigner-np-pairing` and
`prop:confined-knot-binding`, not yet assembled into a drop-in
formula.

What would promote this to Class-B (production) closure:
- Complete the non-abelian Stokes derivation that produces c_S as
  a closed-form function of the brane geometry (Bring zero-mode
  data) and `(Z, N)`, with no free parameter.
- Then `c_S` becomes a derived quantity and the residuals on
  ¹²C/⁴⁰Ca become unambiguous tests of the surface-correction
  formula rather than diagnostic outputs.

Until that derivation lands, the canonical-watcher classifies this
script as `class-a-acknowledged` (single-isotope c_S placeholder
fit; not a 4th-calibration violation).

FITTED INPUT (owner ruling 2026-12-04, "Label as fitted; derive
later"): c_S is fitted to the measured ⁴He B/A, so every B/A this
script prints inherits it and is not a prediction. Derivation is
tracked in bean qou-sdx13.

──────────────────────────────────────────────────────────────────

Numerical evaluator for B/A from the spectral decomposition of the
6×6 transfer matrix of H_3(R, q).

Implements the boxed formula of the retired `b-over-a-spectral-decomposition`
proposition (deleted in c703e576b5; record in docs/audits/2026-10-11-retired-label-records.md §B).

🛑 THAT BLOCK IS REMOVED, AND IT WAS REMOVED BECAUSE THIS FORMULA IS NOT THE
CANONICAL ONE. Owner ruling "a1", relayed 2026-10-10: the carrier stays removed
and citations point at the record. Deleted in c703e576b5, 2026-04-27,
"content+compute: delete stale b-over-a-spectral-decomposition + v3 artifacts",
whose own body states the ground verbatim:

    The .md formula in `b-over-a-spectral-decomposition`
      (E_0/A) Sum_lambda w_lambda log|Lambda_lambda^free / Lambda_lambda^nuc|
    is NOT the canonical formula. v3 was attacking the wrong target.

The canonical mass identity it was superseded by is
B(h) = m_e * rho * tr_M(T_w) at q = q_0, a single finite-categorical pipeline.
So read everything below as the recorded v3 evaluator, NOT as a live derivation,
and do NOT restore the carrier. The markdown link that stood here pointed at
`folio/.../braids-and-knots/b-over-a-spectral-decomposition.md`, a path deleted
with the block -- a dead link, which is how the dead-citation audit found it
(bean qou-3kni).

    B/A = (E_0 / A) · Σ_λ w_λ · log| Λ_λ^free / Λ_λ^nuc(q_0; Z, N) |

where the sum runs over the three irreps {sym, std, alt} of H_3(R, q)
(with std carrying multiplicity 2 in the regular rep).

The eigenvalue products Λ_λ are taken from the Lean specification
`b-over-a-spectral-decomposition.lean` (`lambdaProduct`), evaluated in
Python at q = q_0:

    sym: pp ↦ q,         nn ↦ 1/q,        pn ↦ (q + 1/q)/2
    alt: pp ↦ -1/q,      nn ↦ -q,         pn ↦ -(q + 1/q)/2
    std: pp,nn,pn ↦ 1   (det = ±1 per crossing on the 2×2 std block)

──────────────────────────────────────────────────────────────────
Inputs derived vs fitted
──────────────────────────────────────────────────────────────────

* DERIVED — Λ_λ^nuc(q_0; Z, N): from `crossingCounts(Z,N) =
  (Z(Z-1)/2, N(N-1)/2, Z·N)` plus `lambdaProduct` evaluated at q_0.
  We do NOT use the certificate JSONs to read Λ_λ here, because
  Approach 2 of the .md prescribes Λ as a polynomial product, and
  the certificate's `net`/`tr_alt` are full Markov traces evaluated
  at q_0 (which agree algebraically only modulo the std block: see
  the consistency check in the witness output).

* DERIVED — Λ_λ^free(q_0; Z, N): same `lambdaProduct` formula, but
  with intra-nucleon (3-quark) crossings only. Per uud (proton) and
  udd (neutron):
      proton:  (n_pp_intra, n_nn_intra, n_pn_intra) = (1, 0, 2)
      neutron: (n_pp_intra, n_nn_intra, n_pn_intra) = (0, 1, 2)
  Identifying flavour-(u,d) crossings inside the nucleon with the
  isospin (p,n) channels of the same irrep family — uu acts as pp,
  dd as nn, ud as pn. The free-braid product for Z protons and N
  neutrons is the multiplicative concatenation:
      Λ_λ^free = (Λ_λ^proton)^Z · (Λ_λ^neutron)^N.
  This is the SIMPLEST IDENTIFICATION; it is stated explicitly so a
  reviewer can substitute a different intra-nucleon crossing model.

* FITTED — c_S surface coefficient: a single multiplicative
  prefactor on the A^{-1/3} surface correction. The non-abelian
  Stokes derivation referenced in `prop:wigner-np-pairing` and
  `prop:confined-knot-binding` is not assembled into a
  drop-in formula in this sub-agent's context, so we fit c_S to
  ⁴He alone (Z=N=2) and report residuals on ¹²C, ⁴⁰Ca.

* DERIVED — Coulomb prefactor: textbook 3α/(5R) with
  R = r_0 · A^{1/3} and r_0 = 1.2 fm.  α here is α_EM ≈ 1/137.036.
  This is the standard nuclear-physics empirical form; the brane
  density factor of A^{1/3} is absorbed into the 1/R factor.
  The Coulomb correction is added to the spectral B/A as
  -E_C/A in MeV.

──────────────────────────────────────────────────────────────────
Output: computations/b-over-a.witness.json
──────────────────────────────────────────────────────────────────

Per nucleus columns:
  {Z, N, A, Lambda_nuc[sym|std|alt], Lambda_free[sym|std|alt],
   B_over_A_spec_no_corrections, B_over_A_spec_full,
   B_over_A_AME, residual_MeV, residual_pct}

Notes
-----
- The std block has Λ_std ≡ 1 by construction (Lean
  `std_lambda_product_eq_one`), so its log-ratio is zero and it
  drops out of the sum. We keep it in the JSON for transparency.
- For the T = 0 cases (⁴He, ¹²C, ⁴⁰Ca) the alt-block
  log-magnitude equals the sym-block log-magnitude (Lean
  `t_zero_alt_sym_magnitude`), so B/A simplifies algebraically.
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
import mpmath  # display-only: mpmath.nstr in f-strings (mpf has no float __format__ on mpmath 1.3.0)

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
_sys.path.insert(0, str(_Path(__file__).resolve().parent))
import _path_bridge as _bridge  # noqa: F401,E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

import json
import math  # float64-ok: archimedean-by-design float64 eigenvalue producer
import sys
from datetime import datetime, timezone
from pathlib import Path

# --- Substrate parameter q_0 ---------------------------------------
# Imported from the canonical source so this script tracks updates
# automatically.
HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
from q_parameter import Q as Q0  # noqa: E402

# --- Physical constants --------------------------------------------
from codata_constants import M_E_MEV  # CODATA-2022 full precision
# alpha_EM is NOT CODATA-2022: 137.035999084 is the CODATA-2018 Cs-recoil
# determination, and this line claimed 2022 while carrying it. The value
# is a deliberate determination choice (see experimental_constants), so
# the fix is to read it from there rather than to bump the digits.
from experimental_constants import ALPHA_EM_INV  # noqa: E402

# This producer is float64 BY DESIGN (numpy.linalg eigenvalues, see the header).
# Registry constants arrive as mpf; mixing an mpf with a float64 operand yields
# an mpf that PRINTS 60 digits while carrying 53 bits, which the float64-padding
# ratchet correctly calls fake precision. Convert once, here, so every derived
# quantity is an honest float64.
M_E_MEV = float(M_E_MEV)  # float64-ok: archimedean-by-design float64 producer: archimedean-by-design producer
ALPHA_EM_INV = float(ALPHA_EM_INV)  # float64-ok: archimedean-by-design float64 producer: archimedean-by-design producer

ALPHA_EM = 1.0 / ALPHA_EM_INV
HBARC_MEV_FM = float(_NI.HBAR_C_MEV_FM_CODATA2022)  # float64-ok: archimedean-by-design float64 producer  # ℏc in MeV·fm (CODATA 2022)
R_0_FM = 1.2  # nuclear radius constant: R = r_0 · A^{1/3}

# Hadronic energy unit, E_0 = m_e / (q_0 (q_0 - 1))
E_0_MEV = M_E_MEV / (Q0 * (Q0 - 1.0))

# --- Plancherel weights at q_0 -------------------------------------
# w_sym = 1 / ([2]_q · [3]_q),  w_std = [2]_q / [3]_q,  w_alt = w_sym
TWO_Q = Q0 + 1.0 / Q0
THREE_Q = Q0**2 + 1.0 + 1.0 / Q0**2

W_SYM = 1.0 / (TWO_Q * THREE_Q)
W_STD = TWO_Q / THREE_Q  # weight per copy; multiplicity 2 in regular rep
W_ALT = 1.0 / (TWO_Q * THREE_Q)


# --- Eigenvalue tables (mirrors the Lean spec) ---------------------
def eigenvalue(irrep: str, q: float, ctype: str) -> float:
    """One-crossing eigenvalue for irrep ∈ {sym, std, alt}, ctype ∈ {pp, nn, pn}."""
    if irrep == "sym":
        return {"pp": q, "nn": 1.0 / q, "pn": (q + 1.0 / q) / 2.0}[ctype]
    if irrep == "alt":
        return {"pp": -1.0 / q, "nn": -q, "pn": -(q + 1.0 / q) / 2.0}[ctype]
    if irrep == "std":
        return 1.0  # |det| = 1 per crossing
    raise ValueError(f"unknown irrep: {irrep}")


def lambda_product(irrep: str, q: float, n_pp: int, n_nn: int, n_pn: int) -> float:
    """Eigenvalue product over a typed-crossing chain in irrep λ."""
    return (
        eigenvalue(irrep, q, "pp") ** n_pp
        * eigenvalue(irrep, q, "nn") ** n_nn
        * eigenvalue(irrep, q, "pn") ** n_pn
    )


def crossing_counts_nuclear(Z: int, N: int) -> tuple[int, int, int]:
    """Inter-nucleon crossing counts (n_pp, n_nn, n_pn)."""
    return (Z * (Z - 1) // 2, N * (N - 1) // 2, Z * N)


def crossing_counts_free(Z: int, N: int) -> tuple[int, int, int]:
    """Intra-nucleon (3-quark) crossing counts.

    Assumption (stated in module docstring): identify
        proton  (uud) → 1 same-pair (uu) + 2 mixed (ud) crossings  → (1,0,2)
        neutron (udd) → 1 same-pair (dd) + 2 mixed (ud) crossings  → (0,1,2)
    Free-braid totals scale linearly with nucleon counts.
    """
    return (Z * 1 + N * 0, Z * 0 + N * 1, Z * 2 + N * 2)


# --- AME 2020 binding energies per nucleon (MeV) -------------------
# Source: AME2020 atomic mass evaluation (Wang et al. 2021).
# Total binding / mass number A.
AME_BA = {
    "4He": _NI.AME2020_BA_He4_MEV,
    "12C": _NI.AME2020_BA_C12_MEV,
    "40Ca": _NI.AME2020_BA_Ca40_MEV,
}


# --- Spectral B/A (no surface, no Coulomb) -------------------------
def spectral_b_over_a(Z: int, N: int, q: float = Q0) -> dict:
    A = Z + N
    n_pp, n_nn, n_pn = crossing_counts_nuclear(Z, N)
    n_pp_f, n_nn_f, n_pn_f = crossing_counts_free(Z, N)

    Lambda_nuc = {
        "sym": lambda_product("sym", q, n_pp, n_nn, n_pn),
        "std": lambda_product("std", q, n_pp, n_nn, n_pn),
        "alt": lambda_product("alt", q, n_pp, n_nn, n_pn),
    }
    Lambda_free = {
        "sym": lambda_product("sym", q, n_pp_f, n_nn_f, n_pn_f),
        "std": lambda_product("std", q, n_pp_f, n_nn_f, n_pn_f),
        "alt": lambda_product("alt", q, n_pp_f, n_nn_f, n_pn_f),
    }

    def safe_log_ratio(a: float, b: float) -> float:
        if a == 0.0 or b == 0.0:
            return 0.0
        return math.log(abs(a / b))

    log_ratio = {k: safe_log_ratio(Lambda_free[k], Lambda_nuc[k]) for k in Lambda_nuc}

    # Sum: 1·w_sym·log_sym + 2·w_std·log_std + 1·w_alt·log_alt
    block_sum = (
        W_SYM * log_ratio["sym"]
        + 2.0 * W_STD * log_ratio["std"]
        + W_ALT * log_ratio["alt"]
    )
    b_over_a = (E_0_MEV / A) * block_sum

    return {
        "Z": Z,
        "N": N,
        "A": A,
        "n_pp_nuc": n_pp,
        "n_nn_nuc": n_nn,
        "n_pn_nuc": n_pn,
        "n_pp_free": n_pp_f,
        "n_nn_free": n_nn_f,
        "n_pn_free": n_pn_f,
        "Lambda_nuc": Lambda_nuc,
        "Lambda_free": Lambda_free,
        "log_ratio": log_ratio,
        "B_over_A_spectral_only_MeV": b_over_a,
    }


# --- Coulomb correction (derived) ----------------------------------
def coulomb_b_over_a_mev(Z: int, A: int) -> float:
    """Standard nuclear-physics Coulomb energy per nucleon, in MeV.

    E_C = (3/5) · α · ℏc · Z(Z-1) / R,  R = r_0 · A^{1/3}.

    Returned as a *negative* contribution to B/A (subtractive).
    """
    if Z < 2 or A < 1:
        return 0.0
    R_fm = R_0_FM * A ** (1.0 / 3.0)
    E_C = (3.0 / 5.0) * ALPHA_EM * HBARC_MEV_FM * Z * (Z - 1) / R_fm
    return E_C / A  # MeV per nucleon (positive number; subtract from B/A)


# --- Surface correction (fitted) -----------------------------------
def surface_b_over_a_mev(c_S: float, A: int) -> float:
    """Surface deficit per nucleon: c_S · E_0 · ℓ_2 · A^{-1/3} (positive,
    subtracted from B/A).  c_S is the geometric prefactor from the brane
    boundary that we fit to ⁴He."""
    ell2 = math.log(TWO_Q / 2.0)
    return c_S * E_0_MEV * ell2 * A ** (-1.0 / 3.0)


def fit_c_s_to_4he() -> float:
    """Solve c_S so that the predicted B/A matches AME2020 for ⁴He.

    FITTED INPUT (owner ruling 2026-12-04; bean qou-sdx13): this inverts
    a measured value into a parameter. Not a derivation."""
    Z, N = 2, 2
    A = Z + N
    rec = spectral_b_over_a(Z, N)
    spec = rec["B_over_A_spectral_only_MeV"]
    coulomb = coulomb_b_over_a_mev(Z, A)
    target = AME_BA["4He"]
    # Predicted = spec - surface(c_S) - coulomb  ⇒  surface = spec - coulomb - target
    surface_target = spec - coulomb - target
    ell2 = math.log(TWO_Q / 2.0)
    c_S = surface_target / (E_0_MEV * ell2 * A ** (-1.0 / 3.0))  # measured-inverse: c_S set so B/A(4He) equals AME2020 (bean qou-sdx13)
    return c_S


def predict_b_over_a(Z: int, N: int, c_S: float) -> dict:
    rec = spectral_b_over_a(Z, N)
    A = rec["A"]
    coulomb = coulomb_b_over_a_mev(Z, A)
    surface = surface_b_over_a_mev(c_S, A)
    full = rec["B_over_A_spectral_only_MeV"] - surface - coulomb
    rec["coulomb_correction_MeV"] = coulomb
    rec["surface_correction_MeV"] = surface
    rec["c_S"] = c_S
    rec["B_over_A_predicted_MeV"] = full
    return rec


# --- Build the witness ---------------------------------------------
def _f64_as_repr_strings(obj):
    """Record every float64 as its shortest round-trip decimal STRING.

    A string with <= 17 significant digits claims exactly the precision the
    double carries; a raw JSON float is read by the raw-float64 ratchet as an
    unqualified float64 and an mpf(float) expansion as 60 fake digits.
    """
    if isinstance(obj, float):
        return repr(obj)
    if isinstance(obj, dict):
        return {k: _f64_as_repr_strings(v) for k, v in obj.items()}
    if isinstance(obj, (list, tuple)):
        return [_f64_as_repr_strings(v) for v in obj]
    return obj


def build_witness() -> dict:
    c_S = fit_c_s_to_4he()
    nuclei = [(_lab, *_nuclide(_lab).zn) for _lab in ("4He", "12C", "40Ca")]
    rows = []
    for name, Z, N in nuclei:
        rec = predict_b_over_a(Z, N, c_S)
        ame = AME_BA[name]
        rec["nucleus"] = name
        rec["B_over_A_AME2020_MeV"] = ame
        rec["residual_MeV"] = rec["B_over_A_predicted_MeV"] - ame
        rec["residual_pct"] = 100.0 * rec["residual_MeV"] / ame
        rows.append(rec)

    return {
        "schema_version": "1.0.0",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "generator": "computations/b_over_a_evaluator.py",
        "block": "prop:b-over-a-spectral-decomposition",
        "constants": {
            "q_0": Q0,
            "[2]_q": TWO_Q,
            "[3]_q": THREE_Q,
            "w_sym": W_SYM,
            "w_std_per_copy": W_STD,
            "w_alt": W_ALT,
            "E_0_MeV": E_0_MEV,
            "m_e_MeV": M_E_MEV,
            "alpha_EM": ALPHA_EM,
            "r_0_fm": R_0_FM,
            "hbar_c_MeV_fm": HBARC_MEV_FM,
        },
        "fit": {
            "method": "c_S fit to 4He B/A AME2020 = 7.07391420 MeV",
            "fitted_c_S": c_S,
            "rationale": (
                "Geometric derivation of c_S from non-abelian Stokes "
                "(referenced in prop:confined-knot-binding and "
                "prop:wigner-np-pairing) is not assembled into a "
                "closed formula at this commit. We fit c_S to 4He "
                "and report residuals on 12C and 40Ca."
            ),
        },
        "free_braid_assumption": (
            "Intra-nucleon 3-quark crossings: proton (uud) = (1 pp, 0 nn, "
            "2 pn); neutron (udd) = (0 pp, 1 nn, 2 pn). Free-braid totals "
            "scale linearly with nucleon counts: Lambda_lambda^free = "
            "(Lambda_lambda^proton)^Z · (Lambda_lambda^neutron)^N."
        ),
        "nuclei": rows,
    }


def main() -> int:
    import time
    start_time = time.monotonic()
    witness = build_witness()
    # Wrap legacy payload via WitnessBuilder.wrap_legacy for provenance
    # (engine, scriptFile, commitSha, scriptHash, computedAt, durationMs)
    # per the I14 witness-provenance audit. start_time captured before
    # the heavy compute so durationMs reflects real runtime.
    sys.path.insert(0, str(HERE))
    from witness_base import WitnessBuilder  # noqa: E402
    (_save_silent_witness(WitnessBuilder
        .wrap_legacy("b-over-a", _f64_as_repr_strings(witness),
                     script_path=__file__, engine="python",
                     start_time=start_time)))
    out = HERE / "b-over-a.witness.json"

    # Pretty print summary
    print(f"q_0 = {Q0:.10f}")
    print(f"E_0 = {mpmath.nstr(E_0_MEV, 10)} MeV")
    print(f"w_sym = {W_SYM:.6e},  w_std = {W_STD:.6e},  w_alt = {W_ALT:.6e}")
    print(f"fitted c_S = {mpmath.nstr(witness['fit']['fitted_c_S'], 7)}"
          "  [FITTED INPUT to 4He B/A; rows below inherit it, not predictions]")
    print()
    print(f"  {'nucleus':>8} {'A':>3} {'B/A_pred':>10} "
          f"{'B/A_AME':>10} {'Δ (MeV)':>10} {'Δ %':>8}")
    print("  " + "-" * 56)
    for r in witness["nuclei"]:
        print(
            f"  {r['nucleus']:>8} {r['A']:>3d} "
            f"{mpmath.nstr(r['B_over_A_predicted_MeV'], 8):>10} "
            f"{r['B_over_A_AME2020_MeV']:>10.4f} "
            f"{mpmath.nstr(r['residual_MeV'], 8):>10} "
            f"{mpmath.nstr(r['residual_pct'], 6):>7}%"
        )
    print()
    print(f"Wrote witness: {out.relative_to(HERE.parent.parent)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
