import Mathlib.Analysis.InnerProductSpace.Trace
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.Vanishing
import QOU.Transcendental.MathlibExt.StarDecomposition

/-!
# Equivariant forms for the general linear groups over the infinite places, step 1 of 2: `isPositiveTrace`

The overview is in `QOU.Transcendental.MathlibExt.PlacesDecomposition`.

Archimedean step: T3 `PlacesDecomposition.isPositiveTrace`
-/

namespace MathlibExt.PlacesDecomposition

open SmoothVectors EquivariantDecomposition CasimirDecomposition StarDecomposition LieCohomology
  PositiveTrace
open MeasureTheory
open scoped InnerProductSpace

variable {ι : Type*} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type*}
  [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

/-- **The sum of the real parts of the traces is a positive trace.**  Its value at `x x*` is the sum
of the squared Hilbert–Schmidt norms of the operators `x*`. -/
theorem isPositiveTrace {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
    (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) : IsPositiveTrace (placesTraceForm (fun i => RCLike.reLm (K := 𝕜 i)) e) ∧
      ∀ x, placesTraceForm (fun i => RCLike.reLm (K := 𝕜 i)) e (x * star x) =
        ∑ i, ∑ j, ‖LinearMap.adjoint (e x i) (stdOrthonormalBasis (𝕜 i) (V i) j)‖ ^ 2 := by
  have h (x) : placesTraceForm (fun i => RCLike.reLm (K := 𝕜 i)) e (x * star x) =
      ∑ i, ∑ j, ‖LinearMap.adjoint (e x i) (stdOrthonormalBasis (𝕜 i) (V i) j)‖ ^ 2 := by
    rw [placesTraceForm_apply _ e]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, map_star]
    refine (congrArg _ (LinearMap.trace_eq_sum_inner _ (stdOrthonormalBasis (𝕜 i) (V i)))).trans ?_
    rw [map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    change RCLike.re ⟪_, e x i (LinearMap.adjoint (e x i) _)⟫_(𝕜 i) = _
    rw [← LinearMap.adjoint_inner_left, inner_self_eq_norm_sq]
  refine ⟨⟨fun x y => ?_, fun x => ?_, fun x hx => ?_⟩, h⟩
  · rw [placesTraceForm_apply _ e, placesTraceForm_apply _ e]
    refine Finset.sum_congr rfl fun i _ => congrArg _ ?_
    rw [map_mul, map_mul]
    exact LinearMap.trace_mul_comm _ _ _
  · rw [placesTraceForm_apply _ e, placesTraceForm_apply _ e]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_star]
    change RCLike.re (LinearMap.trace (𝕜 i) (V i) (LinearMap.adjoint (e x i))) = _
    rw [LinearMap.trace_eq_sum_inner _ (stdOrthonormalBasis (𝕜 i) (V i)),
      LinearMap.trace_eq_sum_inner _ (stdOrthonormalBasis (𝕜 i) (V i)), map_sum, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    exact (congrArg RCLike.re (LinearMap.adjoint_inner_right _ _ _)).trans (inner_re_symm _ _)
  · rw [h]
    have h₀ : e x ≠ 0 := fun h₀ => hx (e.injective (h₀.trans (map_zero e).symm))
    obtain ⟨i, hi⟩ := Function.ne_iff.1 h₀
    have hi' : LinearMap.adjoint (e x i) ≠ 0 := fun h₁ => hi (by
      rw [← LinearMap.adjoint_adjoint (e x i), h₁, map_zero]
      rfl)
    obtain ⟨j, hj⟩ : ∃ j, LinearMap.adjoint (e x i) (stdOrthonormalBasis (𝕜 i) (V i) j) ≠ 0 := by
      by_contra hj
      push_neg at hj
      exact hi' ((stdOrthonormalBasis (𝕜 i) (V i)).toBasis.ext fun j => by
        rw [OrthonormalBasis.coe_toBasis, hj, LinearMap.zero_apply])
    exact Finset.sum_pos' (fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _)
      ⟨i, Finset.mem_univ i, Finset.sum_pos' (fun j _ => sq_nonneg _)
        ⟨j, Finset.mem_univ j, pow_pos (norm_pos_iff.2 hj) 2⟩⟩

end MathlibExt.PlacesDecomposition
