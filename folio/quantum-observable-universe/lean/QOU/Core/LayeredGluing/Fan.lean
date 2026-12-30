import QOU.Core.LayeredGluing.Shapes

/-!
# Ptolemy's relations for the words `RⁿL`

The word `RⁿL` has the letters `true` (`R`) in the layers `0, …, n - 1` and `false` (`L`) in the layer `n`. The slope `a` stays in the layers of the
letter `R`, so the other edges are the edges of a fan around it. With the label `1` for `a`, the labels of the fan are a sequence with
`y i * y (i + 2) = 1 + y (i + 1) ^ 2`. It closes up along the word if `y 0 = y (n + 2) = 1` and `y 1 = y (n + 1)` (`fan`). The shape parameters
of the layer `i` are given by `-y (i + 1) ^ 2`.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

variable {R : Type*} [CommRing R]

/-- The word `RⁿL`: the letter `R` is `true`. -/
def fanWord (n : ℕ) (i : Fin (n + 1)) : Bool := decide (i ≠ Fin.last n)

/-- **The labels of the fan** for the word `RⁿL`. -/
def fan {n : ℕ} (y : ℕ → Rˣ) (h0 : y 0 = 1) (h1 : y (n + 1) = y 1) (h2 : y (n + 2) = 1)
    (h : ∀ i, i ≤ n → (y i * y (i + 2) : R) = 1 + y (i + 1) ^ 2) : Ptolemy (finRotate (n + 1)) (fanWord n) R where
  a _ := 1
  b i := y (i + 1)
  d i := y i
  e i := y (i + 2)
  a_next i := by
    refine Fin.lastCases ?_ (fun i => ?_) i
    · simp [fanWord, h2]
    · simp [fanWord, Fin.castSucc_ne_last]
  b_next i := by
    refine Fin.lastCases ?_ (fun i => ?_) i
    · simp [fanWord, h1]
    · rw [finRotate_of_lt (by simp)]; simp [fanWord, Fin.castSucc_ne_last]
  d_next i := by
    refine Fin.lastCases ?_ (fun i => ?_) i
    · simp [fanWord, h0]
    · rw [finRotate_of_lt (by simp)]; simp [fanWord, Fin.castSucc_ne_last]
  ptolemy i := by rw [h i (Nat.lt_succ_iff.1 i.2), Units.val_one, one_pow]

theorem fan_shape {n : ℕ} {y : ℕ → Rˣ} {h0 : y 0 = 1} {h1 : y (n + 1) = y 1} {h2 : y (n + 2) = 1}
    {h : ∀ i, i ≤ n → (y i * y (i + 2) : R) = 1 + y (i + 1) ^ 2} (i : Fin (n + 1)) (c : Fin 2) :
    (fan y h0 h1 h2 h).shape (cell i c, 0) = -y (i + 1) ^ 2 := by
  simp only [Labels.shape, cell, Equiv.symm_apply_apply]
  simp [fan]

/-- The layers of a word are connected. -/
theorem finRotate_connected (n : ℕ) (i j : Fin (n + 1)) : Relation.ReflTransGen (fun a b => finRotate (n + 1) a = b) i j := by
  have up : ∀ k (hk : k < n + 1), Relation.ReflTransGen (fun a b => finRotate (n + 1) a = b) 0 ⟨k, hk⟩ := by
    intro k
    induction k with
    | zero => intro _; exact .refl
    | succ k ih => intro hk; exact .tail (ih (by omega)) (finRotate_of_lt (by omega))
  have down : ∀ i : Fin (n + 1), Relation.ReflTransGen (fun a b => finRotate (n + 1) a = b) i 0 := by
    intro i
    induction i using Fin.reverseInduction with
    | last => exact .single finRotate_last
    | cast i ih => exact .head (finRotate_of_lt (by simp)) (by simpa [Fin.succ] using ih)
  exact (down i).trans (up j.1 j.2)

end QOU.Core.LayeredGluing
