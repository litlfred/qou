import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.DivCurlZero

/-!
# The flux of a curl against the flat angle is a line integral: `dot_bs'`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 dot_bs'
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

/-- `v · BS(ξ)` as an integral of Gauss's density. -/
lemma dot_bs' {ξ : R3 → R3} (hξ : Continuous ξ) (hs : HasCompactSupport ξ) (v y : R3) :
    bs ξ y ⬝ᵥ v = ∫ x, gauss x y (ξ x) v := by
  have hi : ∀ i k, Integrable fun x => bsK (y - x) i * ξ x k := fun i k =>
    integrable_pot' ((continuous_apply k).comp hξ) (comp_supp hs k) i y
  simp_rw [gauss_symm _ y]
  simp only [gauss, dotProduct, Fin.sum_univ_three, bs, cross_apply, pot_swap,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  rw [← integral_sub (hi _ _) (hi _ _), ← integral_sub (hi _ _) (hi _ _),
    ← integral_sub (hi _ _) (hi _ _), ← integral_mul_const, ← integral_mul_const,
    ← integral_mul_const, ← integral_add, ← integral_add]
  · congr 1; funext x; ring
  · exact (((hi 2 1).sub (hi 1 2)).mul_const _).add (((hi 0 2).sub (hi 2 0)).mul_const _)
  · exact ((hi 1 0).sub (hi 0 1)).mul_const _
  · exact ((hi 2 1).sub (hi 1 2)).mul_const _
  · exact ((hi 0 2).sub (hi 2 0)).mul_const _

end

end MathlibExt.KhesinClosed
