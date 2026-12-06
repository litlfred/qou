import Mathlib.Tactic

/-!
# The algebra under the Whitehead sharp band

Moved out of `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` by the per-theorem
strangler (owner ruling 2026-12-06: archimedean excess counts as debt).  Everything here is
stated for an abstract commutative ring (or ordered field), with the grid `j ↦ 2 sin(jπ/N)` replaced
by an arbitrary `a : ℕ → R`.  The one archimedean input of the sharp band is that this grid is
reflection-symmetric, `a (N − j) = a j`, and that the log-concave term sequence peaks at `⌊M/2⌋`;
both enter as hypotheses.

* `prod_Icc_succ_shift`  — the quantum-binomial ratio, `S_{k+1}/S_k = (a_{k+M+1}/a_{k+1})²`.
* `prod_Icc_reflect`     — `j ↦ (2M+1) − j` maps the window `(M−k, 2M−k]` onto `(k, k+M]`.
* `sym_split`            — `Σ_{k ≤ M} S_k = 2·Σ_{m} S_{⌊M/2⌋+m} − E`, `0 ≤ E ≤ 2 S_{⌊M/2⌋}`.
* `sin_sub_mul_sin_add_of_sq_add_sq` — `(s₁c₂ − c₁s₂)(s₁c₂ + c₁s₂) = s₁² − s₂²`.
* `half_sum_shift`, `offset_peak_add` — the exact angle bookkeeping `σ = π/4 + h/4`,
  `t_{k₀+j} = (2j + (2k₀ + 1 − M))·h/2`.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadBand

open Finset

/-- **Ratio recurrence.**  Shifting the window `(k, k+M]` by one multiplies the product by
`f(k+M+1)/f(k+1)`. -/
theorem prod_Icc_succ_shift {R : Type*} [CommRing R] (f : ℕ → R) (M k : ℕ) :
    (∏ j ∈ Icc (k + 1 + 1) (k + 1 + M), f j) * f (k + 1)
      = (∏ j ∈ Icc (k + 1) (k + M), f j) * f (k + M + 1) := by
  have htop : ∏ j ∈ Icc (k + 1) (k + M + 1), f j
      = (∏ j ∈ Icc (k + 1) (k + M), f j) * f (k + M + 1) :=
    Finset.prod_Icc_succ_top (by omega) f
  have hbot : ∏ j ∈ Icc (k + 1) (k + M + 1), f j
      = f (k + 1) * ∏ j ∈ Icc (k + 1 + 1) (k + 1 + M), f j := by
    rw [Finset.Icc_eq_cons_Ioc (by omega), Finset.prod_cons, ← Finset.Icc_succ_left_eq_Ioc,
      Nat.succ_eq_succ, show (k + 1).succ = k + 1 + 1 from rfl,
      show k + M + 1 = k + 1 + M by omega]
  calc (∏ j ∈ Icc (k + 1 + 1) (k + 1 + M), f j) * f (k + 1)
      = ∏ j ∈ Icc (k + 1) (k + M + 1), f j := by rw [hbot]; ring
    _ = (∏ j ∈ Icc (k + 1) (k + M), f j) * f (k + M + 1) := htop

/-- **Reflection of the window product.**  If `f (N − j) = f j` for `N = 2M+1`, the window
products at `M − k` and `k` agree. -/
theorem prod_Icc_reflect {R : Type*} [CommMonoid R] (f : ℕ → R) {M k : ℕ} (hk : k ≤ M)
    (hf : ∀ j, j ≤ 2 * M + 1 → f ((2 * M + 1) - j) = f j) :
    ∏ j ∈ Icc (M - k + 1) (M - k + M), f j = ∏ j ∈ Icc (k + 1) (k + M), f j := by
  refine Finset.prod_nbij' (fun j => (2 * M + 1) - j) (fun j => (2 * M + 1) - j)
    ?_ ?_ ?_ ?_ ?_
  · intro j hj; simp only [Finset.mem_Icc] at hj ⊢; omega
  · intro j hj; simp only [Finset.mem_Icc] at hj ⊢; omega
  · intro j hj; simp only [Finset.mem_Icc] at hj; dsimp only; omega
  · intro j hj; simp only [Finset.mem_Icc] at hj; dsimp only; omega
  · intro j hj
    simp only [Finset.mem_Icc] at hj
    dsimp only
    exact (hf j (by omega)).symm

