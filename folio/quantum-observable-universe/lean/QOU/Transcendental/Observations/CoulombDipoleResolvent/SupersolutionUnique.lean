import QOU.Transcendental.Observations.CoulombDipoleResolvent.NoPositiveMax
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# The Coulomb dipole resolvent: `unique_of_supersolution`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 unique_of_supersolution
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- If `u″ = V u`, `u` vanishes at `0` and at `∞`, and some `g ≥ c > 0` has `g″ < V g`, then `u = 0`. The potential `V` may be negative. -/
theorem unique_of_supersolution {V u u' g g' g'' : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hg : ∀ x, 0 < x → c ≤ g x) (hs : ∀ x, 0 < x → g'' x < V x * g x)
    (g1 : ∀ x, 0 < x → HasDerivAt g (g' x) x) (g2 : ∀ x, 0 < x → HasDerivAt g' (g'' x) x)
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (V x * u x) x)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ x, 0 < x → u x = 0 := by
  have key : ∀ (u u' : ℝ → ℝ), (∀ x, 0 < x → HasDerivAt u (u' x) x) →
      (∀ x, 0 < x → HasDerivAt u' (V x * u x) x) → Tendsto u (𝓝[>] 0) (𝓝 0) →
      Tendsto u atTop (𝓝 0) → ∀ x, 0 < x → u x ≤ 0 := by
    intro u u' h1 h2 h0 hi x hx
    have hq : ∀ l : Filter ℝ, (∀ᶠ x in l, 0 < x) → Tendsto u l (𝓝 0) →
        Tendsto (fun x => u x / g x) l (𝓝 0) := by
      intro l hl hu
      have hu' : Tendsto (fun x => |u x| / c) l (𝓝 0) := by simpa using hu.abs.div_const c
      refine squeeze_zero_norm' ?_ hu'
      filter_upwards [hl] with y hy
      rw [Real.norm_eq_abs, abs_div, abs_of_pos (hc.trans_le (hg y hy))]
      exact div_le_div_of_nonneg_left (abs_nonneg _) hc (hg y hy)
    have hgx := fun x hx => hc.trans_le (hg x hx)
    have hw := nonpos_of_no_max (u := fun x => u x / g x)
      (u' := fun x => (u' x * g x - u x * g' x) / g x ^ 2)
      (fun x hx => (h1 x hx).div (g1 x hx) (hgx x hx).ne') (fun x hx hu hd => ?_)
      (hq _ self_mem_nhdsWithin h0) (hq _ (eventually_gt_atTop 0) hi) x hx
    · exact nonpos_of_mul_nonpos_left (by simpa [div_eq_mul_inv] using hw) (inv_pos.2 (hgx x hx))
    · have hg0 := hgx x hx
      have hu0 : 0 < u x := (div_pos_iff_of_pos_right hg0).1 hu
      have hn : u' x * g x - u x * g' x = 0 := by
        rcases div_eq_zero_iff.1 hd with h | h
        · exact h
        · exact absurd h (pow_ne_zero 2 hg0.ne')
      refine ⟨u x * (V x * g x - g'' x) / g x ^ 2,
        div_pos (mul_pos hu0 (sub_pos.2 (hs x hx))) (by positivity), ?_⟩
      refine ((((h2 x hx).mul (g1 x hx)).sub ((h1 x hx).mul (g2 x hx))).div ((g1 x hx).pow 2)
        (pow_ne_zero 2 hg0.ne')).congr_deriv ?_
      simp only [Pi.sub_apply, Pi.mul_apply, Pi.pow_apply]
      rw [hn]
      field_simp
      ring
  intro x hx
  refine le_antisymm (key u u' h1 h2 h0 hi x hx) ?_
  have := key (fun x => -u x) (fun x => -u' x) (fun y hy => (h1 y hy).neg)
    (fun y hy => by convert (h2 y hy).neg using 1; ring) (by simpa using h0.neg)
    (by simpa using hi.neg) x hx
  linarith

end QOU.Observations.CoulombDipoleResolvent
