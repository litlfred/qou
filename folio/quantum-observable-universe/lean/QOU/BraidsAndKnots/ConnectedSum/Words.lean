/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.Juxtapose
import QOU.BraidsAndKnots.ConnectedSum.WordPad

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# A braid word split along one strand closes to a connected sum

Let `w₁` be a braid word on `k + 1` strands and `w₂` one on `b + 1` strands. On `k + b + 1`
strands, read `w₁` on the positions `0, …, k` and `w₂` on the positions `k, …, k + b`: the two
words share the strand at position `k`, and `splitWord w₁ w₂` is their product. Its closure is a
connected sum of the closures of `w₁` and `w₂` (`isConnectedSum_closureLink`). Both words may be
empty, and `k` and `b` may be `0`.

`jointBraid w₁ w₂` draws the product with one straight piece after each of the two words, so that
each half has at least one piece; `GenBraid.Juxt.isConnectedSum` applies to it.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid PolygonalLink

variable {k b : ℕ}

/-- `w` on the positions `0, …, k`. -/
abbrev wordL (b : ℕ) (w : BraidWord (k + 1)) : BraidWord (k + b + 1) :=
  shiftWord 0 (by omega) w

/-- `w` on the positions `k, …, k + b`. -/
abbrev wordR (k : ℕ) (w : BraidWord (b + 1)) : BraidWord (k + b + 1) :=
  shiftWord k (by omega) w

/-- **The braid word split along the strand at position `k`.** -/
def splitWord (w₁ : BraidWord (k + 1)) (w₂ : BraidWord (b + 1)) : BraidWord (k + b + 1) :=
  wordL b w₁ ++ wordR k w₂

variable (w₁ : BraidWord (k + 1)) (w₂ : BraidWord (b + 1))

lemma splitWord_length : (splitWord w₁ w₂).length = w₁.length + w₂.length := by
  simp [splitWord]

/-- The split word with one straight piece after it. -/
noncomputable def splitPad : GenBraid (k + b + 1) (2 * w₁.length + 2 * w₂.length + 1) :=
  padBraid (splitWord w₁ w₂) _ (by rw [splitWord_length]; omega)

/-- The breakpoint of `splitPad` at breakpoint `j` of `jointBraid`. -/
def jointIdx (j : ℕ) : ℕ := if j ≤ 2 * w₁.length then j else j - 1

/-- **The split word with one straight piece after each of the two words.** -/
noncomputable def jointBraid :
    GenBraid (k + b + 1) ((2 * w₁.length + 1) + (2 * w₂.length + 1)) :=
  mkStd (fun p j => wordPos (splitWord w₁ w₂) p (jointIdx w₁ j)) (endPerm (splitWord w₁ w₂))
    (fun p => by
      show wordPos _ p (jointIdx w₁ 0) = _
      rw [show jointIdx w₁ 0 = 0 from if_pos (Nat.zero_le _)]
      simpa [prefixPerm] using wordPos_two_mul (splitWord w₁ w₂) p 0)
    (fun p => wordPos_ge _ p (by
      rw [splitWord_length]; simp only [jointIdx, Fin.val_last]; split_ifs <;> omega))
    (fun _ _ => stripYZ_fst_le _ _ _ _ ⟨le_rfl, zero_lt_one⟩)

lemma jointBraid_eq_stutter (p : Fin (k + b + 1))
    (i : Fin ((2 * w₁.length + 1) + (2 * w₂.length + 1) + 1)) :
    (jointBraid w₁ w₂).pos p i = (splitPad w₁ w₂).pos p
      (stutIdx (2 * w₁.length) (by omega) 1 (Fin.cast (by omega) i)) := by
  show wordPos _ p _ = wordPos _ p (stutIdx _ _ _ _).val
  congr 1
  rw [stutIdx_val, Fin.coe_cast, jointIdx]
  split_ifs <;> omega

lemma jointBraid_distinct : (jointBraid w₁ w₂).Distinct := by
  rw [distinct_iff]
  have := distinctPos_stutter (splitPad w₁ w₂) (padBraid_distinct _ _ _) (by omega)
    (2 * w₁.length) (by omega) 1
  intro j u hu p p' e
  refine this (Fin.cast (by omega) j) u hu p p' ?_
  rw [jointBraid_eq_stutter, jointBraid_eq_stutter, jointBraid_eq_stutter,
    jointBraid_eq_stutter] at e
  exact e

