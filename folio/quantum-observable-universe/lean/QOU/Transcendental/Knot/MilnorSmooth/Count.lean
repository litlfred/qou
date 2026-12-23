import QOU.Transcendental.Knot.MilnorSmooth.LowerBound
import Mathlib.Algebra.Order.ToIntervalMod

/-!
# As many maxima as minima

On a closed curve a Morse height has as many minima as maxima, so at most `2 · maxNum` critical points
(`critNum_le`). After a minimum the height rises until the next critical point, which is therefore
a maximum, and different minima have different next critical points. Used for Milnor's theorem on
smooth links (`prop:milnor-total-curvature-bridge`).

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open Set Filter Topology

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The points of a period may be counted from any starting point. -/
lemma ncard_period_le {P : ℝ → Prop} (hP : ∀ t, P (t + 1) ↔ P t) (a b : ℝ)
    (hfin : {t | t ∈ Ico b (b + 1) ∧ P t}.Finite) :
    {t | t ∈ Ico a (a + 1) ∧ P t}.ncard ≤ {t | t ∈ Ico b (b + 1) ∧ P t}.ncard := by
  have hPz : ∀ (n : ℤ) t, P (t + n) ↔ P t := by
    have hPn : ∀ (n : ℕ) t, P (t + n) ↔ P t := by
      intro n
      induction n with
      | zero => intro t; simp
      | succ n ih => intro t; rw [Nat.cast_succ, ← add_assoc, hP, ih]
    intro n t
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · exact_mod_cast hPn m t
    · rw [← hPn m (t + _)]; push_cast; rw [neg_add_cancel_right]
  have hmod : ∀ t, ∃ n : ℤ, toIcoMod one_pos b t = t + n := fun t =>
    ⟨-toIcoDiv one_pos b t, by rw [toIcoMod]; push_cast; rw [zsmul_eq_mul, mul_one, sub_eq_add_neg]⟩
  refine Set.ncard_le_ncard_of_injOn (toIcoMod one_pos b) (fun t ht => ?_) (fun s hs t ht h => ?_) hfin
  · obtain ⟨n, hn⟩ := hmod t
    exact ⟨toIcoMod_mem_Ico one_pos b t, by rw [hn, hPz]; exact ht.2⟩
  · obtain ⟨n, hn⟩ := hmod s
    obtain ⟨m, hm⟩ := hmod t
    rw [hn, hm] at h
    have h1 : ((n - m : ℤ) : ℝ) < 1 := by push_cast; linarith [hs.1.1, ht.1.2]
    have h2 : (-1 : ℝ) < ((n - m : ℤ) : ℝ) := by push_cast; linarith [hs.1.2, ht.1.1]
    have h3 : n - m < 1 := by exact_mod_cast h1
    have h4 : -1 < n - m := by exact_mod_cast h2
    have h5 : n = m := by omega
    rw [h5] at h; linarith

/-- The critical points of the height `u` in the period that starts at `a`. -/
def critSet (v : ℝ → V) (u : V) (a : ℝ) : Set ℝ := {t | t ∈ Ico a (a + 1) ∧ ⟪u, v t⟫ = 0}

variable {v : ℝ → V} {u : V}

lemma maxNum_eq (hv : ContDiff ℝ 1 v) (hper : Function.Periodic v 1) (hu : Morse v u) (a : ℝ) :
    maxNum v u = {t | t ∈ Ico a (a + 1) ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}.ncard := by
  have hP : ∀ t, (⟪u, v (t + 1)⟫ = 0 ∧ ⟪u, deriv v (t + 1)⟫ < 0) ↔
      (⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0) := fun t => by rw [hper t, periodic_deriv hper t]
  have hfin : ∀ b, {t | t ∈ Ico b (b + 1) ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}.Finite := fun b =>
    (finite_crit hv hu b (b + 1)).subset fun _ ht => ⟨⟨ht.1.1, ht.1.2.le⟩, ht.2.1⟩
  have e : maxNum v u = {t | t ∈ Ico (0 : ℝ) (0 + 1) ∧ ⟪u, v t⟫ = 0 ∧ ⟪u, deriv v t⟫ < 0}.ncard := by
    rw [maxNum, maxSet, zero_add]
  rw [e]
  exact le_antisymm (ncard_period_le hP 0 a (hfin a)) (ncard_period_le hP a 0 (hfin 0))

lemma continuous_height (hv : ContDiff ℝ 1 v) (u : V) : Continuous fun s => ⟪u, v s⟫ :=
  continuous_const.inner hv.continuous

