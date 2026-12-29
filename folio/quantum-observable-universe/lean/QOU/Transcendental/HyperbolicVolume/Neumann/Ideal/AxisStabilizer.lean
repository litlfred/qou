import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.NormalForm
import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian

/-!
# A discrete group with a loxodromic element at an ideal point preserves the axis

Archimedean step: T1 diag_of_upper
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

/-- **The axis is preserved.** If a discrete group contains a dilation in the coordinates `H`, then each of its elements that fixes `∞` in these
coordinates also fixes `0`: otherwise the group contains arbitrarily small translations. -/
theorem diag_of_upper {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    {H γ δ : SL2C} (hγ : γ ∈ Γ) (hδ : δ ∈ Γ) (h10 : (H * γ * H⁻¹) 1 0 = 0) (h01 : (H * γ * H⁻¹) 0 1 = 0)
    (hlox : 1 < Complex.normSq ((H * γ * H⁻¹) 0 0)) (hd : (H * δ * H⁻¹) 1 0 = 0) : (H * δ * H⁻¹) 0 1 = 0 := by
  by_contra hq
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  set a := (H * γ * H⁻¹) 0 0 with ha
  have hdet : a * (H * γ * H⁻¹) 1 1 = 1 := by have := sl_det (H * γ * H⁻¹); rwa [h10, mul_zero, sub_zero] at this
  have hdet' : (H * δ * H⁻¹) 0 0 * (H * δ * H⁻¹) 1 1 = 1 := by have := sl_det (H * δ * H⁻¹); rwa [hd, mul_zero, sub_zero] at this
  have ha0 : a ≠ 0 := left_ne_zero_of_mul_eq_one hdet
  have hp0 : (H * δ * H⁻¹) 0 0 ≠ 0 := left_ne_zero_of_mul_eq_one hdet'
  have h2 : ∀ x : ℂ, a ^ 2 = x → 1 < Complex.normSq x := fun x e => by rw [← e, map_pow]; nlinarith
  have ha2 : 1 - a ^ 2 ≠ 0 := fun h0 => by have := h2 1 (sub_eq_zero.1 h0).symm; rw [map_one] at this; exact lt_irrefl _ this
  -- a translation in the group
  set b := (H * δ * H⁻¹) 0 0 * (H * δ * H⁻¹) 0 1 * (1 - a ^ 2) with hb
  have hb0 : b ≠ 0 := mul_ne_zero (mul_ne_zero hp0 hq) ha2
  have key : ∀ n : ℕ, ∃ ε ∈ Γ, (H * ε * H⁻¹) 0 0 = 1 ∧ (H * ε * H⁻¹) 0 1 = b / (a ^ 2) ^ n ∧ (H * ε * H⁻¹) 1 0 = 0 := fun n => by
    induction n with
    | zero =>
      refine ⟨δ * γ * δ⁻¹ * γ⁻¹, Γ.mul_mem (Γ.mul_mem (Γ.mul_mem hδ hγ) (Γ.inv_mem hδ)) (Γ.inv_mem hγ), ?_⟩
      have e : H * (δ * γ * δ⁻¹ * γ⁻¹) * H⁻¹ = (H * δ * H⁻¹) * (H * γ * H⁻¹) * ((H * δ * H⁻¹)⁻¹ * (H * γ * H⁻¹)⁻¹) := by group
      rw [e]
      generalize H * δ * H⁻¹ = d at *
      generalize H * γ * H⁻¹ = g at *
      obtain ⟨i0, i1, i2, i3⟩ := inv_entries d
      obtain ⟨j0, j1, j2, j3⟩ := inv_entries g
      have m1 : ∀ i j, (d * g) i j = d i 0 * g 0 j + d i 1 * g 1 j := mul_entry d g
      have m2 : ∀ i j, (d⁻¹ * g⁻¹) i j = d⁻¹ i 0 * g⁻¹ 0 j + d⁻¹ i 1 * g⁻¹ 1 j := mul_entry d⁻¹ g⁻¹
      have m := mul_entry (d * g) (d⁻¹ * g⁻¹)
      have m3 := m 0 0
      have m4 := m 0 1
      have m5 := m 1 0
      simp only [m1, m2, i0, i1, i2, i3, j0, j1, j2, j3, h10, h01, hd, ← ha] at m3 m4 m5
      refine ⟨m3.trans ?_, m4.trans ?_, m5.trans ?_⟩
      · linear_combination d 0 0 * d 1 1 * hdet + hdet'
      · rw [hb, pow_zero, div_one]
        linear_combination d 0 0 * d 0 1 * hdet
      · ring
    | succ n ih =>
      obtain ⟨ε, hε, e0, e1, e2⟩ := ih
      refine ⟨γ⁻¹ * ε * γ, Γ.mul_mem (Γ.mul_mem (Γ.inv_mem hγ) hε) hγ, ?_⟩
      have e : H * (γ⁻¹ * ε * γ) * H⁻¹ = (H * γ * H⁻¹)⁻¹ * (H * ε * H⁻¹) * (H * γ * H⁻¹) := by group
      have hdε : (H * ε * H⁻¹) 1 1 = 1 := by have := sl_det (H * ε * H⁻¹); rwa [e2, e0, mul_zero, sub_zero, one_mul] at this
      rw [e]
      generalize H * ε * H⁻¹ = d at *
      generalize H * γ * H⁻¹ = g at *
      obtain ⟨j0, j1, j2, j3⟩ := inv_entries g
      have m1 : ∀ i j, (g⁻¹ * d) i j = g⁻¹ i 0 * d 0 j + g⁻¹ i 1 * d 1 j := mul_entry g⁻¹ d
      have m := mul_entry (g⁻¹ * d) g
      have m3 := m 0 0
      have m4 := m 0 1
      have m5 := m 1 0
      simp only [m1, j0, j1, j2, j3, h10, h01, e0, e1, e2, hdε, ← ha] at m3 m4 m5
      refine ⟨m3.trans ?_, m4.trans ?_, m5.trans ?_⟩
      · linear_combination hdet
      · have : g 1 1 = 1 / a := by rw [eq_div_iff ha0, mul_comm]; exact hdet
        rw [this, pow_succ]; field_simp; ring
      · ring
  choose ε hε e0 e1 e2 using key
  have hR : 1 < ‖a ^ 2‖ := by
    have := h2 _ rfl
    rw [Complex.normSq_eq_norm_sq] at this
    exact (one_lt_sq_iff₀ (norm_nonneg _)).1 this
  -- a compact set that contains the translates of a point
  let f : ℂ → Fin 3 → ℝ := fun z => H⁻¹ • ![z.re, z.im, 1]
  have hf : Continuous f := by
    have hc : ContinuousOn (fun p : Fin 3 → ℝ => H⁻¹ • p) upperHalfSpace := fun p hp => by
      obtain ⟨M, hM, -⟩ := hasFDerivAt_poincareExt H⁻¹ p hp
      refine (hM.continuousAt.congr ?_).continuousWithinAt
      filter_upwards [isOpen_upperHalfSpace.mem_nhds hp] with r hr using (mobiusSMul_of_mem hr).symm
    refine hc.comp_continuous (continuous_pi fun j => ?_) fun z => show (0 : ℝ) < 1 from one_pos
    fin_cases j
    exacts [Complex.continuous_re, Complex.continuous_im, continuous_const]
  let K := f '' Metric.closedBall 0 ‖b‖
  have hK : IsCompact K := (isCompact_closedBall _ _).image hf
  have hfin := finite_smul_mem h hK (by rintro _ ⟨z, -, rfl⟩; exact hsu _ _ (show (0 : ℝ) < 1 from one_pos))
  have hinj : Function.Injective fun n => (⟨ε n, hε n⟩ : Γ) := fun m n hmn => by
    have e : ε m = ε n := congrArg Subtype.val hmn
    have h3 : b / (a ^ 2) ^ m = b / (a ^ 2) ^ n := by rw [← e1, ← e1, e]
    have h4 : (a ^ 2) ^ m = (a ^ 2) ^ n := by
      have hz : ∀ k : ℕ, (a ^ 2) ^ k ≠ 0 := fun k => pow_ne_zero _ (pow_ne_zero _ ha0)
      rw [div_eq_div_iff (hz m) (hz n)] at h3
      exact (mul_left_cancel₀ hb0 h3).symm
    have h5 := congrArg norm h4
    rw [norm_pow, norm_pow _ n] at h5
    exact pow_right_injective₀ (one_pos.trans hR) hR.ne' h5
  refine (infinite_range_of_injective hinj) (hfin.subset ?_)
  rintro _ ⟨n, rfl⟩
  refine ⟨f 0, ⟨0, by simp, rfl⟩, b / (a ^ 2) ^ n, ?_, ?_⟩
  · rw [mem_closedBall_zero_iff, norm_div, norm_pow]
    exact div_le_self (norm_nonneg _) (one_le_pow₀ hR.le)
  · show H⁻¹ • ![(b / (a ^ 2) ^ n).re, (b / (a ^ 2) ^ n).im, 1] = ε n • H⁻¹ • ![(0 : ℂ).re, (0 : ℂ).im, 1]
    rw [inv_smul_eq_iff, ← mul_smul, ← mul_smul]
    obtain ⟨u1, u2⟩ := smul_of_upper (e2 n) (p := ![(0 : ℂ).re, (0 : ℂ).im, 1]) (show (0 : ℝ) < 1 from one_pos)
    rw [e0, e1, map_one, one_mul, one_mul] at *
    rw [show (⟨![(0 : ℂ).re, (0 : ℂ).im, 1] 0, ![(0 : ℂ).re, (0 : ℂ).im, 1] 1⟩ : ℂ) = 0 from rfl, zero_add] at u1
    funext k
    fin_cases k
    exacts [(congrArg Complex.re u1).symm, (congrArg Complex.im u1).symm, u2.symm]

end QOU.HyperbolicVolume.Neumann
