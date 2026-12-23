import QOU.Transcendental.Knot.MilnorSmooth.Count.MaxNumEq
import QOU.Transcendental.Knot.MilnorSmooth.Count.ExistsNext

/-!
# As many maxima as minima: `critNum_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.Count`.

Archimedean step: T3 `critNum_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {v : ℝ → V} {u : V}

/-- **At most `2 · maxNum` critical points**, and there is a starting point that is not critical. -/
theorem critNum_le (hv : ContDiff ℝ 1 v) (hper : Function.Periodic v 1) (hu : Morse v u) :
    ∃ a, ⟪u, v a⟫ ≠ 0 ∧ (critSet v u a).Finite ∧ (critSet v u a).ncard ≤ 2 * maxNum v u := by
  have hfin : ∀ a, (critSet v u a).Finite := fun a =>
    (finite_crit hv hu a (a + 1)).subset fun _ ht => ⟨⟨ht.1.1, ht.1.2.le⟩, ht.2⟩
  by_cases hneg : ∃ a, ⟪u, v a⟫ < 0
  · obtain ⟨a, ha⟩ := hneg
    refine ⟨a, ha.ne, hfin a, ?_⟩
    have hb : ⟪u, v (a + 1)⟫ < 0 := by rw [hper a]; exact ha
    set A := {t | t ∈ Ico a (a + 1) ∧ ⟪u, v t⟫ = 0 ∧ 0 < ⟪u, deriv v t⟫}
    set B := {t | t ∈ Ico a (a + 1) ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}
    have hBfin : B.Finite := (hfin a).subset fun _ ht => ⟨ht.1, ht.2.1⟩
    have hAB : A.ncard ≤ B.ncard := by
      have hnext : ∀ m : ℝ, ∃ n, m ∈ A → m < n ∧ n < a + 1 ∧ ⟪u, v n⟫ = 0 ∧ ⟪u, deriv v n⟫ < 0 ∧
          ∀ s, m < s → s < n → ⟪u, v s⟫ ≠ 0 := by
        intro m
        by_cases hm : m ∈ A
        · obtain ⟨n, hn⟩ := exists_next hv hu hm.2.1 hm.2.2 hm.1.2 hb
          exact ⟨n, fun _ => hn⟩
        · exact ⟨0, fun h => absurd h hm⟩
      choose N hN using hnext
      refine Set.ncard_le_ncard_of_injOn N (fun m hm => ?_) (fun m hm m' hm' h => ?_) hBfin
      · obtain ⟨h1, h2, h3, h4, -⟩ := hN m hm
        exact ⟨⟨hm.1.1.trans h1.le, h2⟩, h3, h4⟩
      · rcases lt_trichotomy m m' with h1 | h1 | h1
        · exact absurd hm'.2.1 ((hN m hm).2.2.2.2 m' h1 (h ▸ (hN m' hm').1))
        · exact h1
        · exact absurd hm.2.1 ((hN m' hm').2.2.2.2 m h1 (h ▸ (hN m hm).1))
    have hsub : critSet v u a ⊆ A ∪ B := fun t ht => by
      rcases lt_or_gt_of_ne (hu t ht.2) with h | h
      · exact Or.inr ⟨ht.1, ht.2, h⟩
      · exact Or.inl ⟨ht.1, ht.2, h⟩
    have hAfin : A.Finite := (hfin a).subset fun _ ht => ⟨ht.1, ht.2.1⟩
    calc (critSet v u a).ncard ≤ (A ∪ B).ncard := Set.ncard_le_ncard hsub (hAfin.union hBfin)
      _ ≤ A.ncard + B.ncard := Set.ncard_union_le _ _
      _ ≤ 2 * maxNum v u := by
        have e : maxNum v u = B.ncard := maxNum_eq hper a
        rw [e]; omega
  · push_neg at hneg
    have hno : ∀ t, ⟪u, v t⟫ ≠ 0 := by
      intro t h0
      rcases lt_or_gt_of_ne (hu t h0) with h | h
      · obtain ⟨δ, hδ, -, ha⟩ := sign_near_max hv h0 h
        linarith [hneg (t + δ / 2), ha (t + δ / 2) (by linarith) (by linarith)]
      · obtain ⟨δ, hδ, hb, -⟩ := sign_near_min hv h0 h
        linarith [hneg (t - δ / 2), hb (t - δ / 2) (by linarith) (by linarith)]
    have he : critSet v u 0 = ∅ := Set.eq_empty_of_forall_notMem fun t ht => hno t ht.2
    exact ⟨0, hno 0, hfin 0, by rw [he, Set.ncard_empty]; exact Nat.zero_le _⟩

end QOU.Transcendental.Knot.MilnorSmooth
