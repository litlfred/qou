#!/usr/bin/env python3
"""
A=3 magnitude ROUTE 2 — the super-Berezinian even/odd cross-sector mixing.

Question: does the Berezinian off-diagonal cross-term  t = B·D⁻¹·C  (the first
even↔odd sector mixing order) supply the missing A=3 magnitude factor
    r* = μ₃ / c₃ ≈ 1.585
where μ₃ = +0.4708 MeV is the AME residual 3-body moment (additive-residual
simplex, #4320) and c₃ = +0.297 MeV is the single-trace derived Borromean H₉
cluster deficit (#4364)?  Every SINGLE-Markov-trace ingredient (level / geometric
W_λ / edge / exact-order μ̄_A / Vassiliev-weight) is bracketed at c₃ = 0.63·μ₃ —
the missing 1.585× must be genuinely cross-channel (option-e.md).

This probe is the EMPIRICAL COMPANION to the Lean invariant
QOU.QBeta.SuperBerezinianA3Magnitude.crossTerm_magnitude_surjective (sorry-free):
the even-face correction (A − t)/A is a FREE parameter of the off-block, so r*
is reachable but only as a FIT.  We DEMONSTRATE (not fit-to-close):

  (1) record r* and the r* ≈ log₂3 coincidence (already flagged, Vassiliev row);
  (2) show block-diagonal (t=0) gives correction ≡ 1 — no lift (why single-trace
      is bracketed);
  (3) enumerate NATURAL parameter-free readings of ρ = t/A from the substrate
      (ℏ_q, h, h², odd/even sector ratio, ±1, ±2, (1+q)/2−1, …) and show the
      resulting corrections 1−ρ SCATTER — none lands r* without tuning ρ to the
      target value −0.585 (a fit, no natural substrate constant sits there);
  (4) exhibit the fit witness B* that hits r* exactly (the surjectivity map),
      confirming the magnitude is a hidden DOF (Rule 14).

NO value is wired; μ₃/c₃ are never inverted to DERIVE a substrate constant.
free_parameters = 0 in every DERIVED reading; the closure would need the
DM-cubic-derived off-block (qou-jqof), which is open.
"""
from __future__ import annotations

import sys as _c3_sys  # noqa: E402
from pathlib import Path as _C3Path  # noqa: E402
_C3_DIR = str(_C3Path(__file__).resolve().parents[0])  # computations/
if _C3_DIR not in _c3_sys.path:
    _c3_sys.path.insert(0, _C3_DIR)
from a3_cluster_c3 import c3_cluster_mev_str  # noqa: E402  c3 read from its producer's witness

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json

from fractions import Fraction as Fr
from datetime import datetime, timezone
from pathlib import Path

# q0 read BY NAME (bean qou-9ugp, 2026-09-04). This file bound the RETIRED
# self-certified muon pin A as a literal -- superseded 2026-08-22 by the
# CODATA-2022 derivation, so the value was ~46 ppb stale AND could not follow
# the anchor. This stem is not in `ideal_muon`, so `Q_50_DIGIT_STR` resolves to
# the PROTON pin, which the 2026-08-30 owner ruling makes the default.
import sys as _sys_qp  # noqa: E402
from pathlib import Path as _Path_qp  # noqa: E402
for _p_qp in (_Path_qp(__file__).resolve().parent,
              _Path_qp(__file__).resolve().parent / 'substrate',
              _Path_qp(__file__).resolve().parent.parent / 'computations',
              _Path_qp(__file__).resolve().parent.parent / 'computations' / 'substrate'):
    if str(_p_qp) not in _sys_qp.path:
        _sys_qp.path.insert(0, str(_p_qp))
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

# Exact arithmetic throughout (qou-hgm6): every value is a rational number. q0 is the exact
# rational of its 50-digit decimal string; mu3, c3 are 4-digit ledger values; log2(3) enters only
# through exact integer comparisons (3**N against powers of 2).


def _dec(x: Fr, d: int) -> str:
    """Decimal string of a rational, rounded half away from zero to d places (exact)."""
    sign = "-" if x < 0 else ""
    x = abs(x)
    n = (x.numerator * 10 ** d * 2 + x.denominator) // (2 * x.denominator)
    s = str(n).rjust(d + 1, "0")
    return sign + (s[:-d] + "." + s[-d:] if d else s)


def _s(x: Fr) -> str:
    """50-decimal string of a rational (witness serialisation)."""
    return _dec(x, 50)


def _f(x: Fr, d: int = 6) -> str:
    """Fixed-point display of a rational with d decimals (print only)."""
    return _dec(x, d)


_LOG2_3_N = 10 ** 6
_LOG2_3_LO = Fr((3 ** _LOG2_3_N).bit_length() - 1, _LOG2_3_N)   # floor(N log2 3)/N <= log2 3


