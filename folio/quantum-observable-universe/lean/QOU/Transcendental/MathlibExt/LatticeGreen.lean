import QOU.Transcendental.MathlibExt.LatticeGreen.Poisson
import QOU.Transcendental.MathlibExt.LatticeGreen.Tendsto
import QOU.Transcendental.MathlibExt.LatticeGreen.EqOfLaplacianEq

/-!
# The lattice Green function in dimension three and up

A walk on `ℤ^ι`, `card ι ≥ 3`, has finitely many symmetric weighted steps that span the space. There
is exactly one function `G` that vanishes at infinity with `∑_e w e (G v - G (v + e)) = δ_{v, 0}`
(`existsUnique_green`). It is the Fourier integral `LatticeGreen.green`, and it is invariant under
every integer matrix of nonzero determinant that permutes the steps and keeps the weights
(`green_vecMul`).

The face-centred cubic case is `QOU.Transcendental.Nuclear.FccLatticeGreen`.

Bean qou-pddf.

Archimedean step: T3 existsUnique_green

## References
- G. N. Watson, *Three triple integrals*, Quart. J. Math. 10 (1939) 266–276
- G. S. Joyce, *On the cubic modular transformation and the cubic lattice Green functions*,
  J. Phys. A 31 (1998) 5105–5115
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The lattice Green function exists and is unique in dimension at least three.** -/
theorem existsUnique_green (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {A : Matrix ι ι ℤ} (hA : A.det ≠ 0)
    (hAS : ∀ i, A i ∈ S ∧ 0 < w (A i)) (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) :
    ∃! G : (ι → ℤ) → ℝ, Tendsto G cofinite (𝓝 0) ∧
      ∀ v, ∑ e ∈ S, w e * (G v - G (v + e)) = if v = 0 then 1 else 0 := by
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  obtain ⟨i⟩ := ‹Nonempty ι›
  refine ⟨green S w, ⟨tendsto_green hι hw hA hAS, green_poisson hι hw hA hAS hS⟩, fun G hG => ?_⟩
  exact eq_of_laplacian_eq hw (hAS i).1 (hAS i).2 (fun h => hA (Matrix.det_eq_zero_of_row_eq_zero i
    fun j => congrFun h j)) hG.1 (tendsto_green hι hw hA hAS) fun v => by
      rw [hG.2 v, green_poisson hι hw hA hAS hS v]

end LatticeGreen
