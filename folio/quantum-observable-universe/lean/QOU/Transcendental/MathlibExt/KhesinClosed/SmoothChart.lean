import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField
import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-!
# Charts onto `ℝ³`, and their orientation

`SmoothChart I k`: `k` is a diffeomorphism of class `C¹` from an open set of `M` onto `ℝ³`. Such a
chart has a sign `σ`: a volume form `μ` is `D(z) · det` in the coordinates, and `D` has the sign `σ`
everywhere, because `ℝ³` is connected (`SmoothChart.exists_sign`).

Archimedean step: T2 a continuous function without zeros on a connected space has one sign
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

/-- `ℝ³` with the maximum norm. -/
abbrev R3 := Fin 3 → ℝ

lemma det3_eq_det (v : Fin 3 → R3) : det3 (v 0) (v 1) (v 2) = (Pi.basisFun ℝ (Fin 3)).det v := by
  rw [Pi.basisFun_det_apply, det3_expand, Matrix.det_fin_three]
  simp only [Matrix.of_apply]
  ring

/-- An alternating form on the image of `ℝ³` is a multiple of the determinant. -/
lemma alternating_eq_det {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (f : V [⋀^Fin 3]→L[ℝ] ℝ) (L : R3 →L[ℝ] V) (p q v : R3) :
    f ![L p, L q, L v] = det3 p q v *
      f ![L (Pi.single 0 1), L (Pi.single 1 1), L (Pi.single 2 1)] := by
  have h1 := (f.toAlternatingMap.compLinearMap (L : R3 →ₗ[ℝ] V)).eq_smul_basis_det
    (Pi.basisFun ℝ (Fin 3))
  have h2 := congrArg (fun g => g ![p, q, v]) h1
  have e1 : ∀ a b c : R3, (fun i => L (![a, b, c] i)) = ![L a, L b, L c] := fun a b c => by
    funext i; fin_cases i <;> rfl
  have e2 : (fun i => (Pi.basisFun ℝ (Fin 3)) i) =
      ![Pi.single 0 1, Pi.single 1 1, Pi.single 2 1] := by
    funext i; fin_cases i <;> simp
  change f (fun i => L (![p, q, v] i)) =
    f (fun i => L ((Pi.basisFun ℝ (Fin 3)) i)) * (Pi.basisFun ℝ (Fin 3)).det ![p, q, v] at h2
  rw [e1, ← det3_eq_det] at h2
  have e3 : (fun i => L ((Pi.basisFun ℝ (Fin 3)) i)) =
      ![L (Pi.single 0 1), L (Pi.single 1 1), L (Pi.single 2 1)] := by
    funext i; fin_cases i <;> simp
  rw [h2, e3, mul_comm]
  rfl

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A `C¹` diffeomorphism of an open set of `M` onto `ℝ³`. -/
structure SmoothChart (k : OpenPartialHomeomorph M R3) : Prop where
  target : k.target = univ
  smooth : ContMDiffOn I 𝓘(ℝ, R3) 1 k k.source
  smooth_symm : ContMDiff 𝓘(ℝ, R3) I 1 k.symm

variable {I} {k : OpenPartialHomeomorph M R3}

namespace SmoothChart

variable (hk : SmoothChart I k)

include hk

lemma symm_mem (z : R3) : k.symm z ∈ k.source :=
  k.map_target (by rw [hk.target]; exact mem_univ _)

lemma right_inv (z : R3) : k (k.symm z) = z :=
  k.right_inv (by rw [hk.target]; exact mem_univ _)

lemma mdiff {x : M} (hx : x ∈ k.source) : MDifferentiableAt I 𝓘(ℝ, R3) k x :=
  (hk.smooth.contMDiffAt (k.open_source.mem_nhds hx)).mdifferentiableAt le_rfl

lemma mdiff_symm (z : R3) : MDifferentiableAt 𝓘(ℝ, R3) I k.symm z :=
  hk.smooth_symm.contMDiffAt.mdifferentiableAt le_rfl

/-- The derivatives of the chart and of its inverse are inverse to each other. -/
lemma symm_comp {x : M} (hx : x ∈ k.source) (v : TangentSpace I x) :
    mfderiv 𝓘(ℝ, R3) I k.symm (k x) (mfderiv I 𝓘(ℝ, R3) k x v) = v := by
  have h1 := hk.mdiff hx
  have h2 := hk.mdiff_symm (k x)
  have h3 : (fun y => k.symm (k y)) =ᶠ[𝓝 x] id := by
    filter_upwards [k.open_source.mem_nhds hx] with y hy using k.left_inv hy
  have h4 := mfderiv_comp x h2 h1
  have h5 : mfderiv I I (k.symm ∘ k) x = ContinuousLinearMap.id ℝ (TangentSpace I x) := by
    rw [show k.symm ∘ k = fun y => k.symm (k y) from rfl, h3.mfderiv_eq, mfderiv_id]
  have h6 := congrArg (fun T => T v) (h4.symm.trans h5)
  exact h6

lemma comp_symm (z v : R3) :
    mfderiv I 𝓘(ℝ, R3) k (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) = v := by
  have h1 := hk.mdiff (hk.symm_mem z)
  have h2 := hk.mdiff_symm z
  have h4 := mfderiv_comp z h1 h2
  have h5 : mfderiv 𝓘(ℝ, R3) 𝓘(ℝ, R3) (k ∘ k.symm) z = ContinuousLinearMap.id ℝ R3 := by
    rw [show k ∘ k.symm = id from funext hk.right_inv, mfderiv_id]
    rfl
  exact congrArg (fun T => T v) (h4.symm.trans h5)

end SmoothChart

/-- The density of `μ` in the chart `k`. -/
noncomputable def chartDensity (μ : ThreeForm I M) (k : OpenPartialHomeomorph M R3) (z : R3) : ℝ :=
  μ (k.symm z) ![mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single 0 1),
    mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single 1 1), mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single 2 1)]

