import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UniformSpace.HeineCantor
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Crossing.AngleStays

/-!
# Two crossing paths in a quadrant

Archimedean step: T3 `exists_eq`
-/

set_option autoImplicit false
open Complex unitInterval
namespace MathlibExt.Crossing

/-- **Two paths in a quadrant whose ends alternate on the boundary meet.** The path `α` goes from
`(p, 0)` to `(0, q')`, the path `β` from `(p', 0)` to `(0, q)`, with `p' < p` and `q' < q`. -/
theorem exists_eq (α β : I → ℂ) (hα : Continuous α) (hβ : Continuous β)
    (hαr : ∀ t, 0 ≤ (α t).re) (hαi : ∀ t, 0 ≤ (α t).im)
    (hβr : ∀ t, 0 ≤ (β t).re) (hβi : ∀ t, 0 ≤ (β t).im)
    (h1 : (α 0).im = 0) (h2 : (α 1).re = 0) (h3 : (β 0).im = 0) (h4 : (β 1).re = 0)
    (h5 : (β 0).re < (α 0).re) (h6 : (α 1).im < (β 1).im) : ∃ s t, α s = β t := by
  by_contra! hne
  obtain ⟨θ, hθ, hF⟩ := exists_angle (fun x => α x.1 - β x.2) (by fun_prop)
    fun x => sub_ne_zero.2 (hne _ _)
  have hp := Real.pi_pos
  have hpos : ∀ x : I × I, 0 < ‖α x.1 - β x.2‖ := fun x => norm_pos_iff.2 (sub_ne_zero.2 (hne _ _))
  have hre : ∀ x : I × I, (α x.1).re - (β x.2).re = ‖α x.1 - β x.2‖ * Real.cos (θ x) := fun x => by
    have := congrArg re (hF x)
    rwa [sub_re, re_ofReal_mul, exp_ofReal_mul_I_re] at this
  have him : ∀ x : I × I, (α x.1).im - (β x.2).im = ‖α x.1 - β x.2‖ * Real.sin (θ x) := fun x => by
    have := congrArg im (hF x)
    rwa [sub_im, im_ofReal_mul, exp_ofReal_mul_I_im] at this
  have cpos : ∀ x : I × I, 0 ≤ (α x.1).re - (β x.2).re → 0 ≤ Real.cos (θ x) := fun x h => by
    rw [hre] at h; exact nonneg_of_mul_nonneg_right h (hpos x)
  have cneg : ∀ x : I × I, (α x.1).re - (β x.2).re ≤ 0 → Real.cos (θ x) ≤ 0 := fun x h => by
    rw [hre] at h; exact nonpos_of_mul_nonpos_right h (hpos x)
  have spos : ∀ x : I × I, 0 ≤ (α x.1).im - (β x.2).im → 0 ≤ Real.sin (θ x) := fun x h => by
    rw [him] at h; exact nonneg_of_mul_nonneg_right h (hpos x)
  have sneg : ∀ x : I × I, (α x.1).im - (β x.2).im ≤ 0 → Real.sin (θ x) ≤ 0 := fun x h => by
    rw [him] at h; exact nonpos_of_mul_nonpos_right h (hpos x)
  -- the angle at the first corner is a multiple of a full turn
  set c := θ (0, 0) with hc
  have s0 : Real.sin c = 0 := le_antisymm (sneg _ (by simp [h1, h3])) (spos _ (by simp [h1, h3]))
  have c0 : Real.cos c = 1 := by
    rcases Real.sin_eq_zero_iff_cos_eq.1 s0 with h | h
    · exact h
    · have := cpos (0, 0) (by simpa using h5.le)
      rw [← hc, h] at this; norm_num at this
  have hs : ∀ y, Real.sin y = Real.sin (y - c) := fun y => by rw [Real.sin_sub, s0, c0]; ring
  have hcs : ∀ y, Real.cos y = Real.cos (y - c) := fun y => by rw [Real.cos_sub, s0, c0]; ring
  -- first edge
  have e1 := angle_stays (fun s => θ (s, 0)) (by fun_prop) c
    (fun s => by rw [← hs]; exact spos _ (by simpa [h3] using hαi s)) (a := 0)
    ⟨le_rfl, by linarith⟩ 1
  -- second edge
  have e2 := angle_stays (fun t => θ (1, t)) (by fun_prop) (c + Real.pi / 2)
    (fun t => by
      rw [← sub_sub, Real.sin_sub_pi_div_two, ← hcs, neg_nonneg]
      exact cneg _ (by simpa [h2] using hβr t)) (a := 0)
    (by
      have h := cneg (1, 0) (by simpa [h2] using hβr 0)
      rw [hcs] at h
      refine ⟨?_, by linarith [e1.2]⟩
      by_contra! hlt
      refine absurd h (not_le.2 (Real.cos_pos_of_mem_Ioo ⟨?_, ?_⟩)) <;> linarith [e1.1]) 1
  have s11 : Real.sin (θ (1, 1) - c) < 0 := by
    rw [← hs]
    have := him (1, 1)
    by_contra! hle
    have h := mul_nonneg (hpos (1, 1)).le hle
    rw [← this] at h
    simp only at h
    linarith
  have e2' : c + Real.pi < θ (1, 1) := by
    by_contra! hle
    exact absurd (Real.sin_nonneg_of_nonneg_of_le_pi (by linarith [e2.1]) (by linarith))
      (not_le.2 s11)
  -- third edge
  have e3 := angle_stays (fun s => θ (s, 1)) (by fun_prop) (c + 3 * Real.pi / 2)
    (fun s => by
      have h : Real.sin (θ (s, 1) - (c + 3 * Real.pi / 2)) = Real.cos (θ (s, 1) - c) := by
        rw [show θ (s, 1) - (c + 3 * Real.pi / 2) = θ (s, 1) - c - Real.pi - Real.pi / 2 by ring,
          Real.sin_sub_pi_div_two, Real.cos_sub_pi, neg_neg]
      rw [h, ← hcs]
      exact cpos _ (by simpa [h4] using hαr s)) (a := 1)
    (by
      have h := cpos (1, 1) (by simp [h2, h4])
      rw [hcs] at h
      refine ⟨?_, by linarith [e2.2]⟩
      by_contra! hlt
      have : Real.cos (θ (1, 1) - c) = - Real.cos (θ (1, 1) - c - Real.pi) := by
        rw [Real.cos_sub_pi, neg_neg]
      rw [this, neg_nonneg] at h
      refine absurd h (not_le.2 (Real.cos_pos_of_mem_Ioo ⟨?_, ?_⟩)) <;> linarith) 0
  -- fourth edge
  have e4 := angle_stays (fun t => θ (0, t)) (by fun_prop) (c + Real.pi)
    (fun t => by
      rw [← sub_sub, Real.sin_sub_pi, ← hs, neg_nonneg]
      exact sneg _ (by simpa [h1] using hβi t)) (a := 1)
    (by
      have h := sneg (0, 1) (by simpa [h1] using hβi 1)
      rw [hs] at h
      refine ⟨by linarith [e3.1], ?_⟩
      by_contra! hlt
      have : Real.sin (θ (0, 1) - c) = Real.sin (θ (0, 1) - c - 2 * Real.pi) := by
        rw [Real.sin_sub_two_pi]
      rw [this] at h
      refine absurd h (not_le.2 (Real.sin_pos_of_pos_of_lt_pi ?_ ?_)) <;> linarith [e3.2]) 0
  have := e4.1
  simp only [← hc] at this
  linarith

end MathlibExt.Crossing
