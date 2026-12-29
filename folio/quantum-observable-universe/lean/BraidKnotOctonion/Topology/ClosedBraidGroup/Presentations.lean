/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.PolygonalClosure
import MathlibExt.FoxCalculusClosedBraid
import QOU.Core.BorromeanGluing

set_option autoImplicit false

/-!
# The presentations of the group of a closed braid are the fundamental group

Two presentations of the group of a closed braid are used in the paper.

* `ClosedBraid.artin w` applies the letters of `w` to the tuple of generators from the last letter to the first.  This
  gives the relations of the braid of the reversed word (`acts_apply`).  A half turn of space about the line `x = m / 2`,
  `z = 0` carries the closure of a word to the closure of the reversed word (`turn_mem_iff`): it reads
  the crossings from the other end, and it keeps the sign of a crossing because it exchanges the two strands and turns the
  heights around.  So the presentation is the fundamental group of the complement of the closure of `w`
  (`nonempty_fundamentalGroup_equiv_artin`).
* `BorromeanGluing.artinWord w` applies the letters from the first to the last, which is the action of the braid of `w`
  itself.  So `BorromeanGroup` is the fundamental group of the complement of the closure of `(σ₀σ₁⁻¹)³`
  (`nonempty_fundamentalGroup_equiv_borromean`).
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set MathlibExt

open QOU.BraidKnot QOU.BraidsAndKnots.ArtinRepresentation QOU.Knot.BraidClosure

open QOU.MathlibExt.PL.GeomBraid (closureLevel closureLink)

open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure (borromeanSignedWord)

/-! ### The half turn -/

/-- The half turn `(x, y, z) ↦ (a - x, y, -z)`. -/
def turn (a : ℝ) : ((ℝ × ℝ) × ℝ) ≃ₜ (ℝ × ℝ) × ℝ where
  toFun p := ((a - p.1.1, p.1.2), -p.2)
  invFun p := ((a - p.1.1, p.1.2), -p.2)
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

section Turn

variable {n : ℕ} (w : BraidWord n)

