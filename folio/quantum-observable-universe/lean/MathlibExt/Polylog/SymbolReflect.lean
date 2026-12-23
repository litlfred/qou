/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Polylog.GoncharovSymbol
import Mathlib.Data.List.InsertIdx
import Mathlib.Data.List.GetD
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Zify

/-!
# Symbols by formal words, checked by computation

A symbol identity modulo products comes down to an identity between formal combinations of
words, once every letter is written as an integral combination of a few base letters. This file
makes that reduction a theorem, so that the remaining identity is checked by evaluation:

* `FLin` and `FSym` are formal combinations of base letters and of words in them, and `evalL`,
  `evalS` send them to letters and symbols, given the base letters `b : ℕ → Letters R`.
* `fmul` is concatenation of words, and `evalS_fmul` says it is the product of symbols.
* `gsymF` is Goncharov's recursion on positions, with a table `T i j` of formal letters for the
  differences of the points; `gsym_eq_evalS` says it computes `gsym` when the table is right.
* `certF` expands a list of shuffles; `evalS_certF_mem` says its value lies in the span of
  products.
* `zcheck` tests a formal combination for zero by one integer: with `X = 2 ^ k` larger than
  twice the sum of the absolute values of the coefficients, the combination is zero exactly when
  `Σ c X^(code w)` is, because the codes of words of one length are distinct.
  `evalS_eq_zero_of_zcheck` says a combination that passes the test evaluates to `0`.

Every function here is structurally recursive, so `decide` evaluates it in the kernel, and the
sums are taken pairwise (`treeSum`) to keep the evaluation shallow.
-/

set_option autoImplicit false

namespace MathlibExt.Polylog.Symbol

open TensorProduct

/-! ## Formal combinations -/

/-- A formal combination of base letters: `(coefficient, index)`. -/
abbrev FLin := List (ℤ × ℕ)

/-- A formal combination of words in base letters: `(coefficient, word)`. -/
abbrev FSym := List (ℤ × List ℕ)

/-- Concatenation of words, extended bilinearly. -/
def fmul (P Q : FSym) : FSym := P.flatMap fun p => Q.map fun q => (p.1 * q.1, p.2 ++ q.2)

/-- A formal letter as a combination of words of length one. -/
def ofLin (L : FLin) : FSym := L.map fun t => (t.1, [t.2])

/-- Scaling by an integer. -/
def fsmul (c : ℤ) (P : FSym) : FSym := P.map fun t => (c * t.1, t.2)

section Eval

variable {R : Type*} [CommRing R]

/-- The letter of a formal combination of base letters. -/
noncomputable def evalL (b : ℕ → Letters R) (L : FLin) : Letters R :=
  (L.map fun t => t.1 • b t.2).sum

/-- The symbol of a word of base letters. -/
noncomputable def evalW (b : ℕ → Letters R) (w : List ℕ) : Sym R :=
  (w.map fun i => TensorAlgebra.ι ℚ (b i)).prod

/-- The symbol of a formal combination of words. -/
noncomputable def evalS (b : ℕ → Letters R) (P : FSym) : Sym R :=
  (P.map fun t => t.1 • evalW b t.2).sum

variable (b : ℕ → Letters R)

@[simp] theorem evalS_nil : evalS b [] = 0 := rfl

theorem evalS_cons (t : ℤ × List ℕ) (P : FSym) :
    evalS b (t :: P) = t.1 • evalW b t.2 + evalS b P := by
  simp [evalS]

theorem evalS_append (P Q : FSym) : evalS b (P ++ Q) = evalS b P + evalS b Q := by
  simp [evalS]

theorem evalW_append (u v : List ℕ) : evalW b (u ++ v) = evalW b u * evalW b v := by
  simp [evalW]

theorem evalS_fsmul (c : ℤ) (P : FSym) : evalS b (fsmul c P) = c • evalS b P := by
  induction P with
  | nil => simp [fsmul]
  | cons t P ih =>
    simp only [fsmul, List.map_cons] at ih ⊢
    rw [evalS_cons, evalS_cons, ih, smul_add, mul_smul]

theorem evalS_map_mul (p : ℤ × List ℕ) (Q : FSym) :
    evalS b (Q.map fun q => (p.1 * q.1, p.2 ++ q.2)) = (p.1 • evalW b p.2) * evalS b Q := by
  induction Q with
  | nil => simp
  | cons q Q ih =>
    rw [List.map_cons, evalS_cons, ih, evalS_cons, mul_add, evalW_append, mul_smul,
      smul_mul_smul_comm, mul_smul]

