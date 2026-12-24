/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.SeifertSurface
import QOU.BraidsAndKnots.GenBraid.Moves
import BraidKnotOctonion.Topology.PL.Seifert.AffineImage

set_option autoImplicit false

/-!
# The mirror image of a closed braid

* `closureLink_mirror` : **the closure of the word with every crossing changed is the mirror image of the closure**, in the plane of the
  braid,
* `seifertGenus_mirror` : they have the same genus,
* `isPrimeKnot_mirror` : one is a prime knot if and only if the other is.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- The reflection of `ℝ³` in the plane `z = 0`. -/
def reflLinear : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ) where
  toFun x := ![x 0, x 1, -x 2]
  invFun x := ![x 0, x 1, -x 2]
  map_add' x y := by ext i; fin_cases i <;> simp [add_comm]
  map_smul' r x := by ext i; fin_cases i <;> simp
  left_inv x := by ext i; fin_cases i <;> simp
  right_inv x := by ext i; fin_cases i <;> simp

/-- The same map as an affine equivalence. -/
def refl₃ : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ) := reflLinear.toAffineEquiv

lemma refl₃_apply (x : Fin 3 → ℝ) : refl₃ x = ![x 0, x 1, -x 2] := rfl

variable {n : ℕ} (w : BraidWord n)

/-- The word with every crossing changed. -/
def mirrorWord : BraidWord n := w.map flip

@[simp] lemma mirrorWord_length : (mirrorWord w).length = w.length := List.length_map _

@[simp] lemma mirrorWord_mirrorWord : mirrorWord (mirrorWord w) = w := by
  unfold mirrorWord; rw [List.map_map]
  exact (List.map_congr_left fun c _ => by simp [flip]).trans (List.map_id w)

lemma mirrorWord_get {s : ℕ} (h : s < w.length) (h' : s < (mirrorWord w).length) : (mirrorWord w).get ⟨s, h'⟩ = flip (w.get ⟨s, h⟩) := by
  simp [mirrorWord]

lemma prefixPerm_mirror (s : ℕ) : prefixPerm (mirrorWord w) s = prefixPerm w s := by
  induction s with
  | zero => rfl
  | succ s ih =>
    unfold prefixPerm
    by_cases h : s < w.length
    · have h' : s < (mirrorWord w).length := by rwa [mirrorWord_length]
      rw [dif_pos h, dif_pos h', ih, mirrorWord_get w h h']; rfl
    · rw [dif_neg h, dif_neg (by rwa [mirrorWord_length]), ih]

lemma zeta_mirror (s : ℕ) (q : Fin n) : zeta (mirrorWord w) s q = -zeta w s q := by
  unfold zeta
  by_cases h : s < w.length
  · have h' : s < (mirrorWord w).length := by rwa [mirrorWord_length]
    rw [dif_pos h, dif_pos h', mirrorWord_get w h h']
    simp only [flip]
    rcases Bool.eq_false_or_eq_true (w.get ⟨s, h⟩).positive with e | e <;> simp only [e] <;> split_ifs <;> simp_all
  · rw [dif_neg h, dif_neg (by rwa [mirrorWord_length]), neg_zero]

lemma stripYZ_mirror (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) :
    stripYZ (mirrorWord w) s q b u = ((stripYZ w s q b u).1, -(stripYZ w s q b u).2) := by
  have e : (if h : s < (mirrorWord w).length then crossingSwap ((mirrorWord w).get ⟨s, h⟩) q else q) =
      if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) q else q := by
    by_cases h : s < w.length
    · have h' : s < (mirrorWord w).length := by rwa [mirrorWord_length]
      rw [dif_pos h, dif_pos h', mirrorWord_get w h h']; rfl
    · rw [dif_neg h, dif_neg (by rwa [mirrorWord_length])]
  unfold stripYZ
  simp only [e, zeta_mirror]
  split_ifs <;> simp

lemma wordPos_mirror (p : Fin n) (j : ℕ) : wordPos (mirrorWord w) p j = ((wordPos w p j).1, -(wordPos w p j).2) := by
  unfold wordPos; rw [prefixPerm_mirror, stripYZ_mirror]

