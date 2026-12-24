import QOU.Transcendental.SimplexGluing.BridgeIsotopy
import QOU.Transcendental.SimplexGluing.CrossingDrawing
import QOU.Transcendental.SimplexGluing.WordComplement
import QOU.Transcendental.SimplexGluing.WordTwist

/-!
# SimplexGluing: the tetrahedra of a 2-bridge word fill the complement of the link drawn by its diagram

`Word.drawnLink` is the link of the diagram `Word.diagram`, drawn in the pillowcase times `[0, 1]`: one layer for
each crossing, from the top of the page to the bottom. In the layer of the crossing `i` the four strands start over
the corners `Word.strandCorner`, and the half twist of the letter of `i` moves them. `Word.half_twist_crossing` reads
off this crossing. At the ends the curves of one slope are collapsed: at the top of the page those that join the
columns `1` and `2`, and at the bottom those that join the two columns that the last crossing leaves for the cup
(`Word.cupSlope`). So the cap and the cup are the ones of the diagram, and the free ends are joined by the strand
over the corner `(0, 0)`.

* `Word.exists_drawn_complement`: the space glued from the tetrahedra of the collapsed triangulation, without the
  vertices, is homeomorphic to the complement of the drawn link in the unit sphere of `ℝ⁴`.

Archimedean step: T3 `Word.exists_drawn_complement`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The slope of the cup**: it joins the columns `1`, `2` after a crossing of the columns `0`, `1`, and the columns
`0`, `1` after a crossing of the columns `1`, `2`. -/
def cupSlope (w : Word n) : ℤ × ℤ := if w.letter (Fin.last n) then (1, 0) else (0, 1)

/-- **The link drawn by the diagram of a word**, one layer for each crossing. -/
def drawnLink (Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ) (w : Word n) :
    Set (Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2) :=
  {y | ∃ (i : Fin (n + 1)) (q : Option (Fin 3)) (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)),
    (i.val : ℝ) ≤ (n + 1) * x.1.2 ∧ (n + 1) * x.1.2 ≤ i.val + 1 ∧
      x.1.1 = Ψ (w.letter i) ((n + 1) * x.1.2 - i.val) (strandCorner q) ∧ Quotient.mk _ x = y}