/-- The crossings of the reversed word. -/
theorem get_reverse {s : ℕ} (hs : s < w.length) (h' : w.length - 1 - s < w.reverse.length) :
    w.reverse.get ⟨w.length - 1 - s, h'⟩ = w.get ⟨s, hs⟩ := by
  simp only [List.get_eq_getElem, List.getElem_reverse]
  congr 1; omega

/-- The half turn carries the closed braid of a word into the closed braid of the reversed word. -/
theorem turn_mem {p : (ℝ × ℝ) × ℝ} (hp : p ∈ (shape w).L) : turn w.length p ∈ (shape w.reverse).L := by
  have hm : ((shape w.reverse).m : ℝ) = w.length := by simp [shape]
  rcases hp with ⟨s, hs, ξ, hξ, q, ⟨hq1, hq2⟩, rfl⟩ | ⟨h1, h2, j, hj, h3⟩
  · have hs : s < w.length := hs
    have hs' : w.length - 1 - s < w.reverse.length := by rw [List.length_reverse]; omega
    have hg : (shape w.reverse).g (w.length - 1 - s) = (shape w).g s := by
      rw [shape_g _ hs', shape_g _ hs, get_reverse w hs hs']
    have he : (shape w.reverse).e (w.length - 1 - s) = (shape w).e s := by
      show dite _ _ _ = dite _ _ _
      rw [dif_pos hs', dif_pos hs, get_reverse w hs hs']
    have hle := (shape w).g_le s hs
    have ht : min (2 * (1 - ξ)) (2 - 2 * (1 - ξ)) = min (2 * ξ) (2 - 2 * ξ) := by
      rw [min_comm]; congr 1 <;> ring
    have hx : (w.length : ℝ) - (s + ξ) = ((w.length - 1 - s : ℕ) : ℝ) + (1 - ξ) := by
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; push_cast; ring
    refine Or.inl ⟨w.length - 1 - s, by simpa [shape] using hs', 1 - ξ, ⟨by linarith [hξ.2], by linarith [hξ.1]⟩,
      if q = (shape w).g s + 1 then (shape w).g s + 2 else if q = (shape w).g s + 2 then (shape w).g s + 1 else q, ?_, ?_⟩
    · show _ ∈ Icc 1 n
      have hle : (shape w).g s + 2 ≤ n := hle
      have hq2 : q ≤ n := hq2
      split_ifs <;> constructor <;> omega
    · show (((w.length : ℝ) - (s + ξ), -(shape w).Y s ξ q), -(shape w).Z s ξ q) = _
      rw [hx]
      unfold Shape.Y Shape.Z
      rw [hg, he, ht]
      by_cases c1 : q = (shape w).g s + 1
      · simp only [c1, if_true]
        rw [if_neg (by omega), if_neg (by omega)]
        push_cast; ext <;> simp only <;> ring
      · by_cases c2 : q = (shape w).g s + 2
        · rw [if_neg c1, if_pos c2, if_neg c1, if_pos c2, if_neg c1, if_pos c2, if_pos rfl, if_pos rfl, c2]
          push_cast; ext <;> simp only <;> ring
        · simp only [if_neg c1, if_neg c2, neg_zero]
  · refine Or.inr ⟨fun h => h1 ?_, ?_, j, hj, ?_⟩
    · obtain ⟨a, b, c⟩ := h
      rw [hm] at b
      have a : 0 < (w.length : ℝ) - p.1.1 := a
      have b : (w.length : ℝ) - p.1.1 < w.length := b
      exact ⟨by linarith, by show p.1.1 < (w.length : ℝ); linarith, c⟩
    · show -p.2 = 0; rw [h2, neg_zero]
    · rw [← h3]
      unfold Shape.ρ closureLevel
      rw [hm]
      show max (max ((w.length : ℝ) - p.1.1 - w.length) (-((w.length : ℝ) - p.1.1))) |p.1.2| = max (max (p.1.1 - w.length) (-p.1.1)) |p.1.2|
      rw [max_comm ((w.length : ℝ) - p.1.1 - w.length)]
      congr 2 <;> ring

/-- **The half turn carries the closed braid of a word to the closed braid of the reversed word.** -/
theorem turn_mem_iff (p : (ℝ × ℝ) × ℝ) : p ∈ (shape w).L ↔ turn w.length p ∈ (shape w.reverse).L := by
  refine ⟨turn_mem w, fun h => ?_⟩
  have := turn_mem w.reverse h
  rw [List.reverse_reverse, List.length_reverse] at this
  exact (turn (w.length : ℝ)).left_inv p ▸ this

end Turn

/-- A braid and the braid of the reversed word have closures with isomorphic groups. -/
theorem nonempty_linkGroupAlg_reverse {N : ℕ} (w : BraidWord (N + 1)) :
    Nonempty (linkGroupAlg (wordBraid w) ≃* linkGroupAlg (wordBraid w.reverse)) := by
  let H : (shape w).Compl ≃ₜ (shape w.reverse).Compl := (turn w.length).subtype fun p => not_congr (turn_mem_iff w p)
  obtain ⟨e⟩ := nonempty_mulEquiv_of_homeomorph H (Shape.base _)
  obtain ⟨e1⟩ := nonempty_equiv w
  obtain ⟨e2⟩ := nonempty_equiv w.reverse
  exact ⟨((e1.trans e).trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ _)).trans e2.symm⟩

/-! ### The presentation that reads the word from the end -/

/-- The crossing of a letter. -/
def ofLetter {N : ℕ} (g : Fin N × Bool) : BraidCrossing (N + 1) := ⟨g.1, g.2⟩

/-- One letter acts on the images of the generators as the Artin automorphism of its crossing. -/
theorem act_apply {N : ℕ} {G : Type*} [Group G] (φ : F N →* G) (g : Fin N × Bool) :
    ClosedBraid.act g (fun j => φ (x j)) = fun j => φ (artinRep N (crossingBraid (ofLetter g)) (x j)) := by
  obtain ⟨i, b⟩ := g
  funext j
  rcases cases3 i j with rfl | rfl | ⟨h1, h2⟩
  · cases b
    · simp only [ClosedBraid.act, ClosedBraid.put_castSucc, crossingBraid, ofLetter, Bool.false_eq_true, if_false, map_inv, artinRep_σ]
      exact congrArg φ (bwd_castSucc i).symm
    · simp only [ClosedBraid.act, ClosedBraid.put_castSucc, crossingBraid, ofLetter, if_true, artinRep_σ, ← map_mul, ← map_inv]
      exact congrArg φ (fwd_castSucc i).symm
  · cases b
    · simp only [ClosedBraid.act, ClosedBraid.put_succ, crossingBraid, ofLetter, Bool.false_eq_true, if_false, map_inv, artinRep_σ]
      rw [← map_inv φ, ← map_mul, ← map_mul]
      exact congrArg φ (bwd_succ i).symm
    · simp only [ClosedBraid.act, ClosedBraid.put_succ, crossingBraid, ofLetter, if_true, artinRep_σ]
      exact congrArg φ (fwd_succ i).symm
  · cases b
    · simp only [ClosedBraid.act, ClosedBraid.put_of_ne h1 h2, crossingBraid, ofLetter, Bool.false_eq_true, if_false, map_inv, artinRep_σ]
      exact congrArg φ (bwd_other i h1 h2).symm
    · simp only [ClosedBraid.act, ClosedBraid.put_of_ne h1 h2, crossingBraid, ofLetter, if_true, artinRep_σ]
      exact congrArg φ (fwd_other i h1 h2).symm

