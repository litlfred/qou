import QOU.Core.LayeredGluing.FoldedSurface
import QOU.Core.RowEdges
import QOU.Transcendental.SimplexGluing.OpenFixed
import QOU.Transcendental.SimplexGluing.Thicken
import QOU.Transcendental.SimplexGluing.TurnOver

/-!
# LayeredGluing: the folded product of a 2-bridge word can be given the height one

* `exists_folded_thick`: the height of the folded product of a 2-bridge word may vanish on edges of the slopes `a` and `b`. If the word has both letters,
  it can be replaced by the height `1`.

**Why.** The folding at the bottom fixes the edges of one of the two slopes, so the product can be opened there. An edge of the other slope stays an edge
until the letter comes that flips this slope next. If this is the letter of a layer, the edge lies under the inside of a tetrahedron, where the
height is positive. If it is the last letter, the folding at the top fixes the edge, and the product can be opened there.

Archimedean step: T3 `exists_folded_thick`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.LayeredGluing

open SimplexGluing SimplexGluing.Point

/-- **Full height for a 2-bridge word with both letters.** -/
theorem exists_folded_thick {Z : Type*} [TopologicalSpace Z] {n : ℕ} {W : ℕ → Bool} {h : Z → ℝ} (ch : Continuous h) (h0 : ∀ z, 0 ≤ h z)
    {V : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Z} {v : ℕ → Fin 2 → Point (Fin 4) ℝ 2 → Z} (hV : ∀ j ≤ n, ∀ s a, V j s a = lower (v j) s a)
    (hU : ∀ j ≤ n, ∀ s a, upper (v j) s a = V (j + 1) (slot (W (j + 1)) s) (a.map (name (W (j + 1)) s)))
    (hth : ∀ j ≤ n, ∀ c p, thick p ≤ h (v j c p)) (m₀ : IsMarked (V 0)) (r₀ : Respects ℝ base (V 0)) (p₀ : ∀ s, IsProperMap (V 0 s))
    (m₁ : IsMarked (V (n + 1))) (r₁ : Respects ℝ base (V (n + 1))) (p₁ : ∀ s, IsProperMap (V (n + 1) s)) (hf : ∃ i ≤ n + 1, W i = false)
    (ht : ∃ i ≤ n + 1, W i = true) :
    ∃ e : Folded h (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s)) (foldOf (V (n + 1)) swapTri fun _ a => a.map 1) ≃
        Folded (fun _ => (1 : ℝ)) (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s)) (foldOf (V (n + 1)) swapTri fun _ a => a.map 1),
      Continuous e ∧ Continuous e.symm := by
  have three : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
  -- The height is positive inside the triangles.
  have low : ∀ j ≤ n, ∀ s (a : Point (Fin 3) ℝ 2), a.coord 0 ≠ 0 → a.coord 1 ≠ 0 → 0 < h (V j s a) := fun j hj s a a0 a1 => by
    rw [hV j hj]; exact (thick_pos a0 a1 s).trans_le (hth j hj _ _)
  have up : ∀ s (a : Point (Fin 3) ℝ 2), (∀ i, 0 < a.coord i) → 0 < h (V (n + 1) s a) := by
    intro s a ha
    obtain ⟨t, rfl⟩ := (slot (W (n + 1))).surjective s
    obtain ⟨b, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (name (W (n + 1)) t) = a := ⟨_, map_map_inv a _⟩
    have hb : ∀ i, 0 < b.coord i := fun i => by
      have := ha (name (W (n + 1)) t i)
      rwa [map_coord] at this
    rw [← hU n le_rfl]
    refine lt_of_lt_of_le ?_ (hth n le_rfl _ _)
    have hm := lt_min (hb 0) (hb 1)
    have h2 := (hb 2).le
    rcases (by decide : ∀ t, upP t = permT₁ ∨ upP t = permT₀) t with e | e <;> rw [e] <;> unfold thick
    · rw [(face_coords b).2.1]
      change 0 < min (b.coord 2) 0 + min (b.coord 0) (b.coord 1)
      rw [min_eq_right h2, zero_add]; exact hm
    · rw [(face_coords b).2.2]
      change 0 < min 0 (b.coord 2) + min (b.coord 0) (b.coord 1)
      rw [min_eq_left h2, zero_add]; exact hm
  -- The top.
  have f₁ : ∀ s, swapTri (swapTri s) = s ∧ (1 : Equiv.Perm (Fin 3)) = 1⁻¹ := by decide
  obtain ⟨e₁, a1, a1'⟩ := exists_turnOver ch (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s)) (foldOf (V (n + 1)) swapTri fun _ a => a.map 1)
  obtain ⟨g, cg, g1, g2, e₂, a2, a2'⟩ := exists_open_fixed base_isSurf m₁ r₁ p₁ (φ := swapTri) (τ := fun _ => 1) f₁ (s₀ := 0) (k₀ := 2) (by decide)
    (by decide) ch h0 up (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s))
  have g0 : ∀ z, 0 ≤ g z := fun z => (h0 z).trans (g1 z)
  obtain ⟨k, ck, k1, k2, e₃, a3, a3'⟩ := exists_open_fixed base_isSurf m₁ r₁ p₁ (φ := swapTri) (τ := fun _ => 1) f₁ (s₀ := 2) (k₀ := 2) (by decide)
    (by decide) cg g0 (fun s a ha => (up s a ha).trans_le (g1 _)) (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s))
  have k0 : ∀ z, 0 ≤ k z := fun z => (g0 z).trans (k1 z)
  have hk : ∀ z, h z ≤ k z := fun z => (g1 z).trans (k1 z)
  have top : ∀ s, EdgeIn (fun z => 0 < k z) (V (n + 1)) (s, 2) := by
    have t0 : EdgeIn (fun z => 0 < k z) (V (n + 1)) (0, 2) := fun a ha hi => (g2 a ha hi).trans_le (k1 _)
    have t2 : EdgeIn (fun z => 0 < k z) (V (n + 1)) (2, 2) := k2
    intro s
    rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
    · exact t0
    · exact (edgeIn_glue r₁ (by decide : base 0 2 1 1)).1 t0
    · exact t2
    · exact (edgeIn_glue r₁ (by decide : base 2 2 3 1)).1 t2
  -- The bottom.
  obtain ⟨e₄, a4, a4'⟩ := exists_turnOver ck (foldOf (V (n + 1)) swapTri fun _ a => a.map 1) (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s))
  have f₀ : ∀ L s, botPhi L (botPhi L s) = s ∧ botTau L (botPhi L s) = (botTau L s)⁻¹ := by decide
  have inn : ∀ s (a : Point (Fin 3) ℝ 2), (∀ i, 0 < a.coord i) → 0 < h (V 0 s a) := fun s a ha => low 0 (Nat.zero_le _) s a (ha 0).ne' (ha 1).ne'
  let i₀ : Fin 3 := bif W 0 then 1 else 0
  let i₁ : Fin 3 := bif W 0 then 0 else 1
  have b₀ : (0 : Fin 4) ≠ botPhi (W 0) 0 ∧ base 0 i₀ (botPhi (W 0) 0) (botTau (W 0) 0) := by
    simp only [i₀]; generalize W 0 = L; revert L; decide
  have b₁ : (1 : Fin 4) ≠ botPhi (W 0) 1 ∧ base 1 i₁ (botPhi (W 0) 1) (botTau (W 0) 1) := by
    simp only [i₁]; generalize W 0 = L; revert L; decide
  obtain ⟨l, cl, l1, l2, e₅, a5, a5'⟩ := exists_open_fixed base_isSurf m₀ r₀ p₀ (f₀ (W 0)) (s₀ := 0) (k₀ := i₀) b₀.1 b₀.2 ck k0
    (fun s a ha => (inn s a ha).trans_le (hk _)) (foldOf (V (n + 1)) swapTri fun _ a => a.map 1)
  have l0 : ∀ z, 0 ≤ l z := fun z => (k0 z).trans (l1 z)
  obtain ⟨m, cm, n1, n2, e₆, a6, a6'⟩ := exists_open_fixed base_isSurf m₀ r₀ p₀ (f₀ (W 0)) (s₀ := 1) (k₀ := i₁) b₁.1 b₁.2 cl l0
    (fun s a ha => (inn s a ha).trans_le ((hk _).trans (l1 _))) (foldOf (V (n + 1)) swapTri fun _ a => a.map 1)
  have hm : ∀ z, k z ≤ m z := fun z => (l1 z).trans (n1 z)
  have bot : ∀ s i, i ≠ 2 → slope s i = flipped (W 0) → EdgeIn (fun z => 0 < m z) (V 0) (s, i) := by
    have t0 : EdgeIn (fun z => 0 < m z) (V 0) (0, i₀) := fun a ha hi => (l2 a ha hi).trans_le (n1 _)
    have t1 : EdgeIn (fun z => 0 < m z) (V 0) (1, i₁) := n2
    have t2 := (edgeIn_glue r₀ b₀.2).1 t0
    have t3 := (edgeIn_glue r₀ b₁.2).1 t1
    intro s i hi hs
    rcases (by decide : ∀ L s i, i ≠ 2 → slope s i = flipped L → (s, i) = ((0 : Fin 4), (bif L then 1 else 0 : Fin 3)) ∨ (s, i) = (1, bif L then 0 else 1) ∨
      (s, i) = (botPhi L 0, botTau L 0 (bif L then 1 else 0)) ∨ (s, i) = (botPhi L 1, botTau L 1 (bif L then 0 else 1))) _ s i hi hs with e | e | e | e <;>
      rw [e]
    exacts [t0, t1, t2, t3]
  -- Now the height is positive everywhere.
  have pos : ∀ z, 0 < m z := by
    intro z
    obtain ⟨s, a, e⟩ := m₀.surj z
    by_cases hc : a.coord 0 ≠ 0 ∧ a.coord 1 ≠ 0
    · rw [← e]; exact (low 0 (Nat.zero_le _) s a hc.1 hc.2).trans_le ((hk _).trans (hm _))
    obtain ⟨i, hi, ha⟩ : ∃ i : Fin 3, i ≠ 2 ∧ a.coord i = 0 := by
      by_cases a0 : a.coord 0 = 0
      · exact ⟨0, by decide, a0⟩
      · exact ⟨1, by decide, not_not.1 fun a1 => hc ⟨a0, a1⟩⟩
    have rest : ∀ {b : Point (Fin 3) ℝ 2} {k : Fin 3}, b.coord k = 0 → ∀ i, i ≠ k → 0 < b.coord i := fun {b k} hb i hi =>
      (b.nonneg i).lt_of_ne fun e => hi (Point.zero_unique e.symm hb)
    by_cases hs : slope s i = flipped (W 0)
    · rw [← e]; exact bot s i hi hs a ha (rest ha)
    have key : ∀ j ≤ n + 1, 0 < m z ∨ ((∀ j' ≤ j, slope s i ≠ flipped (W j')) ∧
        ∃ s' a' i', V j s' a' = z ∧ i' ≠ 2 ∧ a'.coord i' = 0 ∧ slope s' i' = slope s i) := by
      intro j
      induction j with
      | zero => exact fun _ => .inr ⟨fun j hj => by rw [Nat.le_zero.1 hj]; exact hs, s, a, i, e, hi, ha, rfl⟩
      | succ j ih =>
        intro hj
        have hj := Nat.le_of_succ_le_succ hj
        rcases ih (Nat.le_succ_of_le hj) with h' | ⟨hf, s', a', i', e', hi', ha', hs'⟩
        · exact .inl h'
        obtain ⟨t, b, hb, ⟨-, b0, b1⟩ | ⟨h1, i'', h2, h3, h4⟩⟩ := carry (hU j hj) hi' ha'
        · refine .inl ?_
          rw [← hV j hj, e'] at hb
          rcases Nat.lt_or_ge j n with hlt | hge
          · exact hb ▸ (low (j + 1) hlt t b b0 b1).trans_le ((hk _).trans (hm _))
          · obtain rfl := le_antisymm hj hge
            by_cases b2 : b.coord 2 = 0
            · exact hb ▸ (top t b b2 (rest b2)).trans_le (hm _)
            · refine hb ▸ (up t b fun i => (b.nonneg i).lt_of_ne' ?_).trans_le ((hk _).trans (hm _))
              rcases three i with rfl | rfl | rfl
              exacts [b0, b1, b2]
        · rw [← hV j hj, e'] at hb
          refine .inr ⟨fun j' hj' => ?_, t, b, i'', hb, h2, h3, h4.trans hs'⟩
          rcases Nat.le_succ_iff.1 hj' with hj' | rfl
          · exact hf j' hj'
          · rw [← hs']; exact h1
    rcases key (n + 1) le_rfl with h' | ⟨hn, -⟩
    · exact h'
    obtain ⟨L, hL⟩ : ∃ L, slope s i = flipped L := (by decide : ∀ s i, i ≠ 2 → ∃ L, slope s i = flipped L) s i hi
    obtain ⟨j, hj, hw⟩ : ∃ j ≤ n + 1, W j = L := by cases L; exacts [hf, ht]
    exact absurd (hw.symm ▸ hL) (hn j hj)
  obtain ⟨e₇, a7, a7'⟩ := exists_thicken cm (continuous_const (y := (1 : ℝ))) (fun z => (pos z).le) (fun _ => zero_le_one)
    (fun z => iff_of_false (pos z).ne' one_ne_zero) (foldOf (V 0) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s)) (foldOf (V (n + 1)) swapTri fun _ a => a.map 1)
  exact ⟨(((((e₁.trans e₂).trans e₃).trans e₄).trans e₅).trans e₆).trans e₇, a7.comp (a6.comp (a5.comp (a4.comp (a3.comp (a2.comp a1))))),
    ((((a1'.comp a2').comp a3').comp a4').comp a5').comp a6' |>.comp a7'⟩

end QOU.Core.LayeredGluing
