import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Complex.Basic

/-!
# A Laurent polynomial is analytic away from zero

Archimedean step: T3 exists_analytic
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology

open LaurentPolynomial in
/-- The values of a Laurent polynomial at units come from a function analytic away from `0`. -/
theorem exists_analytic (P : ℂ[T;T⁻¹]) : ∃ G : ℂ → ℂ, (∀ z ≠ 0, AnalyticAt ℂ G z) ∧
    ∀ x : ℂˣ, G x = eval₂ (RingHom.id ℂ) x P := by
  induction P using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨G, h1, h2⟩ := hp
    obtain ⟨H, h3, h4⟩ := hq
    exact ⟨fun z => G z + H z, fun z hz => (h1 z hz).add (h3 z hz), fun x => by
      simp only [h2, h4, map_add]⟩
  | C_mul_T n a =>
    exact ⟨fun z => a * z ^ n, fun z hz => analyticAt_const.mul (analyticAt_id.zpow hz),
      fun x => by simp [eval₂_C_mul_T]⟩

end QOU.Transcendental.QCalculus.ModularLaw
