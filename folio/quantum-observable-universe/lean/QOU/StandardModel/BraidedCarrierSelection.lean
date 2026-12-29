import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.Tactic

/-!
# The electroweak carrier selection in braided monoidal terms

The selection principle of `EWEulerBudget` (the q-ILP optimum under the Bring
capacity), stated with strands and q-cabling instead of Seifert genus.

## Strands

A carrier is a 2-strand object `X ⊗ X` with an endomorphism that is a power of
the **full twist** `β_{X,X} ≫ β_{X,X}`. Its `f`-th power, with *framing* `f`,
closes to the torus link `T(2, 2f)`. This is the `(2, 2f)` cable of the
unknot: q-cabling one framed strand of framing `f` into two parallel strands
gives exactly `(β ≫ β)^f` between them. Framings add under composition
(`carrier_add`). This uses only that we are in a braided monoidal category; no
symmetry, Hecke relation or `q` is involved.

## Cost

For a positive braid on `n` strands with `c` crossings whose closure has `μ`
components, Seifert's algorithm gives `2g = c - n - μ + 2`. For the carrier
`n = 2`, `μ = 2`, `c = 2f`, so `g = f - 1` (`carrier_genus`). In strand terms,
the cost of a carrier is **its number of full twists beyond the first**. The
first full twist is the Hopf link, the trivial endpoint.

## q-cabling and distinctness

In a Hecke quotient (`σ` with eigenvalues `q`, `-q⁻¹`), the framing-`f` full
twist acts on the two channels by `q^{2f}` and `q^{-2f}`. If `q` is not a root
of unity, different framings give different twist eigenvalues
(`twist_eigenvalue_injective`). So "distinct carriers" means "distinct
framings": the q-cabling distinguishes them, and the Hecke parameter `q` enters
only here.

## Selection

Choose distinct framings `f ≥ 2`, with total extra twisting
`Σ (f - 1) ≤ -χ(Σ₄) = 6` (the Bring capacity), and as many carriers as
possible. The unique optimum is `f ∈ {2, 3, 4}`, i.e. `T(2,4)`, `T(2,6)`,
`T(2,8)` (`framing_ilp_optimum`). This is the ILP of `EWEulerBudget`
transported along `g = f - 1`.

No `sorry`, ring-first, no division.
-/

namespace QOU.StandardModel.BraidedCarrierSelection

open CategoryTheory MonoidalCategory Finset

section Braided

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- The full twist on two parallel strands of `X`: the double braiding. -/
def fullTwist (X : C) : End (X ⊗ X) := End.of ((β_ X X).hom ≫ (β_ X X).hom)

/-- The carrier of framing `f`: `f` full twists, the `(2, 2f)` cable of the
    unknot. Its closure is `T(2, 2f)`. -/
def carrier (X : C) (f : ℕ) : End (X ⊗ X) := fullTwist X ^ f

/-- Framings add: stacking carriers composes their full twists. -/
theorem carrier_add (X : C) (a b : ℕ) :
    carrier X (a + b) = carrier X a * carrier X b := by
  unfold carrier; rw [pow_add]

/-- Framing zero is the identity on the two strands (the unlink). -/
theorem carrier_zero (X : C) : carrier X 0 = 1 := by
  unfold carrier; rw [pow_zero]

end Braided

/-- Seifert's genus count for a positive braid closure, doubled:
    `2g = c - n - μ + 2` (`c` crossings, `n` strands, `μ` components). -/
def twiceGenus (c n μ : ℤ) : ℤ := c - n - μ + 2

/-- **Cost in strand terms.** The framing-`f` carrier (2 strands, 2 components,
    `2f` crossings) has genus `f - 1`: its full twists beyond the first. -/
theorem carrier_genus (f : ℤ) : twiceGenus (2 * f) 2 2 = 2 * (f - 1) := by
  unfold twiceGenus; ring

/-- **q-cabling separates framings.** If `q ≠ 0` is not a root of unity in a domain,
    the twist eigenvalue `q^{2f}` determines the framing `f`. -/
theorem twist_eigenvalue_injective {R : Type*} [CommRing R] [IsDomain R] {q : R}
    (hq0 : q ≠ 0) (hq : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) {a b : ℕ}
    (h : q ^ (2 * a) = q ^ (2 * b)) : a = b := by
  have key : ∀ {x y : ℕ}, x < y → q ^ (2 * x) = q ^ (2 * y) → False := by
    intro x y hxy hxy'
    have hy : 2 * y = 2 * x + 2 * (y - x) := by omega
    rw [hy, pow_add] at hxy'
    have hne : q ^ (2 * x) ≠ 0 := pow_ne_zero _ hq0
    have h1 : q ^ (2 * (y - x)) = 1 :=
      (mul_left_cancel₀ hne (hxy'.symm.trans (mul_one _).symm))
    exact hq _ (by omega) h1
  by_contra hab
  rcases Nat.lt_or_gt_of_ne hab with hlt | hgt
  · exact key hlt h
  · exact key hgt h.symm

/-- Exhaustive table over framings `2..7`. -/
theorem framing_table :
    ∀ S ∈ (Icc 2 7 : Finset ℕ).powerset, ∑ f ∈ S, (f - 1) ≤ 6 →
      S.card ≤ 3 ∧ (S.card = 3 → S = {2, 3, 4}) := by
  decide

/-- Any feasible set of framings lies in `[2, 7]`. -/
theorem framing_subset {S : Finset ℕ} (h2 : ∀ f ∈ S, 2 ≤ f)
    (hcap : ∑ f ∈ S, (f - 1) ≤ 6) : S ⊆ Icc 2 7 := by
  intro f hf
  have hle : f - 1 ≤ ∑ x ∈ S, (x - 1) :=
    Finset.single_le_sum (f := fun x => x - 1) (fun _ _ => Nat.zero_le _) hf
  exact Finset.mem_Icc.mpr ⟨h2 f hf, by omega⟩

/-- **Selection in strand terms.** Distinct framings `f ≥ 2` with total extra
    twisting at most the Bring capacity `6` number at most three, and three is
    reached only by `{2, 3, 4}`: the carriers `T(2,4), T(2,6), T(2,8)`. -/
theorem framing_ilp_optimum {S : Finset ℕ} (h2 : ∀ f ∈ S, 2 ≤ f)
    (hcap : ∑ f ∈ S, (f - 1) ≤ 6) :
    S.card ≤ 3 ∧ (S.card = 3 → S = {2, 3, 4}) :=
  framing_table S (Finset.mem_powerset.mpr (framing_subset h2 hcap)) hcap

end QOU.StandardModel.BraidedCarrierSelection
