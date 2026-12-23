import MathlibExt.PBWCrystal.Saito

/-!
# Saito's theorem in types `A`, `D`, `E`

The forms of the Cartan matrices `A_n`, `D_n` (`n ≥ 4`), `E_6`, `E_7`, `E_8` are positive definite (`finADE_typeA`, `finADE_typeD`,
`finADE_typeE`), so `saito` applies to them: `saito_typeA`, `saito_typeD`, `saito_typeE`, and so do the transition
maps of Lemma 2.16 (`lemma_2_16_two`, `lemma_2_16_three` in `Saito`). `saito_nonvacuous` says that the objects in the
statement exist.

*Idea.* An arm of `m` vertices that hangs at a vertex with value `y` contributes at least `−m/(m+1) y²` (`arm_ge`, `out_ge`). For a tree with
one branch vertex and arms of `b`, `c` and `1` vertices the form is at least `(1/(b+1) + 1/(c+1) − 1/2) y²`. The coefficient is
positive for `c = 1` (type `D`) and for `b = 2`, `c ≤ 4` (type `E`).

-- Ref: Humphreys, *Reflection groups and Coxeter groups*, §2.4–2.7; Saito 1994
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open Weyl

/-! ### Arms -/

section Arms

variable (x : ℕ → ℤ)

/-- The arm `x₀, …, x_{m−1}` that hangs at `x_m`: `2∑ x_i² − 2∑ x_i x_{i+1}`. -/
def arm : ℕ → ℤ
  | 0 => 0
  | m + 1 => arm m + 2 * x m ^ 2 - 2 * x m * x (m + 1)

/-- The arm `x_{b+1}, …, x_{b+c}` that hangs at `x_b`. -/
def out : ℕ → ℕ → ℤ
  | 0, _ => 0
  | c + 1, b => 2 * x (b + 1) ^ 2 - 2 * x b * x (b + 1) + out c (b + 1)

theorem step_ge {m a u v : ℤ} (hm : 0 ≤ m) (h : -(m * u ^ 2) ≤ (m + 1) * a) :
    -((m + 1) * v ^ 2) ≤ (m + 1 + 1) * (a + 2 * u ^ 2 - 2 * u * v) := by
  have h1 : 0 ≤ (m + 1) * ((m + 1 + 1) * (a + 2 * u ^ 2 - 2 * u * v) + (m + 1) * v ^ 2) := by
    nlinarith [sq_nonneg ((m + 2) * u - (m + 1) * v), mul_nonneg (by omega : 0 ≤ m + 2) (sub_nonneg.2 h)]
  have h2 := nonneg_of_mul_nonneg_right h1 (by omega)
  linarith

theorem arm_ge (m : ℕ) : -((m : ℤ) * x m ^ 2) ≤ (m + 1) * arm x m := by
  induction m with
  | zero => simp [arm]
  | succ m ih => push_cast; exact step_ge (Int.natCast_nonneg m) ih

theorem out_ge (c b : ℕ) : -((c : ℤ) * x b ^ 2) ≤ (c + 1) * out x c b := by
  induction c generalizing b with
  | zero => simp [out]
  | succ c ih =>
    have := step_ge (v := x b) (Int.natCast_nonneg c) (ih (b + 1))
    push_cast; rw [out]
    linarith

theorem zero_of {m a u : ℤ} (hm : 0 ≤ m) (h : -(m * u ^ 2) ≤ (m + 1) * a) (h0 : a + 2 * u ^ 2 ≤ 0) : u = 0 := by
  have h1 : (m + 2) * u ^ 2 ≤ 0 := by nlinarith
  have h2 : u ^ 2 ≤ 0 := by nlinarith [sq_nonneg u, mul_nonneg hm (sq_nonneg u)]
  exact pow_eq_zero_iff (two_ne_zero) |>.1 (le_antisymm h2 (sq_nonneg u))

theorem arm_zero (m : ℕ) (h : x m = 0) (h0 : arm x m ≤ 0) : ∀ i < m, x i = 0 := by
  induction m with
  | zero => intro i hi; omega
  | succ m ih =>
    rw [arm, h] at h0
    have h1 := zero_of (Int.natCast_nonneg m) (arm_ge x m) (by linarith)
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h2 | rfl
    · exact ih h1 (by rw [h1] at h0; linarith) i h2
    · exact h1

