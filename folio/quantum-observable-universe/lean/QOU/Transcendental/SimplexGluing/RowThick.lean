import QOU.Transcendental.SimplexGluing.OpenEnd
import QOU.Transcendental.SimplexGluing.TurnOver

/-!
# SimplexGluing: the folded product of a row of crossings can be given the height one

* `exists_row_thick`: the height of the folded product of a row of crossings vanishes on some edges. If two of the
  letters are different, it can be replaced by the height `1`.

Archimedean step: T3 `exists_row_thick`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

open Point

/-- **Full height for a row of crossings.** -/
theorem exists_row_thick {Z : Type*} [TopologicalSpace Z] {ℓ : ℕ → Bool} {P : ℕ} (hP : 2 ≤ P)
    (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) {M : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Z}
    {q : ℕ → Point (Fin 4) ℝ 2 → Z} {H : Z → ℝ} (cH : Continuous H) (H0 : ∀ z, 0 ≤ H z)
    (hF : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) →
      FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (q k) (rowNu ℓ M k) (M (k + 1)))
    (hH : ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) → ∀ x, thick x ≤ H (q k x))
    (m₀ : IsMarked (M 2)) (r₀ : Respects ℝ (Glue.rowE ℓ 2) (M 2)) (p₀ : ∀ s, IsProperMap (M 2 s))
    (m₁ : IsMarked (M (3 * (P - 1) + 1))) (r₁ : Respects ℝ (Glue.rowE ℓ (3 * (P - 1) + 1)) (M (3 * (P - 1) + 1)))
    (p₁ : ∀ s, IsProperMap (M (3 * (P - 1) + 1) s)) :
    ∃ e : Folded H (foldOf (M 2) (foldφ₀ (ℓ 1)) fun s a => a.map (foldτ₀ (ℓ 1) s))
        (foldOf (M (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s)) ≃
      Folded (fun _ => (1 : ℝ)) (foldOf (M 2) (foldφ₀ (ℓ 1)) fun s a => a.map (foldτ₀ (ℓ 1) s))
        (foldOf (M (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s)),
      Continuous e ∧ Continuous e.symm := by
  have eN : Glue.rowE ℓ (3 * (P - 1) + 1) = Glue.ofFun (Glue.block₁ (ℓ P)) := by
    unfold Glue.rowE
    rw [show (3 * (P - 1) + 1) % 3 = 1 by omega, show (3 * (P - 1) + 1) / 3 = P - 1 by omega,
      Nat.sub_add_cancel (by omega), if_neg (by decide), if_pos rfl]
  have e2 : Glue.rowE ℓ 2 = Glue.ofFun (Glue.block₂ (ℓ 1)) := rfl
  have s1 : (Glue.ofFun (Glue.block₁ (ℓ P))).IsSurf := by
    obtain ⟨⟨n1, d1, e1⟩, -⟩ := Glue.chain_block (ℓ P)
    rw [← e1]; exact Glue.chain_isSurf.flip n1 d1
  have s2 : (Glue.ofFun (Glue.block₂ (ℓ 1))).IsSurf := by
    obtain ⟨⟨n1, d1, e1⟩, ⟨n2, d2, e2⟩, -⟩ := Glue.chain_block (ℓ 1)
    rw [← e2]; exact ((e1 ▸ Glue.chain_isSurf.flip n1 d1 : (Glue.ofFun (Glue.block₁ (ℓ 1))).IsSurf).relab _).flip n2 d2
  rw [eN] at r₁
  rw [e2] at r₀
  -- The bottom.
  have hL : ∀ {K : Z → ℝ}, (∀ z, H z ≤ K z) → ∀ k, 2 ≤ k → k ≤ 3 * (P - 1) → ∀ p, 0 < thick p →
      0 < K (q k p) := fun hK k a b p hp => hp.trans_le ((hH k a b p).trans (hK _))
  have hL₀ := hL fun z => le_refl (H z)
  obtain ⟨K, cK, K1, K2, K3, e₁, a1, a1'⟩ := exists_open_end s2 m₀ r₀ p₀ (foldEdges_first (ℓ 1)) cH H0
    (fun s => (row_inner hF hL₀ hP hmix s).1) (row_first hF hL₀ hP hmix)
    (foldOf (M (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s))
  have K0 : ∀ z, 0 ≤ K z := fun z => (H0 z).trans (K1 z)
  have last := row_last hF (hL K1) hP hmix K2 K3
  -- The top.
  have high : Both (fun z => 0 < K z) (M (3 * (P - 1) + 1)) (highLast (ℓ P)) := by
    have key : ∀ b : Bool, ((highLast b).1 ≠ (lowLast b).1 ∧ (highLast b).1 ≠ (lowLast b).2 ∧
        (highLast b).1 ≠ (midLast b).1 ∧ (highLast b).1 ≠ (midLast b).2) ∧ (highLast b).2 ≠ (lowLast b).1 ∧
        (highLast b).2 ≠ (lowLast b).2 ∧ (highLast b).2 ≠ (midLast b).1 ∧ (highLast b).2 ≠ (midLast b).2 := by
      decide
    obtain ⟨⟨h1, h2, h3, h4⟩, h5, h6, h7, h8⟩ := key (ℓ P)
    exact ⟨last _ h1 h2 h3 h4, last _ h5 h6 h7 h8⟩
  obtain ⟨e₂, a2, a2'⟩ := exists_turnOver cK
    (foldOf (M 2) (foldφ₀ (ℓ 1)) fun s a => a.map (foldτ₀ (ℓ 1) s))
    (foldOf (M (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s))
  obtain ⟨N, cN, N1, N2, N3, e₃, a3, a3'⟩ := exists_open_end s1 m₁ r₁ p₁ (foldEdges_last (ℓ P)) cK K0
    (fun s => (row_inner hF (hL K1) hP hmix s).2) high
    (foldOf (M 2) (foldφ₀ (ℓ 1)) fun s a => a.map (foldτ₀ (ℓ 1) s))
  -- Now the height is positive everywhere.
  have pos : ∀ z, 0 < N z := by
    intro z
    obtain ⟨s, a, rfl⟩ := m₁.surj z
    by_cases ha : ∃ k, a.coord k = 0
    · obtain ⟨k, hk⟩ := ha
      have hi : ∀ i, i ≠ k → 0 < a.coord i := fun i hi =>
        (a.nonneg i).lt_of_ne fun e => hi (Point.zero_unique e.symm hk)
      suffices h : EdgeIn (fun z => 0 < N z) (M (3 * (P - 1) + 1)) (s, k) from h a hk hi
      by_cases h1 : (s, k) = (lowLast (ℓ P)).1
      · rw [h1]; exact N2.1
      by_cases h2 : (s, k) = (lowLast (ℓ P)).2
      · rw [h2]; exact N2.2
      by_cases h3 : (s, k) = (midLast (ℓ P)).1
      · rw [h3]; exact N3.1
      by_cases h4 : (s, k) = (midLast (ℓ P)).2
      · rw [h4]; exact N3.2
      exact fun a ha hi => (last _ h1 h2 h3 h4 a ha hi).trans_le (N1 _)
    · have : 0 < K (M (3 * (P - 1) + 1) s a) := (row_inner (L := fun z => 0 < K z) hF (hL K1) hP hmix s).2 a
        fun i => (a.nonneg i).lt_of_ne fun e => ha ⟨i, e.symm⟩
      exact this.trans_le (N1 _)
  obtain ⟨e₄, a4, a4'⟩ := exists_thicken cN (continuous_const (y := (1 : ℝ))) (fun z => (pos z).le)
    (fun _ => zero_le_one) (fun z => iff_of_false (pos z).ne' one_ne_zero)
    (foldOf (M (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s))
    (foldOf (M 2) (foldφ₀ (ℓ 1)) fun s a => a.map (foldτ₀ (ℓ 1) s))
  obtain ⟨e₅, a5, a5'⟩ := exists_turnOver (continuous_const (y := (1 : ℝ)))
    (foldOf (M (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s))
    (foldOf (M 2) (foldφ₀ (ℓ 1)) fun s a => a.map (foldτ₀ (ℓ 1) s))
  exact ⟨((e₁.trans e₂).trans (e₃.trans e₄)).trans e₅, a5.comp ((a4.comp a3).comp (a2.comp a1)),
    (a1'.comp a2').comp ((a3'.comp a4').comp a5')⟩

end QOU.Core.SimplexGluing
