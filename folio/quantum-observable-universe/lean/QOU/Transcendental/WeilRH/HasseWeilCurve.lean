import QOU.Transcendental.WeilRH.HasseWeil

/-!
# The Hasse–Weil theorem for a geometrically irreducible curve

`hasse_weil_curve`: for a function field `F` over a finite field `k` in which `k` is
algebraically closed, the zeta function is `L / ((1 - X) (1 - q X))`, `L = ∏ (1 - α_i X)` with
`2 g` factors, `N_r = q ^ r + 1 - ∑ α_i ^ r`, `α ↦ q / α` permutes the `α_i`, `|α_i|² = q` and
`(N_r - q ^ r - 1)² ≤ (2 g)² q ^ r`; and Bring's curve over a field with `10 ≠ 0` is such a
function field, of genus 4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

universe u

namespace RiemannRoch

variable (k : Type*) [Field k] [Finite k] (F : Type u) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The Hasse–Weil theorem for a geometrically irreducible curve**, and Bring's curve as the
case of genus 4. -/
theorem hasse_weil_curve :
    ((∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) →
      (((1 - X) * (1 - C (Nat.card k : ℤ) * X) : ℤ[X]) : PowerSeries ℤ) * curveZeta k F =
        (lPoly k F : PowerSeries ℤ) ∧
      (∃ α : Fin (2 * genus k F) → ℂ,
        (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X) ∧
        (∀ r, 0 < r → (placeCount k F r : ℂ) = (Nat.card k : ℂ) ^ r + 1 - ∑ i, α i ^ r) ∧
        (∃ σ : Equiv.Perm (Fin (2 * genus k F)), ∀ i, α i * α (σ i) = Nat.card k) ∧
        ∀ i, ‖α i‖ ^ 2 = (Nat.card k : ℝ)) ∧
      ∀ r, 0 < r → ((placeCount k F r : ℝ) - (Nat.card k : ℝ) ^ r - 1) ^ 2 ≤
        (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r) ∧
    ∀ z : Fin 5 → F, IsBring k z → (2 : k) ≠ 0 → (5 : k) ≠ 0 →
      genus k F = 4 ∧ ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := by
  refine ⟨fun hk => ⟨curveZeta_rational_of_closed k F hk, ?_,
    fun r hr => sq_placeCount_sub_le hk curveRH hr⟩, fun z hz h2 h5 =>
    ⟨(hz.genus_eq h2 h5).1, hz.closed' h2 h5⟩⟩
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots_of_closed k F ℂ (card_ne_zero_complex k) hk
  exact ⟨α, hα, hN, ⟨σ, hσ⟩, fun i => by
    rw [← Complex.normSq_eq_norm_sq]
    exact (curveRH_iff_normSq (ne_zero_of_pairing hσ) hα).1 curveRH i⟩

end RiemannRoch