theorem out_zero (c b : ℕ) (h : x b = 0) (h0 : out x c b ≤ 0) : ∀ i, b < i → i ≤ b + c → x i = 0 := by
  induction c generalizing b with
  | zero => intro i _ _; omega
  | succ c ih =>
    rw [out, h] at h0
    have h1 := zero_of (Int.natCast_nonneg c) (out_ge x c (b + 1)) (by linarith)
    intro i hi hi'
    rcases eq_or_lt_of_le (Nat.succ_le_of_lt hi) with h2 | h2
    · rw [← h2]; exact h1
    · exact ih (b + 1) h1 (by rw [h1] at h0; linarith) i h2 (by omega)

theorem out_succ (c b : ℕ) : out x (c + 1) b = out x c b + 2 * x (b + c + 1) ^ 2 - 2 * x (b + c) * x (b + c + 1) := by
  induction c generalizing b with
  | zero => simp [out]
  | succ c ih =>
    rw [out, ih, out, show b + 1 + c + 1 = b + (c + 1) + 1 by omega, show b + 1 + c = b + (c + 1) by omega]; ring

/-- A chain is two arms at the vertex `b`. -/
theorem arm_split (b c : ℕ) : arm x (b + c + 1) = arm x b + 2 * x b ^ 2 + out x c b - 2 * x (b + c) * x (b + c + 1) := by
  induction c with
  | zero => simp [arm, out]
  | succ c ih => rw [show b + (c + 1) + 1 = (b + c + 1) + 1 by omega, arm, ih, out_succ, show b + (c + 1) = b + c + 1 by omega]; ring

end Arms

/-! ### The forms -/

section Forms

open Finset

variable (x : ℕ → ℤ)

