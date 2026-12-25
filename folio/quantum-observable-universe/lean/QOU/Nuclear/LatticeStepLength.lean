import QOU.Nuclear.FccDiscretePoissonCoulomb

/-!
# The lattice step in the `³H`/`³He` Coulomb split

Bean qou-nkm8, `conj:fcc-discrete-poisson-coulomb`: the split is `s · G(1,1,0)` on the face-centred
cubic grid with step `a`, `s · a = k` and `a = ƛ_π`. No measured value appears here.

* `energy_mul_step`: the lattice facts fix only the product of the energy and the step,
  `e · a = k (G(0) - 1)`.
* `every_step_occurs`: for every unit `a` there is an energy, so no lattice fact selects a step.
* `step_of_spacing`: the neighbour `(1,1,0)` lies at distance `d` with `d² = 2a²`. With the ruled
  spacing `2d = 3ℓ` (N47) the step obeys `8a² = 9ℓ²`: it follows from N47 and is not a new choice.
* `step_ne_pion_length`: so `a = ℓ` contradicts N47 unless `ℓ² = 0`.
* `energy_sq_ratio`: replacing the step `ℓ` by the step of N47 multiplies the squared energy
  by `8/9`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.LatticeStepLength

open QOU.Nuclear.FccDiscretePoissonCoulomb

variable {R : Type*} [CommRing R]

/-- The squared length of the neighbour vector `(1,1,0)` on a grid of step `a` is `2a²`. -/
theorem neighbour_sq (a : R) :
    ∑ i : Fin 3, (a * ((![1, 1, 0] : Fin 3 → ℤ) i : R)) ^ 2 = 2 * a ^ 2 := by
  rw [Fin.sum_univ_three]
  simp
  ring

/-- Only the product of energy and step is fixed. -/
theorem energy_mul_step (G I : (Fin 3 → ℤ) → R) (s e a k : R)
    [FccDiscretePoissonCoulombClass G I s e] (hs : s * a = k) :
    e * a = k * (12 * G 0 - 1) := by
  rw [e3he_eq_scale_mul_origin_sub_one G I s e]
  linear_combination (12 * G 0 - 1) * hs

/-- Any lattice Green function and any invertible step admit an energy: the step is free. -/
theorem every_step_occurs (G I : (Fin 3 → ℤ) → R)
    [H : QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice.FccLatticeGreen G I] (k : R) (a : Rˣ) :
    ∃ s e : R, s * a = k ∧ FccDiscretePoissonCoulombClass G I s e :=
  ⟨k * ↑a⁻¹, k * ↑a⁻¹ * (12 * G ![1, 1, 0]), by simp [mul_assoc],
    { toFccLatticeGreen := H, poisson_3he_nn_pair := rfl }⟩

/-- The ruled nearest-neighbour spacing fixes the step: `8a² = 9ℓ²`. -/
theorem step_of_spacing (a d l : R) (hd : d ^ 2 = 2 * a ^ 2) (hl : 2 * d = 3 * l) :
    8 * a ^ 2 = 9 * l ^ 2 := by
  linear_combination (2 * d + 3 * l) * hl - 4 * hd

/-- The step cannot be the pion length on the ruled lattice. -/
theorem step_ne_pion_length (a d l : R) (hd : d ^ 2 = 2 * a ^ 2) (hl : 2 * d = 3 * l)
    (ha : a = l) : l ^ 2 = 0 := by
  have h := step_of_spacing a d l hd hl
  rw [ha] at h
  linear_combination -h

/-- The energy `e'` at the ruled step and the energy `e` at step `ℓ`: `9e'² = 8e²`. -/
theorem energy_sq_ratio (a l e e' k : R) (hal : 8 * a ^ 2 = 9 * l ^ 2) (hu : IsUnit (l ^ 2))
    (he : e * l = k) (he' : e' * a = k) : 9 * e' ^ 2 = 8 * e ^ 2 := by
  have h : l ^ 2 * (9 * e' ^ 2 - 8 * e ^ 2) = 0 := by
    linear_combination (-(e' ^ 2)) * hal + 8 * (e' * a + k) * he' - 8 * (e * l + k) * he
  exact sub_eq_zero.mp ((hu.mul_right_eq_zero).mp h)

end QOU.Nuclear.LatticeStepLength
