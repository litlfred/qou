import QOU.Nuclear.SymmetryContentIdentities
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Extensivity of the isospin term from bond locality (bean qou-8d6i, strategy Critique 1)

The full twist `θ_A = J_1 ⋯ J_A` sums over all `A(A-1)/2` pairs of strands, so its log is the content
`C(λ) = A²/4 - A + T(T+1)`, which is `O(A²)`. This file proves that a bond sum is extensive with no `1/A`
put in by hand. A bond sum is a sum over a set `E` of strand pairs, each term a braid conjugate of the
generator `T_1`.

1. `sum_conj_trace`: any trace that is invariant under conjugation sends a sum of `|E|` conjugates of
   `x` to `|E| · τ(x)`. Characters are class functions, so only the bond count survives.
2. `twoEigen_trace`: if `T_1` acts with eigenvalue `q` with multiplicity `m₊` and `-q⁻¹` with
   multiplicity `m₋`, then `q m₊ - q⁻¹ m₋ = f((q - q⁻¹)/2 + (q + q⁻¹)/2 · r)`, where `f = m₊ + m₋`
   and `r = (m₊ - m₋)/f`.
3. `FrobeniusTwoRowRatio` (cited, not proved here) gives `r = C(λ)/binom(A,2)` on the two-row Specht
   module (Frobenius 1900, Ingram 1950). The multiplicities do not depend on `q` (Tits deformation,
   Geck–Pfeiffer 2000 §8.1). `bond_average` then gives
   `A(A-1) · τ(Σ_E X_e) = f · |E| · (A(A-1)(q - q⁻¹)/2 + (q + q⁻¹) C(λ))`.
   This is linear in `C(λ)` at every `q`: no `[2T+1]_q` and no `sinh` growth.
4. `bounded_of_coordination`: if every nucleon has at most `z` bonds (`2|E(A)| ≤ zA`), the pair weight
   `2|E|/(A(A-1))` satisfies `0 ≤ A·α(A) ≤ 2z`. That gives `O(A)` bulk plus `O(T²/A)` isospin.
5. `boundedCoordination_of_range`: bonds of range at most `N` (for example the precision radius `N_ε` of
   filtered locality, `QOU/MassTheory/MTower/FilteredLocality.lean`) number at most `N · A`, so bounded
   coordination holds with `z = 2N`.
6. `tree_weight`: for exactly `A - 1` bonds (any tree), `A · α(A) = 2` for every `A ≥ 2`. That is the
   `c/A` law of `ExtensivePairWeight` with `c = 2`. A general bond graph gives `z/(A-1)` up to
   surface terms, not exactly `c/A`. `BoundedPairWeight` is the statement that bonds satisfy.
7. `allPairs_not_bounded` (no-go): the all-pairs weight `α ≡ 1`, which is the full twist, is not
   `BoundedPairWeight`.

This is the trace counterpart of `QOU.Nuclear.IsospinTwistWrithe`, which proves the same count for the
block log-determinant: there the coefficient of `T(T+1)` is `e(w)/(N(N-1))`, with `e` the writhe. Here a
bond is one conjugate of `T_1`, which is one letter of writhe, and the coefficient is `2|E|/(A(A-1))`.

No measured value appears. What this does NOT prove: that the nuclear isospin energy is a bond sum, or
that the multiplet-averaged trace is the reading that the binding pipeline uses. Those stay readings.
-/

namespace QOU.Nuclear.BondCountExtensivity

open Finset QOU.Nuclear.SymmetryContentIdentities

/-! ## 1. Class functions see only the bond count -/

/-- A trace that is invariant under conjugation sends a sum of `|E|` conjugates of `x` to `|E| τ(x)`. -/
theorem sum_conj_trace {M F : Type*} [Monoid M] [AddCommMonoid F] {ι : Type*} (E : Finset ι)
    (τ : M → F) (hconj : ∀ (g : Mˣ) (y : M), τ (g * y * ↑g⁻¹) = τ y) (g : ι → Mˣ) (x : M) :
    ∑ e ∈ E, τ (g e * x * ↑(g e)⁻¹) = E.card • τ x := by
  rw [Finset.sum_congr rfl (fun e _ => hconj (g e) x), Finset.sum_const]

/-! ## 2. Two-eigenvalue trace -/

section Field
variable {F : Type*} [Field F] [CharZero F]

