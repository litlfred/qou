import QOU.Transcendental.MathlibExt.TypeThree.Periodic
import QOU.Transcendental.MathlibExt.TypeThree.Defs

/-!
# The modular flow on eigenvectors

If `⟨ω, m X ω⟩ = e^l ⟨ω, X m ω⟩` for all `X` in `M`, every modular flow has `α_t(m) = e^{ilt} m`
(`IsModularFlow.apply_eig`). So a modular flow is determined by the state on the closed span of the eigenvectors.
-/

set_option autoImplicit false

namespace TypeThree

open Complex
open scoped InnerProductSpace
open BostConnes (Joins joins_exp)

variable {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
  {M : VonNeumannAlgebra K} {ω : K} {α : ℝ → Alg M →⋆ₐ[ℂ] Alg M}

/-- **The flow on an eigenvector.** -/
theorem IsModularFlow.apply_eig (h : IsModularFlow M ω α) (hc : Dense {v | ∃ x ∈ M, x ω = v})
    (hs : ∀ x ∈ M, x ω = 0 → x = 0) {m : Alg M} {l : ℝ}
    (hm : Eig M.toStarSubalgebra ω (Real.exp l) (m : K →L[ℂ] K)) (t : ℝ) :
    (α t m : K →L[ℂ] K) = cexp ((l * t : ℝ) * I) • (m : K →L[ℂ] K) := by
  have h1 : ∀ (y : Alg M) (t : ℝ), ⟪ω, ((y * α t m : Alg M) : K →L[ℂ] K) ω⟫_ℂ =
      (Real.exp (-l) : ℝ) * ⟪ω, ((α t m * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ := fun y t => by
    have e1 : α (-t) (α t m) = m := by rw [← h.add, neg_add_cancel, h.zero]
    rw [← h.inv (-t) (y * α t m), ← h.inv (-t) (α t m * y), map_mul, map_mul, e1]
    have e2 : ⟪ω, ((m * α (-t) y : Alg M) : K →L[ℂ] K) ω⟫_ℂ =
        (Real.exp l : ℝ) * ⟪ω, ((α (-t) y * m : Alg M) : K →L[ℂ] K) ω⟫_ℂ := hm.2 _ (α (-t) y).2
    rw [e2, ← mul_assoc, ← ofReal_mul, ← Real.exp_add, neg_add_cancel, Real.exp_zero, ofReal_one, one_mul]
  have h2 : ∀ (y : Alg M) (t : ℝ), ⟪ω, ((α t m * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ =
      cexp ((l * t : ℝ) * I) * ⟪ω, ((m * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ := fun y t => by
    obtain ⟨F, hF⟩ := h.kms m y
    have hE := joins_exp (β := 1) (-l)
    have hJ : Joins 1 (fun t => ⟪ω, ((α t m * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ * cexp ((-l : ℝ) * t * I))
        (fun t => ⟪ω, ((α t m * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ * cexp ((-l : ℝ) * t * I))
        fun z => F z * cexp ((-l : ℝ) * z * I) :=
      { cont := hF.cont.mul hE.cont
        diff := hF.diff.mul hE.diff
        bdd := by
          obtain ⟨C, hC⟩ := hF.bdd
          obtain ⟨D, hD⟩ := hE.bdd
          exact ⟨C * D, fun z hz => by
            rw [norm_mul]
            exact mul_le_mul (hC z hz) (hD z hz) (norm_nonneg _) ((norm_nonneg _).trans (hC z hz))⟩
        bot := fun t => by rw [hF.bot]
        top := fun t => by
          rw [hF.top, hE.top, h1 y t, ofReal_exp, ← ofReal_exp, ← ofReal_exp]
          have : (Real.exp (-l) : ℂ) * (Real.exp (-(-l * 1)) : ℂ) = 1 := by
            rw [← ofReal_mul, ← Real.exp_add]; simp
          linear_combination (⟪ω, ((α t m * y : Alg M) : K →L[ℂ] K) ω⟫_ℂ * cexp ((-l : ℝ) * t * I)) * this }
    have h3 := Joins.const hJ t 0
    simp only [ofReal_zero, mul_zero, zero_mul, Complex.exp_zero, mul_one, h.zero] at h3
    rw [← h3, mul_comm, mul_assoc, ← Complex.exp_add]
    have : ((-l : ℝ) : ℂ) * t * I + ((l * t : ℝ) : ℂ) * I = 0 := by push_cast; ring
    rw [this, Complex.exp_zero, mul_one]
  -- the difference
  set Z : K →L[ℂ] K := (α t m : K →L[ℂ] K) - cexp ((l * t : ℝ) * I) • (m : K →L[ℂ] K) with hZ
  have hZM : Z ∈ M.toStarSubalgebra := sub_mem (α t m).2 (M.toStarSubalgebra.smul_mem m.2 _)
  have h3 : ∀ v, ⟪(star Z) ω, v⟫_ℂ = 0 := fun v => by
    refine congrFun (Continuous.ext_on hc (f := fun v => ⟪(star Z) ω, v⟫_ℂ) (g := fun _ => 0) (by fun_prop)
      continuous_const ?_) v
    rintro _ ⟨y, hy, rfl⟩
    show ⟪(star Z) ω, y ω⟫_ℂ = 0
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left]
    have h4 := h2 ⟨y, hy⟩ t
    show ⟪ω, (α t m : K →L[ℂ] K) (y ω) - cexp ((l * t : ℝ) * I) • (m : K →L[ℂ] K) (y ω)⟫_ℂ = 0
    rw [inner_sub_right, inner_smul_right, sub_eq_zero]
    exact h4
  have h4 : star Z = 0 := hs _ (star_mem hZM) (inner_self_eq_zero.1 (h3 _))
  exact sub_eq_zero.1 (star_eq_zero.1 h4)

end TypeThree