/-- One more vertex, joined to the vertex `p` only. -/
theorem add_leaf (a : ℕ → ℕ → ℤ) (n p : ℕ) (hp : p < n) (h2 : a n n = 2) (h1 : a p n = -1) (h1' : a n p = -1)
    (h0 : ∀ i < n, i ≠ p → a i n = 0 ∧ a n i = 0) :
    ∑ i ∈ range (n + 1), x i * ∑ j ∈ range (n + 1), a i j * x j
      = ∑ i ∈ range n, x i * ∑ j ∈ range n, a i j * x j + 2 * x n ^ 2 - 2 * x p * x n := by
  have e1 : ∑ i ∈ range n, x i * (a i n * x n) = -(x p * x n) := by
    rw [sum_eq_single_of_mem p (mem_range.2 hp)]
    · rw [h1]; ring
    · intro i hi hip; rw [(h0 i (mem_range.1 hi) hip).1]; ring
  have e2 : ∑ j ∈ range n, a n j * x j = -x p := by
    rw [sum_eq_single_of_mem p (mem_range.2 hp)]
    · rw [h1']; ring
    · intro i hi hip; rw [(h0 i (mem_range.1 hi) hip).2]; ring
  rw [sum_range_succ]
  simp only [sum_range_succ (fun j => a _ j * x j), mul_add, sum_add_distrib, e1, e2, h2]
  ring

/-- The form of a chain. -/
theorem chain_form (a : ℕ → ℕ → ℤ) (n : ℕ) (h2 : ∀ i < n, a i i = 2) (h1 : ∀ i, i + 1 < n → a i (i + 1) = -1 ∧ a (i + 1) i = -1)
    (h0 : ∀ i j, i < n → j < n → i + 1 < j → a i j = 0 ∧ a j i = 0) (hx : x n = 0) :
    ∑ i ∈ range n, x i * ∑ j ∈ range n, a i j * x j = arm x n := by
  have key : ∀ m, m + 1 ≤ n → ∑ i ∈ range (m + 1), x i * ∑ j ∈ range (m + 1), a i j * x j = arm x (m + 1) + 2 * x m * x (m + 1) := by
    intro m
    induction m with
    | zero => intro h; simp [arm, h2 0 (by omega)]; ring
    | succ m ih =>
      intro h
      rw [add_leaf x a (m + 1) m (by omega) (h2 _ (by omega)) (h1 m (by omega)).1 (h1 m (by omega)).2
        (fun i hi hip => h0 i (m + 1) (by omega) (by omega) (by omega)), ih (by omega),
        show arm x (m + 1 + 1) = arm x (m + 1) + 2 * x (m + 1) ^ 2 - 2 * x (m + 1) * x (m + 1 + 1) from rfl]
      ring
  cases n with
  | zero => simp [arm]
  | succ n => rw [key n le_rfl, hx]; ring

/-- The form on `Fin n`, as a sum over natural numbers. -/
theorem form_eq {n : ℕ} (a : ℕ → ℕ → ℤ) (v : Fin n → ℤ) (hv : ∀ i : Fin n, x i = v i) :
    form (fun i j : Fin n => a i j) v v = ∑ i ∈ range n, x i * ∑ j ∈ range n, a i j * x j := by
  rw [form_apply, ← Fin.sum_univ_eq_sum_range (fun i => x i * ∑ j ∈ range n, a i j * x j)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Fin.sum_univ_eq_sum_range (fun j => a i j * x j), hv]
  congr 1
  exact Finset.sum_congr rfl fun j _ => by rw [hv]

/-- A chain is positive definite. -/
theorem chain_pos (n : ℕ) (hx : x n = 0) (h : arm x n ≤ 0) : ∀ i < n, x i = 0 := arm_zero x n hx h

/-- A tree with arms of `b`, `c` and `1` vertices is positive definite when `1/(b+1) + 1/(c+1) > 1/2`. -/
theorem branch_pos (b c : ℕ) (z : ℤ) (hbc : (b + 1) * (c + 1) < 2 * (b + c + 2)) (hx : x (b + c + 1) = 0)
    (h : arm x (b + c + 1) + 2 * z ^ 2 - 2 * x b * z ≤ 0) : z = 0 ∧ ∀ i < b + c + 1, x i = 0 := by
  rw [arm_split, hx, mul_zero, sub_zero] at h
  have h1 := arm_ge x b
  have h2 := out_ge x c b
  have hb : (0 : ℤ) < b + 1 := by positivity
  have hc : (0 : ℤ) < c + 1 := by positivity
  have hbc' : ((b : ℤ) + 1) * (c + 1) + 1 ≤ 2 * (b + c + 2) := by exact_mod_cast hbc
  have h3 : ((2 : ℤ) * (b + c + 2) - (b + 1) * (c + 1)) * x b ^ 2 + (b + 1) * (c + 1) * (2 * z - x b) ^ 2 ≤ 0 := by
    have p1 := mul_le_mul_of_nonneg_left h1 hc.le
    have p2 := mul_le_mul_of_nonneg_left h2 hb.le
    have p3 := mul_le_mul_of_nonneg_left h (mul_pos hb hc).le
    linarith
  have h4 : x b ^ 2 ≤ 0 := by
    have p1 : 0 ≤ ((2 : ℤ) * (b + c + 2) - (b + 1) * (c + 1) - 1) * x b ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
    have p2 : 0 ≤ ((b : ℤ) + 1) * (c + 1) * (2 * z - x b) ^ 2 := mul_nonneg (mul_pos hb hc).le (sq_nonneg _)
    linarith
  have h5 : x b = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h4 (sq_nonneg _))
  rw [h5] at h h1 h2
  have h6 : 0 ≤ arm x b := by nlinarith
  have h7 : 0 ≤ out x c b := by nlinarith
  have h8 : z = 0 := pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by nlinarith) (sq_nonneg z))
  subst h8
  refine ⟨rfl, fun i hi => ?_⟩
  rcases lt_trichotomy i b with h9 | rfl | h9
  · exact arm_zero x b h5 (by linarith) i h9
  · exact h5
  · exact out_zero x c b h5 (by linarith) i h9 (by omega)

end Forms

/-! ### The types -/

section Types