/-- The edges of a closed braid. -/
lemma mem_closureLink_dedges (e : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : e ∈ (closureLink w).dedges ↔
    (∃ p, ∃ k < 2 * w.length, e = (![(k : ℝ) / 2, (wordPos w p k).1, (wordPos w p k).2],
      ![((k + 1 : ℕ) : ℝ) / 2, (wordPos w p (k + 1)).1, (wordPos w p (k + 1)).2])) ∨
    ∃ (q : Fin n) (j : Fin 5), e = (GenBraid.rotV w.length 1 0 (lvl q) j, GenBraid.rotV w.length 1 0 (lvl q) (j + 1)) := by
  have hx : (geomBraid w).x (Fin.last (2 * w.length)) = w.length := by rw [geomBraid_x, Fin.val_last]; push_cast; ring
  rw [closureLink_eq_genClosure, GenBraid.genClosure_dedges _ 1, hx]
  constructor
  · rintro ⟨⟨p, ⟨k, hk⟩⟩ | ⟨q, j⟩, rfl⟩
    · exact Or.inl ⟨p, k, hk, rfl⟩
    · exact Or.inr ⟨q, j, rfl⟩
  · rintro (⟨p, k, hk, rfl⟩ | ⟨q, j, rfl⟩)
    · exact ⟨Sum.inl (p, ⟨k, hk⟩), rfl⟩
    · exact ⟨Sum.inr (q, j), rfl⟩

lemma refl_vec (a b c : ℝ) : refl₃ ![a, b, c] = ![a, b, -c] := rfl

lemma refl_rotV (m a : ℝ) (j : ℕ) : refl₃ (GenBraid.rotV m 1 0 a j) = GenBraid.rotV m 1 0 a j := by
  rcases j with _ | _ | _ | _ | _ | j <;> simp [GenBraid.rotV, refl_vec]

/-- **The mirror image of a closed braid** is the closure of the word with every crossing changed. -/
theorem closureLink_mirror : DeltaEquiv ((closureLink w).map refl₃) (closureLink (mirrorWord w)) := by
  refine PolygonalLink.deltaEquiv_of_dedges_eq ?_
  rw [dedges_map]
  ext e
  rw [mem_closureLink_dedges, mirrorWord_length]
  simp only [wordPos_mirror]
  constructor
  · rintro ⟨a, b, h, rfl⟩
    rcases (mem_closureLink_dedges w _).1 h with ⟨p, k, hk, h⟩ | ⟨q, j, h⟩
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h; exact Or.inl ⟨p, k, hk, rfl⟩
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h; exact Or.inr ⟨q, j, by simp only [refl_rotV]⟩
  · rintro (⟨p, k, hk, rfl⟩ | ⟨q, j, rfl⟩)
    · exact ⟨_, _, (mem_closureLink_dedges w _).2 (Or.inl ⟨p, k, hk, rfl⟩), rfl⟩
    · exact ⟨_, _, (mem_closureLink_dedges w _).2 (Or.inr ⟨q, j, rfl⟩), by simp only [refl_rotV]⟩

/-- **The genus of a closed braid does not change when every crossing is changed.** -/
theorem seifertGenus_mirror : seifertGenus (closureLink (mirrorWord w)) = seifertGenus (closureLink w) := by
  rw [← seifertGenus_congr (closureLink_mirror w), seifertGenus_map]

/-- **Changing every crossing keeps prime knots prime.** -/
theorem isPrimeKnot_mirror : IsPrimeKnot (closureLink (mirrorWord w)) ↔ IsPrimeKnot (closureLink w) := by
  have key : ∀ w : BraidWord n, IsPrimeKnot (closureLink w) → IsPrimeKnot (closureLink (mirrorWord w)) := fun w h =>
    (h.map refl₃).congr (closureLink_mirror w)
  exact ⟨fun h => by have := key _ h; rwa [mirrorWord_mirrorWord] at this, key w⟩

end QOU.MathlibExt.PL.GeomBraid
