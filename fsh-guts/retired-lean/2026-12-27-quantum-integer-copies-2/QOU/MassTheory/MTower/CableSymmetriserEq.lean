import QOU.MassTheory.MTower.CableSymmetriserTrace

/-!
# The two forms of the cable symmetriser agree, and the `sl_N` value of its trace

Pure algebra over a commutative ring; no measured value; no division. Issue #12739; owner,
2026-12-07: "Keep closing gaps."

`Sym` (upper parabolic, PR #12732) and `SymL` (lower parabolic, `CableSymmetriserTrace`) are both
`Σ_w q^{ℓ(w)} T_w` in `H_n(q)`. Here they are shown equal on **any** braided tower, using only the
far-commutation and braid relations (not even the quadratic relation).

The key step swaps the two coset sums: with `t = b + k`,
`(Σ_{i ≤ k} q^i desc_i)(Σ_{j ≤ k+1} q^j asc_j) = (Σ_{j ≤ k} q^j asc_j)(Σ_{i ≤ k+1} q^i desc_i)`.
Term by term: below the diagonal (`i + j ≤ k`) the two words commute; on and above it
`desc_i · asc_j = asc_{j−1} · desc_{i+1}`, a bijection of index pairs preserving `i + j`.

Then, writing `[n] = Σ_{i<n} q^{n−1−i} q̄^i` (`q q̄ = 1`, the balanced `q`-integer) and
`[N] · z = q^N` (the `sl_N` value `z = q^N/[N]`, stated without division):
`[N]^k · tr(P_k) = Π_{m<k} q^{m+1} [N+m+1]`, i.e. `q^{k(k+1)/2} [N+1] ⋯ [N+k]`.

**Results.** `desc_asc_comm`, `desc_asc_swap`, `cosetSum_swap`, **`sym_eq_symL`**,
**`colour_cable_cut_trace`**, `qint_succ`, `slN_step`, **`tr_sym_slN`**.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableSymmetriser

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableCut Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- Below the diagonal the two coset words commute. -/
theorem desc_asc_comm [BraidedTower T] (b k : ℕ) :
    ∀ i j, i + j ≤ k → desc T (b + k) i * asc T b j = asc T b j * desc T (b + k) i
  | 0, j, _ => by simp [desc]
  | i + 1, j, h => by
    show desc T (b + k) i * T.g (b + k - i) * asc T b j
      = asc T b j * (desc T (b + k) i * T.g (b + k - i))
    rw [mul_assoc, ← asc_far b j (b + k - i) (by omega), ← mul_assoc,
      desc_asc_comm b k i j (by omega), mul_assoc]

/-- On and above the diagonal: `desc_i · asc_j = asc_{j−1} · desc_{i+1}`. -/
theorem desc_asc_swap [BraidedTower T] (b k i : ℕ) (hi : i ≤ k) :
    ∀ j, k + 1 ≤ i + j → j ≤ k + 1 →
      desc T (b + k) i * asc T b j = asc T b (j - 1) * desc T (b + k) (i + 1) := by
  intro j
  induction j with
  | zero => intro h; omega
  | succ j ih =>
    intro h1 h2
    rcases Nat.lt_or_ge (i + j) (k + 1) with hlt | hge
    · -- base: `j + 1 = k + 1 − i`
      have hj : j = k - i := by omega
      subst hj
      show desc T (b + k) i * (asc T b (k - i) * T.g (b + (k - i)))
        = asc T b (k - i + 1 - 1) * (desc T (b + k) i * T.g (b + k - i))
      rw [Nat.add_sub_cancel, ← mul_assoc, desc_asc_comm b k i (k - i) (by omega), mul_assoc,
        show b + (k - i) = b + k - i by omega]
    · have ih' := ih hge (by omega)
      obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
      show desc T (b + k) i * (asc T b (j' + 1) * T.g (b + (j' + 1)))
        = asc T b (j' + 1 + 1 - 1) * desc T (b + k) (i + 1)
      rw [← mul_assoc, ih', Nat.add_sub_cancel, Nat.add_sub_cancel, mul_assoc,
        desc_shift (b + k) (i + 1) (b + (j' + 1)) (by omega) (by omega) (by omega),
        show b + (j' + 1) - 1 = b + j' by omega, ← mul_assoc]
      rfl

/-- **The coset sums swap.** -/
theorem cosetSum_swap [BraidedTower T] (q : R) (b k : ℕ) :
    cosetSumL T q (b + k) k * cosetSum T q b (k + 1)
      = cosetSum T q b k * cosetSumL T q (b + k) (k + 1) := by
  unfold cosetSumL cosetSum
  rw [sum_mul_sum, sum_mul_sum, ← sum_product', ← sum_product']
  refine sum_nbij' (fun p => if p.1 + p.2 ≤ k then (p.2, p.1) else (p.2 - 1, p.1 + 1))
    (fun p => if p.1 + p.2 ≤ k then (p.2, p.1) else (p.2 - 1, p.1 + 1)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨i, j⟩ hp
    simp only [mem_product, mem_range, coe_product, Set.mem_prod, mem_coe] at hp ⊢
    split_ifs <;> simp only [] <;> omega
  · rintro ⟨j, i⟩ hp
    simp only [mem_product, mem_range, coe_product, Set.mem_prod, mem_coe] at hp ⊢
    split_ifs <;> simp only [] <;> omega
  · rintro ⟨i, j⟩ hp
    simp only [mem_product, mem_range, coe_product, Set.mem_prod, mem_coe] at hp
    by_cases h : i + j ≤ k
    · simp [h, add_comm j i]
    · have h' : ¬ j - 1 + (i + 1) ≤ k := by omega
      simp only [h, h', if_false, Prod.mk.injEq]
      omega
  · rintro ⟨j, i⟩ hp
    simp only [mem_product, mem_range, coe_product, Set.mem_prod, mem_coe] at hp
    by_cases h : j + i ≤ k
    · simp [h, add_comm i j]
    · have h' : ¬ i - 1 + (j + 1) ≤ k := by omega
      simp only [h, h', if_false, Prod.mk.injEq]
      omega
  · rintro ⟨i, j⟩ hp
    simp only [mem_product, mem_range] at hp
    by_cases h : i + j ≤ k
    · simp only [h, if_true]
      rw [smul_mul_smul_comm, smul_mul_smul_comm, desc_asc_comm b k i j h, mul_comm (q ^ i)]
    · simp only [h, if_false]
      rw [smul_mul_smul_comm, smul_mul_smul_comm,
        desc_asc_swap b k i (by omega) j (by omega) (by omega), ← pow_add, ← pow_add,
        show i + j = j - 1 + (i + 1) by omega]

/-- **The upper and lower forms of the cable symmetriser agree** on any braided tower. -/
theorem sym_eq_symL [BraidedTower T] (q : R) : ∀ k b, Sym T q b k = SymL T q b k
  | 0, b => rfl
  | 1, b => by simp [Sym, SymL, cosetSum, cosetSumL, asc, desc, sum_range_succ]
  | k + 2, b => by
    have h1 := sym_eq_symL q (k + 1) (b + 1)
    have h2 := sym_eq_symL q (k + 1) b
    have h3 := sym_eq_symL q k (b + 1)
    show Sym T q (b + 1) (k + 1) * cosetSum T q b (k + 2)
      = SymL T q b (k + 1) * cosetSumL T q (b + (k + 1)) (k + 2)
    rw [h1, ← h2]
    show SymL T q (b + 1) k * cosetSumL T q (b + 1 + k) (k + 1) * cosetSum T q b (k + 2)
      = Sym T q (b + 1) k * cosetSum T q b (k + 1) * cosetSumL T q (b + (k + 1)) (k + 2)
    rw [← h3, show b + 1 + k = b + (k + 1) by omega, mul_assoc, mul_assoc,
      cosetSum_swap q b (k + 1)]

/-- The trace of the upper form, through the agreement. -/
theorem tr_sym [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    T.tr (Sym T q b k) = ∏ m ∈ range k, (1 + T.z * q * ∑ j ∈ range (m + 1), q ^ (2 * j)) := by
  rw [sym_eq_symL, tr_symL q h hq hqh]

/-- **The colour cut with the interface trace evaluated.** -/
theorem colour_cable_cut_trace [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (b k j : ℕ)
    (a : A) (ha : a ∈ shiftedUpTo T 0 (b + k)) (c : A) (hc : c ∈ shiftedUpTo T b (b + k + j)) :
    T.tr (a * Sym T q b (k + 1) * c) *
        ∏ m ∈ range (k + 1), (1 + T.z * q * ∑ j ∈ range (m + 1), q ^ (2 * j))
      = T.tr (a * Sym T q b (k + 1)) * T.tr (Sym T q b (k + 1) * c) := by
  rw [← tr_sym q h hq hqh]
  exact colour_cable_cut OE q h hq hqh b k j a ha c hc

/-! ## The `sl_N` value -/

/-- The balanced `q`-integer `[n] = Σ_{i<n} q^{n−1−i} q̄^i`. -/
def qint (q qi : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ (n - 1 - i) * qi ^ i

theorem qint_succ (q qi : R) (n : ℕ) : qint q qi (n + 1) = q ^ n + qi * qint q qi n := by
  unfold qint
  rw [Finset.sum_range_succ', Finset.mul_sum, add_comm]
  refine congrArg₂ (· + ·) (by simp) (sum_congr rfl fun i hi => ?_)
  have hi' := mem_range.1 hi
  rw [show n + 1 - 1 - (i + 1) = n - 1 - i by omega, pow_succ]
  ring

/-- One factor: `[N] · (1 + z q [m+1]_{q²}) = q^{m+1} [N+m+1]` whenever `[N] z = q^N`. -/
theorem slN_step (q qi z : R) (hq : q * qi = 1) (N : ℕ) (hz : qint q qi N * z = q ^ N) :
    ∀ m, qint q qi N * (1 + z * q * ∑ j ∈ range (m + 1), q ^ (2 * j))
      = q ^ (m + 1) * qint q qi (N + m + 1)
  | 0 => by
    rw [show N + 0 + 1 = N + 1 from rfl, qint_succ]
    simp only [range_one, sum_singleton, mul_zero, pow_zero, mul_one, zero_add, pow_one]
    linear_combination q * hz - qint q qi N * hq
  | m + 1 => by
    have ih := slN_step q qi z hq N hz m
    rw [sum_range_succ, show N + (m + 1) + 1 = (N + m + 1) + 1 by omega, qint_succ]
    linear_combination ih + q ^ (2 * (m + 1) + 1) * hz - q ^ (m + 1) * qint q qi (N + m + 1) * hq

/-- **The `sl_N` value of the trace, without division.** If `[N] · z = q^N`, then
`[N]^k · tr(P_k) = Π_{m<k} q^{m+1} [N+m+1]` `= q^{k(k+1)/2} [N+1] ⋯ [N+k]`. -/
theorem tr_sym_slN [BraidedTower T] (q qi h : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (N : ℕ)
    (hz : qint q qi N * T.z = q ^ N) (b k : ℕ) :
    qint q qi N ^ k * T.tr (Sym T q b k) = ∏ m ∈ range k, q ^ (m + 1) * qint q qi (N + m + 1) := by
  rw [tr_sym q h hq hqh, ← card_range k, ← prod_const, card_range, ← prod_mul_distrib]
  exact prod_congr rfl fun m _ => slN_step q qi T.z hqq N hz m

end QOU.MassTheory.MTower.CableSymmetriser
