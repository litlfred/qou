import QOU.Transcendental.RadoBridge.LiftCornerLimit
import QOU.Transcendental.RadoBridge.CornerBasis
import QOU.Transcendental.RadoBridge.FaceClosure
import Mathlib.Topology.ExtendFrom

/-!
# A lift of a face minus its corners extends to the closed face

Bean `qou-gu23`, gluing step of the Riemann–Hurwitz bridge over Radó (owner card
2026-12-27).

Let a finite group `G` act by homeomorphisms on a regular Hausdorff space `M`. Let `f` map a
face (with at least two corners) continuously to `M / G`, and let `F`, continuous on the face
minus its corners, lift it there. Then `F` extends to a continuous map on the closed face that
still lifts `f` (`exists_extend_lift`).

At a point of the face minus its corners the extension is `F` itself. At a corner the face
minus its corners is locally convex (`corner_nhd_basis`), so `F` has a limit lying over the
image of the corner (`exists_tendsto_lift`); the face is the closure of the face minus its
corners (`simplex_subset_closure_punctured`), so the limits assemble into a continuous map
(`continuousOn_extendFrom`, which is where regularity of `M` enters).

For a compact Riemann surface `M` the hypotheses hold: it is Hausdorff and locally compact,
hence regular. The lifts of `card_faceLifts_regular` take values in the regular locus; this
theorem is applied after composing them with its inclusion into `M`.

Archimedean step: T3 MathlibExt.Rado.exists_extend_lift

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set Filter Topology

/-- **A lift of a face minus its corners extends to the closed face.** -/
theorem exists_extend_lift {G M V : Type*} [Group G] [Finite G] [MulAction G M]
    [TopologicalSpace M] [T2Space M] [RegularSpace M] [ContinuousConstSMul G M] [Fintype V]
    [DecidableEq V] (s : Finset V) (hs : 2 ≤ s.card)
    (f : (V → ℝ) → Quotient (MulAction.orbitRel G M)) (hf : ContinuousOn f (simplex s))
    (F : (V → ℝ) → M) (hF : ContinuousOn F (punctured s))
    (hFf : ∀ p ∈ punctured s, Quotient.mk _ (F p) = f p) :
    ∃ F' : (V → ℝ) → M, ContinuousOn F' (simplex s) ∧ EqOn F' F (punctured s) ∧
      ∀ x ∈ simplex s, Quotient.mk _ (F' x) = f x := by
  have hcl := simplex_subset_closure_punctured s hs
  have hlim : ∀ x ∈ simplex s, ∃ y : M, Quotient.mk _ y = f x ∧
      Tendsto F (𝓝[punctured s] x) (𝓝 y) := by
    intro x hx
    by_cases hp : x ∈ punctured s
    · exact ⟨F x, hFf x hp, hF x hp⟩
    obtain ⟨v, -, rfl⟩ : x ∈ vertexVec '' (s : Set V) := by
      by_contra h; exact hp ⟨hx, h⟩
    exact exists_tendsto_lift (hcl hx) f ((hf _ hx).mono diff_subset) F hF hFf
      (fun W hW => corner_nhd_basis s v hW)
  refine ⟨extendFrom (punctured s) F,
    continuousOn_extendFrom hcl (fun x hx => (hlim x hx).imp fun _ h => h.2),
    extendFrom_extends hF, fun x hx => ?_⟩
  obtain ⟨y, hy, hFy⟩ := hlim x hx
  haveI := mem_closure_iff_nhdsWithin_neBot.1 (hcl hx)
  rw [tendsto_nhds_unique (tendsto_extendFrom ⟨y, hFy⟩) hFy, hy]

end MathlibExt.Rado
