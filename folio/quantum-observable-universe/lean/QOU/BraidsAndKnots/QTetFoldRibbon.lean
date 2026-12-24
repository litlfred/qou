import QOU.BraidsAndKnots.TaitGraphTower
import QOU.BraidsAndKnots.QTetrahedronChirality

/-!
# The q-tetrahedron fold chain and the ribbon it traces

Issue #11066, PR #11067 (owner, 2026-12-03: two q-tetrahedra meet as a mirror pair, one fold starts
the ribbon, follow it up and down the tower with deterministic hinge choices). Pure combinatorics;
no physical claim. Preregistration: `docs/audits/2026-12-03-qtet-fold-ribbon-preregistration.md`.

**Rule Q (the deterministic hinge choice).** Fold `t` glues the q-tetrahedron `T_{t+1}` to `T_t`
on the face opposite `T_t`'s oldest vertex (vertices `t, t+1, t+2, t+3`; drop `t`), by a rotation
(an even relabelling of `Fin 4`).

1. **Orientations alternate** (`fold_orientation`). By `Chirality.rotation_glue_mirror`, a rotation
   glue makes the neighbour the mirror tetrahedron, so `ε_t = (−1)^t`: the chain is the mirror pair
   of two q-tetrahedra, iterated.
2. **The shared faces are a ribbon** (`shared_inter_succ`, `shared_inter_two`, `hinge_injective`,
   `hinge_side`). The shared face of fold `t` is `F_t = {t+1, t+2, t+3}`. Consecutive shared faces
   meet in the hinge edge `h_t = {t+2, t+3}`; faces two apart meet in one vertex only. So the
   shared faces form a triangle strip whose interior edges are exactly the hinges (`m` facets,
   `m − 1` hinges, as in `GluedSphere`/`KnotModels.patch_interior_edges` with no interior vertex),
   and hinge `t` leans to side `t mod 2` of the strip.
3. **Readout (a chosen dictionary, not derived).** Hinge `t` reads as the letter
   `σ_{t mod 2}^{ε_t}` (`ruleQ`, `ruleQ_letter`): the side gives the slot, the orientation gives
   the sign. So `k` folds give `σ₀ σ₁⁻¹ σ₀ σ₁⁻¹ ⋯`. In the tower, `σ₀ ∈ H_2 ⊂ H_3` and each
   `σ₁⁻¹` is a level-3 letter; the first two folds are one Markov stabilisation
   (`ruleQ_two_is_stabilisation`, so by `TaitGraphTower.taitEdges_stabilise` they add one pendant
   edge). The two-letter unit `σ₀σ₁⁻¹` is the chiral vertex of the photon (`def:photon`).
4. **What the ribbon traces.**
   * `k = 4`: the figure-eight knot, determinant 5 (`ruleQ_four`, `TaitGraphTower.fig8_det`).
   * `k = 6`: the Borromean rings `(σ₀σ₁⁻¹)³`, determinant 16, three components
     (`ruleQ_six_det`, `ruleQ_six_perm`).
   * every even `k`: the word is amphichiral, `mirror w = rotate (flip w) 1`
     (`ruleQ_amphichiral`), where `flip` exchanges `σ₀` and `σ₁` (conjugation by the half twist)
     and rotation is conjugation. The mirror pair therefore traces only amphichiral closures.
   * strands: the closure permutation of `ruleQ (2m)` is `c^m` for a 3-cycle `c`
     (`ruleQ_even_perm`), so the closure is a knot unless `3 ∣ m`, when it has three components.

The probe `computations/knots/qtet_fold_ribbon_probe.py` checks `k = 1..12` against an independent
route (`|Δ(−1)|` from the reduced Burau matrix): determinants `1, 1, 2, 5, 8, 16, 24, 45, 66, 121,
176, 320`, every Goeritz sign equal (an alternating diagram), and the core of `ruleQ (2m)` the
wheel `W_m`. The identification of the closures as named links is standard (cited).
-/

namespace QOU.BraidsAndKnots.QTetFoldRibbon

open QOU.BraidsAndKnots.TaitGraphTower QOU.QTetrahedron.Chirality Equiv Matrix