theorem evalS_fmul (P Q : FSym) : evalS b (fmul P Q) = evalS b P * evalS b Q := by
  induction P with
  | nil => simp [fmul]
  | cons p P ih =>
    simp only [fmul, List.flatMap_cons] at ih ⊢
    rw [evalS_append, ih, evalS_map_mul, evalS_cons, add_mul]

theorem evalS_ofLin (L : FLin) : evalS b (ofLin L) = TensorAlgebra.ι ℚ (evalL b L) := by
  induction L with
  | nil => simp [ofLin, evalL]
  | cons t L ih =>
    simp only [ofLin, List.map_cons] at ih ⊢
    rw [evalS_cons, ih]
    simp [evalW, evalL]

end Eval

/-! ## Shuffles, with fuel -/

/-- All shuffles of two words, with fuel `n`, structurally recursive. -/
def shF : ℕ → List ℕ → List ℕ → List (List ℕ)
  | 0, _, _ => []
  | _ + 1, [], w => [w]
  | _ + 1, a :: u, [] => [a :: u]
  | n + 1, a :: u, b :: w => (shF n u (b :: w)).map (a :: ·) ++ (shF n (a :: u) w).map (b :: ·)

theorem shF_map {α : Type*} (f : ℕ → α) :
    ∀ (n : ℕ) (u w : List ℕ), u.length + w.length < n →
      shuffles (u.map f) (w.map f) = (shF n u w).map (List.map f)
  | 0, _, _, h => absurd h (Nat.not_lt_zero _)
  | n + 1, [], w, _ => by simp [shuffles, shF]
  | n + 1, a :: u, [], _ => by simp [shuffles, shF]
  | n + 1, a :: u, b :: w, h => by
    simp only [List.length_cons] at h
    simp only [List.map_cons, shuffles, shF, List.map_append, List.map_map]
    rw [← List.map_cons, shF_map f n u (b :: w) (by simp; omega),
      ← List.map_cons, shF_map f n (a :: u) w (by simp; omega)]
    simp [Function.comp_def]

/-- A list of shuffles `(c, u, w)`, expanded into words: `Σ c · (u ⧢ w)`. -/
def certF (C : List (ℤ × List ℕ × List ℕ)) : FSym :=
  C.flatMap fun t => (shF (t.2.1.length + t.2.2.length + 1) t.2.1 t.2.2).map fun s => (t.1, s)

