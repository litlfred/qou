import QOU.Transcendental.HyperbolicVolume.Cusped.CuspTranslation
import QOU.Transcendental.HyperbolicVolume.Cusped.LiftBHypVec
import QOU.Transcendental.HyperbolicVolume.Straightening.HypSmulH
import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousH3T
import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousH3Z
import Mathlib.Topology.UnitInterval

/-!
# Pushing hyperbolic space into a horoball

Hyperbolic space deforms into each horoball, along the geodesics to its ideal point. The deformation fixes the
points of the horoball, and commutes with the elements of `Γ` that fix the cusp.

**Why.** With the cusp at `∞` the horoball is `{t ≥ T}`, and the deformation is `(z, t) ↦ (z, max t (s T))` for
`s ∈ [0, 1]`. The elements that fix the cusp are translations of `z`.

Archimedean step: T3 CuspSystem.exists_push
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics unitInterval

/-- **The deformation of `H³` into a horoball of a cusp.** -/
theorem CuspSystem.exists_push {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    (c : S) (a : ℝ) :
    ∃ R : C(I × H3, H3), (∀ y, R (0, y) = y) ∧ (∀ y, horo (cuspVec pt κ c) (R (1, y)) ≤ a) ∧
      (∀ s y, horo (cuspVec pt κ c) y ≤ a → R (s, y) = y) ∧
      ∀ (γ : Γ) s y, γ • c = c → R (s, γ • y) = γ • R (s, y) := by
  obtain ⟨g, r, hr, e, htr⟩ := h.exists_translation hfree c
  have hinv : ∀ y, smulH g (smulH g⁻¹ y) = y := fun y => by rw [← smulH_mul, mul_inv_cancel, smulH_one]
  have hinv' : ∀ y, smulH g⁻¹ (smulH g y) = y := fun y => by rw [← smulH_mul, inv_mul_cancel, smulH_one]
  have hk : 0 < κ c * r := mul_pos (h.pos c) hr
  -- the horofunction in the model with the cusp at infinity
  have hh : ∀ x : H3, horo (cuspVec pt κ c) (smulH g x) = Real.log (κ c * r / x.t) := fun x => by
    rw [horo, cuspVec, e, smul_smul, hyp_smulH]
    congr 1
    have s : ∀ (r : ℝ) (X Y : ℝ × ℂ × ℝ), Bf (r • X) Y = r * Bf X Y := fun r X Y => by
      simp only [Bf, Prod.smul_fst, Prod.smul_snd, Complex.smul_re, Complex.smul_im, smul_eq_mul]; ring
    have h2 : 2 * Bf (liftB none) (hypVec x) = 1 / x.t := two_mul_Bf_liftB none x
    rw [s, Bf_hermAct, show 2 * (κ c * r * Bf (liftB none) (hypVec x)) =
      κ c * r * (2 * Bf (liftB none) (hypVec x)) by ring, h2, mul_one_div]
  let T : ℝ := κ c * r / Real.exp a
  have hT : 0 < T := div_pos hk (Real.exp_pos a)
  have hle : ∀ x : H3, horo (cuspVec pt κ c) (smulH g x) ≤ a ↔ T ≤ x.t := fun x => by
    rw [hh, Real.log_le_iff_le_exp (div_pos hk x.pos), div_le_iff₀ x.pos, div_le_iff₀ (Real.exp_pos a), mul_comm x.t]
  let up : I × H3 → H3 := fun x => ⟨x.2.z, max x.2.t (x.1 * T), lt_max_of_lt_left x.2.pos⟩
  have hup : Continuous up := by
    refine H3.isOpenEmbedding_coords.isInducing.continuous_iff.2 ?_
    show Continuous fun x : I × H3 => (x.2.z, max x.2.t (x.1 * T))
    exact (continuous_H3_z.comp continuous_snd).prodMk ((continuous_H3_t.comp continuous_snd).max
      ((continuous_subtype_val.comp continuous_fst).mul continuous_const))
  have hg : ∀ g : SL2, Continuous (smulH g) := fun g => (Isometry.of_dist_eq (dist_smulH g)).continuous
  refine ⟨⟨fun x => smulH g (up (x.1, smulH g⁻¹ x.2)), (hg g).comp (hup.comp (continuous_fst.prodMk
    ((hg g⁻¹).comp continuous_snd)))⟩, fun y => ?_, fun y => ?_, fun s y hy => ?_, fun γ s y hγ => ?_⟩
  · show smulH g (up (0, smulH g⁻¹ y)) = y
    have : up (0, smulH g⁻¹ y) = smulH g⁻¹ y := H3.ext rfl (by
      show max (smulH g⁻¹ y).t ((0 : ℝ) * T) = _
      rw [zero_mul, max_eq_left (smulH g⁻¹ y).pos.le])
    rw [this, hinv]
  · refine (hle _).2 ?_
    show T ≤ max (smulH g⁻¹ y).t ((1 : ℝ) * T)
    rw [one_mul]; exact le_max_right _ _
  · show smulH g (up (s, smulH g⁻¹ y)) = y
    rw [← hinv y] at hy
    have h1 := (hle _).1 hy
    have : up (s, smulH g⁻¹ y) = smulH g⁻¹ y := H3.ext rfl (max_eq_left
      ((mul_le_of_le_one_left hT.le s.2.2).trans h1))
    rw [this, hinv]
  · obtain ⟨b, hb⟩ := htr γ hγ
    show smulH g (up (s, smulH g⁻¹ (γ • y))) = γ • smulH g (up (s, smulH g⁻¹ y))
    have h1 : smulH g⁻¹ (γ • y) = transH b (smulH g⁻¹ y) := by
      conv_lhs => rw [← hinv y]
      rw [hb, hinv']
    rw [hb, h1]; rfl

end QOU.HyperbolicVolume