/-- A simply laced graph gives a simply laced matrix, and only the form has to be checked. -/
theorem finADE_of {n : ℕ} {adj : Fin n → Fin n → Prop} [DecidableRel adj] {hadj : ∀ i j, adj i j → adj j i}
    (h : ∀ v : Fin n → ℤ, form (mat (ofGraph adj (fun _ => False) hadj)) v v ≤ 0 → v = 0) :
    FinADE (mat (ofGraph adj (fun _ => False) hadj)) where
  diag i := (ofGraph adj (fun _ => False) hadj).diag i
  symm i j := by
    have := (ofGraph adj (fun _ => False) hadj).symm i j
    simpa [ofGraph] using this
  off i j hij := by
    have h1 : mat (ofGraph adj (fun _ => False) hadj) i j = if adj i j then -1 else 0 := by
      simp only [mat, ofGraph, if_neg hij, if_false, false_and]
    rw [h1]
    by_cases h2 : adj i j
    · exact .inr (if_pos h2)
    · exact .inl (if_neg h2)
  pos v hv := by
    by_contra h1
    exact hv (h v (not_lt.1 h1))

/-- An extension by zero to the natural numbers. -/
def extend {n : ℕ} (v : Fin n → ℤ) (i : ℕ) : ℤ := if h : i < n then v ⟨i, h⟩ else 0

/-- Type `A_n` is positive definite. -/
theorem finADE_typeA (n : ℕ) : FinADE (mat (typeA n)) := by
  refine finADE_of fun v hv => ?_
  let a : ℕ → ℕ → ℤ := fun i j => if i = j then 2 else if i + 1 = j ∨ j + 1 = i then -1 else 0
  have h1 : mat (ofGraph (chain n) (fun _ => False) (by unfold chain; omega)) = fun i j : Fin n => a i j := by
    ext i j
    simp [ofGraph, a, chain, Fin.ext_iff]
  have hx : ∀ i : Fin n, extend v i = v i := fun i => by simp [extend]
  have h2 : arm (extend v) n ≤ 0 := by
    rw [h1, form_eq (extend v) a v hx, chain_form (extend v) a n] at hv
    · exact hv
    · intro i _; simp [a]
    · intro i _; simp [a]
    · intro i j _ _ hij
      constructor
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
    · simp [extend]
  funext i
  rw [← hx]; exact chain_pos (extend v) n (by simp [extend]) h2 i i.2

/-- A chain of `b + c + 1` vertices with one more vertex at the vertex `b` is positive definite if `1/(b+1) + 1/(c+1) > 1/2`. -/
theorem finADE_branch (b c : ℕ) (hbc : (b + 1) * (c + 1) < 2 * (b + c + 2)) :
    FinADE (mat (ofGraph (branch (b + c + 1 + 1) b) (fun _ => False) (by unfold branch; omega))) := by
  refine finADE_of fun v hv => ?_
  let N := b + c + 1
  let a : ℕ → ℕ → ℤ := fun i j => if i = j then 2 else if (i + 1 = j ∧ j + 1 < N + 1) ∨ (j + 1 = i ∧ i + 1 < N + 1) ∨
    (i = b ∧ j + 1 = N + 1 ∧ i ≠ j) ∨ (j = b ∧ i + 1 = N + 1 ∧ i ≠ j) then -1 else 0
  have h1 : mat (ofGraph (branch (b + c + 1 + 1) b) (fun _ => False) (by unfold branch; omega))
      = fun i j : Fin (N + 1) => a i j := by
    ext i j
    simp only [ofGraph, a, branch, Fin.ext_iff, N, if_false, false_and]
  have hx : ∀ i : Fin (N + 1), extend v i = v i := fun i => dif_pos i.2
  have hN : N = b + c + 1 := rfl
  -- the chain without the last vertex
  let y : ℕ → ℤ := fun i => if i < N then extend v i else 0
  have hy : ∀ i < N, y i = extend v i := fun i hi => if_pos hi
  have hyN : y N = 0 := if_neg (lt_irrefl N)
  have h2 : arm y N + 2 * extend v N ^ 2 - 2 * y b * extend v N ≤ 0 := by
    have h3 := form_eq (extend v) a v hx
    rw [add_leaf (extend v) a N b (by omega)] at h3
    · have h4 : ∑ i ∈ Finset.range N, extend v i * ∑ j ∈ Finset.range N, a i j * extend v j
          = ∑ i ∈ Finset.range N, y i * ∑ j ∈ Finset.range N, a i j * y j :=
        Finset.sum_congr rfl fun i hi => by
          rw [hy i (Finset.mem_range.1 hi)]
          congr 1
          exact Finset.sum_congr rfl fun j hj => by rw [hy j (Finset.mem_range.1 hj)]
      rw [h4, chain_form y a N, ← hy b (by omega)] at h3
      · rw [← h3, ← h1]; exact hv
      · intro i _; simp [a]
      · intro i hi
        constructor
        · simp only [a]; rw [if_neg (by omega), if_pos (Or.inl ⟨trivial, by omega⟩)]
        · simp only [a]; rw [if_neg (by omega), if_pos (Or.inr (Or.inl ⟨trivial, by omega⟩))]
      · intro i j _ _ hij
        constructor
        · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
        · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · exact hyN
    · simp [a]
    · simp only [a]; rw [if_neg (by omega), if_pos (Or.inr (Or.inr (Or.inl ⟨trivial, trivial, by omega⟩)))]
    · simp only [a]; rw [if_neg (by omega), if_pos (Or.inr (Or.inr (Or.inr ⟨trivial, trivial, by omega⟩)))]
    · intro i hi hib
      constructor
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
      · simp only [a]; rw [if_neg (by omega), if_neg (by omega)]
  obtain ⟨h5, h6⟩ := branch_pos y b c (extend v N) hbc hyN h2
  funext i
  rw [← hx]
  rcases Nat.lt_succ_iff_lt_or_eq.1 i.2 with h7 | h7
  · rw [← hy i h7]; exact h6 i h7
  · rw [h7]; exact h5

