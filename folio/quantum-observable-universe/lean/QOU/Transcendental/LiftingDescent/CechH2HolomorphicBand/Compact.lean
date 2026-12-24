import Mathlib.Topology.ShrinkingLemma
import QOU.Transcendental.LiftingDescent.CechH2HolomorphicBand

/-!
# The class of a holomorphic 2-cocycle on a compact complex curve is trivial over all covers

`CechGerbe.CechH2` is the colimit of the Čech `H²` over all covers. On a compact complex curve `M`, a
2-cocycle of nowhere-zero holomorphic functions on a finite cover of dimension two by sets inside
charts, with continuous logarithms on triple intersections, has the class of the trivial cocycle in
this colimit. So a gerbe banded by `𝒪ˣ` that is given on such a cover is trivial.

**Why.** A finite open cover of a compact Hausdorff space can be shrunk, with compact closures inside
the old members, and `holomorphic_pull_class_eq_one` applies to the shrunk cover.

Archimedean step: T3 holomorphic_cechClass_eq_one

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech CentralExtension.CechGerbe
open scoped Manifold ContDiff

namespace QOU.Transcendental.LiftingDescent.CechBand

/-- **`Ȟ²(M, 𝒪ˣ)` over all covers.** On a compact complex curve the class of a holomorphic 2-cocycle
on a finite good cover of dimension two is trivial. -/
-- Ref: [leitner2026] lifting-and-descent/yekutieli-archimedean-band
theorem holomorphic_cechClass_eq_one {M : Type} [TopologicalSpace M] [ChartedSpace ℂ M]
    [IsManifold 𝓘(ℂ) ω M] [T2Space M] [CompactSpace M] (𝒰 : Cover.{0} (⊤ : Opens M))
    [LinearOrder 𝒰.ι] [Finite 𝒰.ι] (hU : ∀ x, ∃ i, x ∈ 𝒰.obj i)
    (hchart : ∀ i, ∃ e ∈ atlas ℂ M, (𝒰.obj i : Set M) ⊆ e.source)
    (h4 : ∀ m i j k x, x ∈ 𝒰.obj m → x ∈ 𝒰.obj i → x ∈ 𝒰.obj j → x ∈ 𝒰.obj k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (hlog : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : M → ℂ,
      ContinuousOn f {x | x ∈ 𝒰.obj i ∧ x ∈ 𝒰.obj j ∧ x ∈ 𝒰.obj k} →
      (∀ x, x ∈ 𝒰.obj i ∧ x ∈ 𝒰.obj j ∧ x ∈ 𝒰.obj k → f x ≠ 0) →
      ∃ L : M → ℂ, ContinuousOn L {x | x ∈ 𝒰.obj i ∧ x ∈ 𝒰.obj j ∧ x ∈ 𝒰.obj k} ∧
        ∀ x, x ∈ 𝒰.obj i ∧ x ∈ 𝒰.obj j ∧ x ∈ 𝒰.obj k → Complex.exp (L x) = f x)
    (c : TwoCocycle 𝒰.obj (germPresheaf (holomorphicUnitsGerm (M := M)))) :
    cechClass (Cov := fun 𝒱 : Cover.{0} (⊤ : Opens M) => ∀ x, ∃ i, x ∈ 𝒱.obj i) 𝒰 hU c =
      cechClass 𝒰 hU TwoCocycle.one := by
  obtain ⟨V, hV, hVo, hVU⟩ := exists_iUnion_eq_closure_subset (fun i => (𝒰.obj i).isOpen)
    (fun x => Set.toFinite _) (Set.iUnion_eq_univ_iff.2 hU)
  let 𝒱 : Cover.{0} (⊤ : Opens M) :=
    { ι := 𝒰.ι, obj := fun i => ⟨V i, hVo i⟩, arr := fun _ => CategoryTheory.homOfLE le_top }
  let ρ : 𝒱.Refines 𝒰 :=
    { r := id, f := fun i => CategoryTheory.homOfLE (subset_closure.trans (hVU i)), w := fun _ => rfl }
  have h𝒱 : ∀ x, ∃ i, x ∈ 𝒱.obj i := Set.iUnion_eq_univ_iff.1 hV
  have h := holomorphic_pull_class_eq_one hU hchart h4 hlog ρ.f
    (fun i => ⟨closure (V i), isClosed_closure.isCompact, subset_closure, hVU i⟩) c
  rw [← cechClass_pull 𝒰 𝒱 hU h𝒱 ρ, ← cechClass_one_pull 𝒰 𝒱 hU h𝒱 ρ]
  exact cechClass_eq_of_rel _ _
    ((TwoCocycle.class_eq_iff (germPresheaf_comm _) _ TwoCocycle.one).1 h)

end QOU.Transcendental.LiftingDescent.CechBand
