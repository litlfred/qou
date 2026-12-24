import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The corpus Hecke crossing as a two-site exclusion process (ASEP)

Owner, 2026-11-30: *"epxlore the ASEP too"* (epic bean `qou-asep`, audit
`docs/audits/2026-11-30-asep-hecke-exploration.md`, probe
`computations/asep_hecke_probe.py`).

One site has two states, hole `0` and particle `1`. Two sites have index type
`Fin 2 × Fin 2`. `asepSigma q` is the crossing in the basis `00, 01, 10, 11`,
acting on columns. It is `q` on `00` and `11`, and on the one-particle block it is

  `σ e₀₁ = (q − q⁻¹) e₀₁ + q⁻¹ e₁₀`,   `σ e₁₀ = q e₀₁`.

Results, all over any commutative ring `K` (§7c), with `q : Kˣ` and `/` read as `Ring.inverse`:

1. `asepSigma_hecke`: `σ² = (q − q⁻¹)σ + 1`, the corpus Hecke quadratic.
2. `asepSigma_colSum`: each column sums to `q`, so `σ/q` conserves probability.
3. `asepSigma_hop_ratio`: right-hop / left-hop amplitude ratio is `q²`. The
   hop asymmetry is `q²`, not `q` (probe C8 of PR #10495).
4. `markovPartialTrace_scalar_iff`: with per-site weight `diag(1, t)`, the
   partial trace of `σ` over the second site is scalar iff `t = q²`. The
   weight of a particle is forced to equal the hop ratio.
5. `markovPartialTrace_zD`: at `t = q²`, the normalised value is
   `q³/(q²+1) = z_D`, the convention-D Markov parameter.
6. `bernoulli_density_eq`: the forced weight is the Bernoulli density
   `ρ_D = q²/(1+q²) = z_D/q`.
7. `xxz_anisotropy_eq`, `gap_limit_eq`: in the symmetric gauge the rates
   `1, q⁻²` give XXZ anisotropy `Δ = [2]_q/2`, and the infinite-volume
   one-particle gap `(1 + q⁻²) − 2q⁻¹` equals `(1 − q⁻¹)² = ℏ_q²`
   (`gap_limit_eq_hbar_sq`, corpus `ℏ_q = (q − 1)/q`).

Prior art: sufficiency of the weight `(1, q²)` at every level, in the Jimbo-`Ř`
gauge, is `BraidKnotOctonion/TensorMarkovModel.lean` (`trace_markov`). The XXZ
anisotropy is `QOU/Confinement/TLIsXXZChain.lean` (`one_lt_anisotropy`), the chain `BraidKnotOctonion/TemperleyLiebXXZChain.lean`. New here:
the stochastic (ASEP) gauge, the converse in item 4, and the `ℏ_q²` gap.

The braid relation on three sites, the forced weights for `m` states and the blocking
measure are proved in `HeckeASEPMultiState`. The Markov property on `H_3, H_4`, the
`N`-independence of the gap, self-duality and the type-B boundary relation are exact
sympy checks in the probe (A1–A10). They are not restated here.
-/

namespace QOU.BraidsAndKnots.HeckeASEP

open Matrix BigOperators

variable {K : Type*} [CommRing K]

/-- The corpus Hecke crossing on two exclusion sites, basis `00, 01, 10, 11`. -/
def asepSigma (q : Kˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K :=
  Matrix.of fun i j =>
    if i = j ∧ i.1 = i.2 then (q : K)
    else if i = (0, 1) ∧ j = (0, 1) then (q : K) - ((q⁻¹ : Kˣ) : K)
    else if i = (1, 0) ∧ j = (0, 1) then ((q⁻¹ : Kˣ) : K)
    else if i = (0, 1) ∧ j = (1, 0) then (q : K)
    else 0

/-- **Hecke quadratic.** `σ² = (q − q⁻¹)σ + 1` for the two-site ASEP crossing. -/
theorem asepSigma_hecke (q : Kˣ) :
    asepSigma q * asepSigma q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • asepSigma q + 1 := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [asepSigma, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination Units.mul_inv q

/-- **Stochastic normalisation.** Every column of `σ` sums to `q`, so `σ / q` is a
probability-conserving one-step update. -/
theorem asepSigma_colSum (q : Kˣ) (j : Fin 2 × Fin 2) :
    ∑ i, asepSigma q i j = (q : K) := by
  obtain ⟨c, d⟩ := j
  fin_cases c <;> fin_cases d <;>
    simp [asepSigma, Fintype.sum_prod_type, Fin.sum_univ_two]

/-- **Hop ratio `q²`.** The amplitude of `10 → 01` is `q²` times that of `01 → 10`. -/
theorem asepSigma_hop_ratio (q : Kˣ) :
    asepSigma q (0, 1) (1, 0) = (q : K) ^ 2 * asepSigma q (1, 0) (0, 1) := by
  simp [asepSigma]
  linear_combination (-(q : K)) * Units.mul_inv q

/-- Per-site weight `diag(1, t)`: a particle carries weight `t`. -/
def siteWeight (t : K) (c : Fin 2) : K := if c = 0 then 1 else t

/-- Partial trace over the second site with weight `siteWeight t`. -/
def markovPartialTrace (t : K) (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) K) :
    Matrix (Fin 2) (Fin 2) K :=
  Matrix.of fun a b => ∑ c, M (a, c) (b, c) * siteWeight t c

lemma markovPartialTrace_asepSigma (q : Kˣ) (t : K) :
    markovPartialTrace t (asepSigma q) =
      !![(q : K) + ((q : K) - ((q⁻¹ : Kˣ) : K)) * t, 0; 0, (q : K) * t] := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [markovPartialTrace, asepSigma, siteWeight, Fin.sum_univ_two]

/-- **The Markov property forces the particle weight to equal the hop ratio.**
The partial trace of the crossing is a scalar matrix iff `t = q²`. -/
theorem markovPartialTrace_scalar_iff (q : Kˣ) (t : K) :
    (∃ s : K, markovPartialTrace t (asepSigma q) = s • (1 : Matrix (Fin 2) (Fin 2) K)) ↔
      t = (q : K) ^ 2 := by
  rw [markovPartialTrace_asepSigma]
  have hqq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
  constructor
  · rintro ⟨s, hs⟩
    have h00 := congrFun (congrFun hs 0) 0
    have h11 := congrFun (congrFun hs 1) 1
    simp at h00 h11
    have : (q : K) + ((q : K) - ((q⁻¹ : Kˣ) : K)) * t = (q : K) * t := by rw [h00, h11]
    linear_combination (-(q : K)) * this - t * hqq
  · rintro rfl
    refine ⟨(q : K) * (q : K) ^ 2, ?_⟩
    ext a b
    fin_cases a <;> fin_cases b <;> simp <;>
      first | ring1 | linear_combination (-(q : K)) * hqq

/-- **Convention D.** At the forced weight `t = q²`, the normalised partial trace
`(q·t)/(1 + t)` equals `z_D = q³/(q²+1)` (`/` is `Ring.inverse`). -/
theorem markovPartialTrace_zD (q : Kˣ) :
    markovPartialTrace ((q : K) ^ 2) (asepSigma q) 1 1 * Ring.inverse (1 + (q : K) ^ 2) =
      (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) := by
  rw [markovPartialTrace_asepSigma]
  simp
  rw [add_comm (1 : K)]
  ring

/-- **Bernoulli density.** The forced weight, normalised, is `ρ_D = q²/(1+q²) = z_D/q`. -/
theorem bernoulli_density_eq (q : Kˣ) :
    (q : K) ^ 2 * Ring.inverse (1 + (q : K) ^ 2) =
      ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)) * ((q⁻¹ : Kˣ) : K) := by
  rw [add_comm (1 : K)]
  linear_combination (-((q : K) ^ 2 * Ring.inverse ((q : K) ^ 2 + 1))) * Units.mul_inv q

