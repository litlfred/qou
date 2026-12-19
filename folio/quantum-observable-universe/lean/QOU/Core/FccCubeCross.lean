import Mathlib.Tactic
import QOU.Core.FccBallCoulombLimit

/-!
# The cube cross: a cubic-symmetric smearing of the FCC lattice with uniform density

Algebraic layer of the Lean instance of `FccBallSiteSumBound` (bean qou-ver3, block
`prop:fcc-site-sum-ball-limit`). The narrative proof spreads each charge over its
rhombic-dodecahedral cell; the Lean uses the **cube cross** instead, because every piece of it is a
unit cube of `ℤ³` and integrals over boxes are products of interval integrals.

The cube cross of the FCC site `x` puts weight `6/12` on the unit cube centred at `x` and weight
`1/12` on each of the six unit cubes centred at `x ± eᵢ`. Weights are kept as integers (times 12),
so everything here is a statement over `ℤ` (ring-first, no fractions).

* `cross_uniform`: the crosses of all FCC sites cover every unit cube of `ℤ³` with total weight 6,
  i.e. density `1/2` everywhere, which is the FCC site density (cell volume 2). An even cube gets
  its weight from its own site; an odd cube from its six even neighbours.
* `cross_mass`, `cross_first_moment`, `cross_second_moment`: total weight 12, no dipole, and an
  isotropic second moment. With the unit cube's own moments (`∫ uᵢuⱼ = cᵢcⱼ + δᵢⱼ/12` on the cube
  centred at `c`) the cross has second-moment matrix `(1/4)·I`. Isotropy is what kills the
  quadratic term of a harmonic average, so the point-to-cross error per pair is `O(r⁻⁵)`.

No measured value appears.
-/

namespace QOU.Nuclear.FccBallCoulombLimit

instance : DecidablePred IsFcc := fun x => by unfold IsFcc; infer_instance

/-- The seven offsets of the cube cross. -/
def crossSupport : Finset Site :=
  {(0, 0, 0), (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)}

/-- Weight of the unit cube at offset `d` in the cube cross, times 12. -/
def crossW (d : Site) : ℤ := if d = (0, 0, 0) then 6 else if d ∈ crossSupport then 1 else 0

/-- Coordinates of a site. -/
def coord (d : Site) : Fin 3 → ℤ := ![d.1, d.2.1, d.2.2]

@[simp] theorem coord_zero (d : Site) : coord d 0 = d.1 := rfl
@[simp] theorem coord_one (d : Site) : coord d 1 = d.2.1 := rfl
@[simp] theorem coord_two (d : Site) : coord d 2 = d.2.2 := rfl

/-- **Uniform density.** Every unit cube `c` of `ℤ³` receives total weight `6` (density `1/2`)
from the crosses of the FCC sites `c - d`. -/
theorem cross_uniform (c : Site) :
    ∑ d ∈ crossSupport, (if IsFcc (c - d) then crossW d else 0) = 6 := by
  obtain ⟨a, b, e⟩ := c
  simp only [crossSupport]
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_singleton]
  simp only [Prod.mk_sub_mk, sub_zero, IsFcc, crossW]
  rcases Int.even_or_odd (a + b + e) with h | h
  · have h1 : ¬ Even (a - 1 + b + e) := by
      rw [Int.not_even_iff_odd]; have : a - 1 + b + e = (a + b + e) - 1 := by ring
      rw [this]; exact h.sub_odd odd_one
    have h2 : ¬ Even (a + 1 + b + e) := by
      rw [Int.not_even_iff_odd]; have : a + 1 + b + e = (a + b + e) + 1 := by ring
      rw [this]; exact h.add_odd odd_one
    have h3 : ¬ Even (a + (b - 1) + e) := by
      rw [Int.not_even_iff_odd]; have : a + (b - 1) + e = (a + b + e) - 1 := by ring
      rw [this]; exact h.sub_odd odd_one
    have h4 : ¬ Even (a + (b + 1) + e) := by
      rw [Int.not_even_iff_odd]; have : a + (b + 1) + e = (a + b + e) + 1 := by ring
      rw [this]; exact h.add_odd odd_one
    have h5 : ¬ Even (a + b + (e - 1)) := by
      rw [Int.not_even_iff_odd]; have : a + b + (e - 1) = (a + b + e) - 1 := by ring
      rw [this]; exact h.sub_odd odd_one
    have h6 : ¬ Even (a + b + (e + 1)) := by
      rw [Int.not_even_iff_odd]; have : a + b + (e + 1) = (a + b + e) + 1 := by ring
      rw [this]; exact h.add_odd odd_one
    simp [h, h1, h2, h3, h4, h5, h6]
  · have h0 : ¬ Even (a + b + e) := Int.not_even_iff_odd.mpr h
    have h1 : Even (a - 1 + b + e) := by
      have : a - 1 + b + e = (a + b + e) - 1 := by ring
      rw [this]; exact h.sub_odd odd_one
    have h2 : Even (a + 1 + b + e) := by
      have : a + 1 + b + e = (a + b + e) + 1 := by ring
      rw [this]; exact h.add_odd odd_one
    have h3 : Even (a + (b - 1) + e) := by
      have : a + (b - 1) + e = (a + b + e) - 1 := by ring
      rw [this]; exact h.sub_odd odd_one
    have h4 : Even (a + (b + 1) + e) := by
      have : a + (b + 1) + e = (a + b + e) + 1 := by ring
      rw [this]; exact h.add_odd odd_one
    have h5 : Even (a + b + (e - 1)) := by
      have : a + b + (e - 1) = (a + b + e) - 1 := by ring
      rw [this]; exact h.sub_odd odd_one
    have h6 : Even (a + b + (e + 1)) := by
      have : a + b + (e + 1) = (a + b + e) + 1 := by ring
      rw [this]; exact h.add_odd odd_one
    simp [h0, h1, h2, h3, h4, h5, h6, crossSupport]

/-- The cube cross has total weight `12` (total charge `1`). -/
theorem cross_mass : ∑ d ∈ crossSupport, crossW d = 12 := by decide

/-- The cube cross has no dipole moment. -/
theorem cross_first_moment (i : Fin 3) : ∑ d ∈ crossSupport, crossW d * coord d i = 0 := by
  fin_cases i <;> decide

/-- **Isotropic second moment.** With the unit cube's own second moment `δᵢⱼ/12`, the cross has
`Σ_d w_d (12 dᵢdⱼ + δᵢⱼ) = 36 δᵢⱼ`, i.e. second-moment matrix `(36/144)·I = (1/4)·I`. -/
theorem cross_second_moment (i j : Fin 3) :
    ∑ d ∈ crossSupport, crossW d * (12 * coord d i * coord d j + if i = j then 1 else 0) =
      if i = j then 36 else 0 := by
  fin_cases i <;> fin_cases j <;> decide

end QOU.Nuclear.FccBallCoulombLimit
