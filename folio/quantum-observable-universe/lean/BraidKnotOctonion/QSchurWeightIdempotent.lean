/-
Copyright (c) 2026 QOU contributors.
-/
import BraidKnotOctonion.QSchurUpperBound

/-!
# Cartan binomials and weight idempotents on tensor space, over any commutative ring

Lusztig's integral form of `U_q(gl_d)` contains, besides the divided powers, the Cartan
binomials `[K_j; 0, t]`. On the basis vector `e_a` of `V^{⊗n}`, `V = R^d`, the Cartan element
`K_j` acts by `q^{c_j(a)}`, where `c_j(a)` is the number of letters `j` in the word `a`, and
`[K_j; 0, t]` acts by the Gaussian binomial `[c_j(a), t]_q` (Du 1995, (3.4.a)). We define that
diagonal operator directly (`binomOp`), over any commutative ring with `q · qi = 1` and with
no division: the Gaussian binomial is given by its q-Pascal recursion (`qbin`).

## Main results

* `strandBraid_commute_binomOp` — the Cartan binomials commute with every Jimbo braiding.
* `weightIdem_eq` — for a composition `μ` of `n` (`Σ_j μ_j = n`), the product
  `1_μ = ∏_j [K_j; 0, μ_j]` is the projector onto the weight space of `μ`: it is diagonal with
  entry `1` on words of content `μ` and `0` elsewhere. So the weight idempotents lie in the
  integral form, over every ring (Du 1995, proof of Thm 3.4).

-- Ref: J. Du, *A note on quantized Weyl reciprocity at roots of unity*, Algebra Colloq. 2
-- (1995) 363–372, §2.1 and (3.4.a) (library/du-1995-algebra-colloq-2-363).
-/

namespace QOU.SchurWeyl.QSchurWeightIdempotent

open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QSchurUpperBound Matrix Finset

variable {R : Type*} [CommRing R] {d m : ℕ}

/-! ### Diagonals that are invariant under place permutations commute with `T_a` -/

/-- A nonzero entry of `T_a` relates a word to itself or to its swap at `a`. -/
theorem eq_or_eq_swapAt_of_strandBraid_ne_zero (q qi : R) (a : Fin m)
    {c b : Fin (m + 1) → Fin d} (h : strandBraid (d := d) q qi a c b ≠ 0) :
    c = b ∨ c = swapAt a b := by
  rw [strandBraid_apply, rCheckN_apply] at h
  by_cases hag : ∀ k, k ≠ a.castSucc → k ≠ a.succ → c k = b k
  · rw [if_pos hag] at h
    by_cases h1 : (c a.castSucc, c a.succ) = (b a.castSucc, b a.succ)
    · simp only [Prod.ext_iff] at h1
      exact Or.inl ((eq_iff_of_agree a c b).1 ⟨hag, h1.1, h1.2⟩)
    · rw [if_neg h1] at h
      by_cases h4 : (c a.castSucc, c a.succ) = (b a.succ, b a.castSucc)
      · simp only [Prod.ext_iff] at h4
        exact Or.inr ((eq_swapAt_iff a c b).1 ⟨hag, h4.1, h4.2⟩)
      · rw [if_neg h4] at h; exact absurd rfl h
  · rw [if_neg hag] at h; exact absurd rfl h

/-- A diagonal whose entries are invariant under every swap commutes with every `T_a`. -/
theorem strandBraid_commute_diagonal (q qi : R) (a : Fin m) (g : (Fin (m + 1) → Fin d) → R)
    (hg : ∀ b, g (swapAt a b) = g b) :
    strandBraid q qi a * Matrix.diagonal g = Matrix.diagonal g * strandBraid q qi a := by
  ext c b
  rw [mul_diagonal, diagonal_mul]
  by_cases h : strandBraid (d := d) q qi a c b = 0
  · rw [h, zero_mul, mul_zero]
  · rcases eq_or_eq_swapAt_of_strandBraid_ne_zero q qi a h with e | e
    · rw [e, mul_comm]
    · rw [e, hg, mul_comm]

/-! ### Letter counts -/

/-- The number of letters `j` in the word `a`. -/
def wcount {N : ℕ} (a : Fin N → Fin d) (j : Fin d) : ℕ := (univ.filter fun k => a k = j).card

theorem wcount_swapAt (a : Fin m) (b : Fin (m + 1) → Fin d) (j : Fin d) :
    wcount (swapAt a b) j = wcount b j := by
  unfold wcount swapAt
  rw [← Finset.card_map (Equiv.swap a.castSucc a.succ).toEmbedding]
  congr 1
  ext k
  simp only [mem_map_equiv, mem_filter, mem_univ, true_and, Function.comp,
    Equiv.symm_swap, Equiv.swap_apply_self]

theorem sum_wcount {N : ℕ} (a : Fin N → Fin d) : ∑ j, wcount a j = N := by
  unfold wcount
  rw [← Finset.card_eq_sum_card_fiberwise (f := a) (fun k _ => mem_univ (a k))]
  simp

/-! ### Gaussian binomials by the q-Pascal recursion -/

