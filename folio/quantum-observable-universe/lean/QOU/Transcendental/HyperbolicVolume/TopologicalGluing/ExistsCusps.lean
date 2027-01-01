import QOU.Transcendental.MathlibExt.CuspNbhds
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Centre
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsEndMem
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsLift

/-!
# Every ideal triangulation of a manifold with cusps has cusps at its ideal vertices

Let `Y` cover a space glued from ideal tetrahedra, with the orbits of `Γ` as fibres and with neighbourhoods of the cusps. Then
the tetrahedra lift to `Y`, and each end of a lift lies in the neighbourhood of one cusp. No metric is used.

Archimedean step: T3 exists_lifts_cusps
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains

/-- **The tetrahedra lift, and their ends lie at cusps.** -/
theorem exists_lifts_cusps {Γ S Y : Type*} [Group Γ] [MulAction Γ S] [TopologicalSpace Y] [MulAction Γ Y] {B : S → Set Y}
    (h : CuspNbhds Γ B) {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {p : C(Y, GluedSimplices G)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') :
    ∃ (s : Fin n → IdealSimplex → Y) (c : Fin n → Fin 4 → S), (∀ i, Continuous (s i)) ∧
      (∀ i x, p (s i x) = Quot.mk _ (i, x)) ∧
      ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v) := by
  obtain ⟨A, hA, hAt⟩ := h.thick
  have hK : ∀ y, p y ∉ p '' A → ∃ c, y ∈ B c := fun y hy => by
    by_contra hne
    push_neg at hne
    obtain ⟨γ, hγ⟩ := hAt y hne
    exact hy ⟨γ • y, hγ, ((hp y _).2 ⟨γ, rfl⟩).symm⟩
  choose y hy using fun i : Fin n => hs (Quot.mk _ (i, centre))
  choose s hsc _ hps using fun i => exists_simplex_lift hc i centre (y i) (hy i)
  choose c e he hend using fun i =>
    exists_end_mem h.isOpen (fun {_ _ _} => h.eq_of_mem) hG (hA.image p.continuous) hK (hsc i) (hps i)
  exact ⟨s, c, hsc, hps, fun i v => ⟨e i, he i, (hend i v).1⟩⟩

end QOU.HyperbolicVolume.TopologicalGluing