/-- **The symmetric split.**  For a positive reflection-symmetric sequence `S` on `0..M` with
`S (⌊M/2⌋ + m) ≤ S ⌊M/2⌋`, the sum is twice the right half minus a middle correction
`E ∈ [0, 2 S ⌊M/2⌋]`. -/
theorem sym_split {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    (S : ℕ → R) (M : ℕ)
    (hrefl : ∀ k, k ≤ M → S (M - k) = S k) (hpos : ∀ k, k ≤ M → 0 < S k)
    (hpk : ∀ m, M / 2 + m ≤ M → S (M / 2 + m) ≤ S (M / 2)) :
    ∃ E : R, 0 ≤ E ∧ E ≤ 2 * S (M / 2)
      ∧ ∑ k ∈ range (M + 1), S k
        = 2 * ∑ m ∈ range (M + 1 - M / 2), S (M / 2 + m) - E := by
  set k₀ := M / 2 with hk₀
  have hk₀M : 2 * k₀ ≤ M := by omega
  have hk₀M' : M ≤ 2 * k₀ + 1 := by omega
  set e := M + 1 - 2 * k₀ with he
  have hP : ∑ k ∈ range (M + 1), S k
      = ∑ x ∈ range k₀, S x + ∑ m ∈ range (M + 1 - k₀), S (k₀ + m) := by
    rw [show M + 1 = k₀ + (M + 1 - k₀) by omega, Finset.sum_range_add]
    congr 1
    refine Finset.sum_congr (by congr 1; omega) fun x _ => rfl
  have hB : ∑ x ∈ range k₀, S x = ∑ x ∈ range k₀, S (k₀ + e + x) := by
    rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hx' := Finset.mem_range.mp hx
    rw [← hrefl (k₀ - 1 - x) (by omega)]
    congr 1
    omega
  have hA : ∑ m ∈ range (M + 1 - k₀), S (k₀ + m)
      = ∑ m ∈ range e, S (k₀ + m) + ∑ x ∈ range k₀, S (k₀ + e + x) := by
    rw [show M + 1 - k₀ = e + k₀ by omega, Finset.sum_range_add]
    congr 1
    refine Finset.sum_congr rfl fun x _ => by congr 1; omega
  refine ⟨∑ m ∈ range e, S (k₀ + m), ?_, ?_, ?_⟩
  · exact Finset.sum_nonneg fun m hm =>
      (hpos _ (by have := Finset.mem_range.mp hm; omega)).le
  · have hle : ∀ m ∈ range e, S (k₀ + m) ≤ S k₀ := fun m hm => by
      have := Finset.mem_range.mp hm
      exact hpk m (by omega)
    have h1 := Finset.sum_le_sum hle
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at h1
    have he2 : (e : R) ≤ 2 := by exact_mod_cast (by omega : e ≤ 2)
    have hS0 : 0 < S k₀ := hpos _ (by omega)
    nlinarith
  · rw [hP, hB, hA]; ring

/-- `sin(σ−s)·sin(σ+s) = sin²σ − sin²s`, from the two Pythagorean identities. -/
theorem sin_sub_mul_sin_add_of_sq_add_sq {R : Type*} [CommRing R] (s₁ c₁ s₂ c₂ : R)
    (h₁ : s₁ ^ 2 + c₁ ^ 2 = 1) (h₂ : s₂ ^ 2 + c₂ ^ 2 = 1) :
    (s₁ * c₂ - c₁ * s₂) * (s₁ * c₂ + c₁ * s₂) = s₁ ^ 2 - s₂ ^ 2 := by
  have e1 : c₁ ^ 2 = 1 - s₁ ^ 2 := by linear_combination h₁
  have e2 : c₂ ^ 2 = 1 - s₂ ^ 2 := by linear_combination h₂
  linear_combination (s₁ ^ 2) * e2 - (s₂ ^ 2) * e1

/-- `σ = (M+1)h/2 = p/4 + h/4` for `h = p/(2M+1)`. -/
theorem half_sum_shift {R : Type*} [Field R] [CharZero R] (M : ℕ) (p : R) :
    ((M : R) + 1) * (p / ((2 * M + 1 : ℕ) : R)) / 2
      = p / 4 + p / ((2 * M + 1 : ℕ) : R) / 4 := by
  have hN : ((2 * M + 1 : ℕ) : R) ≠ 0 := by exact_mod_cast (by omega : 2 * M + 1 ≠ 0)
  push_cast at hN ⊢
  have hN' : (1 + (M : R) * 2) ≠ 0 := by intro h; apply hN; linear_combination h
  field_simp
  ring_nf
  field_simp
  ring

/-- The offset at `k₀ + j`: `(2(k₀+j) + 1 − M)·h/2 = (2j + (2k₀+1−M))·h/2`. -/
theorem offset_peak_add {R : Type*} [Field R] (M k₀ j : ℕ) (h : R) :
    (2 * ((k₀ + j : ℕ) : R) + 1 - M) * h / 2
      = ((2 * (j : R)) + (2 * (k₀ : R) + 1 - M)) * h / 2 := by
  push_cast; ring

end QOU.Core.WhiteheadBand
