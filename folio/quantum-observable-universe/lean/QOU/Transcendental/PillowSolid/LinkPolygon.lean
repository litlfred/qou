import QOU.Transcendental.PillowSolid.StrandEnd
import QOU.Transcendental.PillowSolid.StrandMiddle
import QOU.Transcendental.PillowSolid.StrandStart
import QOU.Transcendental.PillowSolid.WordSlide

/-!
# The drawn link of a 2-bridge word is a polygon in space

* `Word.exists_link_polygon`: there is a homeomorphism from the bridge space to space with a point at infinity that takes the link drawn by the diagram of a
  word onto the polygon `Word.edges`, multiplied by `1/2`. This holds for every word and every choice of the half twists.

Archimedean step: T3 `Word.exists_link_polygon`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

open Set QOU.Core.SimplexGluing QOU.Core.PolygonMoves

/-- **The drawn link of a 2-bridge word is a polygon in space.** -/
theorem exists_link_polygon {n : ℕ} (w : Word n) {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    ∃ h : Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2 ≃ₜ OnePoint (Fin 3 → ℝ),
      h '' w.drawnLink Ψ = (↑) '' ((fun X : Fin 3 → ℝ => (2 : ℝ) • X) ⁻¹' carrier ℝ w.edges) := by
  obtain ⟨e, he⟩ := w.exists_link_slide hΨ
  obtain ⟨f, hf⟩ := bridge_space (L := 4 * n + 3) (by linarith [Nat.cast_nonneg (α := ℝ) n]) (w.letter (Fin.last n)) (k := w.cupSlope) rfl
  have n0 : (0 : ℝ) < n + 1 := by positivity
  have strand : ∀ (i : Fin (n + 1)) (j : Fin 4) {k : ℕ} (_ : k < 4) {u : ℝ} (_ : 0 ≤ u) (_ : u ≤ 1) (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)),
      ((n : ℝ) + 1) * x.1.2 = i.val + (k + u) / 4 → x.1.1 = slideStrand (w.letter i) (4 * i.val + 1) ((k + u) / 4) j →
      ∃ X : Fin 3 → ℝ, bridgeSpace (4 * n + 3) (w.letter (Fin.last n)) x = (X : OnePoint (Fin 3 → ℝ)) ∧
        (2 : ℝ) • X = pt ℝ (w.vertex i j k) + u • (pt ℝ (w.vertex i j (k + 1)) - pt ℝ (w.vertex i j k)) := by
    intro i j k hk u u0 u1 x ht hx
    by_cases hs : i.val = 0 ∧ k = 0
    · exact strand_start w i j hk u0 u1 x ht hx hs
    by_cases he : i.val = n ∧ k = 3 ∧ 0 < u
    · exact strand_end w i j hk u0 u1 x ht hx he
    · exact strand_middle w i j hk u0 u1 x ht hx hs he
  refine ⟨e.trans f, ?_⟩
  change (f ∘ e) '' _ = _
  rw [image_comp, he]
  ext y
  constructor
  · rintro ⟨_, ⟨i, j, x, h0, h1, hx, rfl⟩, rfl⟩
    -- the step in the crossing
    obtain ⟨k, hk, u, u0, u1, hu⟩ : ∃ k : ℕ, k < 4 ∧ ∃ u : ℝ, 0 ≤ u ∧ u ≤ 1 ∧ ((n : ℝ) + 1) * x.1.2 - i.val = (k + u) / 4 := by
      have t0 : 0 ≤ ((n : ℝ) + 1) * x.1.2 - i.val := by linarith
      have t1 : ((n : ℝ) + 1) * x.1.2 - i.val ≤ 1 := by linarith
      generalize ((n : ℝ) + 1) * x.1.2 - i.val = t at t0 t1
      rcases t1.lt_or_eq with h | rfl
      · refine ⟨⌊4 * t⌋₊, (Nat.floor_lt (by linarith)).2 (by push_cast; linarith), 4 * t - ⌊4 * t⌋₊, ?_, ?_, by ring⟩
        · linarith [Nat.floor_le (show 0 ≤ 4 * t by linarith)]
        · linarith [(Nat.lt_floor_add_one (4 * t)).le]
      · exact ⟨3, by norm_num, 1, zero_le_one, le_rfl, by norm_num⟩
    obtain ⟨X, hX, hX'⟩ := strand i j hk u0 u1 x (by linarith) (by rw [← hu]; exact hx)
    refine ⟨X, ?_, ((hf x).trans hX).symm⟩
    exact ⟨_, mem_edges.2 ⟨i, j, k, hk, rfl⟩, mem_segment_iff.2 ⟨u, u0, u1, hX'.symm⟩⟩
  · rintro ⟨X, ⟨s, hs, hX⟩, rfl⟩
    obtain ⟨i, j, k, hk, rfl⟩ := mem_edges.1 hs
    obtain ⟨u, u0, u1, hu⟩ := mem_segment_iff.1 hX
    have k0 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    have k3 : (k : ℝ) ≤ 3 := by exact_mod_cast Nat.lt_succ_iff.1 hk
    have i0 : (0 : ℝ) ≤ i.val := Nat.cast_nonneg _
    have iN : (i.val : ℝ) ≤ n := Nat.cast_le.2 (Nat.lt_succ_iff.1 i.isLt)
    have e1 : ((n : ℝ) + 1) * ((i.val + (k + u) / 4) / (n + 1)) = i.val + (k + u) / 4 := mul_div_cancel₀ _ n0.ne'
    let x : Under fun _ : Pillowcase ℝ => (1 : ℝ) := ⟨(slideStrand (w.letter i) (4 * i.val + 1) ((k + u) / 4) j, (i.val + (k + u) / 4) / (n + 1)),
      div_nonneg (by positivity) n0.le, (div_le_one n0).2 (by linarith)⟩
    obtain ⟨X', hY, hX'⟩ := strand i j hk u0 u1 x e1 rfl
    have : X' = X := smul_right_injective _ two_ne_zero (hX'.trans hu)
    subst this
    refine ⟨_, ⟨i, j, x, ?_, ?_, ?_, rfl⟩, (hf x).trans hY⟩
    · change (i.val : ℝ) ≤ (n + 1) * ((i.val + (k + u) / 4) / (n + 1))
      rw [e1]; linarith
    · change ((n : ℝ) + 1) * ((i.val + (k + u) / 4) / (n + 1)) ≤ i.val + 1
      rw [e1]; linarith
    · change _ = slideStrand (w.letter i) (4 * i.val + 1) ((n + 1) * ((i.val + (k + u) / 4) / (n + 1)) - i.val) j
      rw [e1, add_sub_cancel_left]

end QOU.Core.OctahedralGluing.Word
