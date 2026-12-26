import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.AeRect
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.DegIntEqPull
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrableDpull
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrablePull
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegralDU
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegralDV

/-!
# The degree integral of a map of a torus is a homotopy invariant: `degInt_homotopy`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `degInt_homotopy`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']

section Homotopy

variable {a b : ℝ} {x : ℝ → E} {y : ℝ → E'} {Φ : ℝ × E × E' → E3} (hx : TorusLoop a x) (hy : TorusLoop b y) (hΦ : ContDiff ℝ 2 Φ)

include hx hy

variable (h0 : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, Φ (τ, x s, y t) ≠ 0)

include hΦ h0

/-- **The degree integral does not change under a homotopy.** -/
theorem degInt_homotopy : degInt a b (fun s t => Φ (0, x s, y t)) = degInt a b fun s t => Φ (1, x s, y t) := by
  have hz : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have ho : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have i1 := integrable_dpull hx hy hΦ h0 (f := fun _ => inT) (g := fun w => inU w.1) (h := fun w => inV w.2)
    continuous_const (by unfold inU; fun_prop) (by unfold inV; fun_prop)
  have i2 := integrable_dpull hx hy hΦ h0 (f := fun w => inU w.1) (g := fun w => inV w.2) (h := fun _ => inT)
    (by unfold inU; fun_prop) (by unfold inV; fun_prop) continuous_const
  have i3 := integrable_dpull hx hy hΦ h0 (f := fun w => inV w.2) (g := fun _ => inT) (h := fun w => inU w.1)
    (by unfold inV; fun_prop) continuous_const (by unfold inU; fun_prop)
  have e1 : ∫ q : ℝ × ℝ × ℝ, dpull Φ (q.1, x q.2.1, y q.2.2) inT (inU (deriv x q.2.1)) (inV (deriv y q.2.2)) ∂cubeMeas a b = 0 := by
    have e := (integral_add (i1.add i2) i3).trans (congrArg₂ _ (integral_add i1 i2) rfl)
    have e' := (integral_dU hx hy hΦ h0)
    have e'' := (integral_dV hx hy hΦ h0)
    rw [e', e'', add_zero, add_zero] at e
    rw [← e]
    refine integral_eq_zero_of_ae ?_
    have : ∀ᵐ q ∂cubeMeas a b, q.1 ∈ Ioc (0 : ℝ) 1 ∧ (q.2.1 ∈ Icc 0 a ∧ q.2.2 ∈ Icc 0 b) := by
      unfold cubeMeas
      filter_upwards [Measure.quasiMeasurePreserving_fst.ae (ae_restrict_mem measurableSet_Ioc),
        Measure.quasiMeasurePreserving_snd.ae (ae_rect a b)] with q h1 h2 using ⟨h1, h2⟩
    filter_upwards [this] with q hq
    exact dpull_cyc hΦ (h0 _ (Ioc_subset_Icc_self hq.1) _ hq.2.1 _ hq.2.2) _ _ _
  have e2 : ∫ c, (pull Φ (1, x c.1, y c.2) (inU (deriv x c.1)) (inV (deriv y c.2)) -
      pull Φ (0, x c.1, y c.2) (inU (deriv x c.1)) (inV (deriv y c.2))) ∂rectMeas a b = 0 := by
    refine Eq.trans ?_ ((integral_prod_symm _ i1).symm.trans e1)
    refine integral_congr_ae ?_
    filter_upwards [ae_rect a b, i1.prod_left_ae] with c h1 hi
    have hd : ∀ τ ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun τ => pull Φ (τ, x c.1, y c.2) (inU (deriv x c.1)) (inV (deriv y c.2)))
        (dpull Φ (τ, x c.1, y c.2) inT (inU (deriv x c.1)) (inV (deriv y c.2))) τ := fun τ hτ => by
      rw [uIcc_of_le zero_le_one] at hτ
      exact hasDerivAt_pull hΦ (p := fun τ => (τ, x c.1, y c.2))
        ((hasDerivAt_id τ).prodMk ((hasDerivAt_const _ _).prodMk (hasDerivAt_const _ _))) (h0 τ hτ _ h1.1 _ h1.2) _ _
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hi)).symm.trans (intervalIntegral.integral_of_le zero_le_one)
  rw [integral_sub (integrable_pull hx hy hΦ h0 ho) (integrable_pull hx hy hΦ h0 hz), sub_eq_zero] at e2
  rw [degInt_eq_pull hx hy hΦ, degInt_eq_pull hx hy hΦ, e2]

end Homotopy

end QOU.TripleLinking
