import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Maps.OpenQuotient

/-!
# Homotopies of an annulus, from the strip

A deformation of the strip `ℝ × [0, 1]` that is periodic in the first variable gives a homotopy of maps of the
annulus `S¹ × [0, 1]`.

Archimedean step: T3 exists_homotopyRel_annulus
-/

set_option autoImplicit false

namespace MathlibExt.CoveringAnnulus

open unitInterval

/-- **A periodic deformation of the strip descends to the annulus.** -/
theorem exists_homotopyRel_annulus {M : Type*} [TopologicalSpace M] (f : C(AddCircle (1 : ℝ) × I, M))
    {G : I × (ℝ × I) → M} (hGc : Continuous G) (hper : ∀ τ s t, G (τ, (s + 1, t)) = G (τ, (s, t)))
    (h0 : ∀ s t, G (0, (s, t)) = f ((s : AddCircle (1 : ℝ)), t))
    (hrel : ∀ τ s t, t = 0 ∨ t = 1 → G (τ, (s, t)) = f ((s : AddCircle (1 : ℝ)), t)) :
    ∃ g : C(AddCircle (1 : ℝ) × I, M), (∀ (s : ℝ) t, g ((s : AddCircle (1 : ℝ)), t) = G (1, (s, t))) ∧
      f.HomotopicRel g {x | x.2 = 0 ∨ x.2 = 1} := by
  have hq : IsOpenQuotientMap ((↑) : ℝ → AddCircle (1 : ℝ)) := QuotientAddGroup.isOpenQuotientMap_mk
  let π : C(I × (ℝ × I), I × (AddCircle (1 : ℝ) × I)) :=
    ⟨Prod.map id (Prod.map (↑) id), (IsOpenQuotientMap.id.prodMap (hq.prodMap IsOpenQuotientMap.id)).continuous⟩
  have hπ : Topology.IsQuotientMap π :=
    (IsOpenQuotientMap.id.prodMap (hq.prodMap IsOpenQuotientMap.id)).isQuotientMap
  have hG : Function.FactorsThrough G π := by
    rintro ⟨τ, s, t⟩ ⟨τ', s', t'⟩ e
    obtain ⟨rfl, e⟩ := Prod.ext_iff.1 e
    obtain ⟨e, rfl⟩ := Prod.ext_iff.1 e
    have hp : Function.Periodic (fun s : ℝ => G (τ, (s, t))) 1 := fun s => hper τ s t
    exact congrArg hp.lift (show (s : AddCircle (1 : ℝ)) = s' from e)
  let K : C(I × (AddCircle (1 : ℝ) × I), M) := hπ.lift ⟨G, hGc⟩ hG
  have hK : ∀ τ (s : ℝ) t, K (τ, ((s : AddCircle (1 : ℝ)), t)) = G (τ, (s, t)) := fun τ s t =>
    congrArg (fun k : C(I × (ℝ × I), M) => k (τ, (s, t))) (hπ.lift_comp ⟨G, hGc⟩ hG)
  refine ⟨K.comp ((ContinuousMap.const _ 1).prodMk (ContinuousMap.id _)), fun s t => hK 1 s t,
    ⟨⟨⟨K, fun x => ?_, fun x => rfl⟩, fun τ x hx => ?_⟩⟩⟩
  · obtain ⟨z, t⟩ := x
    induction z using QuotientAddGroup.induction_on with
    | H s => exact (hK 0 s t).trans (h0 s t)
  · obtain ⟨z, t⟩ := x
    induction z using QuotientAddGroup.induction_on with
    | H s => exact (hK τ s t).trans (hrel τ s t hx)

end MathlibExt.CoveringAnnulus