/-! ## 1. Orientations alternate along the fold chain -/

/-- **The fold chain alternates orientation.** If every fold glues by a rotation and the glued faces
carry opposite orientations (the cancellation condition of an oriented complex), then the
orientation of the `t`-th q-tetrahedron is `(−1)^t`. -/
theorem fold_orientation (f : ℕ → Perm (Fin 4)) (hf : ∀ t, Perm.sign (f t) = 1) (v : ℕ → Fin 4)
    (ε : ℕ → ℤ) (h0 : ε 0 = 1)
    (hglue : ∀ t, induced (ε t) (v t) * orderSign (f t ((v t).succAbove 0))
      (f t ((v t).succAbove 1)) (f t ((v t).succAbove 2)) = -induced (ε (t + 1)) (f t (v t))) :
    ∀ t, ε t = (-1) ^ t := by
  intro t
  induction t with
  | zero => simpa using h0
  | succ t ih =>
    have hpm : ε t = 1 ∨ ε t = -1 := by rw [ih]; exact neg_one_pow_eq_or ℤ t
    rw [(rotation_glue_mirror (f t) (hf t) (v t) (ε t) (ε (t + 1)) hpm).1 (hglue t), ih,
      pow_succ]
    ring

/-! ## 2. The shared faces form a ribbon -/

/-- The face shared by fold `t`: `T_t = {t, t+1, t+2, t+3}` minus its oldest vertex. -/
def shared (t : ℕ) : Finset ℕ := {t + 1, t + 2, t + 3}

/-- The hinge of fold `t`: the edge shared by consecutive shared faces. -/
def hinge (t : ℕ) : Finset ℕ := {t + 2, t + 3}

theorem shared_inter_succ (t : ℕ) : shared t ∩ shared (t + 1) = hinge t := by
  ext x; simp [shared, hinge]

theorem shared_inter_two (t : ℕ) : shared t ∩ shared (t + 2) = {t + 3} := by
  ext x; simp [shared]

theorem shared_inter_far (t s : ℕ) (h : t + 3 ≤ s) : shared t ∩ shared s = ∅ := by
  ext x; simp [shared]; omega

theorem hinge_card (t : ℕ) : (hinge t).card = 2 := by
  simp [hinge]

theorem hinge_injective : Function.Injective hinge := by
  intro t s h
  have : t + 2 ∈ hinge s := h ▸ (by simp [hinge])
  have h2 : s + 2 ∈ hinge t := h.symm ▸ (by simp [hinge])
  simp [hinge] at this h2; omega

/-- The side of the strip: the hinge `{t+2, t+3}` runs from the even boundary path to the odd one
when `t` is even, and back when `t` is odd. -/
theorem hinge_side (t : ℕ) : (t + 2) % 2 = t % 2 := by omega

/-! ## 3. The readout -/

/-- Rule Q: `k` folds read out as `σ₀ σ₁⁻¹ σ₀ σ₁⁻¹ ⋯` (hinge `t` ↦ `σ_{t mod 2}^{(−1)^t}`). -/
def ruleQ (k : ℕ) : Word := (List.range k).map fun t => (t % 2, (-1 : ℤ) ^ t)

theorem ruleQ_length (k : ℕ) : (ruleQ k).length = k := by simp [ruleQ]

/-- Letter `t` has the strip side as its slot and the fold orientation as its sign. -/
theorem ruleQ_letter (k t : ℕ) (ht : t < k) (f : ℕ → Perm (Fin 4)) (hf : ∀ t, Perm.sign (f t) = 1)
    (v : ℕ → Fin 4) (ε : ℕ → ℤ) (h0 : ε 0 = 1)
    (hglue : ∀ t, induced (ε t) (v t) * orderSign (f t ((v t).succAbove 0))
      (f t ((v t).succAbove 1)) (f t ((v t).succAbove 2)) = -induced (ε (t + 1)) (f t (v t))) :
    (ruleQ k)[t]'(by simpa [ruleQ_length] using ht) = (t % 2, ε t) := by
  simp [ruleQ, fold_orientation f hf v ε h0 hglue t]