/-- **XXZ anisotropy.** Rates `p = 1`, `r = q⁻²` give `Δ = (p + r)/(2√(pr)) = [2]_q / 2`,
written with `√(pr) = q⁻¹` and `/` as `Ring.inverse`. -/
theorem xxz_anisotropy_eq (q : Kˣ) :
    (1 + ((q⁻¹ : Kˣ) : K) ^ 2) * Ring.inverse (2 * ((q⁻¹ : Kˣ) : K)) =
      ((q : K) + ((q⁻¹ : Kˣ) : K)) * Ring.inverse 2 := by
  rw [Ring.mul_inverse_rev' (Commute.all _ _), Ring.inverse_unit, inv_inv]
  linear_combination (Ring.inverse (2 : K) * ((q⁻¹ : Kˣ) : K)) * Units.mul_inv q

/-- **Infinite-volume one-particle gap.** `(1 + q⁻²) − 2q⁻¹ = (1 − q⁻¹)²`. -/
theorem gap_limit_eq (q : Kˣ) :
    (1 + ((q⁻¹ : Kˣ) : K) ^ 2) - 2 * ((q⁻¹ : Kˣ) : K) = (1 - ((q⁻¹ : Kˣ) : K)) ^ 2 := by
  ring

/-- **The gap is `ℏ_q²`.** With the corpus `ℏ_q = (q − 1)/q`, the infinite-volume
one-particle gap `(√p − √r)² = (1 − q⁻¹)²` of the stochastic crossing is `ℏ_q²`. -/
theorem gap_limit_eq_hbar_sq (q : Kˣ) :
    (1 + ((q⁻¹ : Kˣ) : K) ^ 2) - 2 * ((q⁻¹ : Kˣ) : K) = (((q : K) - 1) * ((q⁻¹ : Kˣ) : K)) ^ 2 := by
  linear_combination (2 * ((q⁻¹ : Kˣ) : K) - (q : K) * ((q⁻¹ : Kˣ) : K) - 1) * Units.mul_inv q

end QOU.BraidsAndKnots.HeckeASEP
