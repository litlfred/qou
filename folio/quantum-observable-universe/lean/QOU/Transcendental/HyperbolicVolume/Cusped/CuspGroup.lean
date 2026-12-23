import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHDmPrime
import QOU.Transcendental.HyperbolicVolume.Generators

/-!
# The group of a cusp is commutative

Let `Γ` act freely on `H³` through `SL₂(ℂ)`, with a system of cusps. The elements of `Γ` that fix a cusp
commute with each other (`CuspSystem.commute_of_fix`).

**Why.** Move the cusp to `∞`. An element of `SL₂(ℂ)` that fixes `∞` and the horoballs there acts as
`(z, t) ↦ (a² z + b, t)` with `|a| = 1`. If `a² ≠ 1` it fixes a vertical line, so it is the identity. If
`a² = 1` it is a translation (`exists_eq_transH`).
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics ComplexConjugate

/-- An element that keeps the horoballs at `∞`, and is the identity if it has a fixed point, is a
translation. -/
theorem exists_eq_transH {g : SL2} (hg : hermAct (ent g) (liftB none) = liftB none)
    (hf : ∀ p, smulH g p = p → ∀ q, smulH g q = q) : ∃ b : ℂ, ∀ p, smulH g p = transH b p := by
  have h1 : (hermAct (ent g) (liftB none)).2.2 = 0 := by rw [hg]; rfl
  have h0 : (hermAct (ent g) (liftB none)).1 = 1 := by rw [hg]; rfl
  have h10 : e10 (ent g) = 0 := by
    have := congrArg (fun x : ℝ => (x : ℂ)) h1
    simp only [hermAct, re_A11] at this
    simpa [A11, liftB] using this
  have h00 : ‖e00 (ent g)‖ = 1 := by
    have := congrArg (fun x : ℝ => (x : ℂ)) h0
    simp only [hermAct, re_A00] at this
    have h2 : e00 (ent g) * conj (e00 (ent g)) = 1 := by simpa [A00, liftB] using this
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq] at h2
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by exact_mod_cast h2)
  have hne : e00 (ent g) ≠ 0 := fun h => by simp [h] at h00
  set a := e00 (ent g)
  set c := e01 (ent g) * a⁻¹
  have key : ∀ p, smulH g p = ⟨a ^ 2 * (p.z + c), p.t, p.pos⟩ := fun p => by
    rw [factor_upper g h10 hne, smulH_mul, smulH_Tm, smulH_Dm']
    refine H3.ext rfl ?_
    show ‖a‖ ^ 2 * p.t = p.t
    rw [h00, one_pow, one_mul]
  by_cases ha : a ^ 2 = 1
  · exact ⟨c, fun p => by rw [key, ha]; exact H3.ext (one_mul _) rfl⟩
  · have hd : 1 - a ^ 2 ≠ 0 := sub_ne_zero.2 (Ne.symm ha)
    refine ⟨0, fun p => (hf ⟨a ^ 2 * c / (1 - a ^ 2), 1, one_pos⟩ ?_ p).trans
      (H3.ext (add_zero _).symm rfl)⟩
    rw [key]
    refine H3.ext ?_ rfl
    show a ^ 2 * (a ^ 2 * c / (1 - a ^ 2) + c) = a ^ 2 * c / (1 - a ^ 2)
    field_simp
    ring

/-- `SL₂(ℂ)` moves `∞` to every ideal point. -/
theorem exists_smulB_none (b : Option ℂ) : ∃ g : SL2, smulB g none = b := by
  cases b with
  | none => exact ⟨1, smulB_one _⟩
  | some z =>
    refine ⟨mkSL z (-1) 1 0 (by ring), ?_⟩
    rw [smulB_none, ent_mkSL, e10_ofE, e00_ofE, if_neg one_ne_zero, div_one]

variable {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
  {pt : S → Option ℂ} {κ : S → ℝ}

/-- **The group of a cusp is commutative.** -/
theorem CuspSystem.commute_of_fix (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {c : S} {γ γ' : Γ} (hγ : γ • c = c)
    (hγ' : γ' • c = c) : γ * γ' = γ' * γ := by
  obtain ⟨g, hg⟩ := exists_smulB_none (pt c)
  obtain ⟨r, hr, e⟩ := liftB_smulB g none
  rw [hg] at e
  -- conjugates of the elements that fix the cusp are translations
  have key : ∀ γ : Γ, γ • c = c → ∃ b : ℂ, ∀ p, γ • smulH g p = smulH g (transH b p) := fun γ hγ => by
    have h1 : hermAct (ent (φ γ)) (liftB (pt c)) = liftB (pt c) := by
      have := h.equi γ c
      rw [hγ, cuspVec, hermAct_smul] at this
      exact (smul_right_injective _ (h.pos c).ne' this).symm
    have h2 : hermAct (ent (g⁻¹ * φ γ * g)) (liftB none) = liftB none := by
      have h3 : hermAct (ent (φ γ)) (hermAct (ent g) (liftB none)) = hermAct (ent g) (liftB none) := by
        rw [e, hermAct_smul] at h1
        exact smul_right_injective _ hr.ne' h1
      rw [ent_mul, ent_mul, hermAct_mul, hermAct_mul, h3, hermAct_inv_mul]
    have h4 : ∀ p, smulH g (smulH (g⁻¹ * φ γ * g) p) = γ • smulH g p := fun p => by
      rw [← smulH_mul, ← h.act, ← smulH_mul, mul_assoc, mul_inv_cancel_left]
    obtain ⟨b, hb⟩ := exists_eq_transH h2 fun p hp q => by
      have h5 : γ = 1 := hfree γ (smulH g p) (by rw [← h4, hp])
      have h6 := (h4 q).trans (show γ • smulH g q = smulH g q by rw [h5, one_smul])
      have h8 : ∀ x, smulH g⁻¹ (smulH g x) = x := fun x => by
        rw [← smulH_mul, inv_mul_cancel, smulH_one]
      have h7 := congrArg (smulH g⁻¹) h6
      rwa [h8, h8] at h7
    exact ⟨b, fun p => by rw [← h4, hb]⟩
  obtain ⟨b, hb⟩ := key γ hγ
  obtain ⟨b', hb'⟩ := key γ' hγ'
  refine inv_mul_eq_one.1 (hfree _ (smulH g basePt) ?_) |>.symm
  rw [mul_smul, mul_smul, hb', hb, inv_smul_eq_iff, mul_smul, hb, hb']
  exact congrArg _ (H3.ext (add_right_comm _ _ _) rfl)

end QOU.HyperbolicVolume