/-- **The joint braid has the closure of the split word.** -/
theorem deltaEquiv_jointBraid : DeltaEquiv (closureLink (splitWord w₁ w₂))
    ((jointBraid w₁ w₂).genClosure (jointBraid_distinct w₁ w₂)) :=
  Relation.EqvGen.trans _ _ _ (deltaEquiv_padBraid (splitWord w₁ w₂) _ _)
    (deltaEquiv_stutter' (splitPad w₁ w₂) (padBraid_distinct _ _ _) (by omega) (2 * w₁.length)
      (by omega) 1 (by omega) _ _ (jointBraid_eq_stutter w₁ w₂) rfl)

lemma shiftPos_upL (p : Fin (k + 1)) :
    shiftPos (n := k + b + 1) 0 (by omega) p = upL b p := rfl

lemma shiftPos_upR (r : Fin (b + 1)) :
    shiftPos (n := k + b + 1) k (by omega) r = upR k r := Fin.ext (Nat.add_comm _ _)

lemma posn_std {n K : ℕ} (P : Fin n → ℕ → ℝ × ℝ) (σ h0 hl hf) (p : Fin n) {j : ℕ} (hj : j ≤ K) :
    (mkStd (K := K) (fun p j => P p j) σ h0 hl hf).posn p j = P p j := by
  show P p (min j K) = _
  rw [min_eq_left hj]

lemma xn_std {n K : ℕ} (P : Fin n → Fin (K + 1) → ℝ × ℝ) (σ h0 hl hf) {j : ℕ} (hj : j ≤ K) :
    (mkStd P σ h0 hl hf).xn j = j := by
  show ((min j K : ℕ) : ℝ) = j
  rw [min_eq_left hj]

/-- **The joint braid is `w₁` followed by `w₂` along the strand at position `k`.** -/
theorem juxt_jointBraid : Juxt (jointBraid w₁ w₂) (padBraid w₁ (2 * w₁.length + 1) (by omega))
    (padBraid w₂ (2 * w₂.length + 1) (by omega)) (endPerm (wordL b w₁)) := by
  -- the positions during the first word
  have A : ∀ p, ∀ j ≤ 2 * w₁.length + 1, (jointBraid w₁ w₂).posn p j = wordPos (wordL b w₁) p j := by
    intro p j hj
    erw [jointBraid, posn_std (fun p j => wordPos (splitWord w₁ w₂) p (jointIdx w₁ j)) _ _ _ _ _ (by omega)]
    have hl : (wordL b w₁).length = w₁.length := shiftWord_length w₁
    have e : ∀ i ≤ 2 * w₁.length, wordPos (splitWord w₁ w₂) p i = wordPos (wordL b w₁) p i :=
      fun i hi => by
        have := wordPos_append_le (wordL b w₁) (wordR k w₂) [] p (j := i) (by omega)
        rwa [List.append_nil] at this
    rw [jointIdx]
    split_ifs with h
    · exact e j h
    · rw [e _ (by omega), wordPos_ge _ _ (by omega), wordPos_ge _ _ (by omega)]
  -- the positions during the second word
  have C : ∀ p, ∀ j ≤ 2 * w₂.length + 1, (jointBraid w₁ w₂).posn p (2 * w₁.length + 1 + j) =
      wordPos (wordR k w₂) (endPerm (wordL b w₁) p) j := by
    intro p j hj
    rw [jointBraid, posn_std (fun p j => wordPos (splitWord w₁ w₂) p (jointIdx w₁ j)) _ _ _ _ _ (by omega)]
    have hl : (wordL b w₁).length = w₁.length := shiftWord_length w₁
    have e : jointIdx w₁ (2 * w₁.length + 1 + j) =
        2 * (wordL b w₁).length + 2 * ([] : BraidWord (k + b + 1)).length + j := by
      rw [jointIdx, if_neg (by omega), hl]; simp
    rw [e]
    simpa [endPerm, prefixPerm, splitWord] using wordPos_suffix (wordL b w₁) [] (wordR k w₂) p j
  have o₁ : ∀ p : Fin (k + b + 1), k < p.val → OffBlock (k + 1) 0 p := fun p hp => Or.inr hp
  have o₂ : ∀ p : Fin (k + b + 1), p.val < k → OffBlock (b + 1) k p := fun p hp => Or.inl hp
  constructor
  · intro j hj
    rw [jointBraid, padBraid, xn_std _ _ _ _ _ (by omega), xn_std _ _ _ _ _ hj]
  · intro j hj
    rw [jointBraid, padBraid, padBraid, xn_std _ _ _ _ _ (by omega), xn_std _ _ _ _ _ le_rfl,
      xn_std _ _ _ _ _ hj]
    push_cast; ring
  · intro p
    exact endPerm_shift w₁ p
  · intro p hp
    exact endPerm_off w₁ (o₁ p hp)
  · intro p j hj
    rw [A _ j hj, padBraid, posn_std (wordPos _) _ _ _ _ _ hj, ← shiftPos_upL, wordPos_shift]
    simp
  · intro p hp j hj
    rw [A _ j hj, wordPos_shift_off w₁ (o₁ p hp)]
  · intro p r hr j hj
    have : endPerm (wordL b w₁) p = shiftPos k (by omega) r := by
      rw [shiftPos_upR]; exact Fin.ext hr
    rw [C _ j hj, this, wordPos_shift, padBraid, posn_std (wordPos _) _ _ _ _ _ hj]
  · intro p hp j hj
    rw [C _ j hj, wordPos_shift_off w₂ (o₂ _ hp)]
  · intro p j hj
    rw [padBraid, posn_std (wordPos _) _ _ _ _ _ hj]
    simpa using neg_le_wordPos w₁ p j

