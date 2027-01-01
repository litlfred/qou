import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.CyclicStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.FiniteVertex.EqOneOfUpper

/-!
# Only the identity fixes two ideal points of one orbit

Archimedean step: T3 eq_one_of_fixes_orbit
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **Only the identity fixes two different ideal points of the same orbit.** The ideal points are `u` and `δ u`, for a group that acts freely with a
fundamental domain. A loxodromic element fixes two ideal points, but these are in different orbits: an element that maps one to the other would exchange
them, and then it would have a fixed point. -/
theorem eq_one_of_fixes_orbit {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {u v : Fin 2 → ℂ} (huv : br u v ≠ 0) {δ γ : Γ} (hδ : act (δ : SL2C) u = v)
    {c c' : ℂ} (hc : act (γ : SL2C) u = c • u) (hc' : act (γ : SL2C) v = c' • v) : γ = 1 := by
  have hu : u ≠ 0 := fun e => huv (by simp [e, br])
  have hv : v ≠ 0 := fun e => huv (by simp [e, br])
  -- the eigenvalues
  have hdet : ∀ {g : Γ} {a b : ℂ}, act (g : SL2C) u = a • u → act (g : SL2C) v = b • v → a * b = 1 := fun {g a b} ha hb => by
    have h1 := br_act (g : SL2C) u v
    rw [ha, hb, br_smul_left, br_smul_right, ← mul_assoc] at h1
    exact mul_right_cancel₀ huv (h1.trans (one_mul _).symm)
  have hcomb : ∀ w : Fin 2 → ℂ, w = (br w v / br u v) • u + (br u w / br u v) • v := fun w => by
    funext i
    show w i = br w v / br u v * u i + br u w / br u v * v i
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff huv]
    revert i
    rw [Fin.forall_fin_two]
    constructor <;> simp only [br] <;> ring
  have hadd : ∀ (g : SL2C) (x y : Fin 2 → ℂ), act g (x + y) = act g x + act g y := fun g x y => by
    funext i; simp only [act, Pi.add_apply]; ring
  have hsame : ∀ {g : Γ} {a : ℂ}, act (g : SL2C) u = a • u → act (g : SL2C) v = a • v → g = 1 := fun {g a} ha hb => by
    have hall : ∀ w, act (g : SL2C) w = a • w := fun w => by
      rw [hcomb w, hadd, act_smul, act_smul, ha, hb, smul_add, smul_comm a, smul_comm a]
    have e0 := hall ![1, 0]
    have e1 := hall ![0, 1]
    have m00 := congrFun e0 0
    have m10 := congrFun e0 1
    have m01 := congrFun e1 0
    simp [act] at m00 m10 m01
    refine eq_one_of_upper hfree _ m10 ?_ (z := 0) (by rw [m01]; ring)
    have h2 := congrArg Complex.normSq (hdet ha hb)
    rw [map_mul, map_one, ← m00] at h2
    nlinarith [Complex.normSq_nonneg ((g : SL2C) 0 0)]
  have hrow : ∀ {g : Γ} {a : ℂ}, act (g : SL2C) u = a • u → a ≠ 0 ∧ rowAct ![u 1, -u 0] (g : SL2C) = a⁻¹ • ![u 1, -u 0] := fun {g a} ha => by
    have d := sl_det (g : SL2C)
    have a0 := congrFun ha 0
    have a1 := congrFun ha 1
    simp only [act, Pi.smul_apply, smul_eq_mul] at a0 a1
    have h0 : a ≠ 0 := fun e => hu (by
      rw [e, zero_mul] at a0 a1
      funext i
      fin_cases i
      · show u 0 = 0; linear_combination (-(u 0)) * d + (g : SL2C) 1 1 * a0 - (g : SL2C) 0 1 * a1
      · show u 1 = 0; linear_combination (-(u 1)) * d + (g : SL2C) 0 0 * a1 - (g : SL2C) 1 0 * a0)
    refine ⟨h0, funext fun i => ?_⟩
    fin_cases i
    · show u 1 * (g : SL2C) 0 0 + -u 0 * (g : SL2C) 1 0 = a⁻¹ * u 1
      rw [eq_inv_mul_iff_mul_eq₀ h0]
      linear_combination (u 1) * d + (g : SL2C) 1 0 * a0 - (g : SL2C) 0 0 * a1
    · show u 1 * (g : SL2C) 0 1 + -u 0 * (g : SL2C) 1 1 = a⁻¹ * -u 0
      rw [eq_inv_mul_iff_mul_eq₀ h0]
      linear_combination (-(u 0)) * d + (g : SL2C) 1 1 * a0 - (g : SL2C) 0 1 * a1
  have hx : (![u 1, -u 0] : Fin 2 → ℂ) ≠ 0 := fun e => hu (by
    funext i
    fin_cases i
    · exact neg_eq_zero.1 (congrFun e 1)
    · exact congrFun e 0)
  have hcanc : ∀ (g : Γ) w, act ((g⁻¹ : Γ) : SL2C) (act (g : SL2C) w) = w := fun g w => by
    rw [← act_mul, ← Subgroup.coe_mul, inv_mul_cancel, Subgroup.coe_one, act_one]
  have hinj : ∀ (g : Γ) {x y}, act (g : SL2C) x = act (g : SL2C) y → x = y := fun g x y e => by rw [← hcanc g x, e, hcanc]
  -- an element that fixes `v` gives an element that fixes `u`
  have hconj : ∀ {g : Γ} {b : ℂ}, act (g : SL2C) v = b • v → act ((δ⁻¹ * g * δ : Γ) : SL2C) u = b • u := fun {g b} hb => by
    rw [Subgroup.coe_mul, Subgroup.coe_mul, act_mul, act_mul, hδ, hb, act_smul, ← hδ, hcanc]
  by_contra hγ
  have hcc : c ≠ c' := fun e => hγ (hsame hc (e ▸ hc'))
  obtain hp | ⟨δ₀, -, hgen⟩ := exists_generator_or_sq_eq_one h hfree hx
  · -- the parabolic case: the eigenvalues are equal
    obtain ⟨h0, h1⟩ := hrow hc
    have h2 := hp _ _ h1
    refine hcc ?_
    have h3 := hdet hc hc'
    rw [inv_pow, inv_eq_one] at h2
    exact mul_left_cancel₀ h0 (by rw [h3, ← h2, pow_two])
  -- the stabilizer of `u` is generated by `δ₀`
  obtain ⟨k, hk⟩ := hgen _ _ (hrow hc).2
  have hk0 : ∀ {g : Γ} {a : ℂ}, act (g : SL2C) u = a • u → ∃ m : ℤ, g = δ₀ ^ m := fun ha => hgen _ _ (hrow ha).2
  obtain ⟨m, hm⟩ := hk0 (hconj hc')
  -- `δ₀` fixes `u`, because `u` spans an eigenspace of `γ`; the same holds for `v`
  have hcomm : ∀ w, act (γ : SL2C) (act (δ₀ : SL2C) w) = act (δ₀ : SL2C) (act (γ : SL2C) w) := fun w => by
    rw [← act_mul, ← act_mul, ← Subgroup.coe_mul, ← Subgroup.coe_mul, hk, (Commute.zpow_self δ₀ k).eq]
  have heig : ∀ w, (act (γ : SL2C) w = c • w → br u w = 0) ∧ (act (γ : SL2C) w = c' • w → br w v = 0) := fun w => by
    constructor <;> intro e
    · have h1 := br_act (γ : SL2C) u w
      rw [hc, e, br_smul_left, br_smul_right] at h1
      have h2 := hdet hc hc'
      by_contra h3
      have h4 : c * c = 1 := mul_right_cancel₀ h3 (by rw [mul_assoc, h1, one_mul])
      exact hcc (mul_left_cancel₀ (hrow hc).1 (h4.trans h2.symm))
    · have h1 := br_act (γ : SL2C) w v
      rw [hc', e, br_smul_left, br_smul_right] at h1
      have h2 := hdet hc hc'
      by_contra h3
      have h4 : c' * c' = 1 := mul_right_cancel₀ h3 (by rw [mul_assoc, h1, one_mul])
      have h5 : c' ≠ 0 := fun e => by rw [e, zero_mul] at h4; exact zero_ne_one h4
      exact hcc (mul_right_cancel₀ h5 (h2.trans h4.symm))
  have hspan : ∀ w, (br u w = 0 → ∃ a : ℂ, w = a • u) ∧ (br w v = 0 → ∃ a : ℂ, w = a • v) := fun w =>
    ⟨fun e => ⟨_, by have := hcomb w; rwa [e, zero_div, zero_smul, add_zero] at this⟩,
      fun e => ⟨_, by have := hcomb w; rwa [e, zero_div, zero_smul, zero_add] at this⟩⟩
  obtain ⟨a, ha⟩ := (hspan _).1 ((heig (act (δ₀ : SL2C) u)).1 (by rw [hcomm, hc, act_smul]))
  obtain ⟨b, hb⟩ := (hspan _).2 ((heig (act (δ₀ : SL2C) v)).2 (by rw [hcomm, hc', act_smul]))
  obtain ⟨l, hl⟩ := hk0 (hconj hb)
  -- `δ₁ = δ⁻¹ δ₀ δ` fixes `u` and `v`, with the eigenvalues in the other order
  have hzp : ∀ l : ℤ, ∃ b' : ℂ, act ((δ₀ ^ l : Γ) : SL2C) v = b' • v := fun l => by
    have hb0 : b ≠ 0 := fun e => hv (hinj δ₀ (by rw [hb, e, zero_smul]; funext i; simp [act]))
    have hstep : ∀ (g : Γ), (∃ b' : ℂ, act (g : SL2C) v = b' • v) → (∃ b' : ℂ, act ((g * δ₀ : Γ) : SL2C) v = b' • v) ∧
        ∃ b' : ℂ, act ((g * δ₀⁻¹ : Γ) : SL2C) v = b' • v := fun g ⟨b', hg⟩ =>
      ⟨⟨b * b', by rw [Subgroup.coe_mul, act_mul, hb, act_smul, hg, smul_smul]⟩, ⟨b⁻¹ * b', by
        have h1 : act ((δ₀⁻¹ : Γ) : SL2C) v = b⁻¹ • v := by
          have := hcanc δ₀ v
          rw [hb, act_smul] at this
          rw [eq_inv_smul_iff₀ hb0, this]
        rw [Subgroup.coe_mul, act_mul, h1, act_smul, hg, smul_smul]⟩⟩
    induction l using Int.induction_on with
    | zero => exact ⟨1, by rw [zpow_zero, Subgroup.coe_one, act_one, one_smul]⟩
    | succ l ih => rw [zpow_add_one]; exact (hstep _ ih).1
    | pred l ih => rw [zpow_sub_one]; exact (hstep _ ih).2
  obtain ⟨b', hb'⟩ := hzp l
  rw [← hl] at hb'
  have hw : act ((δ⁻¹ * δ₀ * δ : Γ) : SL2C) (act ((δ⁻¹ : Γ) : SL2C) u) = a • act ((δ⁻¹ : Γ) : SL2C) u := by
    rw [← act_mul, ← Subgroup.coe_mul, mul_inv_cancel_right, Subgroup.coe_mul, act_mul, ha, act_smul]
  have hab : a * b = 1 := hdet ha hb
  have hbb : b * b' = 1 := hdet (hconj hb) hb'
  have hne : a ≠ b := fun e => hγ (by rw [hk, hsame ha (e ▸ hb), one_zpow])
  have hb0 : b ≠ 0 := right_ne_zero_of_mul_eq_one hab
  have hba : b' = a := mul_left_cancel₀ hb0 (by rw [hbb, mul_comm, hab])
  -- so `δ⁻¹ u` is a multiple of `v`
  have h1 : br (act ((δ⁻¹ : Γ) : SL2C) u) v = 0 := by
    have h2 := br_act ((δ⁻¹ * δ₀ * δ : Γ) : SL2C) (act ((δ⁻¹ : Γ) : SL2C) u) v
    rw [hw, hb', hba, br_smul_left, br_smul_right] at h2
    by_contra h3
    have h4 : a * a = 1 := mul_right_cancel₀ h3 (by rw [mul_assoc, h2, one_mul])
    exact hne (mul_left_cancel₀ (left_ne_zero_of_mul_eq_one hab) (h4.trans hab.symm))
  obtain ⟨r, hr⟩ := (hspan _).2 h1
  -- `δ` exchanges the two points, so `δ² = -1`
  have h2 : u = r • act (δ : SL2C) v := by
    rw [← act_smul, ← hr, ← act_mul, ← Subgroup.coe_mul, mul_inv_cancel, Subgroup.coe_one, act_one]
  have h3 : r = -1 := by
    have h4 := br_act (δ : SL2C) u v
    rw [hδ] at h4
    have h5 : br v u = r * br u v := by
      conv_lhs => rw [h2]
      rw [br_smul_right, h4]
    rw [br_swap] at h5
    exact (mul_right_cancel₀ huv (by rw [neg_one_mul]; exact h5)).symm
  have h4 : act (δ : SL2C) v = (-1 : ℂ) • u := by rw [h2, h3, smul_smul]; norm_num
  have h5 : δ * δ = 1 := hsame (a := -1) (by rw [Subgroup.coe_mul, act_mul, hδ, h4]) (by
    rw [Subgroup.coe_mul, act_mul, h4, act_smul, hδ])
  have h6 : act ((δ * δ : Γ) : SL2C) u = (-1 : ℂ) • u := by rw [Subgroup.coe_mul, act_mul, hδ, h4]
  rw [h5, Subgroup.coe_one, act_one, neg_one_smul] at h6
  exact hu (by
    funext i
    have := congrFun h6 i
    rw [Pi.neg_apply] at this
    show u i = 0
    linear_combination (1 / 2 : ℂ) * this)

end QOU.HyperbolicVolume.Neumann
