import MathlibExt.Electrical.NonabelianKron

/-!
# The electrical braid parameters are one Kron elimination

`electrical_braid` (in `NonabelianKron`) is proved by expanding words. This file shows that its
parameter map `(a, b, c) ↦ (bc/S, S, ab/S)`, `S = a + c + abc`, is itself a Schur complement of
one Laplacian. Take the T-section as a star on `Fin 4`: port one `1`, port two `2`, ground `0`,
centre `3`, with arm conductances `a⁻¹`, `c⁻¹` (the series resistances `a`, `c`) and `b` (the
shunt). Eliminating the centre (`elim` of `lapOf`, Kennelly's star–mesh step) leaves the Π-section:
series conductance `S⁻¹` between the ports and shunts `bc/S`, `ab/S` at ports one and two. So the
two sides of the relation are the same network response before and after one elimination step.

Everything is over a commutative ring; the only inverses are the named units `a⁻¹`, `c⁻¹`, `S⁻¹`
and the pivot inverse, which the statement shows is forced to be `a c S⁻¹`.

-- Ref: [kennelly1899] A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
-- Ref: [lam-pylyavskyy2015] https://doi.org/10.2140/ant.2015.9.1401
-/

namespace MathlibExt.Electrical

section YDelta

variable {R : Type*} [CommRing R]

/-- The T-section of the electrical braid relation as a star network on `Fin 4`: terminal `1`
(port one), terminal `2` (port two), terminal `0` (ground), centre `3`. The arms are the
conductances `ai = a⁻¹`, `ci = c⁻¹` (series resistances `a`, `c`) and `b` (the shunt). -/
def tStar (ai ci b : R) : Fin 4 → Fin 4 → R := fun x y =>
  if (x = 1 ∧ y = 3) ∨ (x = 3 ∧ y = 1) then ai
  else if (x = 2 ∧ y = 3) ∨ (x = 3 ∧ y = 2) then ci
  else if (x = 0 ∧ y = 3) ∨ (x = 3 ∧ y = 0) then b
  else 0

theorem degree_tStar_center (ai ci b : R) : degree (tStar ai ci b) 3 = ai + ci + b := by
  simp [degree, tStar, Finset.sum_erase_eq_sub, Fin.sum_univ_four]
  ring

/-- **The electrical braid parameters are a Kennelly elimination.** Eliminating the centre of the
T-section (resistances `a`, `c` in series, shunt `b` at the middle node) gives the Π-section with
series resistance `S = a + c + abc` (conductance `S⁻¹`) and shunts `bc/S`, `ab/S`: exactly the
right-hand parameters `(bc/S, S, ab/S)` of `electrical_braid`. The pivot inverse is forced:
`dinv = a c S⁻¹`. -/
theorem electrical_braid_params_eq_elim (a b c ai ci Si dinv : R) (ha : a * ai = 1)
    (hc : c * ci = 1) (hS : (a + c + a * b * c) * Si = 1)
    (hd : degree (tStar ai ci b) 3 * dinv = 1) :
    dinv = a * c * Si ∧
    - elim (lapOf (tStar ai ci b)) 3 dinv 1 2 = Si ∧
    - elim (lapOf (tStar ai ci b)) 3 dinv 1 0 = b * c * Si ∧
    - elim (lapOf (tStar ai ci b)) 3 dinv 2 0 = a * b * Si := by
  rw [degree_tStar_center] at hd
  have hdv : dinv = a * c * Si := by
    have key : (ai + ci + b) * (a * c * Si) = 1 := by
      linear_combination (c * Si) * ha + (a * Si) * hc + hS
    calc dinv = dinv * ((ai + ci + b) * (a * c * Si)) := by rw [key, mul_one]
      _ = ((ai + ci + b) * dinv) * (a * c * Si) := by ring
      _ = a * c * Si := by rw [hd, one_mul]
  refine ⟨hdv, ?_, ?_, ?_⟩
  · rw [elim_star_center _ 3 dinv (by decide) (by decide) (by decide) (by simp [tStar])]
    simp [tStar, hdv]
    linear_combination (ci * c * Si) * ha + Si * hc
  · rw [elim_star_center _ 3 dinv (by decide) (by decide) (by decide) (by simp [tStar])]
    simp [tStar, hdv]
    linear_combination (b * c * Si) * ha
  · rw [elim_star_center _ 3 dinv (by decide) (by decide) (by decide) (by simp [tStar])]
    simp [tStar, hdv]
    linear_combination (a * b * Si) * hc

end YDelta

end MathlibExt.Electrical
