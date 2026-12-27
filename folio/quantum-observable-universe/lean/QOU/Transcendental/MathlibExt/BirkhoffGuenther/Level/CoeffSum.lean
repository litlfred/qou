import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.ConvergentMap

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `coeff_sum`

A step of `Level`.

Archimedean step: T2 coeff_sum
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

/-- The entries `z^(μ i) a i j` of the block diagonal part. -/
noncomputable def diagPart (μ : ι → ℤ) (a : ι → ι → R) (i j : ι) : convLaurent R :=
    monomial (μ i) (a i j)

/-- The polynomials `Σ c_m z^m` with `μ i ≤ m < μ j`. -/
def window (R : Type*) [NormedCommRing R] (μ : ι → ℤ) (i j : ι) : AddSubgroup (convLaurent R) where
  carrier := {f | ∀ m, ¬(μ i ≤ m ∧ m < μ j) → (f : HahnSeries ℤ R).coeff m = 0}
  add_mem' h h' m hm := by
    rw [Subring.coe_add, coeff_add, h m hm, h' m hm, add_zero]
  zero_mem' m _ := rfl
  neg_mem' h m hm := by rw [Subring.coe_neg, coeff_neg, h m hm, neg_zero]

theorem coeff_sum (F : ι → convLaurent R) (m : ℤ) :
    ((∑ l, F l : convLaurent R) : HahnSeries ℤ R).coeff m = ∑ l,
        (F l : HahnSeries ℤ R).coeff m := by
  rw [AddSubmonoidClass.coe_finset_sum, HahnSeries.coeff_sum]

end MathlibExt.BirkhoffGuenther