def log2_3_exceeds(x: Fr) -> bool:
    """Exact test log2(3) > x for a rational x > 0:  3**den > 2**num."""
    return 3 ** x.denominator > 2 ** x.numerator


def within_of_log2_3(x: Fr, eps: Fr) -> bool:
    """Exact test |x - log2 3| < eps (x - eps > 0).

    Decided first from the exact bracket LO <= log2 3 < LO + 1/N; the power test
    (3**den against 2**num) runs only when the bracket straddles an endpoint, since
    for a many-digit rational x its exponents are astronomically large."""
    lo, hi = _LOG2_3_LO, _LOG2_3_LO + Fr(1, _LOG2_3_N)
    if x - eps >= hi or x + eps <= lo:
        return False
    if x - eps < lo and x + eps > hi:
        return True
    return log2_3_exceeds(x - eps) and not log2_3_exceeds(x + eps)


# --- Framework constants (muon-q0 canonical computations/ layer) ---
Q0 = Fr(Q_50_DIGIT_STR)      # proton pin, read by name (computations/ layer)
H = Q0 - 1                       # h = q - 1
HBAR_Q = (Q0 - 1) / Q0           # ℏ_q = (q-1)/q

# --- The A=3 magnitude targets (from the option-e ledger; NOT recomputed here) ---
MU3 = Fr("0.4708")                     # AME residual 3-body moment (additive-residual simplex, #4320)
C3_SINGLE = Fr(c3_cluster_mev_str())                # single-trace derived Borromean H₉ cluster deficit (#4364)
R_STAR = MU3 / C3_SINGLE         # the missing magnitude factor
RHO_NEEDED = 1 - R_STAR        # t/A that a fit would require:  (A−t)/A = r*  ⟺  t/A = 1 − r*


def even_face_correction(rho: Fr) -> Fr:
    """(A − t)/A = 1 − t/A = 1 − rho.  The multiplicative lift the Berezinian
    cross-term supplies to the bar-even (mass/C1) face."""
    return 1 - rho


