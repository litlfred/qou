import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2
import MathlibExt.StarGramSchmidtTriangular
import QOU.Transcendental.MathlibExt.GramRowSmooth
import QOU.Transcendental.MathlibExt.GramSchmidtRCLike

/-!
# Gram–Schmidt coordinates of a positive operator, step 1 of 3: `gram_star_mul`

The overview is in `QOU.Transcendental.MathlibExt.GramCoordinates`.

Archimedean step: T3 `GramCoordinates.gram_star_mul`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace ContDiff

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

variable (𝕜 N) in
/-- The standard basis vectors, extended by zero. -/
noncomputable def stdVec (j : ℕ) : EuclideanSpace 𝕜 (Fin N) :=
  if h : j < N then EuclideanSpace.single ⟨j, h⟩ 1 else 0

/-- The products `⟪u k, y (u l)⟫`. -/
noncomputable def gram (u : ℕ → EuclideanSpace 𝕜 (Fin N))
    (y : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)) (k l : ℕ) : 𝕜 :=
  ⟪u k, y (u l)⟫_𝕜

/-- The frame `S (u j)`, as functions. -/
noncomputable def frame (u : ℕ → EuclideanSpace 𝕜 (Fin N))
    (S : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)) (j : ℕ) (i : Fin N) : 𝕜 :=
  S (u j) i

theorem gram_star_mul (u : ℕ → EuclideanSpace 𝕜 (Fin N))
    (S : EuclideanSpace 𝕜 (Fin N) →L[𝕜] EuclideanSpace 𝕜 (Fin N)) :
    gram u (star S * S) = fun k l => dot (frame u S k) (frame u S l) := by
  funext k l
  refine Eq.trans ?_ (inner_eq_dot _ _)
  change ⟪u k, (ContinuousLinearMap.adjoint S) (S (u l))⟫_𝕜 = _
  rw [ContinuousLinearMap.adjoint_inner_right]
  (try rfl)

end MathlibExt.GramCoordinates
