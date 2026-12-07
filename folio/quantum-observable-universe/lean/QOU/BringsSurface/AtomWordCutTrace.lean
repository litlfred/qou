import HeckeTemperleyLieb.HeckeSandwichReduces

/-!
# The cut laws on every braided Markov tower, with no extra hypothesis

Bean `qou-n93b`. Pure algebra; no physical reading.

`QOU.Brings.Dictionary.cut_trace` and `QOU.Brings.ChainTrace` took as a hypothesis that a
conditional expectation sends the upper generator range to scalars. On a braided Markov tower
that hypothesis is not needed: the disjoint-block law
`tr(a b) = tr(a) tr(b)` for `a ∈ H n`, `b ∈ shifted n` is proved from the three Hecke
relations (`HeckeSandwichReduces.disjointBlock_of_braided`). This file derives from it the
statements the exact atom-word evaluator (`exact_atom_trace.py`) uses:

* `paired_cut`: `tr((b′ a′)(a b)) = tr(a′ a) tr(b b′)`;
* `chain_tr`: a product of pieces cut at increasing levels has trace `∏ tr(piece)`;
* `chain_paired_tr`: with adjoint pieces `a′ k` at the same levels,
  `tr(a′(n−1) ⋯ a′ 0 · a 0 ⋯ a(n−1)) = ∏ tr(a′ k a k)`;
* `letter_sq_trace`: a bond letter `L = a + b g` has `tr(L L) = a² + 2ab z + b²(1 + h z)`; so
  `tr(g g) = 1 + h z` (pp bond) and, with `g⁻¹ = g − h`, `tr(g⁻¹ g⁻¹) = 1 − h(z − h)` (nn bond);
* `averaged_letter`: for `u + v = 1`, `g − h v = u g + v g⁻¹` with trace `z − h v`; the pn bond
  has `v = ½ − δ/4`, so it is the crossing-sign average and its trace is not `0`;
* `slot_window` and `slot_window_ratio`: for `x = Y W X` cut at `m ≤ m₂` and `P` in the
  window range commuting with `Y`, `tr(x′ P x) = tr(Y′Y) tr(W′PW) tr(XX′)`, so the ratio
  `tr(x′Px)/tr(x′x)` is the window ratio `tr(W′PW)/tr(W′W)`.

Every statement holds for any `MarkovTrace` with `BraidedTower`, in particular for the Hecke
colimit trace at any Markov parameter (`HeckeColimitFamilyTrace.disjointBlock_ocneanuMarkovTraceAt`).
The adjoint `x′` is any element with the stated memberships; for the word dagger (reverse the
letters, keep each letter) the memberships hold because each letter lies in its window.
-/

namespace QOU.Brings.AtomWordCut

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [BraidedTower T]

theorem cut {n : ℕ} {a b : A} (ha : a ∈ T.H n) (hb : b ∈ shifted T n) :
    T.tr (a * b) = T.tr a * T.tr b :=
  disjointBlock_of_braided T n a ha b hb

/-- **Paired cut.** -/
theorem paired_cut {n : ℕ} {a a' b b' : A} (ha : a ∈ T.H n) (ha' : a' ∈ T.H n)
    (hb : b ∈ shifted T n) (hb' : b' ∈ shifted T n) :
    T.tr ((b' * a') * (a * b)) = T.tr (a' * a) * T.tr (b * b') := by
  have e : (b' * a') * (a * b) = b' * ((a' * a) * b) := by noncomm_ring
  rw [e, T.tr_mul_comm, mul_assoc]
  exact cut T ((T.H n).mul_mem ha' ha) ((shifted T n).mul_mem hb hb')

/-- The product `a 0 * ⋯ * a (n−1)`. -/
def chain (a : ℕ → A) : ℕ → A
  | 0 => 1
  | n + 1 => chain a n * a n

/-- The reversed product `a (n−1) * ⋯ * a 0`. -/
def rchain (a : ℕ → A) : ℕ → A
  | 0 => 1
  | n + 1 => a n * rchain a n

variable {T}

omit [BraidedTower T] in
theorem chain_mem (c : ℕ → ℕ) (hc : Monotone c) (a : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) : ∀ n, chain a n ∈ T.H (c n)
  | 0 => (T.H (c 0)).one_mem
  | n + 1 => (T.H _).mul_mem (T.H_mono (hc n.le_succ) (chain_mem c hc a hlow n)) (hlow n)

