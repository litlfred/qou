/-
  Chain transfer for the N-particle photon-pair chain.

  Particle `i` carries the window word `V i` (strands 3i..3i+2) and bond `i`
  carries `B i` (joining particles `i` and `i+1`).  The standard chain word
  writes all windows first and then all bonds.  Because a window only fails to
  commute with the bonds that touch it, the same word is an ORDERED product of
  local steps `V 0 · (V 1 · B 0) · (V 2 · B 1) · …` — the discrete
  path-ordered product along the chain.  `chainTransfer` is the matching
  ordered product of per-step transfer matrices.

  Ref: [leitner2026] thread "Try polytope methods for three particles", PR #10243.
-/
import Mathlib.Algebra.Group.Commute.Defs
import Mathlib.Data.Matrix.Mul

namespace QOU.Confinement.ChainTransfer

section Word

variable {M : Type*} [Monoid M]

/-- Product of the first `n` window words, `V 0 * V 1 * … * V (n-1)`. -/
def windowProd (V : ℕ → M) : ℕ → M
  | 0 => 1
  | n + 1 => windowProd V n * V n

/-- Product of the first `n` bond words, `B 0 * B 1 * … * B (n-1)`. -/
def bondProd (B : ℕ → M) : ℕ → M
  | 0 => 1
  | n + 1 => bondProd B n * B n

/-- The standard chain word on `n + 1` particles: all windows, then all bonds. -/
def chainWord (V B : ℕ → M) (n : ℕ) : M :=
  windowProd V (n + 1) * bondProd B n

/-- The ordered chain word: `V 0 · (V 1 · B 0) · … · (V n · B (n-1))`. -/
def orderedChain (V B : ℕ → M) : ℕ → M
  | 0 => V 0
  | n + 1 => orderedChain V B n * (V (n + 1) * B n)

/-- A window commutes with every bond product made only of bonds that do not touch it. -/
theorem commute_bondProd (V B : ℕ → M)
    (hBV : ∀ i j, i + 2 ≤ j → Commute (B i) (V j)) {j : ℕ} :
    ∀ m, m + 1 ≤ j → Commute (V j) (bondProd B m)
  | 0, _ => Commute.one_right _
  | m + 1, h => by
      have ih := commute_bondProd V B hBV (j := j) m (by omega)
      have hb : Commute (B m) (V j) := hBV m j (by omega)
      show Commute (V j) (bondProd B m * B m)
      exact ih.mul_right hb.symm

/-- **Chain reordering.** If bond `i` commutes with every window `j ≥ i + 2`
(the windows it does not touch), the standard chain word equals the ordered
chain word.  No commutation among windows is needed. -/
theorem chainWord_eq_orderedChain (V B : ℕ → M)
    (hBV : ∀ i j, i + 2 ≤ j → Commute (B i) (V j)) :
    ∀ n, chainWord V B n = orderedChain V B n
  | 0 => by simp [chainWord, windowProd, bondProd, orderedChain]
  | n + 1 => by
      have ih := chainWord_eq_orderedChain V B hBV n
      have hc : Commute (V (n + 1)) (bondProd B n) :=
        commute_bondProd V B hBV n (by omega)
      simp only [chainWord, windowProd, bondProd, orderedChain] at ih ⊢
      rw [← ih]
      calc windowProd V n * V n * V (n + 1) * (bondProd B n * B n)
          = windowProd V n * V n * (V (n + 1) * bondProd B n) * B n := by
            simp only [mul_assoc]
        _ = windowProd V n * V n * (bondProd B n * V (n + 1)) * B n := by rw [hc.eq]
        _ = windowProd V n * V n * bondProd B n * (V (n + 1) * B n) := by
            simp only [mul_assoc]

end Word

section Transfer

variable {R : Type*} [CommRing R] {k : ℕ}

/-- Ordered product of per-step transfer matrices `T 0 * T 1 * … * T (n-1)`. -/
def chainTransfer (T : ℕ → Matrix (Fin k) (Fin k) R) : ℕ → Matrix (Fin k) (Fin k) R
  | 0 => 1
  | n + 1 => chainTransfer T n * T n

/-- **Cut rule.** The transfer over `m + n` steps is the transfer over the first `m`
steps times the transfer over the remaining `n` (shifted) steps.  This is the
statement that the chain contracts one cut at a time. -/
theorem chainTransfer_add (T : ℕ → Matrix (Fin k) (Fin k) R) (m : ℕ) :
    ∀ n, chainTransfer T (m + n) = chainTransfer T m * chainTransfer (fun i => T (m + i)) n
  | 0 => by simp [chainTransfer]
  | n + 1 => by
      have ih := chainTransfer_add T m n
      show chainTransfer T (m + n) * T (m + n) = _
      rw [ih]
      simp [chainTransfer, Matrix.mul_assoc]

end Transfer

end QOU.Confinement.ChainTransfer
