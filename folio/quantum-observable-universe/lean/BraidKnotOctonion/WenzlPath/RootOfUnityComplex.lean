import BraidKnotOctonion.WenzlPath.RootOfUnityTraces
import Mathlib.Analysis.Complex.Order

/-!
# Wenzl 1988, Theorem 3.6(b), over the complex numbers

Every nonnegative complex number has a self-adjoint square root, so `wenzl_theorem_3_6_b` applies to `ℂ` for each
`u` with `ū = u⁻¹`, `u²` a primitive `e`-th root of unity and `[d] ≥ 0` for `0 < d < e`. These hypotheses hold for
`u = e^{±πi/e}`, that is, for Wenzl's `q = e^{±2πi/e}`: see `rootOfUnity_exp` in
`QOU.Transcendental.BraidKnotOctonion.WenzlPath.RootOfUnity`.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.SchurWeyl.HeckeSeparable
open scoped ComplexOrder

theorem exists_sqrt_of_nonneg (x : ℂ) (hx : 0 ≤ x) : ∃ y : ℂ, star y = y ∧ y * y = x := by
  obtain ⟨h1, h2⟩ := Complex.nonneg_iff.1 hx
  obtain ⟨y, hy⟩ := Real.isSquare_iff.2 h1
  refine ⟨(y : ℂ), Complex.conj_ofReal _, ?_⟩
  rw [← Complex.ofReal_mul, ← hy]
  exact Complex.ext rfl (by simpa using h2)

/-- **Wenzl 1988, Theorem 3.6(b), over `ℂ`**: there is a Markov trace with `tr(e_i) = η` that factors over a star
representation of `H_∞(q)` if and only if `η = a_{-k}(q)` for some `1 ≤ k ≤ e - 1`. The other statements are the
second part of `wenzl_theorem_3_6_b`. -/
theorem exists_markov_factors_iff {u : ℂˣ} {e : ℕ} (hu : star (u : ℂ) = ((u⁻¹ : ℂˣ) : ℂ)) (h : Root u e)
    (hp : PosRoot u e) (η : ℂ) :
    (∃ (τ : TraceTower (u : ℂ) ((u⁻¹ : ℂˣ) : ℂ)) (ρ : StarRep.{0, 0} u hu), τ.IsMarkov η ∧ FactorsOver τ ρ)
      ↔ ∃ k : ℕ, 1 ≤ k ∧ k < e ∧ η = coeff (u : ℂ) ((u⁻¹ : ℂˣ) : ℂ) (-k) :=
  (wenzl_theorem_3_6_b hu h hp exists_sqrt_of_nonneg).1 η

end QOU.WenzlPath.Alcove
