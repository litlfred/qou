import MathlibExt.PBWCrystal.SaitoADE

/-!
# Saito's theorem in types `B`, `C`, `F`

The forms of the Cartan matrices `B_n`, `C_n` and `F_4` are positive definite (`posDef_typeB`, `posDef_typeC`, `posDef_typeF`), so `saito`
applies to them: `saito_typeB`, `saito_typeC`, `saito_typeF`. So do the transition maps `lemma_2_16_two`, `lemma_2_16_three` and
`lemma_2_17_four`, and `saito_nonvacuous`.

*Idea.* In both types `B` and `C` the form is, up to a positive factor and a change of the last variable, the form of a chain plus the square of the
last variable `v` (`tail_zero`), and a chain of `m` vertices that hangs at `v` contributes at least `−m/(m+1) v²` (`arm_ge`). The form of `F_4`
is a sum of squares.

-- Ref: Humphreys, *Reflection groups and Coxeter groups*, §2.4–2.7; Saito 1994
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open Weyl Finset

section Forms

variable (x : ℕ → ℤ)

/-- One more vertex, joined to the vertex `p` only, with any lengths. -/
theorem add_vertex (a : ℕ → ℕ → ℤ) (n p : ℕ) {d e : ℤ} (hp : p < n) (h2 : a n n = d) (h1 : a p n = -e) (h1' : a n p = -e)
    (h0 : ∀ i < n, i ≠ p → a i n = 0 ∧ a n i = 0) :
    ∑ i ∈ range (n + 1), x i * ∑ j ∈ range (n + 1), a i j * x j
      = ∑ i ∈ range n, x i * ∑ j ∈ range n, a i j * x j + d * x n ^ 2 - 2 * e * x p * x n := by
  have e1 : ∑ i ∈ range n, x i * (a i n * x n) = -(e * x p * x n) := by
    rw [sum_eq_single_of_mem p (mem_range.2 hp)]
    · rw [h1]; ring
    · intro i hi hip; rw [(h0 i (mem_range.1 hi) hip).1]; ring
  have e2 : ∑ j ∈ range n, a n j * x j = -(e * x p) := by
    rw [sum_eq_single_of_mem p (mem_range.2 hp)]
    · rw [h1']; ring
    · intro i hi hip; rw [(h0 i (mem_range.1 hi) hip).2]; ring
  rw [sum_range_succ]
  simp only [sum_range_succ (fun j => a _ j * x j), mul_add, sum_add_distrib, e1, e2, h2]
  ring

/-- The form of a chain of `m + 1` vertices of the same length `d`. -/
theorem chain_eq (a : ℕ → ℕ → ℤ) (d : ℤ) (m : ℕ) (h2 : ∀ i ≤ m, a i i = 2 * d) (h1 : ∀ i < m, a i (i + 1) = -d ∧ a (i + 1) i = -d)
    (h0 : ∀ i j, j ≤ m → i + 1 < j → a i j = 0 ∧ a j i = 0) :
    ∑ i ∈ range (m + 1), x i * ∑ j ∈ range (m + 1), a i j * x j = d * (arm x m + 2 * x m ^ 2) := by
  induction m with
  | zero => simp [arm, h2 0 le_rfl]; ring
  | succ m ih =>
    rw [add_vertex x a (m + 1) m (by omega) (h2 _ le_rfl) (h1 m (by omega)).1 (h1 m (by omega)).2
      (fun i hi hip => h0 i (m + 1) le_rfl (by omega)), ih (fun i hi => h2 i (by omega)) (fun i hi => h1 i (by omega))
      (fun i j hj hij => h0 i j (by omega) hij), arm]
    ring

/-- A chain that hangs at `v`, plus `v²`, is positive definite. -/
theorem tail_zero (m : ℕ) (v : ℤ) (h : arm x m + 2 * x m ^ 2 - 2 * x m * v + v ^ 2 ≤ 0) : v = 0 ∧ ∀ i ≤ m, x i = 0 := by
  have h1 := step_ge (v := v) (Int.natCast_nonneg m) (arm_ge x m)
  have h2 : v ^ 2 ≤ 0 := by nlinarith [Int.natCast_nonneg m]
  have h3 : v = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h2 (sq_nonneg v))
  subst h3
  have h4 := zero_of (Int.natCast_nonneg m) (arm_ge x m) (by linarith)
  refine ⟨rfl, fun i hi => ?_⟩
  rcases Nat.lt_or_eq_of_le hi with h5 | rfl
  · exact arm_zero x m h4 (by rw [h4] at h; linarith) i h5
  · exact h4

end Forms

section Types

/-- Type `B_n` is positive definite. -/
theorem posDef_typeB (n : ℕ) : PosDef (typeB n) := by
  match n with
  | 0 => exact fun v hv => absurd (Subsingleton.elim v 0) hv
  | 1 =>
    intro v hv
    have h : v 0 ≠ 0 := fun h => hv (funext fun i => by rw [Subsingleton.elim i 0]; exact h)
    have h1 : 0 < v 0 ^ 2 := by positivity
    simp [form_apply, op_apply, typeB, ofGraph]
    nlinarith
  | m + 2 =>
    let a : ℕ → ℕ → ℤ := fun i j => if i = j then (if i + 1 < m + 2 then 4 else 2) else if i + 1 = j ∨ j + 1 = i then -2 else 0
    refine posDef_of a (fun i j => ?_) fun x _ hv => ?_
    · simp only [typeB, ofGraph, a, chain, Fin.ext_iff]
      split_ifs <;> omega
    rw [add_vertex x a (m + 1) m (d := 2) (e := 2) (by omega), chain_eq x a 2 m] at hv
    · obtain ⟨h1, h2⟩ := tail_zero x m (x (m + 1)) (by linarith)
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h3 | rfl
      · exact h2 i (by omega)
      · exact h1
    · intro i hi; simp only [a]; rw [if_pos trivial, if_pos (by omega)]; norm_num
    · intro i hi
      constructor
      · simp only [a]; rw [if_neg (by omega), if_pos (Or.inl trivial)]
      · simp only [a]; rw [if_neg (by omega), if_pos (Or.inr trivial)]
    · intro i j _ hij
      constructor
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
    · simp [a]
    · simp [a]
    · simp [a]
    · intro i hi hip
      constructor
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]

