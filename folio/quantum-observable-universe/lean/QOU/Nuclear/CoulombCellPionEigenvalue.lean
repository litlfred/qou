import Mathlib.Tactic
import QOU.Nuclear.CoulombCellFibreSteps

/-!
# The Coulomb cell as the eigenvalue of the pion letter `σ²`

Issue #11074; audit `docs/audits/2026-12-03-massive-laplacian-coulomb-cell.md`.

**Unconditional algebra.**
- A Hecke letter `s` with `s² = h·s + 1`, `h = q − q⁻¹`, acting on a vector `v` with `s v = q v`
  (the symmetric channel) gives `s² v = q² v`: the pion letter `σ²` has eigenvalue `q²` there.
- `q² + q⁻² = 2 + h²`: the trace of `σ²` on the two-dimensional Hecke module is that of the 1-D
  massive lattice Laplacian with mass² `h²` (`massive_trace`).
- Reading of a regular hyperbolic tetrahedron with edge `ℓ = 2 ln q` (`cosh ℓ = (q² + q⁻²)/2`):
  its dihedral cosine `cosh ℓ / (2 cosh ℓ + 1)` equals `(q² + q⁻²) / (2 (q² + 1 + q⁻²))`
  (`tetra_dihedral_qform`). Only the algebraic identity is proved here; the edge length
  `2 ln q` is a reading (literature context: Taylor–Woodward, arXiv:math/0305113).

**Conjecture `CellPionEigenvalue` (no instance; owner chose "conjecture class", 2026-12-03).**
The Coulomb cell coefficient `c` (in `R_A = c · λ̄_π · A^{1/3}`) is the eigenvalue of the pion
letter `σ²` on the symmetric channel. The class carries the Hecke relation, the eigenvector and
the identification as hypotheses; `c = q²` is derived (`c_eq_sq`), and it agrees with the
two-step holonomy of `CellFibreSteps` (`agrees_with_fibre_steps`). Conditional only; no
scorecard row depends on it.

Generic field. No numerals from measurement.
-/

namespace QOU.Nuclear.CoulombCellPionEigenvalue

open QOU.Nuclear.CoulombCellFibreSteps

variable {R : Type*} [CommRing R]

local notation "inv" => Ring.inverse

/-- On the symmetric channel `s v = q v`, the Hecke square `s² v = q² v`. Unconditional. -/
theorem sq_eigen {M : Type*} [AddCommGroup M] [Module R M] (s : M →ₗ[R] M) (q : R) (v : M)
    (hv : s v = q • v) : s (s v) = q ^ 2 • v := by
  rw [hv, map_smul, hv, smul_smul, sq]

/-- The trace of `σ²` on the Hecke pair `{q², q⁻²}` is `2 + h²`: the 1-D massive lattice
Laplacian with mass² `h² = (q − q⁻¹)²`. Unconditional. -/
theorem massive_trace (q : R) (hq : IsUnit q) :
    q ^ 2 + inv (q ^ 2) = 2 + (q - inv q) ^ 2 := by
  rw [← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel _ hq
  linear_combination (2 : R) * e

/-- Dihedral cosine of a regular simplex-type Gram form, `c/(2c + 1)` with
`c = (q² + q⁻²)/2`, in `q`-integer form `(q² + q⁻²) / (2 (q² + 1 + q⁻²))`. Unconditional
algebra; the geometric reading (hyperbolic tetrahedron of edge `2 ln q`) is not assumed. -/
theorem tetra_dihedral_qform (q : R) :
    ((q ^ 2 + inv (q ^ 2)) * inv 2) * inv (2 * ((q ^ 2 + inv (q ^ 2)) * inv 2) + 1)
      = (q ^ 2 + inv (q ^ 2)) * inv (2 * (q ^ 2 + 1 + inv (q ^ 2))) := by
  by_cases h2 : IsUnit (2 : R)
  · have e : (2 : R) * ((q ^ 2 + inv (q ^ 2)) * inv 2) + 1 = q ^ 2 + 1 + inv (q ^ 2) := by
      linear_combination (q ^ 2 + inv (q ^ 2)) * Ring.mul_inverse_cancel _ h2
    rw [e, Ring.mul_inverse_rev]
    ring
  · rw [Ring.mul_inverse_rev 2, Ring.inverse_non_unit _ h2]
    ring

/-- At `q = 1`, the tetra-dihedral form is `1/3` (`2` a unit). -/
theorem tetra_dihedral_at_one (h2 : IsUnit (2 : R)) :
    ((1 : R) ^ 2 + inv ((1 : R) ^ 2)) * inv (2 * ((1 : R) ^ 2 + 1 + inv ((1 : R) ^ 2))) =
      inv 3 := by
  simp only [one_pow, Ring.inverse_one]
  rw [show (1 : R) + 1 + 1 = 3 by norm_num, Ring.mul_inverse_rev]
  have e2 := Ring.mul_inverse_cancel _ h2
  linear_combination (inv (3 : R)) * e2

/-- **Conjecture (no instance).** The Coulomb cell coefficient is the eigenvalue of the pion
letter `σ²` on the symmetric channel of a Hecke module. -/
class CellPionEigenvalue (R : Type*) [CommRing R] where
  /-- the aether parameter -/
  q : R
  q_ne : IsUnit q
  /-- the Hecke module carrying the pion letter -/
  M : Type*
  [acg : AddCommGroup M]
  [mod : Module R M]
  /-- `M` is torsion-free over `R` (automatic over a field). -/
  [nzsd : NoZeroSMulDivisors R M]
  /-- the Hecke letter `σ` -/
  s : M →ₗ[R] M
  /-- Hecke relation `σ² = (q − q⁻¹) σ + 1` -/
  hecke : ∀ x, s (s x) = (q - Ring.inverse q) • s x + x
  /-- a nonzero vector of the symmetric channel -/
  v : M
  v_ne : v ≠ 0
  sym : s v = q • v
  /-- the cell coefficient in `R_A = c · λ̄_π · A^{1/3}` -/
  c : R
  /-- conjectured identification: `σ² v = c • v` -/
  cell_eigen : s (s v) = c • v

attribute [instance] CellPionEigenvalue.acg CellPionEigenvalue.mod CellPionEigenvalue.nzsd

/-- Under the conjecture, `c = q²` (derived from the eigenvector, using `v ≠ 0`). -/
theorem c_eq_sq [h : CellPionEigenvalue R] : h.c = h.q ^ 2 := by
  have e1 := h.cell_eigen
  rw [sq_eigen h.s h.q h.v h.sym] at e1
  have e2 : (h.q ^ 2 - h.c) • h.v = 0 := by rw [sub_smul, e1, sub_self]
  rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero e2 with h0 | h0
  · exact (sub_eq_zero.mp h0).symm
  · exact absurd h0 h.v_ne

/-- The pion-eigenvalue cell is the two-step fibre holonomy of `CellFibreSteps`. -/
theorem agrees_with_fibre_steps [h : CellPionEigenvalue R] :
    h.c = stepHolonomy h.q 2 := by
  rw [c_eq_sq, stepHolonomy_eq_pow]

/-- The Hecke relation is consistent with the symmetric channel: it forces `q² = h q + 1`
with `h = q − q⁻¹`, i.e. holds identically. -/
theorem hecke_on_sym [h : CellPionEigenvalue R] :
    h.q ^ 2 = (h.q - inv h.q) * h.q + 1 := by
  linear_combination Ring.mul_inverse_cancel _ h.q_ne

end QOU.Nuclear.CoulombCellPionEigenvalue