theorem evalS_certF_mem {R : Type*} [CommRing R] (b : ℕ → Letters R)
    (C : List (ℤ × List ℕ × List ℕ)) (hC : C.all (fun t => !t.2.1.isEmpty && !t.2.2.isEmpty)) :
    evalS b (certF C) ∈ shuffleSpan R := by
  induction C with
  | nil => simp [certF]
  | cons t C ih =>
    simp only [List.all_cons, Bool.and_eq_true, Bool.not_eq_true', List.isEmpty_eq_false_iff]
      at hC
    simp only [certF, List.flatMap_cons] at ih ⊢
    rw [evalS_append]
    refine add_mem ?_ (ih hC.2)
    have hs := shuffle_mem (t.2.1.map b) (t.2.2.map b) (by simpa using hC.1.1)
      (by simpa using hC.1.2)
    rw [shF_map b _ t.2.1 t.2.2 (Nat.lt_succ_self _)] at hs
    have : evalS b ((shF (t.2.1.length + t.2.2.length + 1) t.2.1 t.2.2).map fun s => (t.1, s)) =
        t.1 • (((shF (t.2.1.length + t.2.2.length + 1) t.2.1 t.2.2).map
          (List.map b)).map wordL).sum := by
      generalize shF (t.2.1.length + t.2.2.length + 1) t.2.1 t.2.2 = S
      induction S with
      | nil => simp
      | cons s S ihS =>
        simp only [List.map_cons, List.sum_cons] at ihS ⊢
        rw [evalS_cons, ihS, smul_add]
        simp [evalW, wordL, List.map_map, Function.comp_def]
    rw [this]
    exact Submodule.smul_of_tower_mem _ t.1 hs

/-! ## The zero test -/

/-- Sums of neighbours: `[a, b, c, d, …] ↦ [a + b, c + d, …]`. -/
def pairSum {α : Type*} [Add α] : List α → List α
  | a :: b :: l => (a + b) :: pairSum l
  | l => l

theorem sum_pairSum {α : Type*} [AddMonoid α] : ∀ l : List α, (pairSum l).sum = l.sum
  | [] => rfl
  | [_] => rfl
  | a :: b :: l => by simp [pairSum, sum_pairSum l, add_assoc]

/-- A sum taken pairwise `n` times, then directly. -/
def treeSum {α : Type*} [Add α] [Zero α] : ℕ → List α → α
  | 0, l => l.sum
  | n + 1, l => treeSum n (pairSum l)

theorem treeSum_eq {α : Type*} [AddMonoid α] : ∀ (n : ℕ) (l : List α), treeSum n l = l.sum
  | 0, _ => rfl
  | n + 1, l => by rw [treeSum, treeSum_eq n, sum_pairSum]

/-- The code of a word in base `m`. -/
def code (m : ℕ) : List ℕ → ℕ
  | [] => 0
  | i :: w => i + m * code m w

theorem code_injective (m : ℕ) :
    ∀ u w : List ℕ, u.length = w.length → (∀ i ∈ u, i < m) → (∀ i ∈ w, i < m) →
      code m u = code m w → u = w
  | [], [], _, _, _, _ => rfl
  | i :: u, j :: w, hl, hu, hw, h => by
    simp only [code] at h
    have hi := hu i (by simp)
    have hj := hw j (by simp)
    have h1 : i = j := by
      have := congrArg (· % m) h
      simpa [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] using this
    subst h1
    have hm : 0 < m := lt_of_le_of_lt (Nat.zero_le _) hi
    have h2 : code m u = code m w := Nat.eq_of_mul_eq_mul_left hm (by omega)
    rw [code_injective m u w (by simpa using hl) (fun k hk => hu k (by simp [hk]))
      (fun k hk => hw k (by simp [hk])) h2]

/-- The zero test of a formal combination of words of length `n` in `m` base letters, at
`X = 2 ^ k`. -/
def zcheck (n m k : ℕ) (P : FSym) : Bool :=
  P.all (fun t => t.2.length == n && t.2.all (· < m)) && decide (1 ≤ k) &&
    decide (2 * treeSum 20 (P.map fun t => t.1.natAbs) < 2 ^ k) &&
    treeSum 20 (P.map fun t => t.1 * 2 ^ (k * code m t.2)) == 0

/-- Regrouping a combination by words. -/
theorem sum_regroup {M : Type*} [AddCommGroup M] (g : List ℕ → M) (P : FSym)
    (W : Finset (List ℕ)) (hW : ∀ t ∈ P, t.2 ∈ W) :
    (P.map fun t => t.1 • g t.2).sum =
      ∑ w ∈ W, ((P.filter fun t => t.2 = w).map (·.1)).sum • g w := by
  induction P with
  | nil => simp
  | cons t P ih =>
    rw [List.map_cons, List.sum_cons, ih fun s hs => hW s (by simp [hs])]
    have ht : t.2 ∈ W := hW t (by simp)
    rw [Finset.sum_eq_add_sum_diff_singleton ht, Finset.sum_eq_add_sum_diff_singleton ht]
    simp only [List.filter_cons, decide_true, if_true]
    rw [List.map_cons, List.sum_cons, add_smul, add_assoc]
    congr 2
    refine Finset.sum_congr rfl fun w hw => ?_
    have : t.2 ≠ w := fun h => by simp [h] at hw
    simp [this]

theorem abs_filter_le (P : FSym) (w : List ℕ) :
    |((P.filter fun t => t.2 = w).map (·.1)).sum| ≤ (P.map fun t => |t.1|).sum := by
  induction P with
  | nil => simp
  | cons t P ih =>
    rw [List.map_cons, List.sum_cons]
    by_cases h : t.2 = w
    · rw [List.filter_cons_of_pos (by simpa using h), List.map_cons, List.sum_cons]
      exact (abs_add_le _ _).trans (by linarith)
    · rw [List.filter_cons_of_neg (by simpa using h)]
      linarith [abs_nonneg t.1]

/-- Integers with small digits in base `X`: a bound on a sum below the top power. -/
theorem digit_bound (X : ℤ) (hX : 1 < X) (a : ℕ → ℤ) :
    ∀ (s : Finset ℕ) (m : ℕ), (∀ i ∈ s, i < m) → (∀ i ∈ s, 2 * |a i| < X) →
      2 * |∑ i ∈ s, a i * X ^ i| < X ^ m := by
  intro s
  induction s using Finset.induction_on_max with
  | h0 => intro m _ _; simp [pow_pos (by omega : (0 : ℤ) < X)]
  | step j s hs ih =>
    intro m hm ha
    have hj : j < m := hm j (by simp)
    have hsj := ih j (fun i hi => hs i hi) (fun i hi => ha i (by simp [hi]))
    have hjs : j ∉ s := fun h => lt_irrefl _ (hs j h)
    rw [Finset.sum_insert hjs]
    have haj := ha j (by simp)
    have hXj : 0 < X ^ j := pow_pos (by omega) j
    have e1 : |a j * X ^ j| = |a j| * X ^ j := by rw [abs_mul, abs_of_pos hXj]
    have h3 : 2 * |a j| + 1 ≤ X := Int.lt_iff_add_one_le.mp haj
    have h4 := abs_add_le (a j * X ^ j) (∑ i ∈ s, a i * X ^ i)
    calc 2 * |a j * X ^ j + ∑ i ∈ s, a i * X ^ i|
        ≤ 2 * |a j| * X ^ j + 2 * |∑ i ∈ s, a i * X ^ i| := by rw [e1] at h4; linarith
      _ < X ^ (j + 1) := by
          rw [pow_succ]
          nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ X - 1 - 2 * |a j|) hXj.le]
      _ ≤ X ^ m := pow_le_pow_right₀ (by omega) hj

