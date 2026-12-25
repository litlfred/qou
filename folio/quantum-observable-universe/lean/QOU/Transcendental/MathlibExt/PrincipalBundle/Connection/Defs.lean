import Mathlib.Geometry.Manifold.GroupLieAlgebra
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection

/-!
# Connection forms: the adjoint action, `ζ · g⁻¹`, and the pullback along a section
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G] [Group G]
  [MulAction G P] {n : ℕ∞}

variable (I) in
/-- The adjoint action of `g`: the derivative of `h ↦ g h g⁻¹` at `1`. -/
noncomputable def Ad (g : G) : GroupLieAlgebra I G →L[ℝ] GroupLieAlgebra I G :=
  mfderiv I I (fun h : G => g * h * g⁻¹) 1

variable (I) in
/-- `ζ ↦ ζ · g⁻¹`, from the tangent space at `g` to the Lie algebra. -/
noncomputable def divRight (g : G) : TangentSpace I g →L[ℝ] GroupLieAlgebra I G :=
  mfderiv I I (fun h : G => h * g⁻¹) g

variable (IP I) in
/-- `ω` is a connection form for the left action of `G` on `P`. -/
structure IsConnectionForm (ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G) : Prop where
  /-- `ω` returns `ξ` on the vertical vector of `ξ`. -/
  vertical : ∀ (p : P) (ξ : GroupLieAlgebra I G),
    ω p (mfderiv I IP (fun g : G => g • p) 1 ξ) = ξ
  /-- `(L_g)^* ω = Ad_g ω`. -/
  equivariant : ∀ (g : G) (p : P) (w : TangentSpace IP p),
    ω (g • p) (mfderiv IP IP (fun q : P => g • q) p w) = Ad I g (ω p w)

variable (IM) in
/-- The form `s^* ω` on the base. -/
noncomputable def pull (ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G) (s : M → P)
    (x : M) : TangentSpace IM x →L[ℝ] GroupLieAlgebra I G :=
  (ω (s x)).comp (mfderiv IM IP s x)

end PrincipalBundle
