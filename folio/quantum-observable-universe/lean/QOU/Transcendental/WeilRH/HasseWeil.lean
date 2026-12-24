import QOU.MathlibExt.CurveRH.Main

/-!
# The Hasse–Weil theorem for every curve over a finite field

`F` is a finite separable extension of `k(x)`, `k` a finite field with `q` elements, `g` its genus
and `e` the degree of its field of constants over `k`. No hypothesis on `F` is made: `k` need not
be algebraically closed in `F`, and `F` need not have a rational place.

* `hasse_weil`: the numerator `L` of the zeta function factors as `∏ (1 - α_i X)` with `2 g`
  factors, `N_r = [e ∣ r] e (1 + q ^ r) - ∑ α_i ^ r`, `α ↦ q / α` permutes the `α_i`,
  `|α_i|² = q`, and `(N_r - [e ∣ r] e (1 + q ^ r))² ≤ (2 g)² q ^ r`.
* `hasse_weil_curve`: the case `e = 1` of a geometrically irreducible curve, with the zeta
  function `Z = L / ((1 - X) (1 - q X))`, together with the fact that Bring's curve over a field
with `10 ≠ 0` is such a curve, of genus 4. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

universe u

namespace RiemannRoch

variable (k : Type*) [Field k] [Finite k] (F : Type u) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The Hasse–Weil theorem** for every function field over a finite field, with any field of
constants. -/
theorem hasse_weil :
    (∃ α : Fin (2 * genus k F) → ℂ,
      (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X) ∧
      (∀ r, 0 < r → (placeCount k F r : ℂ) =
        (if constDeg k F ∣ r then (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ r) else 0) -
          ∑ i, α i ^ r) ∧
      (∃ σ : Equiv.Perm (Fin (2 * genus k F)), ∀ i, α i * α (σ i) = Nat.card k) ∧
      ∀ i, Complex.normSq (α i) = Nat.card k) ∧
    ∀ r, 0 < r → ((placeCount k F r : ℝ) -
      (if constDeg k F ∣ r then (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ r) else 0)) ^ 2 ≤
        (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  exact ⟨⟨α, hα, hN, ⟨σ, hσ⟩, (curveRH_iff_normSq (ne_zero_of_pairing hσ) hα).1 curveRH⟩,
    fun r hr => sq_placeCount_sub_le' curveRH hr⟩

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
        ∀ i, Complex.normSq (α i) = Nat.card k) ∧
      ∀ r, 0 < r → ((placeCount k F r : ℝ) - (Nat.card k : ℝ) ^ r - 1) ^ 2 ≤
        (2 * genus k F : ℝ) ^ 2 * (Nat.card k : ℝ) ^ r) ∧
    ∀ z : Fin 5 → F, IsBring k z → (2 : k) ≠ 0 → (5 : k) ≠ 0 →
      genus k F = 4 ∧ ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := by
  refine ⟨fun hk => ⟨curveZeta_rational_of_closed k F hk, ?_,
    fun r hr => sq_placeCount_sub_le hk curveRH hr⟩, fun z hz h2 h5 =>
    ⟨(hz.genus_eq h2 h5).1, hz.closed' h2 h5⟩⟩
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots_of_closed k F ℂ (card_ne_zero_complex k) hk
  exact ⟨α, hα, hN, ⟨σ, hσ⟩, (curveRH_iff_normSq (ne_zero_of_pairing hσ) hα).1 curveRH⟩

end RiemannRoch