/-- Trace of an element with eigenvalues `q` (multiplicity `mp`) and `-q⁻¹` (multiplicity `mm`). -/
theorem twoEigen_trace (q f r mp mm : F) (hsum : mp + mm = f) (hdiff : mp - mm = f * r) :
    q * mp - q⁻¹ * mm = f * ((q - q⁻¹) / 2 + (q + q⁻¹) / 2 * r) := by
  linear_combination ((q - q⁻¹) / 2) * hsum + ((q + q⁻¹) / 2) * hdiff

/-- Two-row content `C(A/2+T, A/2-T) = A²/4 - A + T(T+1)`, over a field. -/
def twoRowC (A T : F) : F := A ^ 2 / 4 - A + T * (T + 1)

/-- `twoRowC` agrees with the proved doubled two-row content of `SymmetryContentIdentities`. -/
theorem twoRowC_eq (a T : F) :
    2 * twoRowC (2 * a) T = rowContent2 1 (a + T) + rowContent2 2 (a - T) := by
  rw [twoRow_content]; unfold twoRowC; ring

/-- CITED (Frobenius 1900; Ingram 1950; for the Hecke algebra the multiplicities are those at `q = 1`
by Tits deformation, Geck–Pfeiffer 2000 §8.1). On the two-row Specht module `S^(A/2+T, A/2-T)` of
dimension `f`, the generator `T_1` has eigenvalue `q` with multiplicity `mp` and `-q⁻¹` with
multiplicity `mm`. Their difference is the transposition character, `χ(τ)/f = C(λ)/binom(A,2)`,
written without division. Stated as a hypothesis class, not proved here. -/
class FrobeniusTwoRowRatio (A T f mp mm : F) : Prop where
  dim : mp + mm = f
  ratio : A * (A - 1) * (mp - mm) = f * (2 * twoRowC A T)

/-- **Bond average.** Under the cited Frobenius ratio, `|E|` bond terms (each a conjugate of `T_1`) have
trace `f |E| ((q - q⁻¹)/2 + (q + q⁻¹) C(λ)/(A(A-1)))` on the isospin-`T` Specht module, written
without division. -/
theorem bond_average (A T f mp mm q : F) (E : ℕ) [h : FrobeniusTwoRowRatio A T f mp mm] :
    A * (A - 1) * ((E : F) * (q * mp - q⁻¹ * mm)) =
      f * (E : F) * (A * (A - 1) * ((q - q⁻¹) / 2) + (q + q⁻¹) * twoRowC A T) := by
  linear_combination (E : F) * A * (A - 1) * ((q - q⁻¹) / 2) * h.dim
    + (E : F) * ((q + q⁻¹) / 2) * h.ratio

end Field

/-! ## 3. Bounded coordination gives extensivity -/

section Ordered
variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

/-- Pair weight of a bond count `E(A)`: the factor `2|E|/(A(A-1))` multiplying `C(λ)` in `bond_average`. -/
def bondPairWeight (E : ℕ → ℕ) (A : ℕ) : F := 2 * (E A : F) / ((A : F) * ((A : F) - 1))

/-- Bounded coordination: every nucleon has at most `z` bonds, so `2|E(A)| ≤ zA`. -/
class BoundedCoordination (E : ℕ → ℕ) : Prop where
  bound : ∃ z : ℕ, ∀ A : ℕ, 2 * E A ≤ z * A

/-- Weaker than `ExtensivePairWeight`: the pair weight is `O(1/A)`, with `0 ≤ A·α(A) ≤ c` for `A ≥ 2`.
This is what any bounded bond graph satisfies (`bounded_of_coordination`). -/
class BoundedPairWeight (α : ℕ → F) : Prop where
  bounded : ∃ c : F, ∀ A : ℕ, 2 ≤ A → 0 ≤ (A : F) * α A ∧ (A : F) * α A ≤ c

theorem mul_bondPairWeight (E : ℕ → ℕ) (A : ℕ) (hA : 2 ≤ A) :
    (A : F) * bondPairWeight E A = 2 * (E A : F) / ((A : F) - 1) := by
  have h1 : (1 : F) < A := by exact_mod_cast hA
  have hA0 : (A : F) ≠ 0 := by positivity
  have hA1 : (A : F) - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt h1)
  unfold bondPairWeight
  field_simp

