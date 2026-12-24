import QOU.Transcendental.BraidKnotOctonion.PLPerturb.RestEqIUnionSegment
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.EventuallyReachesPolyOf

/-!
# `PLPerturb`, step 3 of 5: `eventually_deltaEquiv`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPerturb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_deltaEquiv
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

variable {L₀ : PolygonalLink ℝ E} {N : Fin L₀.k → ℕ}
variable {X : Type*} [TopologicalSpace X] {x₀ : X}


/-- **Small vertex perturbations of a polygonal link are Δ-equivalences.** Let `V x i` be the
vertex list of component `i`, continuous in `x`, with `L₀.comp i = polyOf ℝ (V x₀ i)`. Then for
all `x` near `x₀`, every polygonal link whose components are `polyOf (V x i)` is
Δ-equivalent to `L₀`. -/
theorem eventually_deltaEquiv (V : X → (i : Fin L₀.k) → Fin (N i + 3) → E)
    (hV : ∀ i, Continuous fun x => V x i) (h₀ : ∀ i, L₀.comp i = polyOf ℝ (V x₀ i)) :
    ∀ᶠ x in 𝓝 x₀, ∀ (L : PolygonalLink ℝ E) (hk : L₀.k = L.k),
      (∀ i, L.comp (Fin.cast hk i) = polyOf ℝ (V x i)) → DeltaEquiv L₀ L := by
  have hH : ∀ c i, Continuous fun x => hybridL V x₀ c x i := fun c i => by
    simp only [hybridL]
    split_ifs
    · exact hV i
    · exact continuous_const
  have hH0 : ∀ c, hybridL V x₀ c x₀ = V x₀ := fun c => by funext i; simp [hybridL]
  -- one application of `eventually_reaches_polyOf` per component
  have step : ∀ c : Fin L₀.k, ∀ᶠ x in 𝓝 x₀, ∀ (L : PolygonalLink ℝ E) (m : Fin L.k),
      L.comp m = polyOf ℝ (V x₀ c) →
      L.rest m = (⋃ j : OtherEdges N c, segment ℝ (hybridL V x₀ c.val x j.1.1 j.2)
        (hybridL V x₀ c.val x j.1.1 (finRotate _ j.2))) →
      L.Reaches m (polyOf ℝ (V x c)) := by
    intro c
    have hP : (polyOf ℝ (V x₀ c)).IsSimple := by rw [← h₀]; exact L₀.simple c
    have hR : ∀ j : OtherEdges N c, Disjoint (segment ℝ (hybridL V x₀ c.val x₀ j.1.1 j.2)
        (hybridL V x₀ c.val x₀ j.1.1 (finRotate _ j.2))) (polyOf ℝ (V x₀ c)).carrier := by
      intro j
      rw [hH0]
      have hd : Disjoint (L₀.comp j.1.1).carrier (L₀.comp c).carrier := L₀.disjoint j.1.2
      rw [h₀, h₀] at hd
      exact hd.mono_left ((polyOf ℝ (V x₀ j.1.1)).edge_subset_carrier j.2)
    exact eventually_reaches_polyOf (x₀ := x₀) (V := fun x => V x c) (hV c) hP
      (s := fun (j : OtherEdges N c) x => hybridL V x₀ c.val x j.1.1 j.2)
      (t := fun (j : OtherEdges N c) x => hybridL V x₀ c.val x j.1.1 (finRotate _ j.2))
      (fun j => (continuous_apply _).comp (hH _ _)) (fun j => (continuous_apply _).comp (hH _ _))
      hR
  filter_upwards [Filter.eventually_all.mpr step] with x hx
  -- induction over the number of components already moved
  have key : ∀ c, c ≤ L₀.k → ∃ (L' : PolygonalLink ℝ E), DeltaEquiv L₀ L' ∧
      ∃ hk : L₀.k = L'.k, ∀ i, L'.comp (Fin.cast hk i) = polyOf ℝ (hybridL V x₀ c x i) := by
    intro c
    induction c with
    | zero =>
      intro _
      exact ⟨L₀, Relation.EqvGen.refl _, rfl, fun i => by simp [hybridL, h₀]⟩
    | succ c ih =>
      intro hc
      obtain ⟨L', hd, hk, hcomp⟩ := ih (by omega)
      set c' : Fin L₀.k := ⟨c, by omega⟩
      have hm : L'.comp (Fin.cast hk c') = polyOf ℝ (V x₀ c') := by
        rw [hcomp]; simp [hybridL, c']
      have hr := rest_eq_iUnion_segment L' hk _ hcomp c'
      obtain ⟨L'', hd', hk', hcomp'⟩ := hx c' L' _ hm hr
      refine ⟨L'', Relation.EqvGen.trans _ _ _ hd hd', hk.trans hk', fun i => ?_⟩
      have := hcomp' (Fin.cast hk i)
      rw [Fin.cast_cast] at this
      rw [this]
      by_cases hi : i = c'
      · subst hi
        simp [hybridL, c']
      · rw [Function.update_of_ne (fun h => hi (Fin.cast_injective _ h)), hcomp]
        have : i.val ≠ c := fun h => hi (Fin.ext h)
        simp only [hybridL]
        congr 2
        exact propext ⟨fun h => by omega, fun h => by omega⟩
  intro L hk hc
  obtain ⟨L', hd, hk', hcomp⟩ := key L₀.k le_rfl
  have : L' = L := ext' (hk'.symm.trans hk) fun i => by
    obtain ⟨i0, rfl⟩ : ∃ i0, Fin.cast hk' i0 = i := ⟨Fin.cast hk'.symm i, by simp⟩
    rw [hcomp, Fin.cast_cast, hc]
    simp [hybridL]
  exact this ▸ hd

/-- `L` is a polygonal link with components `polyOf (W i)`. -/
def Realizes {k : ℕ} {N : Fin k → ℕ} (W : (i : Fin k) → Fin (N i + 3) → E)
    (L : PolygonalLink ℝ E) : Prop :=
  ∃ hk : k = L.k, ∀ i, L.comp (Fin.cast hk i) = polyOf ℝ (W i)


end PolygonalLink
end QOU.MathlibExt.PL
