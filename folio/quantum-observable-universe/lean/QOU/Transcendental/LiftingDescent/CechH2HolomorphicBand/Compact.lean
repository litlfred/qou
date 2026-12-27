import MathlibExt.CechGermBand
import QOU.Transcendental.LiftingDescent.CechH2HolomorphicBand
import QOU.Transcendental.LiftingDescent.CechH2HolomorphicBand.Additive
import QOU.Transcendental.MathlibExt.SurfaceCover.LocalLogs
import QOU.Transcendental.MathlibExt.SurfaceCover.OrderThree

/-!
# On a compact complex curve `Ȟ²(M, 𝒪ˣ)` is trivial

`CechGerbe.CechH2` is the colimit of the Čech `H²` over all covers. On a compact complex curve `M`,
every 2-cocycle of nowhere-zero holomorphic functions, on every open cover, has the class of the
trivial cocycle in this colimit. So a gerbe on `M` banded by `𝒪ˣ` is trivial, and this band carries no
lifting obstruction. There is no hypothesis on the cover, and no triangulation is used.

**Why.** A refinement by small sets makes the values of the cocycle exponentials of holomorphic
functions (`exists_refinement_with_logs`); it can be shrunk so that no four distinct members meet
(`exists_shrinking_order_three`). Then the logarithms satisfy the cocycle identity exactly, and
`exists_holomorphic_primitive` solves it after one more shrinking.

Archimedean step: T3 holomorphic_cechClass_eq_one

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech CentralExtension.CechGerbe NerveNormalize
open MathlibExt.SurfaceCover
open scoped Manifold ContDiff

namespace QOU.Transcendental.LiftingDescent.CechBand