/-- Bounded coordination makes the bond pair weight `O(1/A)`, with `A·α(A) ≤ 2z`. -/
instance bounded_of_coordination (E : ℕ → ℕ) [h : BoundedCoordination E] :
    BoundedPairWeight (bondPairWeight (F := F) E) where
  bounded := by
    obtain ⟨z, hz⟩ := h.bound
    refine ⟨2 * z, fun A hA => ?_⟩
    have h1 : (1 : F) < A := by exact_mod_cast hA
    have hpos : (0 : F) < (A : F) - 1 := sub_pos.mpr h1
    rw [mul_bondPairWeight E A hA]
    refine ⟨by positivity, ?_⟩
    rw [div_le_iff₀ hpos]
    have hzA : (2 * E A : F) ≤ z * A := by exact_mod_cast hz A
    have hA2 : (2 : F) ≤ A := by exact_mod_cast hA
    have hz0 : (0 : F) ≤ z := by positivity
    nlinarith

/-- Bonds of range at most `N` among `A` strands: pairs `i < j < A` with `j ≤ i + N`. -/
def rangePairs (N A : ℕ) : Finset (ℕ × ℕ) :=
  ((range A) ×ˢ (range A)).filter (fun p => p.1 < p.2 ∧ p.2 ≤ p.1 + N)

/-- At most `N · A` bonds have range at most `N`. -/
theorem card_rangePairs_le (N A : ℕ) : (rangePairs N A).card ≤ N * A := by
  have h : (rangePairs N A).card ≤ ((range A) ×ˢ (range N)).card := by
    refine Finset.card_le_card_of_injOn (fun p => (p.1, p.2 - p.1 - 1)) ?_ ?_
    · intro p hp
      simp only [rangePairs, Finset.coe_filter, Finset.mem_product, Finset.mem_range,
        Set.mem_setOf_eq] at hp
      simp only [Finset.coe_product, Finset.coe_range, Set.mem_prod, Set.mem_Iio]
      omega
    · intro p hp p' hp' he
      simp only [rangePairs, Finset.coe_filter, Finset.mem_product, Finset.mem_range,
        Set.mem_setOf_eq] at hp hp'
      simp only [Prod.mk.injEq] at he
      ext <;> omega
  rw [Finset.card_product, Finset.card_range, Finset.card_range] at h
  linarith [Nat.mul_comm A N]

/-- **Finite range gives bounded coordination.** If every bond has range at most `N` (the precision
radius `N_ε` of filtered locality), then `2|E(A)| ≤ 2N · A`. -/
instance boundedCoordination_of_range (N : ℕ) :
    BoundedCoordination (fun A => (rangePairs N A).card) where
  bound := ⟨2 * N, fun A => by have := card_rangePairs_le N A; nlinarith⟩

/-- A tree (exactly `A - 1` bonds) gives `A · α(A) = 2` for every `A ≥ 2`: the exact `c/A` law with
`c = 2`. `ExtensivePairWeight` also asks for `A = 1`, where a lone nucleon has no bond, so it holds
only from `A = 2` on. -/
theorem tree_weight (A : ℕ) (hA : 2 ≤ A) :
    (A : F) * bondPairWeight (fun B => B - 1) A = 2 := by
  have h1 : (1 : F) < A := by exact_mod_cast hA
  have hA1 : (A : F) - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt h1)
  rw [mul_bondPairWeight _ A hA]
  have hc : ((A - 1 : ℕ) : F) = (A : F) - 1 := by
    rw [Nat.cast_sub (by omega)]; simp
  simp only [hc]
  field_simp

omit [IsStrictOrderedRing F] in
/-- An exactly extensive weight in the sense of `ExtensivePairWeight` is `BoundedPairWeight` when its
constant is used as the bound and the weight is nonnegative. -/
theorem bounded_of_extensive (α : ℕ → F) [h : ExtensivePairWeight α] :
    BoundedPairWeight α := by
  obtain ⟨c, hc, hα⟩ := h.extensive_bulk
  exact ⟨⟨c, fun A hA => by rw [hα A (by omega)]; exact ⟨hc.le, le_rfl⟩⟩⟩

/-- **No-go for the full twist.** The all-pairs weight `α ≡ 1` (every pair of strands bonded, which is
the full twist and gives the raw content `C(λ)`) is not `BoundedPairWeight`: `A · 1` is unbounded. -/
theorem allPairs_not_bounded [Archimedean F] : ¬ BoundedPairWeight (fun _ : ℕ => (1 : F)) := by
  rintro ⟨c, hc⟩
  obtain ⟨n, hn⟩ := exists_nat_gt c
  have := (hc (n + 2) (by omega)).2
  push_cast at this
  linarith

end Ordered

end QOU.Nuclear.BondCountExtensivity