/-- The letters applied from the last to the first are the braid of the reversed word. -/
theorem acts_apply {N : ℕ} (w : ClosedBraid.Word N) :
    ClosedBraid.artin w = fun j => artinRep N (wordBraid (w.map ofLetter).reverse) (x j) := by
  unfold ClosedBraid.artin
  induction w with
  | nil => funext j; simp [ClosedBraid.acts, wordBraid]
  | cons g w ih =>
    show ClosedBraid.act g (ClosedBraid.acts w _) = _
    rw [ih]
    refine (act_apply (artinRep N (wordBraid (w.map ofLetter).reverse)).toMonoidHom g).trans (funext fun j => ?_)
    simp only [List.map_cons, List.reverse_cons, wordBraid, List.map_append, List.prod_append, List.map_nil, List.prod_cons,
      List.prod_nil, mul_one, map_mul, MulAut.mul_apply]
    rfl

/-- **The group `⟨x_0, …, x_N | x_i = T_i⟩` of the closure of a word is the fundamental group of the complement of the
polygonal closure of the word**, at every base point. -/
theorem nonempty_fundamentalGroup_equiv_artin {N : ℕ} (w : ClosedBraid.Word N)
    (v : {v : Fin 3 → ℝ // v ∉ (closureLink (w.map ofLetter)).carrier}) :
    Nonempty (FundamentalGroup {v : Fin 3 → ℝ // v ∉ (closureLink (w.map ofLetter)).carrier} v ≃*
      PresentedGroup (Set.range fun i => ClosedBraid.artin w i * (FreeGroup.of i)⁻¹)) := by
  obtain ⟨e1⟩ := nonempty_fundamentalGroup_equiv (w.map ofLetter) v
  obtain ⟨e2⟩ := nonempty_linkGroupAlg_reverse (w.map ofLetter)
  rw [acts_apply]
  exact ⟨e1.trans e2⟩

/-! ### The Borromean rings -/

open QOU.Core.BorromeanGluing in
/-- One letter of the action on triples is the Artin automorphism of its crossing. -/
theorem artinStep_apply {G : Type*} [Group G] (φ : F 2 →* G) (g : Fin 2 × Bool) :
    artinStep g (fun j => φ (x j)) = fun j => φ (artinRep 2 (crossingBraid (ofLetter g)) (x j)) := by
  rw [← act_apply]
  obtain ⟨i, b⟩ := g
  funext j
  fin_cases i <;> cases b <;> fin_cases j <;> rfl

open QOU.Core.BorromeanGluing in
/-- The letters applied from the first to the last are the braid of the word. -/
theorem artinWord_apply (w : List (Fin 2 × Bool)) :
    artinWord w FreeGroup.of = fun j => artinRep 2 (wordBraid (w.map ofLetter)) (x j) := by
  induction w using List.reverseRecOn with
  | nil => funext j; simp [artinWord, wordBraid]
  | append_singleton w g ih =>
    have : artinWord (w ++ [g]) FreeGroup.of = artinStep g (artinWord w (FreeGroup.of : Fin 3 → F 2)) := by
      simp [artinWord]
    rw [this, ih]
    refine (artinStep_apply (artinRep 2 (wordBraid (w.map ofLetter))).toMonoidHom g).trans (funext fun j => ?_)
    simp only [wordBraid, List.map_append, List.prod_append, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil, mul_one, map_mul, MulAut.mul_apply]
    rfl

open QOU.Core.BorromeanGluing in
/-- **The Borromean group is the fundamental group of the complement of the closure of `(σ₀σ₁⁻¹)³`**, at every base
point. -/
theorem nonempty_fundamentalGroup_equiv_borromean
    (v : {v : Fin 3 → ℝ // v ∉ (closureLink (borromeanSignedWord.map ofLetter)).carrier}) :
    Nonempty (FundamentalGroup {v : Fin 3 → ℝ // v ∉ (closureLink (borromeanSignedWord.map ofLetter)).carrier} v ≃*
      BorromeanGroup) := by
  obtain ⟨e⟩ := nonempty_fundamentalGroup_equiv (borromeanSignedWord.map ofLetter) v
  unfold BorromeanGroup closureRelators
  rw [artinWord_apply]
  exact ⟨e⟩

end BraidKnotOctonion.ClosedBraidPlane
