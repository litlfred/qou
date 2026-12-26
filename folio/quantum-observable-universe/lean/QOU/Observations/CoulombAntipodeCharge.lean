import QOU.Core.ReebStepReadings
import Mathlib.Algebra.MonoidAlgebra.Grading

/-!
# QOU.Observations.CoulombAntipodeCharge — the antipode gives the charge weight `−1`

The Wick-return theorem `QOU.Core.ReebStepReadings.wick_return_eq_thermal` needs an exchange
element of Reeb weight `−1`.  The antipode supplies one: it reverses the torus weight, so the
antipode image of a unit charge (weight `+1`) is the opposite charge, of weight `−1`.

1. `QOU.Core.ReebStepReadings.antipode_charge_neg_one`: for any weight-reversing map `S` (`S (𝒜 n) ⊆ 𝒜 (−n)`), a charge `e`
   of weight `1` has `S e` of weight `−1`, so the thermal step multiplies `S e` by `q²`, and a bar
   image `q² · S e` of `S e` is its thermal step.
2. `QOU.Core.ReebStepReadings.antipode_sq_eq_step`: if `S²` acts on each weight `n` by `u ^ n`, as the antipode squared of
   `O_q(SU(2))` does (Klimyk–Schmüdgen, *Quantum Groups and Their Representations*, §4.1), then
   `S²` is the Reeb step `φ_u`; for `u = q⁻²` it is the thermal step.
3. The torus model `R[ℤ]` (the coordinate ring of the maximal torus, graded by degree) with
   antipode `t ↦ t⁻¹`: `torusAntipode_mem` proves the weight reversal there, and
   `torus_charge_thermal` applies item 1 to the unit charge `t`.

The antipode property `S(K) = K⁻¹` for a group-like `K`, which `antipode_reverses_weight`
uses in dual form, is `HopfAlgebra.antipode_groupLike` in `MathlibExt.HopfGroupLikeAntipode`;
the Hopf-pairing derivation is `QOU.Core.ReebStepReadings.HopfPairedTorus`.

No measured value; every ring is a commutative ring.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombAntipodeCharge

open QOU.Core.ReebStepReadings QOU.Core.ReebWeightGrading


section Torus

variable (R : Type*) [CommRing R]

/-- The antipode of the torus coordinate ring `R[ℤ]`: `t^n ↦ t^{-n}`. -/
noncomputable def torusAntipode (a : AddMonoidAlgebra R ℤ) : AddMonoidAlgebra R ℤ :=
  AddMonoidAlgebra.mapDomain (fun n : ℤ => -n) a

/-- The torus antipode reverses the weight. -/
theorem torusAntipode_mem (n : ℤ) (a : AddMonoidAlgebra R ℤ)
    (ha : a ∈ AddMonoidAlgebra.grade R n) :
    torusAntipode R a ∈ AddMonoidAlgebra.grade R (-n) := by
  rw [AddMonoidAlgebra.mem_grade_iff] at ha ⊢
  intro m hm
  have h1 := Finsupp.mapDomain_support (f := fun n : ℤ => -n) (s := a.coeff) hm
  rw [Finset.mem_image] at h1
  obtain ⟨k, hk, rfl⟩ := h1
  have := ha hk
  rw [Finset.mem_singleton] at this ⊢
  rw [this]

/-- The unit charge `t` of the torus: its antipode image `t⁻¹` has weight `−1`, and the thermal
step multiplies it by `q²`. -/
theorem torus_charge_thermal (qU : Rˣ) :
    torusAntipode R (AddMonoidAlgebra.single (1 : ℤ) (1 : R)) ∈ AddMonoidAlgebra.grade R (-1) ∧
      thermalStep (AddMonoidAlgebra.grade R) qU (torusAntipode R (AddMonoidAlgebra.single (1 : ℤ) (1 : R)))
        = ((qU : R) ^ 2) • torusAntipode R (AddMonoidAlgebra.single (1 : ℤ) (1 : R)) := by
  obtain ⟨h1, h2, -⟩ := antipode_charge_neg_one (AddMonoidAlgebra.grade R) (torusAntipode R)
    (torusAntipode_mem R) qU (AddMonoidAlgebra.single_mem_grade (1 : ℤ) (1 : R))
  exact ⟨h1, h2⟩

end Torus

end QOU.Observations.CoulombAntipodeCharge
