import BraidKnotOctonion.JucysMurphySpectrum
import HeckeTemperleyLieb.MurphyProductScalar

/-!
# The full twist acts on each block of the Hecke algebra by `q^{2 c(λ)}`

`Δ²` is the full twist in `H_{n+1}(q)` and `c(λ) = ∑ (column − row)` over the cells of `λ`. On the
seminormal representation of shape `λ`, `|λ| = n + 1`, it is the scalar `q^{2 c(λ)}`
(`fullTwist_scalar`), over a commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units.
The full twist is the product of the Jucys–Murphy elements, whose eigenvalues are the `q^{2 c(x)}`,
`x ∈ λ`.

On three strands the scalars are `q^6`, `1`, `q^{-6}` for `(3)`, `(2,1)`, `(1,1,1)`.

LaTeX label: `prop:twist-block-constraints`

-- Ref: [wenzl1988] §2
-- Ref: [ram1997-seminormal-representations] (3.20), Theorem 3.22
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.JucysMurphySpectrum

open HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TableauCells QOU.SchurWeyl.GenericParameter

variable {R : Type*} [CommRing R]

/-- Above the top degree the elementary symmetric elements vanish. -/
theorem elemSymmPrefix_of_lt {A : Type*} [Ring A] (f : ℕ → A) :
    ∀ m d : ℕ, m < d → elemSymmPrefix f m d = 0
  | 0, d + 1, _ => rfl
  | m + 1, d + 1, h => by
      rw [elemSymmPrefix, elemSymmPrefix_of_lt f m (d + 1) (by omega),
        elemSymmPrefix_of_lt f m d (by omega)]
      simp

/-- In top degree there is one term, the ordered product. -/
theorem elemSymmPrefix_self {A : Type*} [Ring A] (f : ℕ → A) :
    ∀ m : ℕ, elemSymmPrefix f m m = ((List.range m).map f).prod
  | 0 => rfl
  | m + 1 => by
      rw [elemSymmPrefix, elemSymmPrefix_of_lt f m (m + 1) (by omega), elemSymmPrefix_self f m,
        List.range_succ]
      simp

theorem esymm_card (s : Multiset R) : s.esymm s.card = s.prod := by
  induction s using Multiset.induction_on with
  | empty => simp [Multiset.esymm]
  | cons a s ih =>
    have h : s.esymm (s.card + 1) = 0 := by
      rw [Multiset.esymm, Multiset.powersetCard_eq_empty _ (Nat.lt_succ_self _)]
      simp
    rw [Multiset.card_cons, esymm_cons, h, zero_add, ih, Multiset.prod_cons]

/-- **The full twist acts on the block of `μ` by `q^{2 c(μ)}`.** -/
theorem fullTwist_scalar (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q) (n : ℕ)
    {μ : YoungDiagram} (hN : μ.cells.card = n + 1) :
    seminormalRepOf q qi hqi hq2 n hN (heckeFullTwist R q qi n) =
      rzpow q (2 * contentSum μ) • 1 := by
  have h1 : heckeFullTwist R q qi n = heckeJMElemSymm R q qi n (n + 1) := by
    rw [← heckeJM_listProd_eq_fullTwist, heckeJMElemSymm, elemSymmPrefix_self]
    exact congrArg List.prod (list_map_finRange_eq_map_range (n + 1) (heckeJM R q qi n))
  have h2 : (contentMultiset q μ).esymm (n + 1) = rzpow q (2 * contentSum μ) := by
    have h3 : (contentMultiset q μ).card = n + 1 := by
      rw [contentMultiset, Multiset.card_map]; exact hN
    have h4 : ∀ s : Finset (ℕ × ℕ), (s.val.map fun c => rzpow q (2 * cellContent c)).prod =
        rzpow q (2 * ∑ c ∈ s, cellContent c) := fun s => by
      induction s using Finset.cons_induction with
      | empty => simp
      | cons a s ha ih =>
        rw [Finset.cons_val, Multiset.map_cons, Multiset.prod_cons, ih, Finset.sum_cons, mul_add,
          rzpow_add (IsUnit.of_mul_eq_one (a := q) qi hqi)]
    rw [← h3, esymm_card]
    exact h4 μ.cells
  rw [h1, (jm_esymm_central_and_spectrum q qi hqi hq2 n (n + 1)).2 hN, h2]

end QOU.SchurWeyl.JucysMurphySpectrum