def main() -> None:
    print(f"q0            = {Q0}")
    print(f"h = q-1       = {_f(H)}")
    print(f"ℏ_q = (q-1)/q = {_f(HBAR_Q)}")
    print(f"μ3 (AME resid, +)  = {MU3}")
    print(f"c3 (single-trace)  = {C3_SINGLE}")
    print(f"r* = μ3/c3         = {_f(R_STAR)}")
    print(f"log2(3)           >= {_f(_LOG2_3_LO)} (exact lower bound, error < 1e-6)   (r* ≈ log2 3: flagged coincidence, Vassiliev row)")
    print(f"ρ_needed = 1 − r*  = {_f(RHO_NEEDED)}   (the t/A a FIT would require — must be NEGATIVE, |ρ|~0.585)")
    print()

    # (2) no mixing => correction ≡ 1 (single-trace bracket)
    corr_nomix = even_face_correction(Fr(0))
    print(f"[no mixing, t=0] correction = {_f(corr_nomix, 4)}  (≡1 → NO lift; every single-trace ingredient sits here)")
    print()

    # (3) natural parameter-free readings of ρ = t/A (0 free parameters each)
    # sector-ratio candidate: the odd/even A=3 sector value ratio, if the mixing
    # amplitude were the geometric coupling of the two diagonal sector scales.
    odd_over_even = C3_SINGLE / MU3   # a scale ratio available with no tuning (= 1/r*)
    candidates = {
        "ℏ_q":              HBAR_Q,
        "-ℏ_q":            -HBAR_Q,
        "h":                H,
        "-h":              -H,
        "h^2":              H * H,
        "-h^2":            -H * H,
        "(1+q)/2 - 1":      (1 + Q0) / 2 - 1,
        "odd/even ratio":   odd_over_even,
        "-odd/even ratio": -odd_over_even,
        "+1":               Fr(1),
        "-1":              Fr(-1),
        "+2":               Fr(2),
        "-2":              Fr(-2),
    }
    print(f"[natural parameter-free readings ρ = t/A]  correction 1−ρ  vs  r* = {_f(R_STAR, 4)}")
    scatter = []
    for name, rho in candidates.items():
        corr = even_face_correction(rho)
        hit = abs(corr - R_STAR) < Fr(2, 100)
        scatter.append({"reading": name, "rho": _s(rho), "correction": _s(corr),
                        "abs_err_vs_rstar": _s(abs(corr - R_STAR)), "lands_rstar": bool(hit)})
        flag = "  <-- lands r*!" if hit else ""
        print(f"   ρ = {name:18s} = {_dec(rho, 5):>9}   ->  correction = {_dec(corr, 5):>9}{flag}")
    n_hit = sum(1 for s in scatter if s["lands_rstar"])
    print(f"   => {n_hit}/{len(candidates)} natural readings land r* within 2%  "
          f"(none = no parameter-free substrate constant sits at ρ = {_f(RHO_NEEDED, 3)})")
    print()

    # (4) the fit witness: surjectivity — pick B to hit r* exactly (Lean crossTerm_magnitude_surjective)
    # Model A = 1, C = 1, D = 1 (any nonzero); B* = A(1−r*)DC⁻¹ = 1 − r* = ρ_needed.
    A, C, D = Fr(1), Fr(1), Fr(1)
    B_fit = A * (1 - R_STAR) * D / C     # the Lean witness B = A(1−r)DC⁻¹
    t_fit = B_fit * (1 / D) * C
    corr_fit = (A - t_fit) / A
    print(f"[surjectivity fit witness] B* = A(1−r*)DC⁻¹ = {_f(B_fit)}")
    print(f"   t* = B*·D⁻¹·C = {_f(t_fit)}   ->  correction = (A−t*)/A = {_f(corr_fit)}  (= r*, exact)")
    print(f"   => magnitude reachable ONLY by pinning B to the target = a FIT (hidden DOF, Rule 14).")
    print()

    verdict = (
        "scope-(a): the Berezinian cross-term does NOT derive r*. Its magnitude "
        "(A−t)/A is a free parameter of the off-block B (Lean crossTerm_magnitude_surjective); "
        "no natural parameter-free substrate reading lands r* — matching it pins B to the "
        "target (a fit). The route is NOT excluded (unlike the bracketed single-trace family it "
        "CAN reach O(1)), but it relocates the wall to deriving B,C from the DM q-cubic (qou-jqof, open). "
        "r* ≈ log2 3 is a flagged coincidence."
    )
    print("VERDICT:", verdict)

    witness = {
        "computation": "a3-magnitude-berezinian-crossterm",
        "scriptFile": "a3_magnitude_berezinian_crossterm_probe.py",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "engine": "exact rational arithmetic (fractions.Fraction; q0 is the exact rational of its 50-digit string; inputs mu3, c3 are 4-digit ledger values)",
        "free_parameters": 0,
        "inputs": {"q0": _s(Q0), "h": _s(H), "hbar_q": _s(HBAR_Q),
                   "mu3_MeV": _s(MU3), "c3_single_trace_MeV": _s(C3_SINGLE),
                   "mu3_source": "additive-residual-simplex #4320",
                   "c3_source": "borromean-H9-magnitude-lift #4364"},
        "results": {
            "r_star": _s(R_STAR),
            "log2_3_lower_bound": _s(_LOG2_3_LO),
            "r_star_is_log2_3_coincidence": within_of_log2_3(R_STAR, Fr(1, 100)),
            "rho_needed_for_fit": _s(RHO_NEEDED),
            "correction_no_mixing": _s(corr_nomix),
            "natural_readings_scatter": scatter,
            "n_natural_readings_landing_rstar": n_hit,
            "fit_witness_B_star": _s(B_fit),
            "fit_witness_correction": _s(corr_fit),
        },
        "verdict": verdict,
        "scope": "(a) scope-limited: magnitude underdetermined (free off-block), not a structural exclusion",
        "lean": "QOU.QBeta.SuperBerezinianA3Magnitude.crossTerm_magnitude_surjective (sorry-free)",
        "wired": False,
        "notes": "μ3/c3 never inverted to derive a substrate constant; DEMONSTRATES the free-parameter "
                 "structure, does not fit-to-close. Closure needs the DM-cubic-derived off-block (qou-jqof).",
    }
    out = Path(__file__).parent / "a3-magnitude-berezinian-crossterm.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added.
    #
    # q0 anchor (bean qou-v6wz sibling): this witness IS q0-dependent -- Q0 is
    # read from the anchor (Q_50_DIGIT_STR), and inputs.q0 / inputs.h /
    # inputs.hbar_q and every results.natural_readings_scatter[*] value move
    # under QOU_Q0_ANCHOR=muon vs =proton (24 substantive fields, ~1e-8 = the
    # mu-p tension). The prior `q0_anchor=False` (= stamp `independent`) was a
    # copy-paste of the wrong stamp block (with a stale `# no q0 in this
    # producer's cone` comment): it declared layer-freedom on a q0-dependent
    # witness, so the q0-anchor-flip audit skipped it (an audit-escape). Resolve
    # the anchor from the manifest instead: this stem is not in `ideal_muon`, so
    # it resolves to the PROTON pin (the 2026-08-30 owner default).
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=None)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)
    print(f"\nwitness -> {out}")


if __name__ == "__main__":
    main()
