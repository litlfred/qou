/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SelfDualityWronskian

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `exists_duality_matrix`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `exists_duality_matrix`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference Module.End

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {n : ℕ}

/-- Proposition 3.1 for any ring of functions of `t` in which the denominators are units. -/
theorem exists_duality_matrix {R K : Type} [CommRing R] [CommRing K] [Algebra R K]
    (σ : K ≃ₐ[R] K) {q : Rˣ} {t : K} (hσ : σ t = q • t) {α : Fin (n + 1) → R} {β : Fin n → R}
    (ht : IsUnit t) (h1 : ∀ k : ℤ, IsUnit (1 - algebraMap R K ↑(q ^ k) * t))
    (hl : ∀ k : ℤ, IsUnit (algebraMap R K (∏ j, β j)
      - t * algebraMap R K (↑(q ^ k) * ∏ i, α i)))
    (hα : ∀ i, IsUnit (α i - 1)) (hβ : ∀ i, IsUnit (β i - 1)) (hαβ : ∀ i j, IsUnit (α i - β j))
    (hαβ' : ∀ i j, IsUnit (α i - q * β j)) :
    ∃ Q Q' : Fin (n + 1) → Fin (n + 1) → K,
      (∀ i j, ∑ k, Q i k * Q' k j = if i = j then 1 else 0) ∧
      (∀ i j, ∑ k, Q' i k * Q k j = if i = j then 1 else 0) ∧
      (∀ i j, ∑ k, companionRow (hypCoeff t α β q) k i * σ (Q k j)
        = ∑ k, Q i k * companionRow (hypCoeff (q • t) α β q⁻¹) k j) ∧
      ∀ (z τ : ℂ) (p : Param n), 0 < τ.im → RegularStrip z p τ → PrefactorRegular z p τ →
        ∀ ψ : K →+* ℂ, ψ (algebraMap R K q) = e τ → (∀ i, ψ (algebraMap R K (α i)) = a p i) →
        (∀ i, ψ (algebraMap R K (β i)) = e (p.2 i)) → ψ t = e z → ∀ i j,
        ∑ k, entry (wronskCont z p τ) k i * ∑ l, ψ (Q k l) *
          (entry (lowerWronsk z p (-τ)) l j * dualitySign ℂ j) = if i = j then 1 else 0 := by
  have hσ' : σ.symm t = q⁻¹ • t := by
    rw [AlgEquiv.symm_apply_eq, Units.smul_def, map_smul, hσ, Units.smul_def, smul_smul,
      Units.inv_mul, one_smul]
  obtain ⟨S, S', hS1, hS2, hS3, hS4⟩ := exists_selfDuality.{0} σ.symm q⁻¹ t hσ' α β ht
    (by simpa using h1 0) hα hαβ (fun i j => by simpa using hαβ' i j) (fun k => by
      have := hl (-k)
      rwa [zpow_neg, ← inv_zpow] at this)
  have hσc : ∀ (r : Rˣ) (s : K) l, σ (hypCoeff s α β r l) = hypCoeff (σ s) α β r l :=
    fun r s l => by simp only [hypCoeff, eqCoeff, map_sub, map_mul, σ.commutes]
  have u1 : IsUnit (hypCoeff t α β q⁻¹ (n + 1)) := by
    have := isUnit_lead (n := n) hl n 0
    rw [hypCoeff, eqCoeff, coeff_num, coeff_den]; simpa using this
  have u2 : IsUnit (hypCoeff (q⁻¹ • t) α β q (n + 1)) := by
    have := isUnit_lead (n := n) hl (-n) (-1)
    rw [hypCoeff, eqCoeff, coeff_num, coeff_den,
      show (q⁻¹ • t : K) = algebraMap R K ↑q⁻¹ * t from Algebra.smul_def _ _]
    convert this using 2
    · rw [zpow_neg, zpow_natCast, inv_pow]
    · simp only [map_mul, zpow_neg_one]; ring
  have hqt : σ (q⁻¹ • t) = t := by rw [← hσ', AlgEquiv.apply_symm_apply]
  have hS5 : ∀ i j, ∑ k, companionRow (hypCoeff (q • t) α β q⁻¹) k i * S k j
      = ∑ k, σ (S i k) * companionRow (hypCoeff t α β q) k j := fun i j => by
    have h2 := congrArg σ (hS3 i j)
    simp only [map_sum, map_mul, AlgEquiv.apply_symm_apply] at h2
    have e1 : ∀ {c : ℕ → K} (_ : IsUnit (c (n + 1))) i j, σ (companionRow (n := n) c i j)
        = companionRow (fun k => σ (c k)) i j := fun hc i j =>
      map_companionRow (σ : K →+* K) hc i j
    simp only [inv_inv, e1 u1, e1 u2, hσc, hqt, hσ] at h2
    exact h2
  have hmov : MovesSolutions σ q t α β S := by
    intro N _ _ _ _ φ hφ y hy i
    have := hS4 N φ (fun k x => by rw [AlgEquiv.symm_symm]; exact hφ k x) y hy i
    simpa only [inv_inv] using this
  -- the constant
  have hA : IsUnit (∏ i, (1 - α i)) := IsUnit.prod_univ_iff.2 fun i => by
    simpa using (hα i).neg
  have hB : IsUnit (∏ i, (1 - β i)) := IsUnit.prod_univ_iff.2 fun i => by
    simpa using (hβ i).neg
  obtain ⟨uA, huA⟩ := hA
  obtain ⟨uB, huB⟩ := hB
  set κ : Rˣ := uB * uA⁻¹ with hκ
  have hκ' : algebraMap R K κ * algebraMap R K ↑κ⁻¹ = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  refine ⟨fun i j => algebraMap R K κ * S j i, fun i j => algebraMap R K ↑κ⁻¹ * S' j i,
    fun i j => ?_, fun i j => ?_, fun i j => ?_, ?_⟩
  · simp only [eq_comm (a := i)]
    rw [← hS2 j i]
    exact sum_congr rfl fun k _ => by linear_combination (S k i * S' j k) * hκ'
  · simp only [eq_comm (a := i)]
    rw [← hS1 j i]
    exact sum_congr rfl fun k _ => by linear_combination (S j k * S' k i) * hκ'
  · have := hS5 j i
    simp only [map_mul, σ.commutes]
    calc _ = algebraMap R K κ * ∑ k, σ (S j k) * companionRow (hypCoeff t α β q) k i := by
          rw [mul_sum]; exact sum_congr rfl fun k _ => by ring
      _ = _ := by rw [← this, mul_sum]; exact sum_congr rfl fun k _ => by ring
  · intro z τ p hτ hr hE ψ hq hα' hβ' hψt i j
    have h2 := selfDuality_wronskian σ hτ hr hE hσ hmov hS5 ht h1 hl
      (ρ := ψ.comp (algebraMap R K)) (ψ := ψ) (fun _ => rfl) hq hα' hβ' hψt j i
    have eA : ∏ m, (1 - (ψ.comp (algebraMap R K)) (α m)) = ψ (algebraMap R K uA) := by
      rw [huA, map_prod, map_prod]
      exact prod_congr rfl fun m _ => by simp
    have eB : ∏ m, (1 - (ψ.comp (algebraMap R K)) (β m)) = ψ (algebraMap R K uB) := by
      rw [huB, map_prod, map_prod]
      exact prod_congr rfl fun m _ => by simp
    rw [eA, eB] at h2
    have h3 : ψ (algebraMap R K ↑uA⁻¹) * ψ (algebraMap R K uA) = 1 := by
      rw [← map_mul, ← map_mul, Units.inv_mul, map_one, map_one]
    calc _ = dualitySign ℂ j * ψ (algebraMap R K ↑uA⁻¹) * (ψ (algebraMap R K uB) *
          ∑ l, entry (lowerWronsk z p (-τ)) l j *
            ∑ k, ψ (S l k) * entry (wronskCont z p τ) k i) := by
          simp only [mul_sum]
          rw [sum_comm]
          refine sum_congr rfl fun l _ => sum_congr rfl fun k _ => ?_
          rw [hκ, Units.val_mul, map_mul, map_mul, map_mul]
          ring
      _ = _ := by
          rw [h2]
          simp only [eq_comm (a := j)]
          split_ifs
          · linear_combination (dualitySign ℂ j * dualitySign ℂ j) * h3 + dualitySign_mul (R := ℂ) j
          · ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
