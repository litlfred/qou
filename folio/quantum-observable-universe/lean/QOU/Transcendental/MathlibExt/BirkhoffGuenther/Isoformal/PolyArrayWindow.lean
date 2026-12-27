import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level

/-!
# Isoformal classes with integral slopes form an affine space: `polyArray_window`

A step of `Isoformal`.

Archimedean step: T2 polyArray_window
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [NormedCommRing R] {μ : ι → ℤ}

/-- The array of polynomials with the coordinates `c`. -/
noncomputable def polyArray (c : Place μ → R) (i j : ι) : convLaurent R :=
  ⟨∑ m : Finset.Ico (μ i) (μ j), single m.1 (c ⟨(i, j), m⟩),
    (convLaurent R).sum_mem fun m _ => (monomial m.1 (c ⟨(i, j), m⟩)).2⟩

/-- The array with coordinates `c` is strictly upper, with entries in the windows. -/
theorem polyArray_window (c : Place μ → R) :
    Upper μ (polyArray c) ∧ ∀ i j, polyArray c i j ∈ window R μ i j := by
  have key : ∀ i j n, ¬(μ i ≤ n ∧ n < μ j) → (polyArray c i j : HahnSeries ℤ R).coeff n = 0 :=
    fun i j n hn => (coeff_sum_single (fun m => c ⟨(i, j), m⟩) n).trans
      (dif_neg (by rwa [Finset.mem_Ico]))
  refine ⟨fun i j h => ?_, key⟩
  refine Subtype.ext (HahnSeries.ext (funext fun n => ?_))
  exact key i j n fun e => h (lt_of_le_of_lt e.1 e.2)

end MathlibExt.BirkhoffGuenther
