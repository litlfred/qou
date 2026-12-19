import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

/-!
# `SU3ModularWeights`: the weight ratio `q²` as a theorem (bean `qou-7l5v`)

Hypotheses (not the ratio): (H1) modularity `h (a b) = h (b σ a)`; (H2) Schur form
`h (u_ij S(u_kl)) = δ_il δ_jk w_j`; antipode `Σ_k S(u_ik) u_ki = 1`; and the modular weight of
`S(u_ik)`, `σ (S u_ik) = q^{2(2-i-k)} S u_ik` (indices `0,1,2`; the `q`-minor computation of the
Peter–Weyl thread, audit `2026-12-13-qpw-haar-sigma-derivation.md`).  Conclusion:
`w_i = q^{2i} / (q⁴ + q² + 1)` up to the normalisation `(q⁴+q²+1) w_i = q^{2i}`, so
`w_{i+1} = q² w_i`.  Over a commutative ring, no division.  No measured value enters.
-/

namespace QOU.AlgebraicSubstrate.OqSU3

class SU3ModularWeights (K : Type*) [CommRing K] (q : Kˣ)
    (A : Type*) [Ring A] [Algebra K A]
    (h : A →ₗ[K] K) (u : Fin 3 → Fin 3 → A) (S : A → A) (σ : A →ₗ[K] A) where
  w : Fin 3 → K
  modular : ∀ a b : A, h (a * b) = h (b * σ a)
  schur : ∀ i j k l : Fin 3, h (u i j * S (u k l)) = if i = l ∧ j = k then w j else 0
  antipode_left : ∀ i : Fin 3, ∑ k, S (u i k) * u k i = 1
  h_one : h 1 = 1
  sigma_S : ∀ i k : Fin 3, σ (S (u i k)) =
    (((q ^ (2 * (2 - (i : ℤ) - (k : ℤ))) : Kˣ) : K)) • S (u i k)

variable {K : Type*} [CommRing K] {q : Kˣ} {A : Type*} [Ring A] [Algebra K A]
  {h : A →ₗ[K] K} {u : Fin 3 → Fin 3 → A} {S : A → A} {σ : A →ₗ[K] A}

/-- Normalisation: `w_i · Σ_k q^{2(2-i-k)} = 1`. -/
theorem SU3ModularWeights.norm [c : SU3ModularWeights K q A h u S σ] (i : Fin 3) :
    c.w i * ∑ k : Fin 3, (((q ^ (2 * (2 - (i : ℤ) - (k : ℤ))) : Kˣ) : K)) = 1 := by
  have h1 : h (∑ k, S (u i k) * u k i) = 1 := by rw [c.antipode_left i, c.h_one]
  rw [map_sum] at h1
  have h2 : ∀ k : Fin 3, h (S (u i k) * u k i) =
      (((q ^ (2 * (2 - (i : ℤ) - (k : ℤ))) : Kˣ) : K)) * c.w i := by
    intro k
    rw [c.modular, c.sigma_S, mul_smul_comm, map_smul, c.schur]
    simp [mul_comm]
  simp only [h2] at h1
  rw [← h1, Finset.mul_sum, Finset.sum_congr rfl]
  intro k _; ring


/-- Explicit normalisations (`qi = q⁻¹`). -/
theorem SU3ModularWeights.norm_vals [c : SU3ModularWeights K q A h u S σ] :
    c.w 0 * ((q : K) ^ 4 + (q : K) ^ 2 + 1) = 1 ∧
    c.w 1 * ((q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2) = 1 ∧
    c.w 2 * (1 + ((q⁻¹ : Kˣ) : K) ^ 2 + ((q⁻¹ : Kˣ) : K) ^ 4) = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · have := c.norm 0
    simpa [Fin.sum_univ_three, zpow_ofNat, zpow_neg] using this
  · have := c.norm 1
    simpa [Fin.sum_univ_three, zpow_ofNat, zpow_neg] using this
  · have := c.norm 2
    simpa [Fin.sum_univ_three, zpow_ofNat, zpow_neg] using this

/-- The ratio is a theorem: `w₁ = q² w₀` and `w₂ = q² w₁`. -/
theorem SU3ModularWeights.ratio [c : SU3ModularWeights K q A h u S σ] :
    c.w 1 = (q : K) ^ 2 * c.w 0 ∧ c.w 2 = (q : K) ^ 2 * c.w 1 := by
  obtain ⟨n0, n1, n2⟩ := c.norm_vals
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := by simp
  have e : c.w 1 * ((q : K) ^ 4 + (q : K) ^ 2 + 1) = (q : K) ^ 2 := by
    linear_combination (q : K) ^ 2 * n1 - c.w 1 * ((q : K) * ((q⁻¹ : Kˣ) : K) + 1) * hq
  have e2 : c.w 2 * ((q : K) ^ 4 + (q : K) ^ 2 + 1) = (q : K) ^ 4 := by
    linear_combination (q : K) ^ 4 * n2 - c.w 2 * ((q : K) * ((q⁻¹ : Kˣ) : K) + 1) *
      ((q : K) ^ 2 + (q : K) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 2 + 1) * hq
  have r1 : c.w 1 = (q : K) ^ 2 * c.w 0 := by
    linear_combination (-c.w 1) * n0 + c.w 0 * e
  have r2 : c.w 2 = (q : K) ^ 4 * c.w 0 := by
    linear_combination (-c.w 2) * n0 + c.w 0 * e2
  refine ⟨r1, ?_⟩
  rw [r2, r1]; ring

end QOU.AlgebraicSubstrate.OqSU3
#print axioms QOU.AlgebraicSubstrate.OqSU3.SU3ModularWeights.ratio
