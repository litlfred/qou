import FothLeitner2003.SchoutenRinehart
import FothLeitner2003.VectorFieldBracket
import Mathlib.Geometry.Manifold.VectorBundle.SmoothSection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions

/-!
# The smooth vector fields of a manifold form a Lie–Rinehart algebra

For a smooth manifold `M` without boundary, the smooth vector fields `VF I M` are a module over
`A = C^∞(M)` and a Lie ring for the Lie bracket of vector fields, and `[X, f Y] = f [X, Y] + (X f) Y`
(`lieRinehartVF`). So `SchoutenRinehart` gives the Schouten bracket of multivector fields on `M`, as a
bracket on `⋀_A (VF I M)`. The value of a multivector field at a point is `evalAt`.
-/

set_option autoImplicit false

namespace FothLeitner2003.VectorFields

open _root_.VectorField Set Filter
open scoped Manifold Topology ContDiff Bundle

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [TopologicalSpace H]
  (I : ModelWithCorners ℝ E H) (M : Type*) [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

/-- Smooth functions. -/
abbrev Fn := C^∞⟮I, M; ℝ⟯

/-- Smooth vector fields. -/
abbrev VF := Cₛ^∞⟮I; E, (TangentSpace I : M → Type _)⟯

variable {I M}

noncomputable instance : SMul (Fn I M) (VF I M) :=
  ⟨fun f X => ⟨fun x => f x • X x, f.contMDiff.smul_section X.contMDiff⟩⟩

lemma smul_vf_apply (f : Fn I M) (X : VF I M) (x : M) : (f • X) x = f x • X x := rfl

lemma add_vf_apply (X Y : VF I M) (x : M) : (X + Y) x = X x + Y x := rfl

noncomputable instance : Module (Fn I M) (VF I M) where
  one_smul X := ContMDiffSection.ext fun x => one_smul ℝ (X x)
  mul_smul f g X := ContMDiffSection.ext fun x => mul_smul (f x) (g x) (X x)
  smul_zero f := ContMDiffSection.ext fun x => smul_zero (f x)
  smul_add f X Y := ContMDiffSection.ext fun x => smul_add (f x) (X x) (Y x)
  add_smul f g X := ContMDiffSection.ext fun x => add_smul (f x) (g x) (X x)
  zero_smul X := ContMDiffSection.ext fun x => zero_smul ℝ (X x)

lemma two_le : minSmoothness ℝ 2 ≤ (∞ : WithTop ℕ∞) := by
  rw [minSmoothness_of_isRCLikeNormedField]; exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)

lemma three_le : minSmoothness ℝ 3 ≤ (∞ : WithTop ℕ∞) := by
  rw [minSmoothness_of_isRCLikeNormedField]; exact WithTop.coe_le_coe.2 (le_top : (3 : ℕ∞) ≤ ⊤)

lemma VF.md (X : VF I M) (x : M) :
    MDifferentiableAt I I.tangent (fun x => (X x : TangentBundle I M)) x :=
  X.contMDiff.mdifferentiableAt (by simp)

lemma VF.c2 (X : VF I M) :
    ContMDiff I I.tangent (minSmoothness ℝ 2) (fun x => (X x : TangentBundle I M)) :=
  X.contMDiff.of_le two_le

lemma dir_contMDiff {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : M → F}
    (hf : ContMDiff I 𝓘(ℝ, F) ∞ f) (X : VF I M) : ContMDiff I 𝓘(ℝ, F) ∞ (dir I f X) := by
  have h1 : ContMDiff I.tangent 𝓘(ℝ, F).tangent ∞ (tangentMap I 𝓘(ℝ, F) f) :=
    hf.contMDiff_tangentMap (by simp)
  exact (contMDiff_snd_tangentBundle_modelSpace F 𝓘(ℝ, F)).comp (h1.comp X.contMDiff)

/-- The derivation `f ↦ X f`. -/
noncomputable def anchorVF (X : VF I M) : Derivation ℝ (Fn I M) (Fn I M) :=
  Derivation.mk'
    { toFun := fun f => ⟨dir I f X, dir_contMDiff f.contMDiff X⟩
      map_add' := fun f g => ContMDiffMap.ext fun x => by
        have h := ((f.contMDiff.mdifferentiableAt (x := x) (by simp)).hasMFDerivAt.add
          (g.contMDiff.mdifferentiableAt (x := x) (by simp)).hasMFDerivAt).mfderiv
        exact congrArg (fun T : E →L[ℝ] ℝ => T (X x)) h
      map_smul' := fun c f => ContMDiffMap.ext fun x => by
        have h := ((f.contMDiff.mdifferentiableAt (x := x) (by simp)).hasMFDerivAt.const_smul
          c).mfderiv
        exact congrArg (fun T : E →L[ℝ] ℝ => T (X x)) h }
    fun f g => ContMDiffMap.ext fun x => by
      have h := ((f.contMDiff.mdifferentiableAt (x := x) (by simp)).hasMFDerivAt.mul
          (g.contMDiff.mdifferentiableAt (x := x) (by simp)).hasMFDerivAt).mfderiv
      exact congrArg (fun T : E →L[ℝ] ℝ => T (X x)) h

