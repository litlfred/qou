import QOU.Nuclear.SymmetryContentIdentities
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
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
   multiplicity `m₋`, then `2(q m₊ - q⁻¹ m₋) = (q - q⁻¹) f + (q + q⁻¹)(m₊ - m₋)`, with `f = m₊ + m₋`.
   Everything is stated over a commutative ring, division-free.
3. `FrobeniusTwoRowRatio` (proved in `QOU.Nuclear.FrobeniusTwoRow`) gives `r = C(λ)/binom(A,2)` on the two-row Specht
   module (Frobenius 1900, Ingram 1950). The multiplicities do not depend on `q` (Tits deformation,
   Geck–Pfeiffer 2000 §8.1). `bond_average` then gives
   `τ(Σ_E X_e) = f · |E| · ((q - q⁻¹)/2 + (q + q⁻¹) C(λ)/(A(A-1)))`, proved multiplied out by `4A(A-1)`.
   This is linear in `C(λ)` at every `q`: no `[2T+1]_q` and no `sinh` growth.
4. `bounded_of_coordination`: if every nucleon has at most `z` bonds (`2|E(A)| ≤ zA`), the pair weight
   `2|E|/(A(A-1))` satisfies `0 ≤ A·α(A) ≤ 2z`. That gives `O(A)` bulk plus `O(T²/A)` isospin.
5. `boundedCoordination_of_range`: bonds of range at most `N` (for example the precision radius `N_ε` of
   filtered locality, `QOU/MassTheory/MTower/FilteredLocality.lean`) number at most `N · A`, so bounded
   coordination holds with `z = 2N`.
   `blocks_bond_count`: blocks of at most `k` strands, all-pairs inside each block, give `2|E| ≤ (k-1)A`
   (deuteron pairs `z = 1`; α tetrahedra, the complete graph `K₄`, `z = 3`).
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

/-! ## 2. Two-eigenvalue trace

Everything is division-free over a commutative ring: `qi` stands for `q⁻¹` (no relation is needed), and
the content enters doubled twice, `4 C(λ) = A² - 4A + 4T(T+1)`, as in `weighted_twoRow_content`. -/

section Ring
variable {R : Type*} [CommRing R]

/-- Trace of an element with eigenvalues `q` (multiplicity `mp`) and `-qi` (multiplicity `mm`), doubled:
`2(q mp - qi mm) = (q - qi) f + (q + qi)(mp - mm)`, with `f = mp + mm`. -/
theorem twoEigen_trace (q qi f mp mm : R) (hsum : mp + mm = f) :
    2 * (q * mp - qi * mm) = (q - qi) * f + (q + qi) * (mp - mm) := by
  linear_combination (q - qi) * hsum

/-- Four times the two-row content: `4 C(A/2+T, A/2-T) = A² - 4A + 4T(T+1)`. -/
def twoRowC4 (A T : R) : R := A ^ 2 - 4 * A + 4 * (T * (T + 1))

/-- `twoRowC4` is twice the proved doubled two-row content of `SymmetryContentIdentities`. -/
theorem twoRowC4_eq (a T : R) :
    twoRowC4 (2 * a) T = 2 * (rowContent2 1 (a + T) + rowContent2 2 (a - T)) := by
  rw [twoRow_content]; unfold twoRowC4; ring

/-- The Frobenius ratio (Frobenius 1900; Ingram 1950), proved for every two-row shape in
`QOU.Nuclear.FrobeniusTwoRow.frobeniusTwoRowRatio`. On the two-row Specht module `S^(A/2+T, A/2-T)` of
dimension `f`, the generator `T_1` has eigenvalue `q` with multiplicity `mp` and `-q⁻¹` with
multiplicity `mm`. Their difference is the transposition character, `χ(τ)/f = C(λ)/binom(A,2)`,
written without division as `2A(A-1)(mp - mm) = f · 4C(λ)`. Stated here as
a class, so that `bond_average` is pure algebra. -/
class FrobeniusTwoRowRatio (A T f mp mm : R) : Prop where
  dim : mp + mm = f
  ratio : 2 * A * (A - 1) * (mp - mm) = f * twoRowC4 A T

/-- **Bond average.** Under the Frobenius ratio, `|E|` bond terms (each a conjugate of `T_1`) have
trace `f |E| ((q - q⁻¹)/2 + (q + q⁻¹) C(λ)/(A(A-1)))` on the isospin-`T` Specht module. Written
without division (multiplied by `4A(A-1)`):
`4A(A-1) |E| (q mp - qi mm) = f |E| (2A(A-1)(q - qi) + (q + qi) · 4C(λ))`. -/
theorem bond_average (A T f mp mm q qi : R) (E : ℕ) [h : FrobeniusTwoRowRatio A T f mp mm] :
    4 * A * (A - 1) * ((E : R) * (q * mp - qi * mm)) =
      f * (E : R) * (2 * A * (A - 1) * (q - qi) + (q + qi) * twoRowC4 A T) := by
  linear_combination (E : R) * 2 * A * (A - 1) * (q - qi) * h.dim
    + (E : R) * (q + qi) * h.ratio

end Ring

/-! ## 3. Bounded coordination gives extensivity -/

