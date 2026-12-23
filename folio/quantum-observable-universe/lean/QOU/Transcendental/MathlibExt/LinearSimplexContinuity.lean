import MathlibExt.LinearSimplices

/-!
# Linear simplices are continuous

The archimedean input to singular subdivision: the linear simplex `lin w : Δ^m → Δ^p`,
`t ↦ Σ_i t_i w_i`, is continuous (`continuous_lin`), so it is a singular simplex of `Δ^p`
(`linC`). Everything else about linear simplices is in `MathlibExt.LinearSimplices`, with no
topology.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinearSimplices

theorem continuous_lin {m p : ℕ} (w : Fin (m + 1) → Δ p) : Continuous (lin w) := by
  refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
  refine continuous_finset_sum _ fun i _ => ?_
  exact ((continuous_apply i).comp continuous_subtype_val).mul continuous_const

/-- `lin w` as a continuous map. -/
def linC {m p : ℕ} (w : Fin (m + 1) → Δ p) : C(Δ m, Δ p) := ⟨lin w, continuous_lin w⟩

end MathlibExt.LinearSimplices

end
