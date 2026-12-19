import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Non-trace mass candidates on the kaon and pion clasp words (explore, adopt nothing)

Preregistered in `computations/eightfold_way/PREREGISTRATION_nontrace_meson_masses.md`. Owner tap
"Explore it, adopt nothing": `def:mass-identity` stays the trace, and nothing here is adopted.

The clasp words are `π = β(3,3)`, `K = β(3,5)` with `β(n₁,n₂) = σ₁^{n₁}σ₂^{−n₂}σ₁σ₂⁻¹`. Under
`B₃ → SL₂(ℤ)` their images have trace `τ = 2n₁n₂ + n₁ + n₂ + 3`
(`claspSL2_det_and_trace`), so `τ_π = 27` and `τ_K = 41`. The target is `[3]_q[4]_q`, which is
`12` at `q = 1`.

* **Monodromy trace:** `41 ≠ 12·27` and `41² ≠ 12·27²` (`trace_ratio_ne`).
* **Link determinant:** for `M ∈ SL₂`, `det(I − M) = 2 − tr M` (`det_one_sub`), so the closures
  have determinant `25` and `39`, and `39 ≠ 12·25` (`determinant_ratio_ne`).
* **Dilatation:** a root `λ ≥ 1` of `λ² − τλ + 1 = 0` lies in `(τ − 1, τ]`
  (`dilatation_bounds`), so `λ_K < 41 < 12·26 < 12·λ_π`, and likewise for squares
  (`dilatation_ratio_ne`). Stated over any strict ordered commutative ring; no real numbers.

The Alexander polynomial (`Δ(1) = 1` for both closures) and the Burau determinant (a monomial
`(−t)^{writhe}`, equal to `1` at `t = 1`) are checked exactly in
`computations/probes/meson_nontrace_mass_candidates_probe.py`: both ratios are `1` at `q = 1`.
None of the five candidates gives `[3][4]`. Scope (a); no measured value enters.
-/

namespace QOU.EightfoldWay.NonTraceMesonMassCandidates

open QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit

/-- The pion and kaon monodromy traces are `27` and `41`. -/
theorem clasp_traces :
    (claspSL2 (R := ℤ) 3 3).trace = 27 ∧ (claspSL2 (R := ℤ) 3 5).trace = 41 := by
  refine ⟨?_, ?_⟩
  · rw [(claspSL2_det_and_trace (R := ℤ) 3 3).2]; norm_num
  · rw [(claspSL2_det_and_trace (R := ℤ) 3 5).2]; norm_num

/-- **Monodromy trace:** neither the ratio nor the squared ratio is `12`. -/
theorem trace_ratio_ne : (41 : ℤ) ≠ 12 * 27 ∧ (41 : ℤ) ^ 2 ≠ 12 * 27 ^ 2 := by
  norm_num

/-- For a `2 × 2` matrix of determinant `1`, `det(I − M) = 2 − tr M`. -/
theorem det_one_sub {R : Type*} [CommRing R] (a b c d : R) (h : a * d - b * c = 1) :
    (1 - a) * (1 - d) - (-b) * (-c) = 2 - (a + d) := by
  linear_combination h

/-- **Link determinant:** `|2 − τ|` is `25` and `39`; the ratio is not `12`. -/
theorem determinant_ratio_ne : |(2 : ℤ) - 27| = 25 ∧ |(2 : ℤ) - 41| = 39 ∧ (39 : ℤ) ≠ 12 * 25 := by
  norm_num

/-- A root `λ ≥ 1` of `λ² − τλ + 1 = 0` with `τ ≥ 3` satisfies `τ − 1 < λ ≤ τ`. -/
theorem dilatation_bounds {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (τ l : R) (hτ : 3 ≤ τ) (hl : 1 ≤ l) (h : l ^ 2 - τ * l + 1 = 0) : τ - 1 < l ∧ l ≤ τ := by
  constructor <;> nlinarith

/-- **Dilatation:** with `τ_π = 27` and `τ_K = 41`, `λ_K < 12 λ_π` and `λ_K² < 12 λ_π²`. -/
theorem dilatation_ratio_ne {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (lπ lK : R) (hπ1 : 1 ≤ lπ) (hK1 : 1 ≤ lK)
    (hπ : lπ ^ 2 - 27 * lπ + 1 = 0) (hK : lK ^ 2 - 41 * lK + 1 = 0) :
    lK < 12 * lπ ∧ lK ^ 2 < 12 * lπ ^ 2 := by
  have bπ := dilatation_bounds 27 lπ (by norm_num) hπ1 hπ
  have bK := dilatation_bounds 41 lK (by norm_num) hK1 hK
  constructor <;> nlinarith [bπ.1, bπ.2, bK.1, bK.2]

end QOU.EightfoldWay.NonTraceMesonMassCandidates