/-- **A plane splits the closure of `w₁ w₂` into the closures of `w₁` and `w₂`**, and the edges
that close the two sides correspond to the closing arcs of the last strand of `w₁` and of the first
strand of `w₂`. -/
theorem exists_splitAlong_splitWord :
    ∃ (L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)) (p q : Fin 3 → ℝ),
      DeltaEquiv (closureLink (splitWord w₁ w₂)) L ∧ SplitAlong p q L L₁ L₂ ∧
      DeltaEquiv (closureLink w₁) L₁ ∧ DeltaEquiv (closureLink w₂) L₂ ∧
      HostEquiv ((padBraid w₁ (2 * w₁.length + 1) (by omega)).genClosure (padBraid_distinct _ _ _))
        ((padBraid w₁ (2 * w₁.length + 1) (by omega)).closeS (Fin.last k))
        ((padBraid w₁ (2 * w₁.length + 1) (by omega)).closeT (Fin.last k)) L₁ q p ∧
      HostEquiv ((padBraid w₂ (2 * w₂.length + 1) (by omega)).genClosure (padBraid_distinct _ _ _))
        ((padBraid w₂ (2 * w₂.length + 1) (by omega)).closeS 0)
        ((padBraid w₂ (2 * w₂.length + 1) (by omega)).closeT 0) L₂ p q := by
  obtain ⟨L, L₁, L₂, p, q, e, hs, e₁, e₂, H₁, H₂⟩ :=
    (juxt_jointBraid w₁ w₂).exists_splitAlong (by omega) (by omega) (jointBraid_distinct w₁ w₂)
      (padBraid_distinct _ _ _) (padBraid_distinct _ _ _)
  exact ⟨L, L₁, L₂, p, q, Relation.EqvGen.trans _ _ _ (deltaEquiv_jointBraid w₁ w₂) e, hs,
    Relation.EqvGen.trans _ _ _ (deltaEquiv_padBraid w₁ _ _) e₁,
    Relation.EqvGen.trans _ _ _ (deltaEquiv_padBraid w₂ _ _) e₂, H₁, H₂⟩

/-- **A braid word split along one shared strand closes to a connected sum**: the closure of
`w₁ w₂`, with `w₁` on the positions `0, …, k` and `w₂` on the positions `k, …, k + b`, is a
connected sum of the closures of `w₁` and `w₂`. -/
theorem isConnectedSum_closureLink :
    IsConnectedSum (closureLink (splitWord w₁ w₂)) (closureLink w₁) (closureLink w₂) := by
  obtain ⟨L, L₁, L₂, p, q, e, hs, e₁, e₂, -, -⟩ := exists_splitAlong_splitWord w₁ w₂
  exact ⟨L, L₁, L₂, e, e₁, e₂, hs.planeSplit⟩

/-- **The closure of a braid word is a connected sum of itself and the closure of the trivial braid
on one strand.** -/
theorem isConnectedSum_closureLink_one :
    IsConnectedSum (closureLink w₁) (closureLink w₁) (closureLink ([] : BraidWord 1)) := by
  have h := isConnectedSum_closureLink w₁ ([] : BraidWord (0 + 1))
  have e : splitWord w₁ ([] : BraidWord (0 + 1)) = w₁ := by
    show w₁.map _ ++ [] = w₁
    rw [List.append_nil]
    exact List.map_id w₁
  rwa [e] at h

end GeomBraid

end QOU.MathlibExt.PL
