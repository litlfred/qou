import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkRotateByRight
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 12 of 18: `lk_subdivideLast`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lk_subdivideLast`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **Δ-move on the closing edge of `P`.** If the triangle `v_n v_0 z` misses `Q`, inserting
`z` on the closing edge does not change `lk`. -/
theorem lk_subdivideLast (z : E3) (h : Disjoint P.carrier Q.carrier)
    (h' : Disjoint (P.subdivideLast z).carrier Q.carrier)
    (htri : Disjoint (convexHull ℝ {P.v (Fin.last _), P.v 0, z}) Q.carrier) :
    lk (P.subdivideLast z) Q = lk P Q := by
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec _ Q h'
  obtain ⟨δ, hδ, hT⟩ := htri.exists_thickenings
    ((Set.toFinite _).isCompact_convexHull (𝕜 := ℝ)) Q.isClosed_carrier
  have hε : 0 < min (min ε1 ε2) δ := lt_min (lt_min hε1 hε2) hδ
  obtain ⟨c', hc', nc'⟩ := exists_generic_near (P.subdivideLast z) Q hε
  have hvc : ∀ i : Fin (P.n + 1), (P.subdivideLast z).v i.castSucc = P.v i := fun i => by
    simp [Polygon.subdivideLast]
  have hvl : (P.subdivideLast z).v (Fin.last (P.n + 1)) = z := by simp [Polygon.subdivideLast]
  let r : Idx P.n Q.n → Idx (P.subdivideLast z).n Q.n := fun a => match a with
    | none => none
    | some (.inl i) => some (.inl i.castSucc)
    | some (.inr j) => some (.inr j)
  have hr : Function.Injective r := by
    rintro (_ | a | a) (_ | b | b) hab
    all_goals first
      | (have h := Option.some_injective _
          (show some (Sum.inl a.castSucc) = some (Sum.inl b.castSucc) from hab)
         rw [Fin.castSucc_injective _ (Sum.inl_injective h)])
      | simp_all [r, Fin.castSucc_inj]
  have dP : ∀ i : Fin (P.n + 1), dist (c' (some (.inl i.castSucc))) (P.v i) < min (min ε1 ε2) δ :=
    fun i => by have := nc'.1 i.castSucc; rwa [hvc] at this
  have n1 : Near P Q ε1 (c' ∘ r) :=
    ⟨fun i => (dP i).trans_le ((min_le_left _ _).trans (min_le_left _ _)),
      fun j => (nc'.2 j).trans_le ((min_le_left _ _).trans (min_le_left _ _))⟩
  have n2 : Near (P.subdivideLast z) Q ε2 c' :=
    ⟨fun i => (nc'.1 i).trans_le ((min_le_left _ _).trans (min_le_right _ _)),
      fun j => (nc'.2 j).trans_le ((min_le_left _ _).trans (min_le_right _ _))⟩
  rw [s1 _ (hc'.comp hr) n1, s2 c' hc' n2]
  have e : ((P.subdivideLast z).withV fun i => c' (some (.inl i))) =
      (P.withV fun i => c' (some (.inl i.castSucc))).subdivideLast
        (c' (some (.inl (Fin.last _)))) := by
    show (⟨P.n + 1, _, _⟩ : Polygon ℝ E3) = ⟨P.n + 1, _, _⟩
    congr 1
    exact (Fin.snoc_init_self (α := fun _ => E3) (fun i => c' (some (.inl i)))).symm
  have hl0 : (Fin.last P.n : Fin (P.n + 1)) ≠ 0 := by
    rw [Ne, Fin.ext_iff]; simp; have := P.two_le; omega
  have hgen : ∀ j, GenPos6 (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
      (c' (some (.inl (Fin.last P.n).castSucc))) (c' (some (.inl (Fin.last (P.n + 1)))))
      (c' (some (.inl (0 : Fin (P.n + 1)).castSucc))) := fun j =>
    genPos6_of_generalPosition hc' (i0 := some (.inr j)) (i1 := some (.inr (Q.next j)))
      (i2 := none) (i3 := some (.inl (Fin.last P.n).castSucc))
      (i4 := some (.inl (Fin.last (P.n + 1)))) (i5 := some (.inl (0 : Fin (P.n + 1)).castSucc))
      (by simp [List.nodup_cons, Q.next_ne, (Q.next_ne _).symm, Fin.castSucc_inj, hl0, Sum.inl.injEq,
        Sum.inr.injEq, Option.some.injEq, Fin.castSucc_eq_zero_iff,
        hl0.symm, (Fin.castSucc_lt_last _).ne, (Fin.castSucc_lt_last _).ne']
          refine ⟨⟨?_, ?_⟩, ?_⟩ <;> intro h <;> (obtain h' := Sum.inl_injective h)
          · exact absurd h' (Fin.castSucc_lt_last (Fin.last P.n)).ne
          · exact hl0 (by simpa [Fin.ext_iff] using congrArg Fin.val h')
          · exact absurd (congrArg Fin.val h') (by simp))
  have mem : ∀ {p s : E3}, s ∈ convexHull ℝ {P.v (Fin.last _), P.v 0, z} → dist p s < δ →
      p ∈ thickening δ (convexHull ℝ {P.v (Fin.last _), P.v 0, z}) :=
    fun hs hp => mem_thickening_iff.2 ⟨_, hs, hp⟩
  have hδ' : min (min ε1 ε2) δ ≤ δ := min_le_right _ _
  have hdisj : ∀ j, Disjoint (segment ℝ (c' (some (.inr j))) (c' (some (.inr (Q.next j)))))
      (convexHull ℝ {c' (some (.inl (Fin.last P.n).castSucc)),
        c' (some (.inl (Fin.last (P.n + 1)))), c' (some (.inl (0 : Fin (P.n + 1)).castSucc))}) := by
    intro j
    have hull : convexHull ℝ {c' (some (.inl (Fin.last P.n).castSucc)),
        c' (some (.inl (Fin.last (P.n + 1)))), c' (some (.inl (0 : Fin (P.n + 1)).castSucc))} ⊆
        thickening δ (convexHull ℝ {P.v (Fin.last _), P.v 0, z}) :=
      convexHull_min
        (triple_sub (mem (s := P.v (Fin.last _)) (subset_convexHull ℝ _ (by simp))
            ((dP _).trans_le hδ'))
          (mem (s := z) (subset_convexHull ℝ _ (by simp))
            (by have := nc'.1 (Fin.last (P.n + 1)); rw [hvl] at this; exact this.trans_le hδ'))
          (mem (s := P.v 0) (subset_convexHull ℝ _ (by simp)) ((dP _).trans_le hδ')))
        ((convex_convexHull ℝ _).thickening δ)
    have seg : segment ℝ (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) ⊆
        thickening δ Q.carrier :=
      (((convex_segment _ _).thickening δ).segment_subset
        (mem_thickening_iff.2 ⟨_, left_mem_segment ℝ _ _, (nc'.2 j).trans_le hδ'⟩)
        (mem_thickening_iff.2 ⟨_, right_mem_segment ℝ _ _, (nc'.2 _).trans_le hδ'⟩)).trans
        (thickening_subset_of_subset δ (Q.edge_subset_carrier j))
    exact (hT.mono hull seg).symm
  rw [lkConeV, e]
  exact lkCone_delta_left (c' none) (c' (some (.inl (Fin.last _))))
    (P.withV fun i => c' (some (.inl i.castSucc))) (Q.withV fun j => c' (some (.inr j)))
    hgen fun j => not_crosses_of_disjoint (fun _ hx => hx.ne'.isUnit) (hdisj j)

/-! ## Two-component links -/

/-- **The linking number of a two-component link** (`0` for other links). -/
noncomputable def lkL (L : PolygonalLink ℝ E3) : ℤ :=
  if h : L.k = 2 then lk (L.comp ⟨0, by omega⟩) (L.comp ⟨1, by omega⟩) else 0

end QOU.MathlibExt.PL