/-- Integers with small digits in base `X` vanish if their value does. -/
theorem digits_zero (X : ℤ) (hX : 1 < X) (a : ℕ → ℤ) :
    ∀ s : Finset ℕ, (∀ i ∈ s, 2 * |a i| < X) → ∑ i ∈ s, a i * X ^ i = 0 → ∀ i ∈ s, a i = 0 := by
  intro s
  induction s using Finset.induction_on_max with
  | h0 => simp
  | step j s hs ih =>
    intro ha h0
    have hjs : j ∉ s := fun h => lt_irrefl _ (hs j h)
    rw [Finset.sum_insert hjs] at h0
    have hb := digit_bound X hX a s j hs (fun i hi => ha i (by simp [hi]))
    have hXj : 0 < X ^ j := pow_pos (by omega) j
    have haj : a j = 0 := by
      by_contra hne
      have h1 : 1 ≤ |a j| := Int.one_le_abs hne
      have h2 : |a j * X ^ j| = |∑ i ∈ s, a i * X ^ i| := by
        rw [show a j * X ^ j = -∑ i ∈ s, a i * X ^ i by linarith, abs_neg]
      rw [abs_mul, abs_of_pos hXj] at h2
      nlinarith
    rw [haj, zero_mul, zero_add] at h0
    intro i hi
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact haj
    · exact ih (fun i hi => ha i (by simp [hi])) h0 i hi

