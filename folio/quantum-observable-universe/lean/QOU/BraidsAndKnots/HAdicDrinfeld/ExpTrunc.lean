import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Ring

/-!
# The truncated exponential modulo `c^M`

`expTrunc M x = Σ_{r<M} x^r / r!` over any commutative `ℚ`-algebra, and its addition law
`expTrunc M (a c) · expTrunc M (b c) = expTrunc M ((a + b) c)` when `c ^ M = 0`. Moved out of
`Sl2HeckeAndMassTrace` (names kept) so that lighter modules can use it.

Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

/-- Degree-`M` truncated exponential `∑_{r < M} x^r / r!` over any `[CommRing k] [Algebra ℚ k]`. -/
noncomputable def expTrunc (M : ℕ) {k : Type*} [CommRing k] [Algebra ℚ k] (x : k) : k :=
  ∑ r ∈ Finset.range M, ((r.factorial : ℚ)⁻¹) • x ^ r

@[simp]
theorem expTrunc_zero_arg {M : ℕ} (hM : 1 ≤ M) {k : Type*} [CommRing k] [Algebra ℚ k] :
    expTrunc M (0 : k) = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
  rw [expTrunc, Finset.sum_range_succ', Finset.sum_eq_zero (fun i _ => by simp [pow_succ])]
  simp

/-- **Truncated Exponential Addition Law Modulo `c ^ M = 0`:**
    for any `c : k` with `c ^ M = 0` and any `a, b : ℚ`,
    `expTrunc M (a • c) * expTrunc M (b • c) = expTrunc M ((a + b) • c)`. -/
theorem expTrunc_mul_of_pow_eq_zero {M : ℕ} {k : Type*} [CommRing k] [Algebra ℚ k]
    {c : k} (hc : c ^ M = 0) (a b : ℚ) :
    expTrunc M (a • c) * expTrunc M (b • c) = expTrunc M ((a + b) • c) := by
  by_cases hM0 : M = 0
  · subst hM0
    rw [pow_zero] at hc
    haveI : Subsingleton k := subsingleton_of_zero_eq_one hc.symm
    exact Subsingleton.elim _ _
  have hpow_smul : ∀ (q : ℚ) (r : ℕ), (q • c) ^ r = (q ^ r) • c ^ r := by
    intro q r
    induction r with
    | zero => simp
    | succ r ih =>
      rw [pow_succ, pow_succ, pow_succ, ih, smul_mul_smul_comm]
  have hpow_ind : ∀ i j : ℕ,
      c ^ (i + j) = ∑ s ∈ Finset.range M, if i + j = s then c ^ s else 0 := by
    intro i j
    by_cases hij : i + j < M
    · symm
      rw [Finset.sum_eq_single (i + j)
        (fun s _ hs => if_neg hs.symm)
        (fun hmem => absurd (Finset.mem_range.mpr hij) hmem)]
      simp
    · have hge : M ≤ i + j := Nat.le_of_not_lt hij
      have hcz : c ^ (i + j) = 0 := by
        obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hge
        rw [hd, pow_add, hc, zero_mul]
      rw [hcz, Finset.sum_eq_zero]
      intro s hs
      have hlt : s < M := Finset.mem_range.mp hs
      exact if_neg (by omega)
  unfold expTrunc
  simp_rw [hpow_smul, smul_smul]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum, smul_mul_smul_comm, ← pow_add, hpow_ind, Finset.smul_sum]
  conv_lhs =>
    arg 2; ext i
    rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun s hs => ?_
  have hsM : s < M := Finset.mem_range.mp hs
  have houter :
      (∑ i ∈ Finset.range M, ∑ j ∈ Finset.range M,
          ((i.factorial : ℚ)⁻¹ * a ^ i * ((j.factorial : ℚ)⁻¹ * b ^ j)) •
            (if i + j = s then c ^ s else 0)) =
        ∑ i ∈ Finset.range (s + 1),
          ((i.factorial : ℚ)⁻¹ * a ^ i * (((s - i).factorial : ℚ)⁻¹ * b ^ (s - i))) • c ^ s := by
    rw [← Finset.sum_subset (Finset.range_mono (by omega : s + 1 ≤ M))]
    · refine Finset.sum_congr rfl fun i hi => ?_
      have his : i ≤ s := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      rw [Finset.sum_eq_single (s - i)]
      · simp [Nat.add_sub_of_le his]
      · intro j _ hjs
        rw [if_neg (by omega), smul_zero]
      · intro hmem
        exact absurd (Finset.mem_range.mpr (by omega)) hmem
    · intro i _ hni
      have hgt : s < i := by simp only [Finset.mem_range, not_lt] at hni; omega
      exact Finset.sum_eq_zero fun j _ => by rw [if_neg (by omega), smul_zero]
  rw [houter, ← Finset.sum_smul]
  congr 1
  rw [add_pow, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have his : i ≤ s := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  have hcho : (s.choose i : ℚ) * (i.factorial : ℚ) * ((s - i).factorial : ℚ) =
      (s.factorial : ℚ) := by
    exact_mod_cast Nat.choose_mul_factorial_mul_factorial his
  have hfi : (i.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hfsi : ((s - i).factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hfs : (s.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have hchoose_eq : (s.factorial : ℚ)⁻¹ * (s.choose i : ℚ) =
      (i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹ := by
    have h1 : (s.factorial : ℚ)⁻¹ * ((s.choose i : ℚ) * i.factorial * (s - i).factorial) = 1 := by
      rw [hcho, inv_mul_cancel₀ hfs]
    calc (s.factorial : ℚ)⁻¹ * (s.choose i : ℚ)
        = (s.factorial : ℚ)⁻¹ * (s.choose i : ℚ) *
            ((i.factorial : ℚ) * (i.factorial : ℚ)⁻¹) *
            (((s - i).factorial : ℚ) * ((s - i).factorial : ℚ)⁻¹) := by
          rw [mul_inv_cancel₀ hfi, mul_inv_cancel₀ hfsi, mul_one, mul_one]
      _ = ((s.factorial : ℚ)⁻¹ * ((s.choose i : ℚ) * i.factorial * (s - i).factorial)) *
            ((i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹) := by ring
      _ = (i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹ := by rw [h1, one_mul]
  calc (i.factorial : ℚ)⁻¹ * a ^ i * (((s - i).factorial : ℚ)⁻¹ * b ^ (s - i))
      = ((i.factorial : ℚ)⁻¹ * ((s - i).factorial : ℚ)⁻¹) * (a ^ i * b ^ (s - i)) := by ring
    _ = ((s.factorial : ℚ)⁻¹ * (s.choose i : ℚ)) * (a ^ i * b ^ (s - i)) := by rw [hchoose_eq]
    _ = (s.factorial : ℚ)⁻¹ * (a ^ i * b ^ (s - i) * (s.choose i : ℚ)) := by ring

end QOU.BraidsAndKnots.HAdicDrinfeld
