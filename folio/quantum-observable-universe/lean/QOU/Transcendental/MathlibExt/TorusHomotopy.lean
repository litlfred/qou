import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Maps.OpenQuotient

/-!
# Homotopies of a torus, from the plane

A deformation of the plane `ℝ × ℝ` that is periodic in both variables gives a homotopy of maps of the torus.

Archimedean step: T3 exists_homotopy_torus
-/

set_option autoImplicit false

namespace MathlibExt.CoveringTorus

open unitInterval

/-- **A doubly periodic deformation of the plane descends to the torus.** -/
theorem exists_homotopy_torus {M : Type*} [TopologicalSpace M]
    (f : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M)) {G : I × (ℝ × ℝ) → M} (hGc : Continuous G)
    (hs : ∀ τ s t, G (τ, (s + 1, t)) = G (τ, (s, t))) (ht : ∀ τ s t, G (τ, (s, t + 1)) = G (τ, (s, t)))
    (h0 : ∀ s t : ℝ, G (0, (s, t)) = f ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ)))) :
    ∃ g : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M),
      (∀ s t : ℝ, g ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ))) = G (1, (s, t))) ∧ f.Homotopic g := by
  have hq : IsOpenQuotientMap ((↑) : ℝ → AddCircle (1 : ℝ)) := QuotientAddGroup.isOpenQuotientMap_mk
  let π : C(I × (ℝ × ℝ), I × (AddCircle (1 : ℝ) × AddCircle (1 : ℝ))) :=
    ⟨Prod.map id (Prod.map (↑) (↑)), (IsOpenQuotientMap.id.prodMap (hq.prodMap hq)).continuous⟩
  have hπ : Topology.IsQuotientMap π := (IsOpenQuotientMap.id.prodMap (hq.prodMap hq)).isQuotientMap
  have hG : Function.FactorsThrough G π := by
    rintro ⟨τ, s, t⟩ ⟨τ', s', t'⟩ e
    obtain ⟨rfl, e⟩ := Prod.ext_iff.1 e
    obtain ⟨e, e'⟩ := Prod.ext_iff.1 e
    have hp : Function.Periodic (fun s : ℝ => G (τ, (s, t))) 1 := fun s => hs τ s t
    have hp' : Function.Periodic (fun t : ℝ => G (τ, (s', t))) 1 := fun t => ht τ s' t
    exact (congrArg hp.lift (show (s : AddCircle (1 : ℝ)) = s' from e)).trans
      (congrArg hp'.lift (show (t : AddCircle (1 : ℝ)) = t' from e'))
  let K : C(I × (AddCircle (1 : ℝ) × AddCircle (1 : ℝ)), M) := hπ.lift ⟨G, hGc⟩ hG
  have hK : ∀ τ (s t : ℝ), K (τ, ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ)))) = G (τ, (s, t)) :=
    fun τ s t => congrArg (fun k : C(I × (ℝ × ℝ), M) => k (τ, (s, t))) (hπ.lift_comp ⟨G, hGc⟩ hG)
  refine ⟨K.comp ((ContinuousMap.const _ 1).prodMk (ContinuousMap.id _)), fun s t => hK 1 s t,
    ⟨⟨K, fun x => ?_, fun x => rfl⟩⟩⟩
  obtain ⟨z, w⟩ := x
  induction z using QuotientAddGroup.induction_on with
  | H s =>
    induction w using QuotientAddGroup.induction_on with
    | H t => exact (hK 0 s t).trans (h0 s t)

end MathlibExt.CoveringTorus