/-- Type `D_n` is positive definite. -/
theorem finADE_typeD (n : ℕ) (hn : 4 ≤ n) : FinADE (mat (typeD n)) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h : 4 + m = (m + 1) + 1 + 1 + 1 := by omega
  rw [h]
  exact finADE_branch (m + 1) 1 (by omega)

/-- Types `E_6`, `E_7`, `E_8` are positive definite. -/
theorem finADE_typeE (n : ℕ) (hn : 6 ≤ n) (hn' : n ≤ 8) : FinADE (mat (typeE n)) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  have h : 6 + m = 2 + (m + 2) + 1 + 1 := by omega
  rw [h]
  exact finADE_branch 2 (m + 2) (by omega)

variable {K : Type*} [CommRing K] [Nontrivial K] {q : Kˣ} {S : Subring K} (hS : AtZero S q)
include hS

omit [Nontrivial K] in
/-- The objects in Saito's theorem exist: the scalars `r_i`, Kashiwara's operators, and a reduced word of the longest element. -/
theorem saito_nonvacuous {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} (H : FinADE (mat C)) :
    (∃ r : I → K, Good C q r) ∧ (∀ i, Nonempty (KashiwaraOps C q i)) ∧ ∃ w, Long (mat C) w :=
  ⟨exists_good hS, fun i => ⟨kashiwaraOps H.simply i (isUnit_qInt (hS.pow (C.d_pos i)))⟩, by simpa using H.exists_long red_nil⟩

/-- **Saito's theorem in type `A_n`.** -/
theorem saito_typeA (n : ℕ) {r : Fin n → K} (G : Good (typeA n) q r) (k : ∀ i, KashiwaraOps (typeA n) q i) {w : List (Fin n)}
    (hw : Long (mat (typeA n)) w) : IsPBWCrystal (laced_typeA n) G S k w := saito (finADE_typeA n) hS k hw

/-- **Saito's theorem in type `D_n`.** -/
theorem saito_typeD (n : ℕ) (hn : 4 ≤ n) {r : Fin n → K} (G : Good (typeD n) q r) (k : ∀ i, KashiwaraOps (typeD n) q i)
    {w : List (Fin n)} (hw : Long (mat (typeD n)) w) : IsPBWCrystal (laced_typeD n hn) G S k w := saito (finADE_typeD n hn) hS k hw

/-- **Saito's theorem in types `E_6`, `E_7`, `E_8`.** -/
theorem saito_typeE (n : ℕ) (hn : 6 ≤ n) (hn' : n ≤ 8) {r : Fin n → K} (G : Good (typeE n) q r) (k : ∀ i, KashiwaraOps (typeE n) q i)
    {w : List (Fin n)} (hw : Long (mat (typeE n)) w) : IsPBWCrystal (laced_typeE n hn) G S k w :=
  saito (finADE_typeE n hn hn') hS k hw

end Types

end QuantumWeight.PBWCrystal.Lusztig