omit [BraidedTower T] in
theorem rchain_mem (c : ℕ → ℕ) (hc : Monotone c) (a : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) : ∀ n, rchain a n ∈ T.H (c n)
  | 0 => (T.H (c 0)).one_mem
  | n + 1 => (T.H _).mul_mem (hlow n) (T.H_mono (hc n.le_succ) (rchain_mem c hc a hlow n))

variable (T)

/-- **A chain cut at increasing levels has trace the product of its piece traces.** -/
theorem chain_tr (c : ℕ → ℕ) (hc : Monotone c) (a : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) (hhigh : ∀ k, a k ∈ shifted T (c k)) (n : ℕ) :
    T.tr (chain a n) = ∏ k ∈ range n, T.tr (a k) := by
  induction n with
  | zero => simp [chain, T.tr_one]
  | succ n ih =>
    rw [chain, cut T (chain_mem c hc a hlow n) (hhigh n), ih, prod_range_succ]

/-- **The paired trace of a chain is the product of the paired piece traces.** -/
theorem chain_paired_tr (c : ℕ → ℕ) (hc : Monotone c) (a a' : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) (hhigh : ∀ k, a k ∈ shifted T (c k))
    (hlow' : ∀ k, a' k ∈ T.H (c (k + 1))) (hhigh' : ∀ k, a' k ∈ shifted T (c k)) (n : ℕ) :
    T.tr (rchain a' n * chain a n) = ∏ k ∈ range n, T.tr (a' k * a k) := by
  induction n with
  | zero => simp [chain, rchain, T.tr_one]
  | succ n ih =>
    have e : rchain a' (n + 1) * chain a (n + 1) =
        a' n * ((rchain a' n * chain a n) * a n) := by
      simp only [rchain, chain]; noncomm_ring
    have hm : rchain a' n * chain a n ∈ T.H (c n) :=
      (T.H _).mul_mem (rchain_mem c hc a' hlow' n) (chain_mem c hc a hlow n)
    rw [e, T.tr_mul_comm, mul_assoc,
      cut T hm ((shifted T (c n)).mul_mem (hhigh n) (hhigh' n)), ih, T.tr_mul_comm (a n),
      prod_range_succ]

/-- **The slot window.** For `x = Y W X` and `x′ = X′ W′ Y′` cut at levels `m ≤ m₂`, with `P` in
the window range and commuting with `Y`: `tr(x′ P x) = tr(Y′Y) tr(W′PW) tr(XX′)`. -/
theorem slot_window {m m₂ : ℕ} (hm : m ≤ m₂) {Y Y' W W' X X' P : A}
    (hY : Y ∈ T.H m) (hY' : Y' ∈ T.H m)
    (hW : W ∈ T.H m₂) (hW' : W' ∈ T.H m₂) (hWs : W ∈ shifted T m) (hWs' : W' ∈ shifted T m)
    (hX : X ∈ shifted T m₂) (hX' : X' ∈ shifted T m₂)
    (hP : P ∈ T.H m₂) (hPs : P ∈ shifted T m) (hPY : P * Y = Y * P) :
    T.tr ((X' * W' * Y') * P * (Y * W * X)) =
      T.tr (Y' * Y) * T.tr (W' * P * W) * T.tr (X * X') := by
  -- cycle X′ to the right, then cut at m₂
  have e1 : (X' * W' * Y') * P * (Y * W * X) = X' * ((W' * Y' * P * Y * W) * X) := by
    noncomm_ring
  have hin : W' * Y' * P * Y * W ∈ T.H m₂ := by
    have := T.H_mono hm
    exact (T.H _).mul_mem ((T.H _).mul_mem ((T.H _).mul_mem ((T.H _).mul_mem hW' (this hY'))
      hP) (this hY)) hW
  rw [e1, T.tr_mul_comm, mul_assoc, cut T hin ((shifted T m₂).mul_mem hX hX')]
  -- move P past Y, cycle W′ to the right, then cut at m
  have e2 : W' * Y' * P * Y * W = W' * ((Y' * Y) * (P * W)) := by
    rw [show W' * Y' * P * Y * W = W' * (Y' * (P * Y) * W) by noncomm_ring, hPY]; noncomm_ring
  rw [e2, T.tr_mul_comm, mul_assoc,
    cut T ((T.H m).mul_mem hY' hY) ((shifted T m).mul_mem ((shifted T m).mul_mem hPs hWs) hWs'),
    T.tr_mul_comm (P * W), ← mul_assoc]

/-- **The slot expectation is the window ratio**: spectators cancel. Stated without division,
`tr(X′W′Y′ · P · YWX) · tr(W′W) = tr(W′PW) · tr(X′W′Y′ · YWX)`; over a field with
`tr(Y′Y), tr(XX′), tr(W′W) ≠ 0` this is the ratio identity
`tr(X′W′Y′ · P · YWX) / tr(X′W′Y′ · YWX) = tr(W′PW) / tr(W′W)`. -/
theorem slot_window_ratio {m m₂ : ℕ} (hm : m ≤ m₂) {Y Y' W W' X X' P : A}
    (hY : Y ∈ T.H m) (hY' : Y' ∈ T.H m)
    (hW : W ∈ T.H m₂) (hW' : W' ∈ T.H m₂) (hWs : W ∈ shifted T m) (hWs' : W' ∈ shifted T m)
    (hX : X ∈ shifted T m₂) (hX' : X' ∈ shifted T m₂)
    (hP : P ∈ T.H m₂) (hPs : P ∈ shifted T m) (hPY : P * Y = Y * P) :
    T.tr ((X' * W' * Y') * P * (Y * W * X)) * T.tr (W' * W) =
      T.tr (W' * P * W) * T.tr ((X' * W' * Y') * (Y * W * X)) := by
  have h1 := slot_window T hm hY hY' hW hW' hWs hWs' hX hX' hP hPs hPY
  have h0 := slot_window T hm hY hY' hW hW' hWs hWs' hX hX' (T.H m₂).one_mem
    (shifted T m).one_mem (by rw [one_mul, mul_one])
  simp only [mul_one] at h0
  rw [h1, h0]
  ring

/-! ## Bond letters -/

omit [BraidedTower T] in
/-- **The square of a bond letter.** -/
theorem letter_sq_trace (n : ℕ) (h a b : R) (hq : T.g n * T.g n = h • T.g n + 1) :
    T.tr ((a • (1 : A) + b • T.g n) * (a • (1 : A) + b • T.g n)) =
      a ^ 2 + 2 * a * b * T.z + b ^ 2 * (1 + h * T.z) := by
  have e : (a • (1 : A) + b • T.g n) * (a • (1 : A) + b • T.g n) =
      (a ^ 2 + b ^ 2) • (1 : A) + (2 * a * b + b ^ 2 * h) • T.g n := by
    simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, hq]
    module
  rw [e, map_add, map_smul, map_smul, T.tr_one, T.tr_gen, smul_eq_mul, smul_eq_mul]
  ring

omit [BraidedTower T] in
/-- `tr(g g) = 1 + h z`. -/
theorem pp_bond_norm (n : ℕ) (h : R) (hq : T.g n * T.g n = h • T.g n + 1) :
    T.tr (T.g n * T.g n) = 1 + h * T.z := by
  have := letter_sq_trace T n h 0 1 hq
  simp only [zero_smul, zero_add, one_smul] at this
  rw [this]; ring

omit [BraidedTower T] in
/-- `tr(g⁻¹ g⁻¹) = 1 − h (z − h)`. -/
theorem nn_bond_norm (n : ℕ) (h : R) (hq : T.g n * T.g n = h • T.g n + 1) :
    T.tr (T.ginv n * T.ginv n) = 1 - h * (T.z - h) := by
  have hg : T.ginv n = (-h) • (1 : A) + (1 : R) • T.g n := by
    rw [T.gen_inv_eq_of_quadratic n h hq, one_smul, neg_smul]; abel
  rw [hg, letter_sq_trace T n h (-h) 1 hq]; ring

omit [BraidedTower T] in
/-- **The pn bond letter is the crossing-sign average**, and its trace. For weights `u + v = 1`,
`g − (h v)·1 = u g + v g⁻¹`; the production pn letter has `u = ½ + δ/4`, `v = ½ − δ/4`. -/
theorem averaged_letter (n : ℕ) (h u v : R) (hq : T.g n * T.g n = h • T.g n + 1)
    (huv : u + v = 1) :
    T.g n - (h * v) • (1 : A) = u • T.g n + v • T.ginv n ∧
    T.tr (T.g n - (h * v) • (1 : A)) = T.z - h * v := by
  refine ⟨?_, ?_⟩
  · rw [T.gen_inv_eq_of_quadratic n h hq, smul_sub, smul_smul, ← add_sub_assoc, ← add_smul,
      huv, one_smul, mul_comm v h]
  · rw [map_sub, map_smul, T.tr_gen, T.tr_one, smul_eq_mul, mul_one]

end QOU.Brings.AtomWordCut
