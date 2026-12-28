import QOU.Transcendental.MassTheory.QProductZerosNotCusps
import Mathlib.Data.Complex.Basic

/-!
# The zeros of a `q`-product are no cusps: every item in one theorem

`q_product_zeros_every_item` states together the three items of the page.

Archimedean step: T3 q_product_zeros_every_item
-/

namespace QOU.Transcendental.MassTheory.QProductZerosNotCusps

open QOU.Core.QPochhammerPoleCount QOU.MassTheory.QProductZerosNotCusps Filter Topology

/-- **The zeros of a `q`-product are no cusps.** -/
theorem q_product_zeros_every_item :
    (∀ {K : Type*} [CommRing K] [IsDomain K] (q : K) (n : ℕ), 1 ≤ n → ∀ P : Prop,
      ¬ ∀ x : K, ∏ k ∈ Finset.range n, (1 - x * q ^ k) = 0 ↔ P) ∧
    (∀ (q : ℝ) (n : ℕ) (x : ℂ), ∏ k ∈ Finset.range n, (1 - x * (q : ℂ) ^ k) = 0 → x.im = 0) ∧
    (∀ q x : ℝ, 1 < q → x ≠ 0 → (∀ k : ℕ, x * q ^ k ≠ 1) →
      (∀ n, ∏ k ∈ Finset.range n, (1 - x * q ^ k) ≠ 0) ∧
      Tendsto (fun n => (∏ k ∈ Finset.range n, (1 - x * q ^ k))⁻¹) atTop (𝓝 0) ∧
      ∀ V : ℝ, V ≠ 0 →
        ¬ Tendsto (fun n => (∏ k ∈ Finset.range n, (1 - x * q ^ k))⁻¹) atTop (𝓝 V)) := by
  refine ⟨fun q n hn P => no_condition_free_of_x q hn P, fun q n x h => ?_, fun q x hq hx hk =>
    ⟨fun n => Finset.prod_ne_zero_iff.2 fun k _ => sub_ne_zero.2 (hk k).symm,
      tendsto_zero_and_not_volume hq hx⟩⟩
  exact Complex.conj_eq_iff_im.1 (root_star_eq (Complex.conj_ofReal q) h)

end QOU.Transcendental.MassTheory.QProductZerosNotCusps