/-- The form `μ` in the chart. -/
lemma form_eq (hk : SmoothChart I k) (μ : ThreeForm I M) {x : M} (hx : x ∈ k.source)
    (a b c : TangentSpace I x) :
    μ x ![a, b, c] = det3 (mfderiv I 𝓘(ℝ, R3) k x a) (mfderiv I 𝓘(ℝ, R3) k x b)
      (mfderiv I 𝓘(ℝ, R3) k x c) * chartDensity μ k (k x) := by
  have key : ∀ y (hy : y = k.symm (k x)) (a b c : KhesinCorrected.E3),
      (μ y : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] =
        (μ (k.symm (k x)) : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] := by
    rintro y rfl a b c; rfl
  have h1 := key x (k.left_inv hx).symm a b c
  have h2 := alternating_eq_det (V := KhesinCorrected.E3) (μ (k.symm (k x)))
    (mfderiv 𝓘(ℝ, R3) I k.symm (k x)) (mfderiv I 𝓘(ℝ, R3) k x a) (mfderiv I 𝓘(ℝ, R3) k x b)
    (mfderiv I 𝓘(ℝ, R3) k x c)
  have h3 := hk.symm_comp hx a
  have h4 := hk.symm_comp hx b
  have h5 := hk.symm_comp hx c
  refine h1.trans (Eq.trans ?_ h2)
  refine congrArg _ ?_
  exact congrArg₂ (fun u w => Matrix.vecCons u w) h3.symm
    (congrArg₂ (fun u w => Matrix.vecCons u w) h4.symm
      (congrArg₂ (fun u w => Matrix.vecCons u w) h5.symm rfl))

lemma chartDensity_ne_zero (hk : SmoothChart I k) {μ : ThreeForm I M} (hμ : ∀ x, μ x ≠ 0)
    (z : R3) : chartDensity μ k z ≠ 0 := by
  intro h0
  refine hμ (k.symm z) ?_
  ext v
  have e : v = ![v 0, v 1, v 2] := by funext i; fin_cases i <;> rfl
  rw [e, form_eq hk μ (hk.symm_mem z), hk.right_inv, h0, mul_zero]
  rfl

end MathlibExt.KhesinClosed