theorem evalS_eq_zero_of_zcheck {R : Type*} [CommRing R] (b : ℕ → Letters R) (n m k : ℕ)
    (P : FSym) (h : zcheck n m k P = true) : evalS b P = 0 := by
  simp only [zcheck, Bool.and_eq_true, List.all_eq_true, beq_iff_eq, decide_eq_true_eq,
    treeSum_eq] at h
  obtain ⟨⟨⟨hw, hk1⟩, hS⟩, hz⟩ := h
  let W : Finset (List ℕ) := (P.map (·.2)).toFinset
  have hW : ∀ t ∈ P, t.2 ∈ W := fun t ht => List.mem_toFinset.2 (List.mem_map_of_mem ht)
  let A : List ℕ → ℤ := fun w => ((P.filter fun t => t.2 = w).map (·.1)).sum
  -- the value regrouped by words
  have hz' : ∑ w ∈ W, A w * (2 : ℤ) ^ (k * code m w) = 0 := by
    have := sum_regroup (M := ℤ) (fun w => (2 : ℤ) ^ (k * code m w)) P W hW
    simp only [smul_eq_mul] at this
    rw [← this]; exact hz
  -- each regrouped coefficient is small
  have hA : ∀ w, 2 * |A w| < 2 ^ k := by
    intro w
    have h1 := abs_filter_le P w
    have hS' : (2 : ℤ) * (P.map fun t => |t.1|).sum < 2 ^ k := by
      have := hS
      zify at this
      simpa [List.map_map, Function.comp_def, Int.natCast_natAbs] using this
    simp only [A]
    linarith
  -- the codes of the words are distinct
  have hinj : Set.InjOn (code m) W := by
    intro u hu w hw' huw
    obtain ⟨t, ht, rfl⟩ := List.mem_map.1 (List.mem_toFinset.1 hu)
    obtain ⟨s, hs, rfl⟩ := List.mem_map.1 (List.mem_toFinset.1 hw')
    have h1 := hw t ht
    have h2 := hw s hs
    exact code_injective m _ _ (h1.1.trans h2.1.symm) h1.2 h2.2 huw
  -- hence every regrouped coefficient vanishes
  have hk : (1 : ℤ) < 2 ^ k := one_lt_pow₀ (by norm_num) (by omega)
  have hzero : ∀ w ∈ W, A w = 0 := by
    let a : ℕ → ℤ := fun e => ∑ w ∈ W.filter (fun w => code m w = e), A w
    have hsum : ∑ w ∈ W, A w * (2 : ℤ) ^ (k * code m w) =
        ∑ e ∈ W.image (code m), a e * ((2 : ℤ) ^ k) ^ e := by
      rw [Finset.sum_image' (fun w => A w * (2 : ℤ) ^ (k * code m w))]
      intro e he
      simp only [a, Finset.sum_mul, pow_mul]
      refine Finset.sum_congr rfl fun w hw => ?_
      rw [(Finset.mem_filter.1 hw).2]
    have ha : ∀ e ∈ W.image (code m), 2 * |a e| < 2 ^ k := by
      intro e he
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.1 he
      have : W.filter (fun w' => code m w' = code m w) = {w} := by
        ext v
        simp only [Finset.mem_filter, Finset.mem_singleton]
        exact ⟨fun h => hinj h.1 hw h.2, fun h => by subst h; exact ⟨hw, rfl⟩⟩
      simp only [a, this, Finset.sum_singleton]
      exact hA w
    have := digits_zero (2 ^ k) hk a (W.image (code m)) ha (hsum ▸ hz')
    intro w hw
    have h := this (code m w) (Finset.mem_image_of_mem _ hw)
    have : W.filter (fun w' => code m w' = code m w) = {w} := by
      ext v
      simp only [Finset.mem_filter, Finset.mem_singleton]
      exact ⟨fun h => hinj h.1 hw h.2, fun h => by subst h; exact ⟨hw, rfl⟩⟩
    simpa [a, this] using h
  rw [evalS, sum_regroup (evalW b) P W hW]
  refine Finset.sum_eq_zero fun w hw => ?_
  have := hzero w hw
  simp only [A] at this
  rw [this, zero_smul]

/-! ## Goncharov's recursion on positions -/

/-- One step of the recursion on positions, with the formal letters `T i j` of the differences
of the points: the formal version of `stepLetter`. Positions past the end read `d`. -/
def stepF (T : ℕ → ℕ → FLin) (d : ℕ) (idx : List ℕ) (i : ℕ) : FSym :=
  ofLin (T (idx.getD (i + 1) d) (idx.getD (i + 2) d)) ++
    fsmul (-1) (ofLin (T (idx.getD (i + 1) d) (idx.getD i d)))

/-- Goncharov's recursion on a list of positions: the formal version of `gsymAux`. -/
def gsymAuxF (T : ℕ → ℕ → FLin) (d : ℕ) : ℕ → List ℕ → FSym
  | 0, _ => [(1, [])]
  | n + 1, idx => (List.range (n + 1)).flatMap fun i =>
      fmul (gsymAuxF T d n (idx.eraseIdx (i + 1))) (stepF T d idx i)

/-- The formal symbol of `I(a₀; a₁, …; a_{len-1})`, given the table `T`. -/
def gsymF (T : ℕ → ℕ → FLin) (len : ℕ) : FSym :=
  gsymAuxF T len (len - 2) (List.range len)

section Gsym

variable {R : Type*} [CommRing R] (b : ℕ → Letters R)

theorem evalS_flatMap_range (g : ℕ → FSym) (n : ℕ) :
    evalS b ((List.range n).flatMap g) = ∑ i ∈ Finset.range n, evalS b (g i) := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.flatMap_append, evalS_append, ih,
      Finset.sum_range_succ, List.flatMap_singleton]

theorem evalS_stepF (T : ℕ → ℕ → FLin) (d : ℕ) (idx : List ℕ) (i : ℕ) :
    evalS b (stepF T d idx i) =
      TensorAlgebra.ι ℚ (evalL b (T (idx.getD (i + 1) d) (idx.getD (i + 2) d))) -
        TensorAlgebra.ι ℚ (evalL b (T (idx.getD (i + 1) d) (idx.getD i d))) := by
  rw [stepF, evalS_append, evalS_fsmul, evalS_ofLin, evalS_ofLin, neg_one_zsmul, sub_eq_add_neg]

/-- The formal recursion computes Goncharov's symbol when the table gives the letters of the
differences of the points, the point past the end being `0`. -/
theorem gsym_eq_evalS [DecidablePred (IsUnit : R → Prop)] (l : List R) (T : ℕ → ℕ → FLin)
    (H : ∀ i j, i ≤ l.length → j ≤ l.length →
      letter (l.getD i 0 - l.getD j 0) = evalL b (T i j)) :
    gsym l = evalS b (gsymF T l.length) := by
  set L := l.length
  let f : ℕ → R := fun k => l.getD k 0
  have hfL : f L = 0 := List.getD_eq_default _ _ le_rfl
  have hget : ∀ (idx : List ℕ) (j : ℕ), (idx.map f).getD j 0 = f (idx.getD j L) := by
    intro idx j
    rw [← List.getD_map idx L f, hfL]
  have hle : ∀ (idx : List ℕ), (∀ k ∈ idx, k ≤ L) → ∀ j, idx.getD j L ≤ L := by
    intro idx hidx j
    rcases lt_or_ge j idx.length with hj | hj
    · rw [List.getD_eq_getElem _ _ hj]; exact hidx _ (List.getElem_mem hj)
    · rw [List.getD_eq_default _ _ hj]
  have aux : ∀ (n : ℕ) (idx : List ℕ), (∀ k ∈ idx, k ≤ L) →
      gsymAux n (idx.map f) = evalS b (gsymAuxF T L n idx) := by
    intro n
    induction n with
    | zero => intro idx _; simp [gsymAux, gsymAuxF, evalS, evalW]
    | succ n ih =>
      intro idx hidx
      rw [gsymAux, gsymAuxF, evalS_flatMap_range]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [evalS_fmul, List.eraseIdx_map,
        ih _ fun k hk => hidx k (List.mem_of_mem_eraseIdx hk), evalS_stepF, stepLetter,
        hget, hget, hget, H _ _ (hle idx hidx _) (hle idx hidx _),
        H _ _ (hle idx hidx _) (hle idx hidx _)]
  have hl : (List.range L).map f = l := by
    apply List.ext_getElem (by simp [L])
    intro i h1 h2
    simp [f, List.getElem?_eq_getElem h2]
  rw [gsymF, ← aux _ _ (fun k hk => (List.mem_range.1 hk).le), hl, gsym]

end Gsym

/-! ## Polylogarithms -/

/-- The formal symbol `-(1 - a) ⊗ a ⊗ a` of `Li₃(a)`, from the formal letters of `1 - a` and `a`. -/
def li3F (L1 L : FLin) : FSym := fsmul (-1) (fmul (ofLin L1) (fmul (ofLin L) (ofLin L)))

/-- The formal symbol `-(1 - a) ⊗ a ⊗ a ⊗ a` of `Li₄(a)`. -/
def li4F (L1 L : FLin) : FSym :=
  fsmul (-1) (fmul (ofLin L1) (fmul (ofLin L) (fmul (ofLin L) (ofLin L))))

section Li

variable {R : Type*} [CommRing R] [DecidablePred (IsUnit : R → Prop)] (b : ℕ → Letters R)

theorem Li_three_eq_evalS {a : R} (ha : IsUnit a) (h1 : IsUnit (1 - a)) {L1 L : FLin}
    (e1 : letter (1 - a) = evalL b L1) (e : letter a = evalL b L) :
    Li 3 a = evalS b (li3F L1 L) := by
  simp only [Li_three ha h1, li3F, evalS_fsmul, evalS_fmul, evalS_ofLin, e1, e, neg_one_zsmul,
    mul_assoc]

theorem Li_four_eq_evalS {a : R} (ha : IsUnit a) (h1 : IsUnit (1 - a)) {L1 L : FLin}
    (e1 : letter (1 - a) = evalL b L1) (e : letter a = evalL b L) :
    Li 4 a = evalS b (li4F L1 L) := by
  simp only [Li_four ha h1, li4F, evalS_fsmul, evalS_fmul, evalS_ofLin, e1, e, neg_one_zsmul,
    mul_assoc]

end Li

end MathlibExt.Polylog.Symbol