section Ordered
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `α` is the pair weight of the bond count `E(A)`: `A(A-1) α(A) = 2|E(A)|`, i.e. `α = 2|E|/(A(A-1))`,
the factor multiplying `C(λ)` in `bond_average`. -/
class IsBondPairWeight (E : ℕ → ℕ) (α : ℕ → F) : Prop where
  weight : ∀ A : ℕ, 2 ≤ A → (A : F) * ((A : F) - 1) * α A = 2 * (E A : F)

/-- Bounded coordination: every nucleon has at most `z` bonds, so `2|E(A)| ≤ zA`. -/
class BoundedCoordination (E : ℕ → ℕ) : Prop where
  bound : ∃ z : ℕ, ∀ A : ℕ, 2 * E A ≤ z * A

/-- Weaker than `ExtensivePairWeight`: the pair weight is `O(1/A)`, with `0 ≤ A·α(A) ≤ c` for `A ≥ 2`.
This is what any bounded bond graph satisfies (`bounded_of_coordination`). -/
class BoundedPairWeight (α : ℕ → F) : Prop where
  bounded : ∃ c : F, ∀ A : ℕ, 2 ≤ A → 0 ≤ (A : F) * α A ∧ (A : F) * α A ≤ c

/-- Bounded coordination makes the bond pair weight `O(1/A)`, with `A·α(A) ≤ 2z`. -/
theorem bounded_of_coordination (E : ℕ → ℕ) (α : ℕ → F) [hw : IsBondPairWeight E α]
    [h : BoundedCoordination E] : BoundedPairWeight α := by
  obtain ⟨z, hz⟩ := h.bound
  refine ⟨⟨2 * z, fun A hA => ?_⟩⟩
  have hA2 : (2 : F) ≤ A := by exact_mod_cast hA
  have hpos : (0 : F) < (A : F) - 1 := by linarith
  have hw' : ((A : F) * α A) * ((A : F) - 1) = 2 * (E A : F) := by
    rw [← hw.weight A hA]; ring
  have hzA : (2 * E A : F) ≤ z * A := by exact_mod_cast hz A
  have hz0 : (0 : F) ≤ z := by positivity
  have hE0 : (0 : F) ≤ E A := by positivity
  constructor
  · by_contra hneg
    push_neg at hneg
    have : ((A : F) * α A) * ((A : F) - 1) < 0 := mul_neg_of_neg_of_pos hneg hpos
    linarith
  · by_contra hgt
    push_neg at hgt
    have h1 : (2 * (z : F)) * ((A : F) - 1) < ((A : F) * α A) * ((A : F) - 1) :=
      mul_lt_mul_of_pos_right hgt hpos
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

/-- **Blocks of bounded size.** If the strands are split into blocks of at most `k` strands and every pair
inside a block is bonded (the full twist of each block), the bond count obeys `2|E| ≤ (k - 1) A`. So each
nucleon has at most `k - 1` partners: a deuteron pair (`k = 2`) gives `z = 1`, and an α tetrahedron
(`k = 4`, the complete graph `K₄`) gives `z = 3`. -/
theorem blocks_bond_count {ι : Type*} (s : Finset ι) (b : ι → ℕ) (k : ℕ) (hk : ∀ i ∈ s, b i ≤ k) :
    2 * ∑ i ∈ s, (b i).choose 2 ≤ (k - 1) * ∑ i ∈ s, b i := by
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_le_sum fun i hi => ?_
  rw [mul_comm 2, Nat.choose_two_right, Nat.div_mul_cancel (Nat.even_mul_pred_self (b i)).two_dvd]
  have := hk i hi
  rw [mul_comm (k - 1)]
  exact Nat.mul_le_mul_left _ (by omega)

/-- The α tetrahedron is the complete graph on 4 strands: 6 bonds. A deuteron pair has 1. -/
theorem tetrahedron_bonds : (4 : ℕ).choose 2 = 6 ∧ (2 : ℕ).choose 2 = 1 := by decide

/-- A tree (exactly `A - 1` bonds) gives `A · α(A) = 2` for every `A ≥ 2`: the exact `c/A` law with
`c = 2`. `ExtensivePairWeight` also asks for `A = 1`, where a lone nucleon has no bond, so it holds
only from `A = 2` on. -/
theorem tree_weight (α : ℕ → F) [hw : IsBondPairWeight (fun B => B - 1) α] (A : ℕ) (hA : 2 ≤ A) :
    (A : F) * α A = 2 := by
  have hA2 : (2 : F) ≤ A := by exact_mod_cast hA
  have hpos : (0 : F) < (A : F) - 1 := by linarith
  have hc : ((A - 1 : ℕ) : F) = (A : F) - 1 := by
    rw [Nat.cast_sub (by omega)]; simp
  have h := hw.weight A hA
  simp only [hc] at h
  have h' : ((A : F) - 1) * ((A : F) * α A) = ((A : F) - 1) * 2 := by linear_combination h
  rcases lt_trichotomy ((A : F) * α A) 2 with hlt | heq | hgt
  · have := mul_lt_mul_of_pos_left hlt hpos; linarith
  · exact heq
  · have := mul_lt_mul_of_pos_left hgt hpos; linarith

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
