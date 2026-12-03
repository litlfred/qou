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

variable {R : Type*} [Field R]

/-- On the symmetric channel `s v = q v`, the Hecke square `s² v = q² v`. Unconditional. -/
theorem sq_eigen {M : Type*} [AddCommGroup M] [Module R M] (s : M →ₗ[R] M) (q : R) (v : M)
    (hv : s v = q • v) : s (s v) = q ^ 2 • v := by
  rw [hv, map_smul, hv, smul_smul, sq]

/-- The trace of `σ²` on the Hecke pair `{q², q⁻²}` is `2 + h²`: the 1-D massive lattice
Laplacian with mass² `h² = (q − q⁻¹)²`. Unconditional. -/
theorem massive_trace (q : R) (hq : q ≠ 0) :
    q ^ 2 + (q ^ 2)⁻¹ = 2 + (q - q⁻¹) ^ 2 := by
  field_simp
  ring

/-- Dihedral cosine of a regular simplex-type Gram form, `c/(2c + 1)` with
`c = (q² + q⁻²)/2`, in `q`-integer form `(q² + q⁻²) / (2 (q² + 1 + q⁻²))`. Unconditional
algebra; the geometric reading (hyperbolic tetrahedron of edge `2 ln q`) is not assumed. -/
theorem tetra_dihedral_qform (q : R) (hq : q ≠ 0) (h3 : q ^ 2 + 1 + (q ^ 2)⁻¹ ≠ 0) :
    ((q ^ 2 + (q ^ 2)⁻¹) / 2) / (2 * ((q ^ 2 + (q ^ 2)⁻¹) / 2) + 1)
      = (q ^ 2 + (q ^ 2)⁻¹) / (2 * (q ^ 2 + 1 + (q ^ 2)⁻¹)) := by
  by_cases h2 : (2 : R) = 0
  · simp [h2]
  · have e : (2 : R) * ((q ^ 2 + (q ^ 2)⁻¹) / 2) + 1 = q ^ 2 + 1 + (q ^ 2)⁻¹ := by
      rw [mul_div_cancel₀ _ h2]; ring
    rw [e, div_div]

/-- At `q = 1` the dihedral cosine is `1/3` (flat regular tetrahedron), in characteristic ≠ 2, 3. -/
theorem tetra_dihedral_at_one (h2 : (2 : R) ≠ 0) (h3 : (3 : R) ≠ 0) :
    ((1 : R) ^ 2 + ((1 : R) ^ 2)⁻¹) / (2 * ((1 : R) ^ 2 + 1 + ((1 : R) ^ 2)⁻¹)) = 1 / 3 := by
  norm_num
  rw [show (6 : R) = 2 * 3 by norm_num, ← div_div, div_self h2, one_div]

/-- **Conjecture (no instance).** The Coulomb cell coefficient is the eigenvalue of the pion
letter `σ²` on the symmetric channel of a Hecke module. -/
class CellPionEigenvalue (R : Type*) [Field R] where
  /-- the aether parameter -/
  q : R
  q_ne : q ≠ 0
  /-- the Hecke module carrying the pion letter -/
  M : Type*
  [acg : AddCommGroup M]
  [mod : Module R M]
  /-- the Hecke letter `σ` -/
  s : M →ₗ[R] M
  /-- Hecke relation `σ² = (q − q⁻¹) σ + 1` -/
  hecke : ∀ x, s (s x) = (q - q⁻¹) • s x + x
  /-- a nonzero vector of the symmetric channel -/
  v : M
  v_ne : v ≠ 0
  sym : s v = q • v
  /-- the cell coefficient in `R_A = c · λ̄_π · A^{1/3}` -/
  c : R
  /-- conjectured identification: `σ² v = c • v` -/
  cell_eigen : s (s v) = c • v

attribute [instance] CellPionEigenvalue.acg CellPionEigenvalue.mod

/-- Under the conjecture, `c = q²` (derived from the eigenvector, using `v ≠ 0`). -/
theorem c_eq_sq [h : CellPionEigenvalue R] : h.c = h.q ^ 2 := by
  have e1 := h.cell_eigen
  rw [sq_eigen h.s h.q h.v h.sym] at e1
  have e2 : (h.q ^ 2 - h.c) • h.v = 0 := by rw [sub_smul, e1, sub_self]
  rcases smul_eq_zero.mp e2 with h0 | h0
  · exact (sub_eq_zero.mp h0).symm
  · exact absurd h0 h.v_ne

/-- The pion-eigenvalue cell is the two-step fibre holonomy of `CellFibreSteps`. -/
theorem agrees_with_fibre_steps [h : CellPionEigenvalue R] :
    h.c = stepHolonomy h.q 2 := by
  rw [c_eq_sq, stepHolonomy_eq_pow]

/-- The Hecke relation is consistent with the symmetric channel: it forces `q² = h q + 1`
with `h = q − q⁻¹`, i.e. holds identically. -/
theorem hecke_on_sym [h : CellPionEigenvalue R] :
    h.q ^ 2 = (h.q - h.q⁻¹) * h.q + 1 := by
  have := h.q_ne
  field_simp
  ring

end QOU.Nuclear.CoulombCellPionEigenvalue
