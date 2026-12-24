import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic

/-!
# The algebra of the q-Borel transform at level `δ`

A kernel of level `δ` is a family `t : ℤ → R` with `t (n - δ) = q ^ n * t n`. The Laurent
coefficients of `θ^δ` form such a family, where `θ = ∑ q^{-n(n+1)/2} zⁿ`. The q-Borel transform of
a Laurent series `∑ Uₙ zⁿ` is `∑ t₋ₙ Uₙ ξⁿ`.

This file has the parts of the theorem of Ramis and Sauloy that need no convergence: the sums over
the roots of unity, the inversion of the values at `j L` for the `δ`-th roots of unity `j`, and the
iterated recurrence. The analytic part is in `QOU/Transcendental/MathlibExt/QBorelLevel/`.
-/

namespace MathlibExt.QBorelLevel

open Finset

section Kernel

variable {R : Type*} [CommRing R]

/-- A kernel of level `δ` for `q`: `t (n - δ) = q ^ n * t n` for every integer `n`. -/
def IsLevelKernel (q : Rˣ) (δ : ℕ) (t : ℤ → R) : Prop :=
  ∀ n : ℤ, t (n - δ) = ((q ^ n : Rˣ) : R) * t n

theorem IsLevelKernel.neg_add {q : Rˣ} {δ : ℕ} {t : ℤ → R} (h : IsLevelKernel q δ t) (n : ℤ) :
    t (-(n + δ)) = ((q ^ (-n) : Rˣ) : R) * t (-n) := by
  rw [← h (-n)]; congr 1; ring

/-- The coefficients `q^{-n(n+1)/2}` of `θ` are a kernel of level one. -/
theorem isLevelKernel_theta (q : Rˣ) :
    IsLevelKernel q 1 (fun n => ((q ^ (-(n * (n + 1) / 2)) : Rˣ) : R)) := by
  intro n
  beta_reduce
  rw [← Units.val_mul, ← zpow_add]
  congr 2
  have h : n * (n + 1) = (n - 1) * n + n * 2 := by ring
  push_cast
  rw [h, Int.add_mul_ediv_right _ _ (by norm_num), sub_add_cancel]
  ring

end Kernel

section Roots

variable {R : Type*} [CommRing R] [IsDomain R]

