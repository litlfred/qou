import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.ContinuousDeckShift
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.ContinuousPolarMap
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.PolarMapDeckShift
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure2

/-!
# Small loops around a curve: `exists_turn`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `exists_turn`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

/-- The values on paths in the polar coordinates. -/
lemma exists_turn {A : Type*} [AddCommGroup A] (F : PathHom (Kᶜ : Set E3) A) (ρ : Ioo 0 t.r₀) (n : ℤ) (q : t.Q) (γ : Path q (t.deckShift n q)) :
    F.val (γ.map t.continuous_polarMap) = n • F.val (t.ringPath ρ) := by
  haveI : ContractibleSpace t.Q := ((convex_Ioo _ _).prod ((convex_Ioo _ _).prod convex_univ) : Convex ℝ t.Q).contractibleSpace ⟨_, q.2⟩
  obtain ⟨h, hh⟩ := (F.pullHom t.continuous_polarMap).exists_potential
  have hs : ∀ (m : ℤ) (p p' : t.Q), h (t.deckShift m p) - h p = h (t.deckShift m p') - h p' := fun m p p' => by
    let δ : Path p p' := PathConnectedSpace.somePath p p'
    have e1 := hh δ
    have e2 := hh (δ.map (t.continuous_deckShift m))
    have e3 : (F.pullHom t.continuous_polarMap).val (δ.map (t.continuous_deckShift m)) = (F.pullHom t.continuous_polarMap).val δ := F.congr fun u => t.polarMap_deckShift m _
    rw [e3, e1] at e2
    rw [sub_eq_sub_iff_sub_eq_sub, ← neg_sub (h p'), ← neg_sub (h (t.deckShift m p')), ← e2]
  let w := F.val (t.ringPath ρ)
  have hw : ∀ p, h (t.deckShift 1 p) - h p = w := fun p => by
    let δ : Path (t.pt ρ π) (t.deckShift 1 (t.pt ρ π)) := ⟨⟨fun s => t.pt ρ (π + 2 * π * s), Continuous.subtype_mk (by fun_prop) _⟩,
      by simp, Subtype.ext (by simp [pt, deckShift])⟩
    rw [hs 1 p (t.pt ρ π), ← hh δ]
    exact F.congr fun u => rfl
  have ht : ∀ (m : ℤ) p, t.deckShift (m + 1) p = t.deckShift 1 (t.deckShift m p) := fun m p => Subtype.ext (by simp [deckShift]; ring)
  have h0 : ∀ p, t.deckShift 0 p = p := fun p => Subtype.ext (by simp [deckShift])
  have key : ∀ (m : ℤ) p, h (t.deckShift m p) - h p = m • w := fun m p => by
    induction m using Int.induction_on with
    | zero => rw [h0, sub_self, zero_smul]
    | succ m ih => rw [ht, add_smul, one_smul, ← ih, ← hw (t.deckShift m p)]; abel
    | pred m ih =>
      have := hw (t.deckShift (-m - 1) p)
      rw [← ht, sub_add_cancel] at this
      rw [sub_smul, one_smul, ← ih, ← this]; abel
  exact (hh γ).trans (key n q)

end Tube

end QOU.TripleLinking
