import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.PSeries
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import MathlibExt.RangeComplement
import QOU.Core.CutLimit

/-!
# The Weierstrass function of a lattice: `IsLattice.finite`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.finite`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- A lattice in `ℂ`, given as the image of an injective map `ω` of an abelian group: the sum of
`|ω g| ^ (-3)` converges, and each point of the plane lies within a fixed distance of the
lattice. -/
structure IsLattice {G : Type*} [AddCommGroup G] (ω : G →+ ℂ) : Prop where
  inj : Function.Injective ω
  summable : Summable fun g => (‖ω g‖ ^ 3)⁻¹
  cover : ∃ R : ℝ, ∀ z : ℂ, ∃ g, ‖z - ω g‖ ≤ R

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem IsLattice.finite (h : IsLattice ω) (R : ℝ) : {g | ‖ω g‖ ≤ R}.Finite := by
  have h1 := h.summable.tendsto_cofinite_zero
  have h2 : ∀ᶠ g in cofinite, (‖ω g‖ ^ 3)⁻¹ < ((max R 1) ^ 3)⁻¹ :=
    h1.eventually (gt_mem_nhds (by positivity))
  have h3 : {g | ¬ (‖ω g‖ ^ 3)⁻¹ < ((max R 1) ^ 3)⁻¹}.Finite := h2
  refine (h3.union (Set.finite_singleton 0)).subset fun g hg => ?_
  by_cases h0 : g = 0
  · exact Or.inr h0
  · refine Or.inl fun h5 => ?_
    have hp : 0 < ‖ω g‖ := norm_pos_iff.2 fun e => h0 (h.inj (e.trans (map_zero ω).symm))
    have h4 := (inv_lt_inv₀ (by positivity) (by positivity)).1 h5
    exact absurd (pow_le_pow_left₀ hp.le ((show ‖ω g‖ ≤ R from hg).trans (le_max_left R 1)) 3)
      (not_le.2 h4)

end

end MathlibExt.ModularInvariantOrbits