/-- The sum of `j ^ m` over the `δ`-th roots of unity `j` is `δ` when `δ` divides `m`, and zero
otherwise. -/
theorem sum_zpow_root {ζ : Rˣ} {δ : ℕ} (hζ : IsPrimitiveRoot ζ δ) (m : ℤ) :
    ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * m) : Rˣ) : R) = if (δ : ℤ) ∣ m then (δ : R) else 0 := by
  have e : ∀ j : ℕ, ((ζ ^ ((j : ℤ) * m) : Rˣ) : R) = ((ζ ^ m : Rˣ) : R) ^ j := by
    intro j
    rw [mul_comm, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]
  simp only [e]
  split_ifs with h
  · rw [(hζ.zpow_eq_one_iff_dvd m).2 h]; simp
  · have h1 : ((ζ ^ m : Rˣ) : R) - 1 ≠ 0 := by
      intro h0
      apply h
      rw [← hζ.zpow_eq_one_iff_dvd]
      exact Units.ext (sub_eq_zero.1 h0)
    have h2 : ((ζ ^ m : Rˣ) : R) ^ δ = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast,
        hζ.pow_eq_one, one_zpow, Units.val_one]
    have h3 := mul_geom_sum ((ζ ^ m : Rˣ) : R) δ
    rw [h2, sub_self] at h3
    exact (mul_eq_zero.1 h3).resolve_left h1

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- The inversion formula: `∑_r i^{N+r} ∑_j j^{-(N+r)} w_j = δ w_i`, where `r` runs over `δ`
consecutive integers and `j` over the `δ`-th roots of unity. -/
theorem sum_root_inversion {ζ : Rˣ} {δ : ℕ} (hζ : IsPrimitiveRoot ζ δ) (w : ℕ → M) (N : ℤ)
    {i : ℕ} (hi : i ∈ range δ) : ∑ r ∈ range δ, ((ζ ^ ((i : ℤ) * (N + r)) : Rˣ) : R) •
      ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -(N + r)) : Rˣ) : R) • w j = (δ : R) • w i := by
  simp only [smul_sum, smul_smul, ← Units.val_mul, ← zpow_add]
  rw [sum_comm]
  have e : ∀ j ∈ range δ, ∑ r ∈ range δ,
      ((ζ ^ ((i : ℤ) * (N + r) + (j : ℤ) * -(N + r)) : Rˣ) : R) • w j
        = if j = i then (δ : R) • w j else 0 := by
    intro j hj
    have e1 : ∀ r : ℕ, ((ζ ^ ((i : ℤ) * (N + r) + (j : ℤ) * -(N + r)) : Rˣ) : R)
        = ((ζ ^ (((i : ℤ) - j) * N) : Rˣ) : R) * ((ζ ^ ((r : ℤ) * (i - j)) : Rˣ) : R) := by
      intro r; rw [← Units.val_mul, ← zpow_add]; congr 2; ring
    simp only [e1, ← sum_smul, ← mul_sum, sum_zpow_root hζ]
    rw [mem_range] at hi hj
    by_cases hij : j = i
    · subst hij; simp
    · have : ¬ (δ : ℤ) ∣ (i : ℤ) - j := by
        intro hd
        have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; omega)
        omega
      simp [this, hij]
  rw [sum_congr rfl e, sum_ite_eq' (range δ) i, if_pos hi]

/-- If `∑ j^{-n} w_j = 0` for `δ` consecutive integers `n`, then `δ w_i = 0` for every `i`. -/
theorem smul_eq_zero_of_sum_root {ζ : Rˣ} {δ : ℕ} (hζ : IsPrimitiveRoot ζ δ) (w : ℕ → M) (N : ℤ)
    (h : ∀ r ∈ range δ, ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -(N + r)) : Rˣ) : R) • w j = 0)
    {i : ℕ} (hi : i ∈ range δ) : (δ : R) • w i = 0 := by
  rw [← sum_root_inversion hζ w N hi]
  exact sum_eq_zero fun r hr => by rw [h r hr, smul_zero]

end Roots

section Recurrence

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The recurrence `G (n - δ) - Λ (G n) = V n`, iterated `K` times. -/
theorem recurrence_iterate (Λ : M →ₗ[R] M) (δ : ℕ) (G V : ℤ → M)
    (h : ∀ n, G (n - δ) - Λ (G n) = V n) (n : ℤ) (K : ℕ) :
    G n = ∑ k ∈ range K, (Λ ^ k) (V (n + (k + 1) * δ)) + (Λ ^ K) (G (n + K * δ)) := by
  induction K with
  | zero => simp
  | succ K ih =>
    have h1 := h (n + (K + 1) * δ)
    rw [show n + ((K : ℤ) + 1) * δ - δ = n + K * δ by ring] at h1
    rw [ih, sum_range_succ, ← h1, map_sub, pow_succ, Module.End.mul_apply]
    push_cast
    abel

/-- The q-Borel transform turns the equation `z^δ σ_q F - Λ F = U` into
`G (n - δ) - Λ (G n) = V n`, with `G n = t₋ₙ Fₙ` and `V n = t₋ₙ Uₙ`. -/
theorem borel_recurrence_iff {q : Rˣ} {δ : ℕ} {t : ℤ → R} (ht : IsLevelKernel q δ t)
    (hu : ∀ n, IsUnit (t n)) (Λ : M →ₗ[R] M) (F U : ℤ → M) (n : ℤ) :
    ((q ^ (n - δ) : Rˣ) : R) • F (n - δ) - Λ (F n) = U n ↔
      t (-(n - δ)) • F (n - δ) - Λ (t (-n) • F n) = t (-n) • U n := by
  have e : t (-(n - δ)) = t (-n) * ((q ^ (n - δ) : Rˣ) : R) := by
    have h := ht.neg_add (n - δ)
    rw [sub_add_cancel] at h
    rw [h, mul_right_comm, ← Units.val_mul, ← zpow_add]
    simp
  rw [e, mul_smul, map_smul, ← smul_sub]
  exact ((hu (-n)).smul_left_cancel).symm

end Recurrence

end MathlibExt.QBorelLevel
