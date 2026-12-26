import QOU.Transcendental.SimplexGluing.Proper
import QOU.Core.SimplexGluingRestrict

/-!
# SimplexGluing: the space of some of the simplices, inside the glued space

* `Glue.exists_closed_map_comap`: for finitely many simplices `ι t`, between which nothing more is glued by
  the others, the space glued from them is a closed subspace of the whole glued space.

Archimedean step: T3 `Glue.exists_closed_map_comap`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing.Glue

/-- **The space of some of the simplices is a closed subspace.** -/
theorem exists_closed_map_comap {T T' I : Type*} [Finite T] [Fintype I] [DecidableEq I] {c : ℕ}
    (G : Glue T' I) (ι : T → T')
    (h : ∀ x y : T × Point I ℝ c, Rel G (ι x.1, x.2) (ι y.1, y.2) → Rel (G.comap ι) x y) :
    ∃ i : Space (G.comap ι) ℝ c → Space G ℝ c,
      (Continuous i ∧ Function.Injective i ∧ IsClosedMap i) ∧ ∀ t p, i (pt (G.comap ι) t p) = pt G (ι t) p := by
  let i : Space (G.comap ι) ℝ c → Space G ℝ c :=
    Quot.map (fun x => ⟨ι x.1, x.2⟩) fun _ _ hr => Rel.of_comap hr
  have ci : Continuous i := continuous_quot_lift _ (continuous_sigma fun t =>
    (isClosedMap_pt G (ι t)).1)
  refine ⟨i, ⟨ci, ?_, ?_⟩, fun _ _ => rfl⟩
  · rintro ⟨⟨t, p⟩⟩ ⟨⟨s, q⟩⟩ hx
    exact Quot.sound (h (t, p) (s, q) ((isOpen_nbhdSet.1 _ _ _ _).1 hx))
  · intro S hS
    have e : i '' S = ⋃ t : T, pt G (ι t) '' (pt (G.comap ι) t ⁻¹' S) := by
      ext y
      rw [mem_iUnion]
      constructor
      · rintro ⟨⟨⟨t, p⟩⟩, hx, rfl⟩
        exact ⟨t, p, hx, rfl⟩
      · rintro ⟨t, p, hp, rfl⟩
        exact ⟨_, hp, rfl⟩
    rw [e]
    exact isClosed_iUnion_of_finite fun t => (isClosedMap_pt G (ι t)).2.1 _
      (hS.preimage (isClosedMap_pt (G.comap ι) t).1)

end QOU.Core.SimplexGluing.Glue
