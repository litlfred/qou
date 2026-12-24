import Mathlib.Geometry.Manifold.PartitionOfUnity
import MathlibExt.CechGermBand
import QOU.Transcendental.LiftingDescent.CechH2SmoothBand.ContMDiffAtOfExpEq
import QOU.Transcendental.LiftingDescent.YekutieliGerbeTowerSurface.ContinuousExpUnits

/-!
# Čech `H²` with band the nowhere-zero `Cⁿ` functions vanishes on a cover of dimension two

Let `M` be a `σ`-compact Hausdorff smooth manifold, of any finite dimension, with boundary or corners
allowed, and `U` an open cover of `M` such that no four distinct members meet and every nowhere-zero
continuous function on a triple intersection has a continuous logarithm there (for instance, all
triple intersections contractible or empty). Then for every `n ≤ ∞` the Čech group `H²` of `U` with
values in the nowhere-zero complex `Cⁿ` functions is trivial.

This is the smooth case of the vanishing used in `prf:yekutieli-lifting`; the continuous case is
`CechBand.class_eq_one`. Both are instances of `CentralExtension.Cech.class_eq_one`. A continuous
logarithm of a `Cⁿ` function is `Cⁿ`, so the hypothesis on logarithms is the topological one.

The band of holomorphic functions has no partitions of unity; on a complex curve it is treated in
`CechH2HolomorphicBand`, with the equation `∂̄u = t` in their place.

Archimedean step: T3 smooth_class_eq_one

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech
open scoped Manifold ContDiff

namespace QOU.Transcendental.LiftingDescent.CechBand

variable {F H M : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace H]
  (I : ModelWithCorners ℝ F H) [TopologicalSpace M] [ChartedSpace H M]

/-- Functions `M → ℂ` of class `Cⁿ` at a point. -/
def smoothGerm (n : ℕ∞) : GermClass M ℂ where
  At f x := ContMDiffAt I 𝓘(ℝ, ℂ) n f x
  congr hf h := hf.congr_of_eventuallyEq h.symm
  zero _ := contMDiffAt_const
  add hf hg := hf.add hg
  neg hf := hf.neg

/-- Functions `M → ℂˣ` of class `Cⁿ` at a point. -/
def smoothUnitsGerm (n : ℕ∞) : GermClass M (Additive ℂˣ) where
  At f x := ContMDiffAt I 𝓘(ℝ, ℂ) n (fun y => ((f y).toMul : ℂ)) x
  congr hf h := hf.congr_of_eventuallyEq (h.symm.mono fun y hy => by dsimp only; rw [hy])
  zero _ := contMDiffAt_const
  add {f g x} hf hg :=
    ((contDiff_mul (𝕜 := ℝ) (𝔸 := ℂ)).contDiffAt.contMDiffAt).comp x (hf.prodMk_space hg)
  neg {f x} hf := by
    refine (((contDiffAt_inv ℝ (Units.ne_zero _)).contMDiffAt).comp x hf).congr_of_eventuallyEq ?_
    exact Filter.Eventually.of_forall fun y => by simp

/-- **`Ȟ²(U, Cⁿ(-, ℂˣ)) = 0`** on a cover of dimension two of a smooth manifold, when nowhere-zero
continuous functions on triple intersections have continuous logarithms. -/
-- Ref: [leitner2026] lifting-and-descent/yekutieli-lifting
theorem smooth_class_eq_one [FiniteDimensional ℝ F] [IsManifold I ∞ M] [T2Space M]
    [SigmaCompactSpace M] {J : Type} [LinearOrder J] {U : J → Opens M} (hU : ∀ x, ∃ i, x ∈ U i)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (hlog : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : M → ℂ,
      ContinuousOn f {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} →
      (∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → f x ≠ 0) →
      ∃ L : M → ℂ, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
        ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → Complex.exp (L x) = f x)
    (n : ℕ∞) (c : CentralExtension.CechGerbe.TwoCocycle U (germPresheaf (smoothUnitsGerm I n))) :
    c.class = 1 := by
  obtain ⟨ρ, hρ⟩ := SmoothPartitionOfUnity.exists_isSubordinate I isClosed_univ
    (fun i => (U i : Set M)) (fun i => (U i).isOpen) fun x _ => Set.mem_iUnion.mpr (hU x)
  refine class_eq_one (smoothGerm I n) (smoothUnitsGerm I n) ρ.toPartitionOfUnity hρ
    (fun m L x hL => ?_) h4 expUnits (fun L x hL => ?_) (fun i j k h h' h'' f hf => ?_) c
  · exact (((ρ m).contMDiff.contMDiffAt).of_le (by exact_mod_cast le_top)).smul hL
  · exact ((Complex.contDiff_exp (𝕜 := ℝ)).contDiffAt.contMDiffAt).comp x hL
  · have ho : IsOpen {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} :=
      (U i).isOpen.inter ((U j).isOpen.inter (U k).isOpen)
    obtain ⟨L, h1, h2⟩ := hlog i j k h h' h'' (fun x => ((f x).toMul : ℂ))
      (fun x hx => (hf x hx).continuousAt.continuousWithinAt) fun x _ => Units.ne_zero _
    refine ⟨L, fun x hx => ⟨contMDiffAt_of_exp_eq (h1.continuousAt (ho.mem_nhds hx)) (hf x hx) ?_,
      Additive.toMul.injective (Units.ext (h2 x hx))⟩⟩
    filter_upwards [ho.mem_nhds hx] with y hy using h2 y hy

end QOU.Transcendental.LiftingDescent.CechBand