/-- **`Ȟ²(M, 𝒪ˣ) = 0` on a compact complex curve.** Every 2-cocycle of nowhere-zero holomorphic
functions on every open cover has trivial class. -/
-- Ref: [leitner2026] lifting-and-descent/yekutieli-archimedean-band
theorem holomorphic_cechClass_eq_one {M : Type} [TopologicalSpace M] [ChartedSpace ℂ M]
    [IsManifold 𝓘(ℂ) ω M] [T2Space M] [CompactSpace M] (𝒰 : Cover.{0} (⊤ : Opens M))
    (hU : ∀ x, ∃ i, x ∈ 𝒰.obj i)
    (c : TwoCocycle 𝒰.obj (germPresheaf (holomorphicUnitsGerm (M := M)))) :
    cechClass (Cov := fun 𝒱 : Cover.{0} (⊤ : Opens M) => ∀ x, ∃ i, x ∈ 𝒱.obj i) 𝒰 hU c =
      cechClass 𝒰 hU TwoCocycle.one := by
  letI : LinearOrder 𝒰.ι := IsWellOrder.linearOrder WellOrderingRel
  obtain ⟨W, hW, hWr, hWc⟩ := exists_value holomorphicUnitsGerm c
  -- a refinement on which the values have logarithms
  obtain ⟨n, r, y, A, hA, hAc, hAU, hAN, hlog⟩ := exists_refinement_with_logs
    (U := fun i => (𝒰.obj i : Set M)) (fun i => (𝒰.obj i).isOpen) (Set.iUnion_eq_univ_iff.2 hU)
    (c := fun i j k x => ((W i j k x).toMul : ℂ))
    (fun i j k x hx => (hWr i j k x hx.1.1 hx.1.2 hx.2).continuousAt.continuousWithinAt)
    (fun i j k x _ => Units.ne_zero _)
    (fun x => (chartAt ℂ x).open_source.mem_nhds (mem_chart_source ℂ x))
  -- no four distinct members meet
  obtain ⟨B, hB, hBA, hBc, hB4⟩ := exists_shrinking_order_three hA hAc
  -- one more shrinking
  obtain ⟨V, hV, hVo, hVB⟩ := exists_iUnion_eq_closure_subset hB (fun x => Set.toFinite _) hBc
  let B' : Fin n → Opens M := fun a => ⟨B a, hB a⟩
  let V' : Fin n → Opens M := fun a => ⟨V a, hVo a⟩
  have hBU : ∀ a x, x ∈ B' a → x ∈ 𝒰.obj (r a) := fun a x hx => hAU a (hBA a hx)
  have hreg : ∀ a b d x, x ∈ B' a → x ∈ B' b → x ∈ B' d →
      (holomorphicUnitsGerm (M := M)).At (W (r a) (r b) (r d)) x := fun a b d x ha hb hd =>
    hWr _ _ _ x (hBU a x ha) (hBU b x hb) (hBU d x hd)
  have hlift : ∀ a b d, ∃ L : M → ℂ, ∀ x, x ∈ B' a → x ∈ B' b → x ∈ B' d →
      holomorphicGerm.At L x ∧ expUnits (L x) = W (r a) (r b) (r d) x := by
    intro a b d
    obtain ⟨L, hL, hLe⟩ := hlog a b d
    have ho : IsOpen (A a ∩ A b ∩ A d) := ((hA a).inter (hA b)).inter (hA d)
    refine ⟨L, fun x ha hb hd => ?_⟩
    have hx : x ∈ A a ∩ A b ∩ A d := ⟨⟨hBA a ha, hBA b hb⟩, hBA d hd⟩
    refine ⟨contMDiffAt_of_exp_eq (hL.continuousAt (ho.mem_nhds hx)) (hreg a b d x ha hb hd) ?_,
      Additive.toMul.injective (Units.ext (hLe x hx))⟩
    filter_upwards [ho.mem_nhds hx] with z hz using hLe z hz
  have h4 : ∀ a b d e x, x ∈ B' a → x ∈ B' b → x ∈ B' d → x ∈ B' e →
      a = b ∨ a = d ∨ a = e ∨ b = d ∨ d = e ∨ b = e := fun a b d e x ha hb hd he =>
    MathlibExt.eq_of_no_four (P := fun a => x ∈ B a) (fun q => hB4 q x) ha hb hd he
  have hB'c : ∀ x, ∃ a, x ∈ B' a := Set.iUnion_eq_univ_iff.1 hBc
  obtain ⟨g, hg, hgW⟩ := exists_primitive_of_solve (U := B') (V := V')
    (fun a => subset_closure.trans (hVB a)) holomorphicGerm (holomorphicUnitsGerm (M := M))
    (exists_holomorphic_primitive hB'c
      (fun a => ⟨_, chart_mem_atlas ℂ (y a), (hBA a).trans (hAN a)⟩) h4
      fun a => ⟨closure (V a), isClosed_closure.isCompact, subset_closure, hVB a⟩)
    expUnits (fun L x hL => ((Complex.contDiff_exp (𝕜 := ℂ)).contDiffAt.contMDiffAt).comp x hL)
    (fun a b d => W (r a) (r b) (r d))
    (fun a b d _ _ _ => exists_lift_normalise holomorphicGerm expUnits hlift a b d) hreg
    (fun x a b d e h => hWc x (r a) (r b) (r d) (r e) fun i hi => by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hi
      rcases hi with rfl | rfl | rfl | rfl <;> exact hBU _ x (h _ (by simp)))
  let 𝒱 : Cover.{0} (⊤ : Opens M) :=
    { ι := Fin n, obj := V', arr := fun _ => CategoryTheory.homOfLE le_top }
  let ρ : 𝒱.Refines 𝒰 :=
    { r := r
      f := fun a => CategoryTheory.homOfLE fun x hx => hBU a x (hVB a (subset_closure hx))
      w := fun _ => rfl }
  have h𝒱 : ∀ x, ∃ i, x ∈ 𝒱.obj i := Set.iUnion_eq_univ_iff.1 hV
  have h := pull_class_eq_one_of_value holomorphicUnitsGerm ρ.r ρ.f c hW hg hgW
  rw [← cechClass_pull 𝒰 𝒱 hU h𝒱 ρ, ← cechClass_one_pull 𝒰 𝒱 hU h𝒱 ρ]
  exact cechClass_eq_of_rel _ _
    ((TwoCocycle.class_eq_iff (germPresheaf_comm _) _ TwoCocycle.one).1 h)

end QOU.Transcendental.LiftingDescent.CechBand
