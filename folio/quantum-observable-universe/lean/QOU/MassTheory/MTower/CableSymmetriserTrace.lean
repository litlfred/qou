import QOU.MassTheory.MTower.CableSymmetriser

/-!
# The trace of the colour-`k` cable symmetriser

Pure algebra over a commutative ring; no measured value; no division. Issue #12739; follows
`CableSymmetriser` (PR #12732). Owner, 2026-12-07: "Keep closing gaps."

`CableSymmetriser.Sym` is built over the **upper** parabolic, so its new generator sits at the
bottom of the cable, where the Markov rule does not reach. Here the symmetriser is built over the
**lower** parabolic, with the minimal coset representatives `g_t g_{t−1} ⋯ g_{t−j+1}` read down from
the new top generator `t`:

* `desc t j = g_t g_{t−1} ⋯ g_{t−j+1}`,
* `SymL b 0 = 1`, `SymL b (k+1) = SymL b k · Σ_{j ≤ k+1} q^j · desc (b+k) j`.

In `H_n(q)` both forms are `Σ_w q^{ℓ(w)} T_w`. Here the top letter `g_t` occurs once in each coset
representative, so the Markov rule `tr(a g_t) = z tr(a)` applies to it and right absorption removes
the rest.

**Results.**

* `symL_mul_g`: `SymL b k · g_i = q · SymL b k` on every cable generator (mirror of `sym_mul_g`).
* `symL_absorbs`, **`colourL_cable_cut`**: the cut law holds with `P = SymL b (k+1)`.
* **`tr_symL_succ`**: `tr(SymL b (k+1)) = tr(SymL b k) · (1 + z q Σ_{j ≤ k} q^{2j})`.
* **`tr_symL`**: `tr(SymL b k) = Π_{m < k} (1 + z q [m+1]_{q²})`, `[n]_{q²} = Σ_{j<n} q^{2j}`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableSymmetriser

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableCut Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- The minimal coset representative `g_t g_{t−1} ⋯ g_{t−j+1}`. -/
def desc (t : ℕ) : ℕ → A
  | 0 => 1
  | j + 1 => desc t j * T.g (t - j)

/-- The coset sum `Σ_{j ≤ k} q^j · desc t j`. -/
def cosetSumL (q : R) (t k : ℕ) : A := ∑ j ∈ range (k + 1), q ^ j • desc T t j

/-- The unnormalised `q`-symmetriser on the cable generators `b, …, b + k − 1`, lower-parabolic
form. -/
def SymL (q : R) (b : ℕ) : ℕ → A
  | 0 => 1
  | k + 1 => SymL q b k * cosetSumL T q (b + k) (k + 1)

variable {T}

theorem desc_far [hbt : BraidedTower T] (t : ℕ) :
    ∀ j i, i + j < t → desc T t j * T.g i = T.g i * desc T t j
  | 0, i, _ => by simp [desc]
  | j + 1, i, h => by
    show desc T t j * T.g (t - j) * T.g i = T.g i * (desc T t j * T.g (t - j))
    rw [mul_assoc, hbt.far (t - j) i (by omega), ← mul_assoc, desc_far t j i (by omega),
      mul_assoc]

theorem desc_shift [hbt : BraidedTower T] (t : ℕ) :
    ∀ j i, j ≤ t + 1 → i ≤ t → t + 1 < i + j → desc T t j * T.g i = T.g (i - 1) * desc T t j
  | 0, i, _, _, h => by omega
  | j + 1, i, hj, hi, h => by
    show desc T t j * T.g (t - j) * T.g i = T.g (i - 1) * (desc T t j * T.g (t - j))
    rcases Nat.lt_or_ge (t + 1) (i + j) with hlt | hge
    · rw [mul_assoc, ← hbt.far i (t - j) (by omega), ← mul_assoc,
        desc_shift t j i (by omega) hi hlt, mul_assoc]
    · obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
      obtain ⟨m, rfl⟩ : ∃ m, i = m + 1 := ⟨i - 1, by omega⟩
      have e1 : t - j' = m + 1 := by omega
      have e2 : t - (j' + 1) = m := by omega
      show desc T t j' * T.g (t - j') * T.g (t - (j' + 1)) * T.g (m + 1)
        = T.g (m + 1 - 1) * (desc T t j' * T.g (t - j') * T.g (t - (j' + 1)))
      rw [e1, e2, Nat.add_sub_cancel]
      have hbr := hbt.braid m
      have hf := desc_far (T := T) t j' m (by omega)
      calc desc T t j' * T.g (m + 1) * T.g m * T.g (m + 1)
          = desc T t j' * (T.g (m + 1) * T.g m * T.g (m + 1)) := by simp only [mul_assoc]
        _ = desc T t j' * (T.g m * T.g (m + 1) * T.g m) := by rw [hbr]
        _ = (desc T t j' * T.g m) * T.g (m + 1) * T.g m := by simp only [mul_assoc]
        _ = T.g m * (desc T t j' * T.g (m + 1) * T.g m) := by rw [hf]; simp only [mul_assoc]

theorem desc_mem_window (t : ℕ) : ∀ j b L, b + j ≤ t + 1 → t ≤ L → desc T t j ∈ shiftedUpTo T b L
  | 0, _, _, _, _ => (shiftedUpTo T _ _).one_mem
  | j + 1, b, L, h, hL => (shiftedUpTo T b L).mul_mem (desc_mem_window t j b L (by omega) hL)
      (Algebra.subset_adjoin ⟨t - j, by omega, by omega, Or.inl rfl⟩)

theorem desc_mem_H (t : ℕ) : ∀ j, desc T t j ∈ T.H (t + 1)
  | 0 => (T.H _).one_mem
  | j + 1 => (T.H _).mul_mem (desc_mem_H t j) (T.H_mono (by omega) (T.g_mem (t - j)))

theorem symL_mem_window (q : R) (b : ℕ) : ∀ k L, b + k ≤ L + 1 → SymL T q b k ∈ shiftedUpTo T b L
  | 0, L, _ => (shiftedUpTo T b L).one_mem
  | k + 1, L, h => by
    refine (shiftedUpTo T b L).mul_mem (symL_mem_window q b k L (by omega)) ?_
    unfold cosetSumL
    exact Subalgebra.sum_mem _ fun j hj =>
      Subalgebra.smul_mem _ (desc_mem_window (b + k) j b L
        (by have := mem_range.1 hj; omega) (by omega)) _

theorem symL_mem_H (q : R) (b : ℕ) : ∀ k, SymL T q b k ∈ T.H (b + k)
  | 0 => (T.H _).one_mem
  | k + 1 => by
    refine (T.H _).mul_mem (T.H_mono (by omega) (symL_mem_H q b k)) ?_
    unfold cosetSumL
    exact Subalgebra.sum_mem _ fun j _ =>
      Subalgebra.smul_mem _ (T.H_mono (by omega) (desc_mem_H (b + k) j)) _

/-- **Absorption, lower-parabolic form.** -/
theorem symL_mul_g [hbt : BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) :
    ∀ k b i, b ≤ i → i < b + k → SymL T q b k * T.g i = q • SymL T q b k
  | 0, b, i, h1, h2 => by omega
  | k + 1, b, i, h1, h2 => by
    obtain ⟨p, hp⟩ : ∃ p, i + p = b + k := ⟨b + k - i, by omega⟩
    have hpk : p ≤ k := by omega
    have ih := symL_mul_g q h hq hqh k b
    set S := SymL T q b k with hS
    show S * cosetSumL T q (b + k) (k + 1) * T.g i = q • (S * cosetSumL T q (b + k) (k + 1))
    have term : ∀ j ∈ range (k + 2), S * (q ^ j • desc T (b + k) j) * T.g i =
        if j < p then q • (S * (q ^ j • desc T (b + k) j))
        else if j = p then S * (q ^ p • desc T (b + k) (p + 1))
        else if j = p + 1 then
          S * (q ^ (p + 1) • (h • desc T (b + k) (p + 1) + desc T (b + k) p))
        else q • (S * (q ^ j • desc T (b + k) j)) := by
      intro j hj
      simp only [mem_range] at hj
      rw [mul_smul_comm, smul_mul_assoc, mul_assoc]
      split_ifs with h3 h4 h5
      · rw [desc_far (b + k) j i (by omega), ← mul_assoc, ih i h1 (by omega), smul_mul_assoc]
        exact smul_comm _ _ _
      · subst h4
        have e : desc T (b + k) (j + 1) = desc T (b + k) j * T.g i := by
          show desc T (b + k) j * T.g (b + k - j) = _
          rw [show b + k - j = i by omega]
        rw [e, mul_smul_comm]
      · subst h5
        have e : desc T (b + k) (p + 1) * T.g i = h • desc T (b + k) (p + 1) + desc T (b + k) p := by
          show desc T (b + k) p * T.g (b + k - p) * T.g i = _
          rw [show b + k - p = i by omega, mul_assoc, hq, mul_add, mul_one, mul_smul_comm]
          congr 2
          show _ = desc T (b + k) p * T.g (b + k - p)
          rw [show b + k - p = i by omega]
        rw [e, mul_smul_comm]
      · rw [desc_shift (b + k) j i (by omega) (by omega) (by omega), ← mul_assoc,
          ih (i - 1) (by omega) (by omega), smul_mul_assoc]
        exact smul_comm _ _ _
    unfold cosetSumL
    rw [mul_sum, sum_mul, smul_sum, sum_congr rfl term]
    have hpr : p ∈ range (k + 2) := by simp; omega
    have hpr1 : p + 1 ∈ range (k + 2) := by simp; omega
    rw [← add_sum_erase _ _ hpr, ← add_sum_erase _ _ ((mem_erase).2 ⟨by omega, hpr1⟩),
      ← add_sum_erase _ _ hpr, ← add_sum_erase _ _ ((mem_erase).2 ⟨by omega, hpr1⟩)]
    simp only [lt_irrefl, if_false, if_true, show ¬ p + 1 < p by omega,
      show p + 1 ≠ p by omega]
    have rest : ∑ x ∈ ((range (k + 2)).erase p).erase (p + 1),
        (if x < p then q • (S * (q ^ x • desc T (b + k) x))
          else if x = p then S * (q ^ p • desc T (b + k) (p + 1))
          else if x = p + 1 then
            S * (q ^ (p + 1) • (h • desc T (b + k) (p + 1) + desc T (b + k) p))
          else q • (S * (q ^ x • desc T (b + k) x)))
        = ∑ x ∈ ((range (k + 2)).erase p).erase (p + 1), q • (S * (q ^ x • desc T (b + k) x)) := by
      refine sum_congr rfl fun x hx => ?_
      have hx1 := ne_of_mem_erase hx
      have hx2 := ne_of_mem_erase (mem_of_mem_erase hx)
      by_cases hxp : x < p
      · simp [hxp]
      · simp [hxp, hx1, hx2]
    rw [rest]
    have hc : q ^ p + q ^ (p + 1) * h = q * q ^ (p + 1) := by
      have : q ^ (p + 1) * h = q ^ p * (q * h) := by ring
      rw [this]
      calc q ^ p + q ^ p * (q * h) = q ^ p * (q * h + 1) := by ring
        _ = q * q ^ (p + 1) := by rw [hqh]; ring
    have key : S * (q ^ p • desc T (b + k) (p + 1)) +
        S * (q ^ (p + 1) • (h • desc T (b + k) (p + 1) + desc T (b + k) p))
        = q • (S * (q ^ p • desc T (b + k) p)) +
          q • (S * (q ^ (p + 1) • desc T (b + k) (p + 1))) := by
      simp only [smul_add, mul_add, mul_smul_comm, smul_smul]
      rw [← hc]
      module
    rw [← add_assoc, ← add_assoc, key]

theorem symL_absorbs [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    ∀ y ∈ shiftedUpTo T b (b + k), ∃ μ : R, SymL T q b (k + 1) * y = μ • SymL T q b (k + 1) :=
  absorbs_of_gens _ b (b + k)
    (fun m h1 h2 => ⟨q, symL_mul_g q h hq hqh (k + 1) b m h1 (by omega)⟩)
    (fun m h1 h2 => ⟨q - h, by
      rw [T.gen_inv_eq_of_quadratic m h (hq m), mul_sub,
        symL_mul_g q h hq hqh (k + 1) b m h1 (by omega), mul_smul_comm, mul_one, sub_smul]⟩)

/-- **The cut law with the lower-parabolic symmetriser.** -/
theorem colourL_cable_cut [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (b k j : ℕ)
    (a : A) (ha : a ∈ shiftedUpTo T 0 (b + k)) (c : A) (hc : c ∈ shiftedUpTo T b (b + k + j)) :
    T.tr (a * SymL T q b (k + 1) * c) * T.tr (SymL T q b (k + 1))
      = T.tr (a * SymL T q b (k + 1)) * T.tr (SymL T q b (k + 1) * c) :=
  cable_cut OE b (b + k) j (by omega) _ (symL_mem_window q b (k + 1) (b + k) (by omega))
    (symL_absorbs q h hq hqh b k) a ha c hc

/-- Right absorption of a whole coset word below the top. -/
theorem mul_desc_of_absorbs (S : A) (q : R) (b k t : ℕ) (ht : t < b + k)
    (habs : ∀ i, b ≤ i → i < b + k → S * T.g i = q • S) :
    ∀ j, b + j ≤ t + 1 → S * desc T t j = q ^ j • S
  | 0, _ => by simp [desc]
  | j + 1, h => by
    show S * (desc T t j * T.g (t - j)) = _
    rw [← mul_assoc, mul_desc_of_absorbs S q b k t ht habs j (by omega), smul_mul_assoc,
      habs (t - j) (by omega) (by omega), smul_smul, pow_succ]

/-- The top letter peels off: `desc t (j+1) = g_t · desc (t−1) j`. -/
theorem desc_succ_top (t : ℕ) : ∀ j, desc T t (j + 1) = T.g t * desc T (t - 1) j
  | 0 => by simp [desc]
  | j + 1 => by
    show desc T t (j + 1) * T.g (t - (j + 1)) = T.g t * (desc T (t - 1) j * T.g (t - 1 - j))
    rw [desc_succ_top t j, mul_assoc, show t - 1 - j = t - (j + 1) by omega]

/-- **One step of the trace.** `tr(SymL b (k+1)) = tr(SymL b k) · (1 + z q Σ_{j ≤ k} q^{2j})`. -/
theorem tr_symL_succ [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    T.tr (SymL T q b (k + 1)) =
      T.tr (SymL T q b k) * (1 + T.z * q * ∑ j ∈ range (k + 1), q ^ (2 * j)) := by
  set S := SymL T q b k
  have hSH : S ∈ T.H (b + k) := symL_mem_H q b k
  have habs : ∀ i, b ≤ i → i < b + k → S * T.g i = q • S := symL_mul_g q h hq hqh k b
  have hterm : ∀ j ∈ range (k + 1),
      T.tr (S * (q ^ (j + 1) • desc T (b + k) (j + 1))) = T.z * q * q ^ (2 * j) * T.tr S := by
    intro j hj
    have hjk : j ≤ k := by have := mem_range.1 hj; omega
    rw [mul_smul_comm, map_smul, desc_succ_top, ← mul_assoc]
    set Rw := desc T (b + k - 1) j
    have hRH : Rw ∈ T.H (b + k) := by
      rcases Nat.eq_zero_or_pos j with rfl | hj0
      · exact (T.H _).one_mem
      · have := desc_mem_H (T := T) (b + k - 1) j
        rwa [show b + k - 1 + 1 = b + k by omega] at this
    have hSR : S * Rw = q ^ j • S := by
      rcases Nat.eq_zero_or_pos j with rfl | hj0
      · simp [Rw, desc]
      · exact mul_desc_of_absorbs S q b k (b + k - 1) (by omega) habs j (by omega)
    rw [T.tr_mul_comm, ← mul_assoc, T.markov (b + k) (Rw * S) ((T.H _).mul_mem hRH hSH),
      T.tr_mul_comm, hSR, map_smul, smul_eq_mul, smul_eq_mul]
    ring
  show T.tr (S * cosetSumL T q (b + k) (k + 1)) = _
  unfold cosetSumL
  rw [mul_sum, map_sum, sum_range_succ', sum_congr rfl hterm]
  simp only [pow_zero, one_smul, desc, mul_one]
  rw [mul_add, mul_one, add_comm, mul_sum, ← sum_mul]
  congr 1
  rw [mul_comm, mul_sum]

/-- **Closed form.** `tr(SymL b k) = Π_{m < k} (1 + z q [m+1]_{q²})`. -/
theorem tr_symL [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b : ℕ) :
    ∀ k, T.tr (SymL T q b k) =
      ∏ m ∈ range k, (1 + T.z * q * ∑ j ∈ range (m + 1), q ^ (2 * j))
  | 0 => by simp [SymL, T.tr_one]
  | k + 1 => by rw [tr_symL_succ q h hq hqh b k, tr_symL q h hq hqh b k, prod_range_succ]

end QOU.MassTheory.MTower.CableSymmetriser