/-- **The tetrahedra of a 2-bridge word fill the complement of the link drawn by its diagram.** -/
theorem exists_drawn_complement [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p)
    {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    ∃ s : Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2 ≃ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Continuous s ∧ Continuous s.symm ∧
        ∃ e : Glue.Space w.tetGlue ℝ 2 ≃ {x // ¬∃ y ∈ w.drawnLink Ψ, s y = x}, Continuous e ∧ Continuous e.symm := by
  have hone := h.one_val
  have hp := h.p_val
  have hlt := Fin.lt_def.1 h.one_lt
  -- The slopes of all crossings, from the cup to the cap.
  let L : ℕ → Bool := fun i => w.ell (i - 1)
  have hL : ∀ i : Fin (n + 1), L (i.val + 1) = w.letter i := fun i => by
    change w.letter (Fin.ofNat (n + 1) (i.val + 1 - 1)) = _
    congr 1
    exact Fin.ext (Nat.mod_eq_of_lt i.isLt)
  have hslope : wordSlope L (n + 1) w.cupSlope = shearSlope false (w.slope p) := by
    have h1 : ∀ m k, wordSlope L (m + 1) k = shearSlope (w.ell 0) (wordSlope w.ell m k) := by
      intro m
      induction m with
      | zero => intro k; rfl
      | succ m ih => intro k; exact ih _
    have e0 : w.ell 0 = false := w.first
    have ep : w.ell p.val = w.letter p := by
      change w.letter (Fin.ofNat (n + 1) p.val) = _
      congr 1; exact Fin.ext (Nat.mod_eq_of_lt p.isLt)
    have el : w.ell (p.val + 1) = w.letter (Fin.last n) := by
      change w.letter (Fin.ofNat (n + 1) (p.val + 1)) = _
      congr 1; exact Fin.ext (by rw [hp]; exact Nat.mod_eq_of_lt (Nat.lt_succ_self n))
    obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ p.val by omega)
    rw [h1, e0, slope]
    have hn : n = j + 1 + 1 := by omega
    have : wordSlope w.ell n w.cupSlope = wordSlope w.ell (p.val - 1) (lastSlope (w.letter p)) := by
      have : ∀ m, m = j + 1 + 1 → wordSlope w.ell m w.cupSlope =
          wordSlope w.ell j (shearSlope (w.ell (j + 1)) (shearSlope (w.ell (j + 1 + 1)) w.cupSlope)) := by
        rintro m rfl; rfl
      rw [this n hn, ← hj, ep, el, hj, Nat.add_sub_cancel, cupSlope]
      congr 1
      cases w.letter p <;> cases w.letter (Fin.last n) <;> rfl
    rw [this]
  -- The end of one half twist.
  have hA : ∀ (k : ℤ × ℤ) z z', Pillowcase.slopeSetoid ℝ k.1 k.2 z z' ↔ Pillowcase.slopeSetoid ℝ (shearSlope false k).1
      (shearSlope false k).2 ((Ψ false 1).symm z) ((Ψ false 1).symm z') := fun k z z' => by
    have := (word_twist hΨ (fun _ => false) 1).2.2.2.2 1 (by simp) k ((Ψ false 1).symm z) ((Ψ false 1).symm z')
    have e : ∀ z, wordTwist Ψ (fun _ => false) 1 1 ((Ψ false 1).symm z) = z := fun z => by
      change Ψ false (1 - ((0 : ℕ) : ℝ)) ((Ψ false 1).symm z) = z
      rw [Nat.cast_zero, sub_zero, Equiv.apply_symm_apply]
    rw [e, e] at this; exact this
  have hAc : ∀ z, ((Ψ false 1).symm z).IsCorner ↔ z.IsCorner := fun z => by
    have := (word_twist hΨ (fun _ => false) 1).2.2.2.1 1 (by simp) ((Ψ false 1).symm z)
    have e : wordTwist Ψ (fun _ => false) 1 1 ((Ψ false 1).symm z) = z := by
      change Ψ false (1 - ((0 : ℕ) : ℝ)) ((Ψ false 1).symm z) = z
      rw [Nat.cast_zero, sub_zero, Equiv.apply_symm_apply]
    rw [e] at this; exact this.symm
  obtain ⟨w1, w2, w3, w4, w5⟩ := word_twist hΨ L (n + 1)
  let G : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ := fun s =>
    (Ψ false 1).symm.trans (wordTwist Ψ L (n + 1) ((n + 1) * s))
  have ct : Continuous fun a : ℝ × Pillowcase ℝ => ((n : ℝ) + 1) * a.1 := continuous_const.mul continuous_fst
  have cA : Continuous (Ψ false 1) := (hΨ.continuous false).comp (Continuous.prodMk_right (1 : ℝ))
  have cA' : Continuous (Ψ false 1).symm := (hΨ.continuous_symm false).comp (Continuous.prodMk_right (1 : ℝ))
  obtain ⟨e₂, ce₂, ce₂', he₂⟩ := exists_bridge_isotopy G (w1.comp (ct.prodMk (cA'.comp continuous_snd)))
    (cA.comp (w2.comp (ct.prodMk continuous_snd))) (j := (0, 1)) (j' := (1, -1)) (k := w.cupSlope) (k' := w.slope p)
    (fun z z' => by
      change Pillowcase.slopeSetoid ℝ 0 1 (wordTwist Ψ L (n + 1) ((n + 1) * 0) _)
        (wordTwist Ψ L (n + 1) ((n + 1) * 0) _) ↔ _
      rw [mul_zero, w3 0 le_rfl, w3 0 le_rfl, hA (1, -1) z z']
      constructor
      · rintro ⟨x, x', a, b, c⟩
        exact ⟨x, x', a, b, by simp [shearSlope] at c ⊢; exact c⟩
      · rintro ⟨x, x', a, b, c⟩
        exact ⟨x, x', a, b, by simp [shearSlope] at c ⊢; exact c⟩)
    (fun z z' => by
      change Pillowcase.slopeSetoid ℝ _ _ (wordTwist Ψ L (n + 1) ((n + 1) * 1) _)
        (wordTwist Ψ L (n + 1) ((n + 1) * 1) _) ↔ _
      rw [w5 _ (by push_cast; linarith), hslope, ← hA])
  -- In the layer of a crossing only its half twist moves.
  have layer : ∀ (i m : ℕ), i + 1 ≤ m → ∀ t : ℝ, t ≤ i + 1 → ∀ z,
      wordTwist Ψ L m t z = Ψ (L (i + 1)) (t - i) (wordTwist Ψ L i t z) := by
    intro i m hm
    induction m, hm using Nat.le_induction with
    | base => intro t _ z; rfl
    | succ m hm ih =>
      intro t ht z
      change Ψ _ (t - m) (wordTwist Ψ L m t z) = _
      have : ((i + 1 : ℕ) : ℝ) ≤ m := Nat.cast_le.2 hm
      push_cast at this
      rw [hΨ.start _ _ (by linarith)]
      exact ih t ht z
  -- The four corners.
  have hcorner : ∀ z : Pillowcase ℝ, z.IsCorner ↔ ∃ q, z = strandCorner q := by
    intro z
    constructor
    · rintro ⟨a, b, rfl⟩
      obtain ⟨a', ha⟩ := Int.even_or_odd' a
      obtain ⟨b', hb⟩ := Int.even_or_odd' b
      have key : ∀ c d : ℝ, (a : ℝ) = c + 2 * a' → (b : ℝ) = d + 2 * b' →
          Pillowcase.mk ((a : ℝ), (b : ℝ)) = Pillowcase.mk (c, d) := fun c d h1 h2 =>
        (Pillowcase.mk_eq_iff.2 ⟨a', b', .inl ⟨h1, h2⟩⟩).symm
      rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
      · exact ⟨none, key 0 0 (by push_cast; ring) (by push_cast; ring)⟩
      · exact ⟨some 2, key 0 1 (by push_cast; ring) (by push_cast; ring)⟩
      · exact ⟨some 0, key 1 0 (by push_cast; ring) (by push_cast; ring)⟩
      · exact ⟨some 1, key 1 1 (by push_cast; ring) (by push_cast; ring)⟩
    · rintro ⟨_ | q, rfl⟩
      · exact ⟨0, 0, by simp [strandCorner]⟩
      · fin_cases q
        · exact ⟨1, 0, by simp [strandCorner]⟩
        · exact ⟨1, 1, by simp [strandCorner]⟩
        · exact ⟨0, 1, by simp [strandCorner]⟩
  -- The strands go to the drawn link.
  have hlink : ∀ y, y.IsLink ↔ e₂ y ∈ w.drawnLink Ψ := by
    have n0 : (0 : ℝ) < n + 1 := by positivity
    intro y
    constructor
    · rintro ⟨x, hx, rfl⟩
      rw [he₂]
      obtain ⟨⟨c, s⟩, hs0, hs1⟩ := x
      obtain ⟨i, hi0, hi1⟩ : ∃ i : Fin (n + 1), (i.val : ℝ) ≤ (n + 1) * s ∧ (n + 1) * s ≤ i.val + 1 := by
        have t0 : 0 ≤ ((n : ℝ) + 1) * s := mul_nonneg n0.le hs0
        have t1 : ((n : ℝ) + 1) * s ≤ n + 1 := by have : s ≤ 1 := hs1; nlinarith
        rcases le_total ((n : ℝ) + 1) ((n + 1) * s) with h | h
        · exact ⟨Fin.last n, by rw [Fin.val_last]; linarith, by rw [Fin.val_last]; exact t1⟩
        · rcases h.lt_or_eq with h | h
          · refine ⟨⟨⌊((n : ℝ) + 1) * s⌋₊, (Nat.floor_lt t0).2 (by push_cast; exact h)⟩, Nat.floor_le t0,
              (Nat.lt_floor_add_one _).le⟩
          · exact ⟨Fin.last n, by rw [Fin.val_last]; linarith, by rw [Fin.val_last]; exact t1⟩
      obtain ⟨q, hq⟩ := (hcorner _).1 (((word_twist hΨ L i.val).2.2.2.1 _ hi0 _).2 ((hAc c).2 hx))
      refine ⟨i, q, _, hi0, hi1, ?_, rfl⟩
      change wordTwist Ψ L (n + 1) ((n + 1) * s) ((Ψ false 1).symm c) = _
      rw [layer i.val (n + 1) (by omega) _ hi1, hq, hL]; rfl
    · rintro ⟨i, q, x, hi0, hi1, hx, e⟩
      have hW := (word_twist hΨ L i.val).2.2.2.1 _ hi0
      let c : Pillowcase ℝ := Ψ false 1 ((wordTwist Ψ L i.val ((n + 1) * x.1.2)).symm (strandCorner q))
      have hc : c.IsCorner := by
        rw [← hAc, Equiv.symm_apply_apply, ← hW, Equiv.apply_symm_apply]
        exact (hcorner _).2 ⟨q, rfl⟩
      refine ⟨⟨(c, x.1.2), x.2⟩, hc, e₂.injective ?_⟩
      rw [he₂, ← e]
      refine congrArg _ (Subtype.ext (Prod.ext ?_ rfl))
      change wordTwist Ψ L (n + 1) ((n + 1) * x.1.2) ((Ψ false 1).symm (Ψ false 1 _)) = x.1.1
      rw [layer i.val (n + 1) (by omega) _ hi1, Equiv.symm_apply_apply, Equiv.apply_symm_apply, hL, hx]
  obtain ⟨s, cs, cs'⟩ := exists_bridge_sphere (m₀ := 0) (n₀ := 1) isCoprime_one_right
    (m := w.cupSlope.1) (n := w.cupSlope.2) (by
      unfold cupSlope
      split_ifs
      · exact isCoprime_one_left
      · exact isCoprime_one_right)
  obtain ⟨e₁, ce₁, ce₁'⟩ := exists_bridge h
  have link : ∀ y, y.IsLink ↔ ∃ y' ∈ w.drawnLink Ψ, s y' = s (e₂ y) := fun y =>
    (hlink y).trans ⟨fun h => ⟨_, h, rfl⟩, by rintro ⟨y', h, e⟩; rwa [← s.injective e]⟩
  refine ⟨s, cs, cs', e₁.trans ((e₂.trans s).subtypeEquiv fun y => not_congr (link y)), ?_, ?_⟩
  · exact (((cs.comp ce₂).comp continuous_subtype_val).subtype_mk _).comp ce₁
  · exact ce₁'.comp (((ce₂'.comp cs').comp continuous_subtype_val).subtype_mk _)

end Word

end QOU.Core.OctahedralGluing
