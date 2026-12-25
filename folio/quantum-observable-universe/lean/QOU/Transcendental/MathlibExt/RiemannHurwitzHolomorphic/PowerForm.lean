import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# An analytic function is a power in a suitable coordinate

If `f` is analytic at `z₀` and `f - f z₀` vanishes there to the finite order `e`, then near `z₀` there is
a coordinate `α` with `α z₀ = 0` and `f z - f z₀ = (α z)ᵉ`, and `f' ≠ 0` at the other points
(`exists_power_form`).

Archimedean step: T3 exists_power_form
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter

/-- **The power form of an analytic function.** -/
theorem exists_power_form {f : ℂ → ℂ} {z₀ : ℂ} (hf : AnalyticAt ℂ f z₀) {e : ℕ}
    (he : analyticOrderAt (fun z => f z - f z₀) z₀ = e) {U : Set ℂ} (hU : U ∈ 𝓝 z₀) :
    e ≠ 0 ∧ ∃ α : OpenPartialHomeomorph ℂ ℂ, z₀ ∈ α.source ∧ α.source ⊆ U ∧ α z₀ = 0 ∧
      ∀ z ∈ α.source, f z - f z₀ = α z ^ e ∧ (z ≠ z₀ → deriv f z ≠ 0) := by
  have hf0 : AnalyticAt ℂ (fun z => f z - f z₀) z₀ := hf.sub analyticAt_const
  have he0 : e ≠ 0 := by
    rintro rfl
    rcases analyticOrderAt_eq_zero.1 he with h | h
    · exact h hf0
    · exact h (sub_self _)
  refine ⟨he0, ?_⟩
  obtain ⟨g, hg, hg0, hfg⟩ := (hf0.analyticOrderAt_eq_natCast).1 he
  -- an `e`-th root of `g`
  let h : ℂ → ℂ := fun z => g z₀ ^ (e⁻¹ : ℂ) * (g z / g z₀) ^ (e⁻¹ : ℂ)
  have hh : AnalyticAt ℂ h z₀ := by
    refine analyticAt_const.mul ((hg.div analyticAt_const hg0).cpow analyticAt_const ?_)
    show g z₀ / g z₀ ∈ _
    rw [div_self hg0]; exact Complex.one_mem_slitPlane
  have hhe : ∀ z, h z ^ e = g z := fun z => by
    simp only [h]
    rw [mul_pow, Complex.cpow_nat_inv_pow _ he0, Complex.cpow_nat_inv_pow _ he0,
      mul_div_cancel₀ _ hg0]
  have hh0 : h z₀ ≠ 0 := fun h0 => hg0 (by rw [← hhe, h0, zero_pow he0])
  let a : ℂ → ℂ := fun z => (z - z₀) * h z
  have ha : AnalyticAt ℂ a z₀ := (analyticAt_id.sub analyticAt_const).mul hh
  have ha1 : HasDerivAt a (h z₀) z₀ := by
    have := ((hasDerivAt_id z₀).sub_const z₀).mul hh.differentiableAt.hasDerivAt
    simpa [Pi.mul_def] using this
  have ha2 : HasStrictDerivAt a (h z₀) z₀ := by
    have : HasStrictDerivAt a (deriv a z₀) z₀ := ha.hasStrictFDerivAt.hasStrictDerivAt
    rwa [ha1.deriv] at this
  have ha3 := ha2.hasStrictFDerivAt_equiv hh0
  let α := ha3.toOpenPartialHomeomorph a
  have hα : ∀ z, α z = a z := fun z => congrFun ha3.toOpenPartialHomeomorph_coe z
  have hev : ∀ᶠ z in 𝓝 z₀, (f z - f z₀ = a z ^ e ∧ (z ≠ z₀ → deriv f z ≠ 0)) ∧ z ∈ U := by
    have h1 : ∀ᶠ z in 𝓝 z₀, f z - f z₀ = a z ^ e := hfg.mono fun z hz => by
      rw [hz, mul_pow, hhe, smul_eq_mul]
    have h2 : ∀ᶠ z in 𝓝 z₀, deriv a z ≠ 0 :=
      ha.deriv.continuousAt.eventually_ne (by rwa [ha1.deriv])
    have h3 : ∀ᶠ z in 𝓝 z₀, a z = 0 → z = z₀ := by
      filter_upwards [hh.continuousAt.eventually_ne hh0] with z hz h0
      exact sub_eq_zero.1 ((mul_eq_zero.1 h0).resolve_right hz)
    filter_upwards [h1, h1.eventually_nhds, h2, h3, ha.eventually_analyticAt, hU]
      with z h1 h1' h2 h3 h4 hU
    refine ⟨⟨h1, fun hz => ?_⟩, hU⟩
    have e1 : f =ᶠ[𝓝 z] fun w => a w ^ e + f z₀ := h1'.mono fun w hw => sub_eq_iff_eq_add.1 hw
    have e2 : deriv (fun w => a w ^ e) z = e * a z ^ (e - 1) * deriv a z :=
      (h4.differentiableAt.hasDerivAt.pow e).deriv
    rw [e1.deriv_eq, deriv_add_const, e2]
    exact mul_ne_zero (mul_ne_zero (Nat.cast_ne_zero.2 he0) (pow_ne_zero _ fun h => hz (h3 h))) h2
  obtain ⟨V, hV, hVo, hzV⟩ := _root_.mem_nhds_iff.1 hev
  refine ⟨α.restrOpen V hVo, ⟨ha3.mem_toOpenPartialHomeomorph_source, hzV⟩,
    fun z hz => (hV hz.2).2, ?_, fun z hz => ?_⟩
  · show α z₀ = 0
    rw [hα]; simp [a]
  · show f z - f z₀ = α z ^ e ∧ _
    rw [hα]; exact (hV hz.2).1

end MathlibExt.RiemannHurwitzHolomorphic
