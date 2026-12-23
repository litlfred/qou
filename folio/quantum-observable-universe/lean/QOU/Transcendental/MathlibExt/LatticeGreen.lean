import QOU.Transcendental.MathlibExt.LatticeGreen.Poisson
import QOU.Transcendental.MathlibExt.LatticeGreen.Tendsto
import QOU.Transcendental.MathlibExt.LatticeGreen.EqOfLaplacianEq

/-!
# The lattice Green function in dimension three and up

A walk on `ℤ^ι`, `card ι ≥ 3`, has finitely many symmetric weighted steps that span the space. There
is exactly one function `G` that vanishes at infinity with `∑_e w e (G v - G (v + e)) = δ_{v, 0}`
(`existsUnique_green`). It is the Fourier integral `LatticeGreen.green`, and it is invariant under
every injective additive map of `ℤ^ι` that permutes the steps and keeps the weights (`green_map`).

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
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a)
    (haS : ∀ i, a i ∈ S ∧ 0 < w (a i)) (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) :
    ∃! G : (ι → ℤ) → ℝ, Tendsto G cofinite (𝓝 0) ∧
      ∀ v, ∑ e ∈ S, w e * (G v - G (v + e)) = if v = 0 then 1 else 0 := by
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  obtain ⟨i⟩ := ‹Nonempty ι›
  refine ⟨green S w, ⟨tendsto_green hι hw ha haS, green_poisson hι hw ha haS hS⟩, fun G hG => ?_⟩
  exact eq_of_laplacian_eq hw (haS i).1 (haS i).2 (ha.ne_zero i) hG.1 (tendsto_green hι hw ha haS) fun v => by
      rw [hG.2 v, green_poisson hι hw ha haS hS v]

end LatticeGreen