/-- Near a nondegenerate minimum the height falls before and rises after. -/
lemma sign_near_min (hv : ContDiff ℝ 1 v) {t : ℝ} (h0 : ⟪u, v t⟫ = 0) (h1 : 0 < ⟪u, deriv v t⟫) :
    ∃ δ > 0, (∀ s, t - δ < s → s < t → ⟪u, v s⟫ < 0) ∧ ∀ s, t < s → s < t + δ → 0 < ⟪u, v s⟫ := by
  obtain ⟨δ, hδ, hb, ha⟩ := sign_near_max (u := -u) hv (t := t) (by rw [inner_neg_left, h0, neg_zero])
    (by rw [inner_neg_left]; linarith)
  refine ⟨δ, hδ, fun s h2 h3 => ?_, fun s h2 h3 => ?_⟩
  · have := hb s h2 h3; rw [inner_neg_left] at this; linarith
  · have := ha s h2 h3; rw [inner_neg_left] at this; linarith

/-- After a minimum comes a maximum, before the height falls again. -/
lemma exists_next (hv : ContDiff ℝ 1 v) (hu : Morse v u) {m b : ℝ} (h0 : ⟪u, v m⟫ = 0)
    (h1 : 0 < ⟪u, deriv v m⟫) (hmb : m < b) (hb : ⟪u, v b⟫ < 0) :
    ∃ n, m < n ∧ n < b ∧ ⟪u, v n⟫ = 0 ∧ ⟪u, deriv v n⟫ < 0 ∧ ∀ s, m < s → s < n → ⟪u, v s⟫ ≠ 0 := by
  have hc := continuous_height hv u
  obtain ⟨δ, hδ, -, ha⟩ := sign_near_min hv h0 h1
  set x := min (m + δ / 2) ((m + b) / 2)
  have hxm : m < x := lt_min (by linarith) (by linarith)
  have hxδ : x < m + δ := (min_le_left _ _).trans_lt (by linarith)
  have hxb : x < b := (min_le_right _ _).trans_lt (by linarith)
  have hfin : ({t | t ∈ Icc x b ∧ ⟪u, v t⟫ = 0}).Finite := finite_crit hv hu x b
  have hne : ({t | t ∈ Icc x b ∧ ⟪u, v t⟫ = 0}).Nonempty := by
    obtain ⟨z, hz, hz0⟩ := intermediate_value_Icc' hxb.le hc.continuousOn
      (show (0 : ℝ) ∈ Icc _ _ from ⟨hb.le, (ha x hxm hxδ).le⟩)
    exact ⟨z, hz, hz0⟩
  obtain ⟨n, ⟨hn1, hn2⟩, hn3⟩ := hfin.exists_minimal hne
  have hnx : x ≠ n := fun h => by have := ha x hxm hxδ; rw [h, hn2] at this; exact lt_irrefl _ this
  have hnb : n ≠ b := fun h => by rw [h] at hn2; linarith
  have hno : ∀ s, m < s → s < n → ⟪u, v s⟫ ≠ 0 := by
    intro s hs1 hs2 hs0
    rcases lt_or_ge s x with h | h
    · exact (ha s hs1 (h.trans hxδ)).ne' hs0
    · exact absurd (hn3 ⟨⟨h, hs2.le.trans hn1.2⟩, hs0⟩ hs2.le) (not_le.2 hs2)
  have hxn : x < n := lt_of_le_of_ne hn1.1 hnx
  refine ⟨n, hxm.trans hxn, lt_of_le_of_ne hn1.2 hnb, hn2, ?_, hno⟩
  refine lt_of_le_of_ne (not_lt.1 fun hpos => ?_) (hu n hn2)
  obtain ⟨δ', hδ', hb', -⟩ := sign_near_min hv hn2 hpos
  set y := max (n - δ' / 2) ((x + n) / 2)
  have hy1 : n - δ' < y := lt_of_lt_of_le (by linarith) (le_max_left _ _)
  have hy2 : y < n := max_lt (by linarith) (by linarith)
  have hy3 : x < y := lt_of_lt_of_le (by linarith) (le_max_right _ _)
  obtain ⟨z, hz, hz0⟩ := intermediate_value_Icc' hy3.le hc.continuousOn
    (show (0 : ℝ) ∈ Icc _ _ from ⟨(hb' y hy1 hy2).le, (ha x hxm hxδ).le⟩)
  exact hno z (hxm.trans_le hz.1) (hz.2.trans_lt hy2) hz0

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
        have e : maxNum v u = B.ncard := maxNum_eq hv hper hu a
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