/-- The balanced Gaussian binomial `[c, t]` over a ring, by the recursion
`[c+1, t+1] = q^{t+1} [c, t+1] + qi^{c−t} [c, t]`. -/
def qbin (q qi : R) : ℕ → ℕ → R
  | _, 0 => 1
  | 0, _ + 1 => 0
  | c + 1, t + 1 => q ^ (t + 1) * qbin q qi c (t + 1) + qi ^ (c - t) * qbin q qi c t

theorem qbin_eq_zero_of_lt (q qi : R) : ∀ {c t : ℕ}, c < t → qbin q qi c t = 0
  | 0, _ + 1, _ => rfl
  | c + 1, t + 1, h => by
      rw [qbin, qbin_eq_zero_of_lt q qi (by omega : c < t + 1),
        qbin_eq_zero_of_lt q qi (by omega : c < t)]
      ring

theorem qbin_self (q qi : R) : ∀ c : ℕ, qbin q qi c c = 1
  | 0 => rfl
  | c + 1 => by
      rw [qbin, qbin_eq_zero_of_lt q qi (Nat.lt_succ_self c), qbin_self q qi c, Nat.sub_self]
      ring

/-! ### Cartan binomials and weight idempotents -/

/-- The Cartan binomial `[K_j; 0, t]` on `V^{⊗N}`: diagonal, `e_a ↦ [c_j(a), t] e_a`. -/
def binomOp {N : ℕ} (q qi : R) (j : Fin d) (t : ℕ) : Matrix (Fin N → Fin d) (Fin N → Fin d) R :=
  Matrix.diagonal fun a => qbin q qi (wcount a j) t

/-- **The Cartan binomials commute with every Jimbo braiding.** -/
theorem strandBraid_commute_binomOp (q qi : R) (a : Fin m) (j : Fin d) (t : ℕ) :
    strandBraid q qi a * binomOp q qi j t = binomOp q qi j t * strandBraid q qi a :=
  strandBraid_commute_diagonal q qi a _ fun b => by rw [wcount_swapAt]

/-- `1_μ = ∏_j [K_j; 0, μ_j]`, the product taken over the letters in order. -/
def weightIdem {N : ℕ} (q qi : R) (μ : Fin d → ℕ) : Matrix (Fin N → Fin d) (Fin N → Fin d) R :=
  ((List.finRange d).map fun j => binomOp q qi j (μ j)).prod

theorem list_prod_diagonal {ι : Type*} [DecidableEq ι] [Fintype ι] (l : List ((ι → R))) :
    (l.map Matrix.diagonal).prod = Matrix.diagonal fun a => (l.map fun g => g a).prod := by
  induction l with
  | nil => simp
  | cons g l ih => simp [ih, diagonal_mul_diagonal]

theorem weightIdem_eq_diagonal {N : ℕ} (q qi : R) (μ : Fin d → ℕ) :
    (weightIdem (N := N) q qi μ) = Matrix.diagonal fun a => ∏ j, qbin q qi (wcount a j) (μ j) := by
  have h := list_prod_diagonal (R := R)
    ((List.finRange d).map fun j (a : Fin N → Fin d) => qbin q qi (wcount a j) (μ j))
  simp only [List.map_map] at h
  unfold weightIdem binomOp
  rw [show (fun j => Matrix.diagonal fun a : Fin N → Fin d => qbin q qi (wcount a j) (μ j))
      = Matrix.diagonal ∘ fun j (a : Fin N → Fin d) => qbin q qi (wcount a j) (μ j) from rfl, h]
  congr 1

/-- **The weight idempotent.** For a composition `μ` of `N`, `1_μ` is the projector onto the
words of content `μ`. -/
theorem weightIdem_eq {N : ℕ} (q qi : R) (μ : Fin d → ℕ) (hμ : ∑ j, μ j = N) :
    (weightIdem (N := N) q qi μ)
      = Matrix.diagonal fun a => if (∀ j, wcount a j = μ j) then 1 else 0 := by
  rw [weightIdem_eq_diagonal]
  congr 1
  funext a
  split_ifs with h
  · simp [h, qbin_self]
  · -- some letter count falls short of `μ`, since both sum to `N`
    have : ∃ j, wcount a j < μ j := by
      by_contra hc
      push_neg at hc
      apply h
      have hs : ∑ j, wcount a j = ∑ j, μ j := by rw [sum_wcount, hμ]
      exact fun j => (Finset.sum_eq_sum_iff_of_le (fun j _ => hc j)).1 hs.symm j (mem_univ j)
        |>.symm
    obtain ⟨j, hj⟩ := this
    exact prod_eq_zero (mem_univ j) (qbin_eq_zero_of_lt q qi hj)

/-- **The weight idempotents commute with every Jimbo braiding.** -/
theorem strandBraid_commute_weightIdem (q qi : R) (a : Fin m) (μ : Fin d → ℕ) :
    strandBraid q qi a * weightIdem q qi μ = weightIdem q qi μ * strandBraid q qi a := by
  rw [weightIdem_eq_diagonal]
  exact strandBraid_commute_diagonal q qi a _ fun b => by simp [wcount_swapAt]

end QOU.SchurWeyl.QSchurWeightIdempotent