theorem ruleQ_two_is_stabilisation : ruleQ 2 = [((0 : ℕ), (1 : ℤ))] ++ [((2 - 1 : ℕ), (-1 : ℤ))] := by
  decide

theorem ruleQ_four : ruleQ 4 = [(0, 1), (1, -1), (0, 1), (1, -1)] := by decide

theorem ruleQ_four_det : (redMat (taitEdges (ruleQ 4)) ![(3, 0), (1, 0), (1, 1)]).det = 5 := by
  rw [ruleQ_four]; exact fig8_det

theorem ruleQ_six_edges :
    taitEdges (ruleQ 6) = [((1, 0), (1, 1), 1), ((1, 1), (3, 0), 1), ((1, 1), (1, 2), 1),
      ((1, 2), (3, 0), 1), ((1, 2), (1, 0), 1), ((1, 0), (3, 0), 1)] := by
  decide

/-- **The Borromean rings.** The Tait graph of `(σ₀σ₁⁻¹)³` is `K₄` with all signs `+1` (the wheel
`W₃`); grounded at the hub it has determinant 16. -/
theorem ruleQ_six_det :
    (redMat (taitEdges (ruleQ 6)) ![(3, 0), (1, 0), (1, 1), (1, 2)]).det = 16 := by
  rw [ruleQ_six_edges]
  have : redMat [((1, 0), (1, 1), 1), ((1, 1), (3, 0), 1), ((1, 1), (1, 2), 1),
      ((1, 2), (3, 0), 1), ((1, 2), (1, 0), 1), ((1, 0), (3, 0), 1)]
      ![(3, 0), (1, 0), (1, 1), (1, 2)] = !![3, -1, -1; -1, 3, -1; -1, -1, 3] := by
    ext i j; fin_cases i <;> fin_cases j <;> decide
  rw [this]; simp [det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

/-! ## 4. Amphichirality -/

/-- Mirror image: invert every crossing. -/
def mirror (w : Word) : Word := w.map fun l => (l.1, -l.2)

/-- Exchange `σ₀` and `σ₁` in `B₃` (conjugation by the half twist `Δ`). -/
def flip (w : Word) : Word := w.map fun l => (1 - l.1, l.2)

/-- **Every even fold chain traces an amphichiral word.** The mirror of `ruleQ (2m)` is the flip
of `ruleQ (2m)` rotated by one letter, i.e. conjugate to it in `B₃`. -/
theorem ruleQ_amphichiral (m : ℕ) : mirror (ruleQ (2 * m)) = (flip (ruleQ (2 * m))).rotate 1 := by
  apply List.ext_getElem
  · simp [mirror, flip, ruleQ]
  intro i h1 h2
  have hm : i < 2 * m := by simpa [mirror, ruleQ] using h1
  rw [List.getElem_rotate]
  simp only [mirror, flip, ruleQ, List.getElem_map, List.getElem_range, List.length_map,
    List.length_range]
  have hpos : 0 < 2 * m := by omega
  rcases Nat.lt_or_ge (i + 1) (2 * m) with h | h
  · rw [Nat.mod_eq_of_lt h, pow_succ]
    refine Prod.ext ?_ ?_
    · simp only; omega
    · simp only; ring
  · have hi : i + 1 = 2 * m := by omega
    rw [hi, Nat.mod_self]
    have hodd : i % 2 = 1 := by omega
    refine Prod.ext ?_ ?_
    · simp only; omega
    · simp only [pow_zero]
      rw [← Nat.mod_add_div i 2, hodd, pow_add, pow_mul]; simp

/-! ## 5. Strands of the closure -/

/-- The closure permutation of a word in `B₃`: each letter swaps its two strands. -/
def perm3 (w : Word) : Perm (Fin 3) :=
  w.foldl (fun p l => p * swap (⟨l.1 % 3, Nat.mod_lt _ (by norm_num)⟩ : Fin 3)
    ⟨(l.1 + 1) % 3, Nat.mod_lt _ (by norm_num)⟩) 1

/-- The closure permutation of one unit `σ₀σ₁⁻¹`: a 3-cycle. -/
def unitPerm : Perm (Fin 3) := swap 0 1 * swap 1 2

lemma foldl_swap_mul (u : Word) (p : Perm (Fin 3)) :
    u.foldl (fun p l => p * swap (⟨l.1 % 3, Nat.mod_lt _ (by norm_num)⟩ : Fin 3)
      ⟨(l.1 + 1) % 3, Nat.mod_lt _ (by norm_num)⟩) p =
    p * u.foldl (fun p l => p * swap (⟨l.1 % 3, Nat.mod_lt _ (by norm_num)⟩ : Fin 3)
      ⟨(l.1 + 1) % 3, Nat.mod_lt _ (by norm_num)⟩) 1 := by
  induction u generalizing p with
  | nil => simp
  | cons a u ih =>
    simp only [List.foldl_cons]
    rw [ih, ih (1 * _), one_mul, mul_assoc]

lemma perm3_append (w u : Word) : perm3 (w ++ u) = perm3 w * perm3 u := by
  unfold perm3
  rw [List.foldl_append, foldl_swap_mul]

theorem ruleQ_add_two (m : ℕ) : ruleQ (2 * (m + 1)) = ruleQ (2 * m) ++ ruleQ 2 := by
  have h : 2 * (m + 1) = 2 * m + 1 + 1 := by ring
  rw [h]
  simp only [ruleQ, List.range_succ, List.map_append, List.map_cons, List.map_nil,
    List.append_assoc]
  congr 1
  have e0 : (2 * m) % 2 = 0 := by omega
  have e1 : (2 * m + 1) % 2 = 1 := by omega
  simp [e0, e1, pow_succ, pow_mul]

theorem ruleQ_even_perm (m : ℕ) : perm3 (ruleQ (2 * m)) = unitPerm ^ m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [ruleQ_add_two, perm3_append, ih, pow_succ]
    congr 1

theorem unitPerm_cube : unitPerm ^ 3 = 1 := by decide

theorem unitPerm_fixedFree : ∀ i : Fin 3, unitPerm i ≠ i ∧ (unitPerm ^ 2) i ≠ i := by decide

/-- `ruleQ 6` closes every strand on itself: three components (the Borromean rings). -/
theorem ruleQ_six_perm : perm3 (ruleQ 6) = 1 := by
  rw [show 6 = 2 * 3 from rfl, ruleQ_even_perm, unitPerm_cube]

/-! ## 6. The folding word -/

/-- One fold: the strip side its hinge leans to, and the orientation (`±1`) of the q-tetrahedron
it adds. -/
structure FoldStep where
  side : ℕ
  orient : ℤ
  deriving DecidableEq, Repr

/-- **A folding word**: the sequence of folds, the recipe that the readout turns into a braid
word and hence a closed link. -/
abbrev FoldingWord := List FoldStep

/-- The readout of a folding word (the chosen dictionary of §3). -/
def FoldingWord.readout (fw : FoldingWord) : Word := fw.map fun s => (s.side, s.orient)

/-- The folding word of rule Q with `k` folds. -/
def ruleQFold (k : ℕ) : FoldingWord := (List.range k).map fun t => ⟨t % 2, (-1 : ℤ) ^ t⟩

theorem ruleQFold_readout (k : ℕ) : (ruleQFold k).readout = ruleQ k := by
  simp [FoldingWord.readout, ruleQFold, ruleQ]

/-- The folding word of the figure-eight knot. -/
def figureEightFold : FoldingWord := ruleQFold 4

/-- The folding word of the Borromean rings. -/
def borromeanFold : FoldingWord := ruleQFold 6

theorem figureEightFold_det :
    (redMat (taitEdges figureEightFold.readout) ![(3, 0), (1, 0), (1, 1)]).det = 5 := by
  rw [figureEightFold, ruleQFold_readout]; exact ruleQ_four_det

theorem borromeanFold_det :
    (redMat (taitEdges borromeanFold.readout) ![(3, 0), (1, 0), (1, 1), (1, 2)]).det = 16 := by
  rw [borromeanFold, ruleQFold_readout]; exact ruleQ_six_det

theorem borromeanFold_perm : perm3 borromeanFold.readout = 1 := by
  rw [borromeanFold, ruleQFold_readout]; exact ruleQ_six_perm

end QOU.BraidsAndKnots.QTetFoldRibbon