/-- Type `C_n` is positive definite. -/
theorem posDef_typeC (n : ℕ) : PosDef (typeC n) := by
  match n with
  | 0 => exact fun v hv => absurd (Subsingleton.elim v 0) hv
  | 1 =>
    intro v hv
    have h : v 0 ≠ 0 := fun h => hv (funext fun i => by rw [Subsingleton.elim i 0]; exact h)
    have h1 : 0 < v 0 ^ 2 := by positivity
    simp [form_apply, op_apply, typeC, ofGraph]
    nlinarith
  | m + 2 =>
    let a : ℕ → ℕ → ℤ := fun i j => if i = j then (if i + 1 = m + 2 then 4 else 2) else
      if i + 1 = j ∨ j + 1 = i then (if i + 1 = m + 2 ∨ j + 1 = m + 2 then -2 else -1) else 0
    refine posDef_of a (fun i j => ?_) fun x _ hv => ?_
    · simp only [typeC, ofGraph, a, chain, Fin.ext_iff]
      split_ifs <;> omega
    rw [add_vertex x a (m + 1) m (d := 4) (e := 2) (by omega), chain_eq x a 1 m] at hv
    · obtain ⟨h1, h2⟩ := tail_zero x m (2 * x (m + 1)) (by linarith)
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h3 | rfl
      · exact h2 i (by omega)
      · omega
    · intro i hi; simp only [a]; rw [if_pos trivial, if_neg (by omega)]; norm_num
    · intro i hi
      constructor
      · simp only [a]; rw [if_neg (by omega), if_pos (Or.inl trivial), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_pos (Or.inr trivial), if_neg (by omega)]
    · intro i j _ hij
      constructor
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
    · simp [a]
    · simp [a]
    · simp [a]
    · intro i hi hip
      constructor
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]

/-- Type `F_4` is positive definite. -/
theorem posDef_typeF : PosDef typeF := by
  intro v hv
  have h : v ⬝[typeF] v = 4 * v 0 ^ 2 + 4 * v 1 ^ 2 + 2 * v 2 ^ 2 + 2 * v 3 ^ 2 - 4 * v 0 * v 1 - 4 * v 1 * v 2 - 2 * v 2 * v 3 := by
    simp [form_apply, op_apply, Fin.sum_univ_four, typeF, ofGraph, chain]
    ring
  by_contra h1
  rw [h] at h1
  have s0 := sq_nonneg (2 * v 0 - v 1)
  have s1 := sq_nonneg (3 * v 1 - 2 * v 2)
  have s2 := sq_nonneg (2 * v 2 - 3 * v 3)
  have h3 : v 3 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith) (sq_nonneg (v 3)))
  rw [h3] at h1 s2
  have h2 : v 2 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith) (sq_nonneg (v 2)))
  rw [h2] at h1 s1
  have h4 : v 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith) (sq_nonneg (v 1)))
  rw [h4] at h1
  have h5 : v 0 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith) (sq_nonneg (v 0)))
  exact hv (funext fun i => by fin_cases i <;> assumption)

variable {K : Type*} [CommRing K] [Nontrivial K] {q : Kˣ} {S : Subring K} (hS : AtZero S q)
include hS

/-- **Saito's theorem in type `B_n`.** -/
theorem saito_typeB (n : ℕ) {r : Fin n → K} (G : Good (typeB n) q r) (k : ∀ i, KashiwaraOps (typeB n) q i) {w : List (Fin n)}
    (hw : Long (typeB n) w) : IsPBWCrystal (laced_typeB n) G S k w := saito (posDef_typeB n) hS k hw

/-- **Saito's theorem in type `C_n`.** -/
theorem saito_typeC (n : ℕ) {r : Fin n → K} (G : Good (typeC n) q r) (k : ∀ i, KashiwaraOps (typeC n) q i) {w : List (Fin n)}
    (hw : Long (typeC n) w) : IsPBWCrystal (laced_typeC n) G S k w := saito (posDef_typeC n) hS k hw

/-- **Saito's theorem in type `F_4`.** -/
theorem saito_typeF {r : Fin 4 → K} (G : Good typeF q r) (k : ∀ i, KashiwaraOps typeF q i) {w : List (Fin 4)}
    (hw : Long typeF w) : IsPBWCrystal laced_typeF G S k w := saito posDef_typeF hS k hw

end Types

end QuantumWeight.PBWCrystal.Lusztig