lemma anchorVF_apply (X : VF I M) (f : Fn I M) (x : M) : anchorVF X f x = dir I f X x := rfl

/-- The value at a point of a smooth function. -/
def evFn (x : M) : Fn I M →+* ℝ where
  toFun f := f x
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The value at `x` of a multivector field, as a ring homomorphism `⋀_A (VF I M) → ⋀ T_x M`. -/
noncomputable def evalAt (x : M) :
    ExteriorAlgebra (Fn I M) (VF I M) →+* ExteriorAlgebra ℝ (TangentSpace I x) :=
  letI : Algebra (Fn I M) (ExteriorAlgebra ℝ (TangentSpace I x)) :=
    Algebra.compHom _ (evFn x)
  (ExteriorAlgebra.lift (Fn I M) ⟨
    { toFun := fun X => ExteriorAlgebra.ι ℝ (X x)
      map_add' := fun X Y => map_add (ExteriorAlgebra.ι ℝ) (X x) (Y x)
      map_smul' := fun f X => map_smul (ExteriorAlgebra.ι ℝ) (f x) (X x) },
    fun X => ExteriorAlgebra.ι_sq_zero (X x)⟩).toRingHom

@[simp] lemma evalAt_ι (x : M) (X : VF I M) :
    evalAt x (ExteriorAlgebra.ι (Fn I M) X) = ExteriorAlgebra.ι ℝ (X x) := by
  letI : Algebra (Fn I M) (ExteriorAlgebra ℝ (TangentSpace I x)) :=
    Algebra.compHom _ (evFn x)
  exact ExteriorAlgebra.lift_ι_apply (Fn I M) _ _ X

@[simp] lemma evalAt_algebraMap (x : M) (f : Fn I M) :
    evalAt x (algebraMap (Fn I M) (ExteriorAlgebra (Fn I M) (VF I M)) f) =
      algebraMap ℝ (ExteriorAlgebra ℝ (TangentSpace I x)) (f x) := by
  letI : Algebra (Fn I M) (ExteriorAlgebra ℝ (TangentSpace I x)) :=
    Algebra.compHom _ (evFn x)
  exact AlgHom.commutes (ExteriorAlgebra.lift (Fn I M) _) f

variable [I.Boundaryless] [CompleteSpace E]

noncomputable instance : Bracket (VF I M) (VF I M) :=
  haveI : IsManifold I (minSmoothness ℝ 2) M := .of_le (n := ∞) two_le
  ⟨fun X Y => ⟨mlieBracket I X Y,
    haveI : IsManifold I ((⊤ : ℕ∞) + 1) M := inferInstanceAs (IsManifold I ∞ M)
    ContDiff.mlieBracket_vectorField (m := ⊤) (n := ⊤) X.contMDiff Y.contMDiff (by simp)⟩⟩

omit [I.Boundaryless] in
lemma lie_vf_apply (X Y : VF I M) (x : M) : ⁅X, Y⁆ x = mlieBracket I X Y x := rfl

noncomputable instance : LieRing (VF I M) where
  add_lie X Y Z := ContMDiffSection.ext fun x => mlieBracket_add_left (X.md x) (Y.md x)
  lie_add X Y Z := ContMDiffSection.ext fun x => mlieBracket_add_right (Y.md x) (Z.md x)
  lie_self X := ContMDiffSection.ext fun x => by
    rw [lie_vf_apply, mlieBracket_self]; rfl
  leibniz_lie X Y Z := ContMDiffSection.ext fun x =>
    haveI : IsManifold I (minSmoothness ℝ 3) M := .of_le (n := ∞) three_le
    leibniz_identity_mlieBracket_apply (X.c2 x) (Y.c2 x) (Z.c2 x)

/-- **Smooth vector fields form a Lie–Rinehart algebra** over the smooth functions. -/
noncomputable instance lieRinehartVF : Multivector.LieRinehart ℝ (Fn I M) (VF I M) where
  anchor :=
    { toFun := anchorVF
      map_add' := fun X Y => Derivation.ext fun f => ContMDiffMap.ext fun x =>
        (mfderiv I 𝓘(ℝ, ℝ) f x).map_add (X x) (Y x)
      map_smul' := fun g X => Derivation.ext fun f => ContMDiffMap.ext fun x =>
        (mfderiv I 𝓘(ℝ, ℝ) f x).map_smul (g x) (X x) }
  anchor_lie X Y f := ContMDiffMap.ext fun x =>
    mfderiv_mlieBracket (f.contMDiff.contMDiffAt.of_le (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))) (X.md x) (Y.md x)
  lie_smul X f Y := ContMDiffSection.ext fun x =>
    mlieBracket_smul_right (f.contMDiff.mdifferentiableAt (by simp)) (X.md x) (Y.md x)
      ((f • Y).md x)

end FothLeitner2003.VectorFields
