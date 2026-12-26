import MathlibExt.CechGermBand
import QOU.Transcendental.LiftingDescent.CechH2HolomorphicBand.Additive
import QOU.Transcendental.LiftingDescent.CechH2SmoothBand.ContMDiffAtOfExpEq
import QOU.Transcendental.LiftingDescent.YekutieliGerbeTowerSurface.ContinuousExpUnits

/-!
# Čech `H²` with band the nowhere-zero holomorphic functions vanishes on a complex curve

Let `M` be a `σ`-compact Hausdorff complex curve and `U` an open cover of `M` by sets inside charts,
such that no four distinct members meet and every nowhere-zero continuous function on a triple
intersection has a continuous logarithm there. Let `V` be a cover with each `Vᵢ` in a compact subset
of `Uᵢ`. Then every class in `Ȟ²(U, 𝒪ˣ)` becomes trivial in `Ȟ²(V, 𝒪ˣ)`.

This is the vanishing used in `rem:yekutieli-archimedean-band`, without the exponential sequence of
sheaves, Dolbeault's theorem or a comparison with derived functors.

**Why.** Holomorphic logarithms on triple intersections give an additive cocycle; with no quadruple
intersections there is no integral obstruction. `exists_holomorphic_primitive` gives a holomorphic
primitive on `V`. Then exponentiate.

Archimedean step: T3 holomorphic_pull_class_eq_one

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech NerveNormalize
open MathlibExt MathlibExt.Dbar
open scoped Manifold ContDiff

namespace QOU.Transcendental.LiftingDescent.CechBand

variable {M : Type} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- Functions `M → ℂˣ` holomorphic at a point. -/
def holomorphicUnitsGerm : GermClass M (Additive ℂˣ) where
  At f x := ContMDiffAt 𝓘(ℂ) 𝓘(ℂ) ω (fun y => ((f y).toMul : ℂ)) x
  congr hf h := hf.congr_of_eventuallyEq (h.symm.mono fun y hy => by dsimp only; rw [hy])
  zero _ := contMDiffAt_const
  add {f g x} hf hg :=
    ((contDiff_mul (𝕜 := ℂ) (𝔸 := ℂ)).contDiffAt.contMDiffAt).comp x (hf.prodMk_space hg)
  neg {f x} hf := by
    refine (((contDiffAt_inv ℂ (Units.ne_zero _)).contMDiffAt).comp x hf).congr_of_eventuallyEq ?_
    exact Filter.Eventually.of_forall fun y => by simp

/-- **`Ȟ²(-, 𝒪ˣ) = 0` on a complex curve.** On a cover of dimension two by sets inside charts, with
continuous logarithms on triple intersections, every class dies after shrinking the cover. -/
-- Ref: [leitner2026] lifting-and-descent/yekutieli-archimedean-band
theorem holomorphic_pull_class_eq_one [IsManifold 𝓘(ℂ) ω M] [T2Space M] [SigmaCompactSpace M]
    {J : Type} [LinearOrder J] {U V : J → Opens M} (hU : ∀ x, ∃ i, x ∈ U i)
    (hchart : ∀ i, ∃ e ∈ atlas ℂ M, (U i : Set M) ⊆ e.source)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (hlog : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : M → ℂ,
      ContinuousOn f {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} →
      (∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → f x ≠ 0) →
      ∃ L : M → ℂ, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
        ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → Complex.exp (L x) = f x)
    (f : ∀ i, V i ⟶ U i) (hV : ∀ i, ∃ K, IsCompact K ∧ (V i : Set M) ⊆ K ∧ K ⊆ U i)
    (c : CentralExtension.CechGerbe.TwoCocycle U (germPresheaf holomorphicUnitsGerm)) :
    (c.pull id f).class = 1 := by
  refine pull_class_eq_one_of_primitive holomorphicUnitsGerm f (fun W hWr hWc =>
    exists_primitive_of_solve (fun i => (f i).le) holomorphicGerm holomorphicUnitsGerm
      (exists_holomorphic_primitive hU hchart h4 hV) expUnits (fun L x hL => ?_) W
      (fun i j k h h' h'' => ?_) hWr hWc) c
  · exact ((Complex.contDiff_exp (𝕜 := ℂ)).contDiffAt.contMDiffAt).comp x hL
  · have ho : IsOpen {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} :=
      (U i).isOpen.inter ((U j).isOpen.inter (U k).isOpen)
    have hg := holomorphicUnitsGerm.normalise hWr i j k
    obtain ⟨L, h1, h2⟩ := hlog i j k h h' h''
      (fun x => ((V2 (fun a b d => W a b d x) i j k).toMul : ℂ))
      (fun x hx => (hg x hx.1 hx.2.1 hx.2.2).continuousAt.continuousWithinAt) fun x _ => Units.ne_zero _
    refine ⟨L, fun x hx => ⟨contMDiffAt_of_exp_eq (h1.continuousAt (ho.mem_nhds hx)) 
      (hg x hx.1 hx.2.1 hx.2.2) ?_,
      Additive.toMul.injective (Units.ext (h2 x hx))⟩⟩
    filter_upwards [ho.mem_nhds hx] with y hy using h2 y hy

end QOU.Transcendental.LiftingDescent.CechBand
