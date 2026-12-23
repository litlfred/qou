import MathlibExt.RegularRootOfUnity
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Order.Group.Unbundled.Int
import Mathlib.Tactic

/-!
# The Temperley–Lieb / Hecke quotient at a root of unity has a nondegenerate `S`-matrix

Bean `hkmt` (restated, see below), parents `rtep`, `bwsc`.

## What is proved

Fix a commutative ring `R`, a level `k : ℕ`, put `ℓ = k + 2`, and let `ζ ∈ Rˣ` have order `2ℓ` with
`ζ^j − 1` not a zero divisor for `0 < j < 2ℓ` (`MathlibExt.RegularRoot`; in a domain, for instance
`ℤ[ζ]`, every primitive `2ℓ`-th root of unity is one). No field, no ordering, no `ℝ`,
no `ℂ`: everything is cyclotomic algebra over `R` (AGENTS.md §7c, base ring). The simple objects of
the semisimplified Temperley–Lieb category at `q = ζ` (equivalently, of the type-`A₁` quotient of the
Hecke category, Wenzl's quotient of `H_n(ζ²)` with at most two rows) are the Jones–Wenzl idempotents
`f_0, …, f_k`. Their Hopf-link (double-braiding Markov-trace) invariant is the quantum integer

    S_{ij} = [(i+1)(j+1)],      [n] = (ζⁿ − ζ⁻ⁿ)/(ζ − ζ⁻¹),

and the vacuum row is the quantum dimension `S_{0j} = [j+1]`. Here `[n]` is defined without
division, by `[0] = 0`, `[n+1] = ζⁿ + ζ⁻¹[n]` (so `[n] = ζ^{n−1} + ζ^{n−3} + ⋯ + ζ^{1−n}`), and
`(ζ − ζ⁻¹)[n] = ζⁿ − ζ⁻ⁿ` is proved (`qDelta_mul_qInt`).

* `tildeS_mul_tildeS` — the unnormalised kernel `S̃(a,b) = ζ^{ab} − ζ^{−ab}` satisfies
  `Σ_{c=1}^{ℓ−1} S̃(a,c)·S̃(c,b) = −2ℓ·δ_{ab}` for `1 ≤ a, b ≤ ℓ − 1`, **for every level `k`**.
* `sMatrix_mul_self` — the modular `S`-matrix `S_{ij} = [(i+1)(j+1)]` satisfies
  `(ζ − ζ⁻¹)²·S² = −2ℓ·1`, that is `S² = D²·1` with `D² = −2ℓ/(ζ − ζ⁻¹)²` in the fraction field.
* `globalDimSq_eq` — `(ζ − ζ⁻¹)²·Σ_{j=0}^{k} [j+1]² = −2ℓ`: the global dimension in closed form.
* `sMatrix_det_regular` — `det S` is not a zero divisor, so `S` is invertible over the total ring of
  fractions (and over `R`
  itself once `2ℓ` and `ζ − ζ⁻¹` are units, `isUnit_det_sMatrix`). Invertibility of `S` is exactly
  the nondegeneracy of the braiding: the semisimplified category is **modular** (Turaev,
  Bakalov–Kirillov Thm 3.1.17).

With `ω` a primitive `4ℓ`-th root and `ζ = ω²`, the twist `T = diag(ω^{(j+1)²})` and the quadratic
Gauss sum `G = Σ_{c<2ℓ} ω^{c²}`:

* `sMatrix_twist` — `δ·STS = −G·T⁻¹ST⁻¹`, `δ = ζ − ζ⁻¹` (completing the square in the Gauss sum).
* `sMatrix_tMatrix_cube` — `δ·(ST)³ = −G·S²`, i.e. `(ST)³ = p₊·S²` with `p₊ = −G/δ`. Together with
  `S² = D²·1` these are the defining relations of the projective `SL₂(ℤ)` representation.
* `gaussSum_regular` — `G` is not a zero divisor, so `p₊` is a genuine nonzero scalar.

Fusion, on dimensions `a = i + 1`:

* `tildeS_one_mul_cgChar` — the pointwise Clebsch–Gordan identity
  `S̃(1,x)·Σ_{s<min(a,b)} S̃(a+b−1−2s, x) = S̃(a,x)·S̃(b,x)`.
* `verlinde_fusion` — the **Verlinde formula** lands on the truncated Clebsch–Gordan rule:
  `Σ_x (S̃(a,x)S̃(b,x)/S̃(1,x))·S̃(x,c) = −2ℓ·N_{ab}^c` with `N_{ab}^c = 1` iff `|a−b| < c < a+b`,
  `a + b + c < 2ℓ` and `a + b + c` odd, and `0` otherwise (`fusionRule`).

The proofs use only that `ζ` is a regular root of order `2ℓ`: the full character sum over
`ℤ/2ℓ` is a geometric series, and the reflection `c ↦ 2ℓ − c` (which flips the sign of `S̃`) folds it
onto the `ℓ − 1` simples.

## Honest scope

* The identification of `[(i+1)(j+1)]` with the double-braiding Markov trace of the Jones–Wenzl
  idempotents is **derived from the corpus braiding** in `TLCableLoop.lean`
  (`cable_row_eq_sMatrix`, every row) and `TLBraidedModular.lean` (`braidS_eq_sMatrix`, the whole
  matrix, including the vacuum row from `vacuum_row_eq_sMatrix`), for any Markov trace with
  `δε = 1` on the Temperley–Lieb tower.
* `T_{jj} = ω^{(j+1)²} = ω·θ_j`: the twist `θ_j` of `p_{j−1}` is derived from the full twist and
  one framing curl per strand in `TLBraidedModular.ribbon_jw` (via `jw_mul_fullTwist`,
  `markov_curl`, `twist_eq_tMatrix`).
* Not proved here or there: that `f_0, …, f_k` (the vacuum and `p_0, …, p_{k−1}`) are exactly
  the simple objects of the semisimplified quotient category. The statements are about the projectors and their traces.
* This file is about the root-of-unity quotient. At a generic `q` (for instance real `q > 1`) every
  `[n]` is nonzero, the category has infinitely many simples and is **not** modular
  (`HeckeRealVsRootOfUnityModularity.lean`). The restatement of `hkmt` to the quotient follows the
  2026-11-22 applicability review recorded in the bean.

Refs:
- [turaev1994] Quantum invariants of knots and 3-manifolds, ch. II.
- [bakalovkirillov2001] Lectures on tensor categories and modular functors, §3.1, §3.3.
- [kirbymelvin1991] The 3-manifold invariants of Witten and Reshetikhin–Turaev for sl(2, C).
-/

namespace QOU.HeckeTemperleyLieb.TLRootOfUnity

open Finset MathlibExt

variable {R : Type*} [CommRing R]

/-- `ζ^x·ζ^y = ζ^{x+y}` on values of units. -/
theorem val_zpow_mul_val_zpow (ζ : Rˣ) (x y : ℤ) :
    ((ζ ^ x : Rˣ) : R) * ((ζ ^ y : Rˣ) : R) = ((ζ ^ (x + y) : Rˣ) : R) := by
  rw [← Units.val_mul, ← zpow_add]

/-- Unnormalised `S`-kernel `S̃(a,b) = ζ^{ab} − ζ^{−ab}`, so `S̃(a,b) = (ζ − ζ⁻¹)·[ab]`. -/
def tildeS (ζ : Rˣ) (a b : ℕ) : R :=
  ((ζ ^ ((a : ℤ) * b) : Rˣ) : R) - ((ζ ^ (-((a : ℤ) * b)) : Rˣ) : R)

/-- **Character sum.** For a primitive `N`-th root of unity and any integer `m`,
`Σ_{c<N} ζ^{mc}` is `N` if `N ∣ m` and `0` otherwise. -/
theorem sum_zpow_mul {ζ : Rˣ} {N : ℕ} (hζ : RegularRoot ζ N) (m : ℤ) :
    ∑ c ∈ range N, ((ζ ^ (m * c) : Rˣ) : R) = if (N : ℤ) ∣ m then (N : R) else 0 := by
  have hterm : ∀ c : ℕ, ((ζ ^ (m * c) : Rˣ) : R) = (((ζ ^ m : Rˣ) : R)) ^ c := by
    intro c; rw [zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]
  simp_rw [hterm]
  split_ifs with hdvd
  · have h1 : ζ ^ m = 1 := (hζ.primitive.zpow_eq_one_iff_dvd m).mpr hdvd
    simp [h1]
  · rcases Nat.eq_zero_or_pos N with rfl | hN0
    · simp
    have hN : (((ζ ^ m : Rˣ) : R)) ^ N = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul,
        zpow_natCast, hζ.primitive.pow_eq_one, one_zpow, Units.val_one]
    have hgeom := geom_sum_mul (((ζ ^ m : Rˣ) : R)) N
    rw [hN, sub_self] at hgeom
    exact mem_nonZeroDivisors_iff_right.1 (hζ.zpow_regular hN0 hdvd) _ hgeom

/-- Pointwise expansion of `S̃(a,c)·S̃(c,b)` into four characters. -/
theorem tildeS_mul_expand (ζ : Rˣ) (a b c : ℕ) :
    tildeS ζ a c * tildeS ζ c b =
      ((ζ ^ (((a : ℤ) + b) * c) : Rˣ) : R) + ((ζ ^ (-((a : ℤ) + b) * c) : Rˣ) : R)
        - ((ζ ^ (((a : ℤ) - b) * c) : Rˣ) : R) - ((ζ ^ (((b : ℤ) - a) * c) : Rˣ) : R) := by
  unfold tildeS
  simp only [sub_mul, mul_sub, val_zpow_mul_val_zpow]
  ring_nf

/-- **Full character sum** over `ℤ/N`. -/
theorem sum_tildeS_mul_full {ζ : Rˣ} {N : ℕ} (hζ : RegularRoot ζ N) (a b : ℕ) :
    ∑ c ∈ range N, tildeS ζ a c * tildeS ζ c b =
      (if (N : ℤ) ∣ ((a : ℤ) + b) then (N : R) else 0)
        + (if (N : ℤ) ∣ (-((a : ℤ) + b)) then (N : R) else 0)
        - (if (N : ℤ) ∣ ((a : ℤ) - b) then (N : R) else 0)
        - (if (N : ℤ) ∣ ((b : ℤ) - a) then (N : R) else 0) := by
  simp_rw [tildeS_mul_expand, sum_sub_distrib, sum_add_distrib, sum_zpow_mul hζ]

/-- `S̃(a,0) = 0`. -/
@[simp] theorem tildeS_zero_right (ζ : Rˣ) (a : ℕ) : tildeS ζ a 0 = 0 := by simp [tildeS]

/-- `S̃` is symmetric. -/
theorem tildeS_comm (ζ : Rˣ) (a b : ℕ) : tildeS ζ a b = tildeS ζ b a := by
  unfold tildeS; rw [mul_comm]

/-- **Reflection** `c ↦ N − c` flips the sign of `S̃`. -/
theorem tildeS_reflect {ζ : Rˣ} {N : ℕ} (hζ : IsPrimitiveRoot ζ N) (a c : ℕ)
    (hc : c ≤ N) : tildeS ζ a (N - c) = -tildeS ζ a c := by
  have h1 : ζ ^ ((a : ℤ) * N) = 1 :=
    (hζ.zpow_eq_one_iff_dvd _).mpr (dvd_mul_left _ _)
  have h2 : ζ ^ (-((a : ℤ) * N)) = 1 := by rw [zpow_neg, h1, inv_one]
  unfold tildeS
  rw [Nat.cast_sub hc]
  have e1 : (a : ℤ) * ((N : ℤ) - c) = (a : ℤ) * N + (-((a : ℤ) * c)) := by ring
  have e2 : -((a : ℤ) * ((N : ℤ) - c)) = -((a : ℤ) * N) + (a : ℤ) * c := by ring
  rw [e2, e1, zpow_add, zpow_add, h1, h2, one_mul, one_mul]
  ring

/-- `ζ^ℓ = −1` for a primitive `2ℓ`-th root of unity. -/
theorem pow_half_eq_neg_one {ζ : Rˣ} {ℓ : ℕ} (hℓ : 0 < ℓ) (hζ : RegularRoot ζ (2 * ℓ)) :
    ζ ^ ℓ = -1 := hζ.pow_half hℓ

/-- The kernel vanishes on the boundary weight `a = ℓ`: `S̃(ℓ, b) = 0`. -/
theorem tildeS_half_left {ζ : Rˣ} {ℓ : ℕ} (hℓ : 0 < ℓ) (hζ : RegularRoot ζ (2 * ℓ)) (b : ℕ) :
    tildeS ζ ℓ b = 0 := by
  have hm : ζ ^ (ℓ : ℤ) = -1 := by rw [zpow_natCast]; exact pow_half_eq_neg_one hℓ hζ
  unfold tildeS
  rw [show -((ℓ : ℤ) * b) = (ℓ : ℤ) * (-(b : ℤ)) by ring, zpow_mul, zpow_mul, hm, zpow_neg,
    ← inv_zpow, inv_neg_one, sub_self]

/-- **Folding.** For a primitive `2(k+2)`-th root, the full character sum is twice the sum over the
`k + 1` simple weights `1, …, k+1`. -/
theorem sum_full_eq_two_mul_half {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2)))
    (a b : ℕ) :
    ∑ c ∈ range (2 * (k + 2)), tildeS ζ a c * tildeS ζ c b =
      2 * ∑ j ∈ range (k + 1), tildeS ζ a (j + 1) * tildeS ζ (j + 1) b := by
  set N := 2 * (k + 2) with hNdef
  set f : ℕ → R := fun c => tildeS ζ a c * tildeS ζ c b with hf
  have hrefl : ∀ c, c ≤ N → f (N - c) = f c := by
    intro c hc
    simp only [hf]
    rw [tildeS_reflect hζ.primitive a c hc, tildeS_comm ζ (N - c) b,
      tildeS_reflect hζ.primitive b c hc,
      tildeS_comm ζ b c]
    ring
  have hsplit : N = (k + 3) + (k + 1) := by omega
  change ∑ c ∈ range N, f c = 2 * ∑ j ∈ range (k + 1), f (j + 1)
  rw [hsplit, sum_range_add, sum_range_succ', sum_range_succ]
  have hf0 : f 0 = 0 := by simp [hf]
  have hfl : f (k + 1 + 1) = 0 := by
    simp only [hf]
    rw [show k + 1 + 1 = k + 2 by omega, tildeS_half_left (by omega) hζ b, mul_zero]
  rw [hf0, hfl, add_zero, add_zero]
  have hsecond : ∑ c ∈ range (k + 1), f (k + 3 + c) = ∑ j ∈ range (k + 1), f (j + 1) := by
    rw [← sum_range_reflect (fun j => f (j + 1)) (k + 1)]
    apply sum_congr rfl
    intro c hc
    rw [mem_range] at hc
    rw [← hrefl (k + 3 + c) (by omega)]
    congr 1
    omega
  rw [hsecond]; ring

/-- `2(k+2)` is not a zero divisor when `R` holds a regular root of order `2(k+2)`. -/
theorem natCast_two_ell_regular {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2))) :
    (2 * ((k : R) + 2)) ∈ nonZeroDivisors R := by
  have h := hζ.natCast_regular (by omega)
  push_cast at h; exact h

theorem two_regular {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2))) :
    (2 : R) ∈ nonZeroDivisors R :=
  (mul_mem_nonZeroDivisors (a := (2 : R)) (b := (k : R) + 2)).1 (natCast_two_ell_regular k hζ) |>.1

/-- Cancelling a factor that is not a zero divisor. -/
theorem cancel_regular {a b c : R} (ha : a ∈ nonZeroDivisors R) (h : a * b = a * c) : b = c :=
  (mul_cancel_left_mem_nonZeroDivisors ha).1 h

/-- **Nondegeneracy kernel, every level.** For `i, m ≤ k` and `ζ` a primitive `2(k+2)`-th root of
unity, `Σ_{j=0}^{k} S̃(i+1, j+1)·S̃(j+1, m+1) = −2(k+2)·δ_{im}`. -/
theorem tildeS_mul_tildeS {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2)))
    {i m : ℕ} (hi : i ≤ k) (hm : m ≤ k) :
    ∑ j ∈ range (k + 1), tildeS ζ (i + 1) (j + 1) * tildeS ζ (j + 1) (m + 1) =
      if i = m then -(2 * ((k : R) + 2)) else 0 := by
  have h2 := two_regular k hζ
  have hfull := sum_tildeS_mul_full hζ (i + 1) (m + 1)
  rw [sum_full_eq_two_mul_half k hζ] at hfull
  have hc1 : ¬ ((2 * (k + 2) : ℕ) : ℤ) ∣ (((i + 1 : ℕ) : ℤ) + ((m + 1 : ℕ) : ℤ)) := by
    intro h
    have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> push_cast <;> omega)
    push_cast at this; omega
  have hc2 : ¬ ((2 * (k + 2) : ℕ) : ℤ) ∣ (-(((i + 1 : ℕ) : ℤ) + ((m + 1 : ℕ) : ℤ))) := by
    rw [Int.dvd_neg]; exact hc1
  have hc3 : ((2 * (k + 2) : ℕ) : ℤ) ∣ (((i + 1 : ℕ) : ℤ) - ((m + 1 : ℕ) : ℤ)) ↔ i = m := by
    constructor
    · intro h
      have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> push_cast <;> omega)
      push_cast at this; omega
    · rintro rfl; simp
  have hc4 : ((2 * (k + 2) : ℕ) : ℤ) ∣ (((m + 1 : ℕ) : ℤ) - ((i + 1 : ℕ) : ℤ)) ↔ i = m := by
    rw [← dvd_neg, neg_sub]; exact hc3
  rw [if_neg hc1, if_neg hc2] at hfull
  by_cases him : i = m
  · rw [if_pos (hc3.mpr him), if_pos (hc4.mpr him)] at hfull
    rw [if_pos him]
    have : (2 : R) * (∑ j ∈ range (k + 1), tildeS ζ (i + 1) (j + 1) * tildeS ζ (j + 1) (m + 1))
        = 2 * (-(2 * ((k : R) + 2))) := by rw [hfull]; push_cast; ring
    exact cancel_regular h2 this
  · rw [if_neg (fun h => him (hc3.mp h)), if_neg (fun h => him (hc4.mp h))] at hfull
    rw [if_neg him]
    have : (2 : R) * (∑ j ∈ range (k + 1), tildeS ζ (i + 1) (j + 1) * tildeS ζ (j + 1) (m + 1))
        = 2 * 0 := by rw [hfull]; ring
    exact cancel_regular h2 this

/-! ### Normalised modular data (no division) -/

/-- `ζ − ζ⁻¹`, the denominator of the quantum integers. -/
def qDelta (ζ : Rˣ) : R := (ζ : R) - ((ζ⁻¹ : Rˣ) : R)

/-- `ζ − ζ⁻¹ = ζ⁻¹(ζ² − 1)` is not a zero divisor for a regular root of order `2(k+2) > 2`. -/
theorem qDelta_regular {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2))) :
    qDelta ζ ∈ nonZeroDivisors R := by
  have e : qDelta ζ = ((ζ⁻¹ : Rˣ) : R) * ((ζ : R) ^ 2 - 1) := by
    unfold qDelta; linear_combination (-(ζ : R)) * ζ.inv_mul
  rw [e]
  exact mul_mem ζ⁻¹.isUnit.mem_nonZeroDivisors (hζ.regular 2 two_pos (by omega))

/-- The balanced quantum integer, division-free: `[0] = 0`, `[n+1] = ζⁿ + ζ⁻¹·[n]`, so
`[n] = ζ^{n−1} + ζ^{n−3} + ⋯ + ζ^{1−n}`. -/
def qIntBal (ζ : Rˣ) : ℕ → R
  | 0 => 0
  | n + 1 => ((ζ ^ (n : ℤ) : Rˣ) : R) + ((ζ⁻¹ : Rˣ) : R) * qIntBal ζ n

/-- `(ζ − ζ⁻¹)·[n] = ζⁿ − ζ⁻ⁿ`. -/
theorem qDelta_mul_qInt (ζ : Rˣ) (n : ℕ) :
    qDelta ζ * qIntBal ζ n = ((ζ ^ (n : ℤ) : Rˣ) : R) - ((ζ ^ (-(n : ℤ)) : Rˣ) : R) := by
  induction n with
  | zero => simp [qIntBal]
  | succ n ih =>
    simp only [qIntBal]
    have hz : (ζ : R) = ((ζ ^ (1 : ℤ) : Rˣ) : R) := by rw [zpow_one]
    have hzi : ((ζ⁻¹ : Rˣ) : R) = ((ζ ^ (-1 : ℤ) : Rˣ) : R) := by rw [zpow_neg_one]
    rw [mul_add, mul_left_comm, ih]
    unfold qDelta
    rw [hz, hzi]
    simp only [sub_mul, mul_sub, val_zpow_mul_val_zpow]
    push_cast
    ring_nf

theorem tildeS_eq_qDelta_mul_qInt (ζ : Rˣ) (a b : ℕ) :
    tildeS ζ a b = qDelta ζ * qIntBal ζ (a * b) := by
  rw [qDelta_mul_qInt]; unfold tildeS; push_cast; rfl

/-- The **modular `S`-matrix** of the level-`k` quotient, `S_{ij} = [(i+1)(j+1)]`, on the simples
`f_0, …, f_k` (Hopf-link normalisation, `S_{00} = 1`). -/
def sMatrix (ζ : Rˣ) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) R :=
  fun i j => qIntBal ζ ((i.val + 1) * (j.val + 1))

/-- **`S² = D²·1`, cleared of denominators:** `(ζ − ζ⁻¹)²·S² = −2(k+2)·1`. Charge conjugation is
trivial for type `A₁`, so this is the full `S² = D²·C` relation. -/
theorem sMatrix_mul_self {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2))) :
    qDelta ζ ^ 2 • (sMatrix ζ k * sMatrix ζ k) =
      (-(2 * ((k : R) + 2))) • (1 : Matrix (Fin (k + 1)) (Fin (k + 1)) R) := by
  ext i m
  simp only [Matrix.smul_apply, Matrix.mul_apply, Matrix.one_apply, smul_eq_mul, sMatrix,
    mul_sum]
  have key := tildeS_mul_tildeS k hζ (Nat.lt_succ_iff.mp i.isLt) (Nat.lt_succ_iff.mp m.isLt)
  rw [Fin.sum_univ_eq_sum_range (fun j => qDelta ζ ^ 2 * (qIntBal ζ ((i.val + 1) * (j + 1)) *
      qIntBal ζ ((j + 1) * (m.val + 1)))) (k + 1)]
  have hsum : ∑ j ∈ range (k + 1), qDelta ζ ^ 2 * (qIntBal ζ ((i.val + 1) * (j + 1)) *
      qIntBal ζ ((j + 1) * (m.val + 1))) =
      ∑ j ∈ range (k + 1), tildeS ζ (i.val + 1) (j + 1) * tildeS ζ (j + 1) (m.val + 1) := by
    apply sum_congr rfl; intro j _
    rw [tildeS_eq_qDelta_mul_qInt, tildeS_eq_qDelta_mul_qInt]; ring
  rw [hsum, key]
  by_cases h : i = m
  · subst h; simp
  · have hv : i.val ≠ m.val := fun hv => h (Fin.ext hv)
    simp [h, hv]

/-- **Global dimension in closed form:** `(ζ − ζ⁻¹)²·Σ_{j=0}^{k} [j+1]² = −2(k+2)`. This is the
`(0,0)` entry of `S² = D²·1`, since `S_{0j} = [j+1]` is the quantum dimension of `f_j`. -/
theorem globalDimSq_eq {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2))) :
    qDelta ζ ^ 2 * ∑ j ∈ range (k + 1), qIntBal ζ (j + 1) ^ 2 = -(2 * ((k : R) + 2)) := by
  have h := congrFun (congrFun (sMatrix_mul_self k hζ) 0) 0
  simp only [Matrix.smul_apply, Matrix.mul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one,
    sMatrix, Fin.val_zero, zero_add, one_mul] at h
  rw [← h, Fin.sum_univ_eq_sum_range (fun j => qIntBal ζ (j + 1) * qIntBal ζ (j + 1))]
  congr 1; apply sum_congr rfl; intro j _; ring

/-- **Modularity (nondegeneracy).** `det S` is not a zero divisor, for every level `k` and every
commutative ring holding a regular root of order `2(k+2)`; so `S` is invertible over the total ring
of fractions. -/
theorem sMatrix_det_regular {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2))) :
    (sMatrix ζ k).det ∈ nonZeroDivisors R := by
  have h := congrArg Matrix.det (sMatrix_mul_self k hζ)
  rw [Matrix.det_smul, Matrix.det_smul, Matrix.det_mul, Matrix.det_one, mul_one,
    Fintype.card_fin] at h
  have hr : (-(2 * ((k : R) + 2))) ^ (k + 1) ∈ nonZeroDivisors R := by
    rw [neg_pow]
    exact mul_mem (isUnit_one.neg.pow _).mem_nonZeroDivisors
      (pow_mem (natCast_two_ell_regular k hζ) _)
  rw [← h] at hr
  exact (mul_mem_nonZeroDivisors.1 (mul_mem_nonZeroDivisors.1 hr).2).1

/-- Over `R` itself, `S` is invertible as soon as `2(k+2)` and `ζ − ζ⁻¹` are units (for instance
over `ℤ[ζ, 1/2ℓ]`, or any field). -/
theorem isUnit_det_sMatrix {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2)))
    (hℓ : IsUnit (2 * ((k : R) + 2))) (hδ : IsUnit (qDelta ζ)) :
    IsUnit (sMatrix ζ k).det := by
  obtain ⟨u, hu⟩ := hℓ
  obtain ⟨d, hd⟩ := hδ
  have h := sMatrix_mul_self k hζ
  rw [← hd, ← hu] at h
  apply Matrix.isUnit_det_of_right_inverse
    (B := (-(((u⁻¹ : Rˣ) : R) * (d : R) ^ 2)) • sMatrix ζ k)
  rw [Matrix.mul_smul, show (-(((u⁻¹ : Rˣ) : R) * (d : R) ^ 2)) =
      (-((u⁻¹ : Rˣ) : R)) * (d : R) ^ 2 by ring, ← smul_smul, h, smul_smul,
    show -((u⁻¹ : Rˣ) : R) * -(u : R) = ((u⁻¹ * u : Rˣ) : R) by push_cast; ring,
    inv_mul_cancel, Units.val_one, one_smul]

/-- `2` is a primitive `4`-th root of unity in `𝔽₅` (`2² = −1`). -/
theorem two_isPrimitiveRoot_four_zmod5 : IsPrimitiveRoot (2 : ZMod 5) 4 := by
  refine IsPrimitiveRoot.mk_of_lt (2 : ZMod 5) (by norm_num) (by decide) ?_
  intro l h0 hl
  interval_cases l <;> decide

instance fact_prime_five : Fact (Nat.Prime 5) := ⟨by norm_num⟩

/-- The unit `2 ∈ 𝔽₅ˣ`. -/
def two5 : (ZMod 5)ˣ := ⟨2, 3, by decide, by decide⟩

/-- **Non-vacuity.** The hypotheses are satisfiable: at level `k = 0` over `𝔽₅` with `ζ = 2`, the
theorem applies, so nothing above is conditional on `False`. -/
example : (sMatrix two5 0).det ≠ 0 :=
  nonZeroDivisors.ne_zero (sMatrix_det_regular 0 (IsPrimitiveRoot.regularRoot
    (IsPrimitiveRoot.coe_units_iff.mp (by simpa [two5] using two_isPrimitiveRoot_four_zmod5))))

/-! ### The twist and the relation `(ST)³ = p₊·S²`

Fix `ω ∈ Rˣ` a primitive `4ℓ`-th root of unity and put `ζ = ω²` (a primitive `2ℓ`-th root). The
diagonal twist matrix is `T_{jj} = ω^{(j+1)²} = ω·θ_j`, where `θ_j = ω^{j(j+2)}` is the ribbon twist
of `f_j` (Kirby–Melvin, cited); the common factor `ω` only rescales the projective constant. The
**quadratic Gauss sum** is `G = Σ_{c=0}^{2ℓ−1} ω^{c²}`. -/

/-- The twist entry `ω^{a²}`. -/
def thetaW (ω : Rˣ) (a : ℕ) : R := ((ω ^ ((a : ℤ) ^ 2) : Rˣ) : R)

/-- The inverse twist entry `ω^{−a²}`. -/
def thetaInv (ω : Rˣ) (a : ℕ) : R := ((ω ^ (-((a : ℤ) ^ 2)) : Rˣ) : R)

/-- The quadratic Gauss sum `G = Σ_{c<N} ω^{c²}`. -/
def gaussSum (ω : Rˣ) (N : ℕ) : R := ∑ c ∈ range N, ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R)

theorem thetaInv_mul_thetaW (ω : Rˣ) (a : ℕ) : thetaInv ω a * thetaW ω a = 1 := by
  unfold thetaInv thetaW; rw [val_zpow_mul_val_zpow, neg_add_cancel, zpow_zero, Units.val_one]

/-- Shifting the index of a full-period sum by one changes nothing. -/
theorem sum_range_shift_one {N : ℕ} (g : ℤ → R) (hg : ∀ t, g (t + N) = g t) :
    ∑ c ∈ range N, g ((c : ℤ) + 1) = ∑ c ∈ range N, g c := by
  have h1 := sum_range_succ' (fun c : ℕ => g c) N
  have h2 := sum_range_succ (fun c : ℕ => g c) N
  simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero] at h1
  rw [h1] at h2
  have h0 : g (N : ℤ) = g 0 := by simpa using hg 0
  rw [h0] at h2
  exact add_right_cancel h2

theorem sum_range_shift_nat {N : ℕ} (g : ℤ → R) (hg : ∀ t, g (t + N) = g t) (n : ℕ) :
    ∑ c ∈ range N, g ((c : ℤ) + n) = ∑ c ∈ range N, g c := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := sum_range_shift_one (fun t => g (t + n)) (fun t => by
      show g (t + N + n) = g (t + n)
      rw [show t + (N : ℤ) + n = (t + n) + N by ring]; exact hg _)
    rw [← ih, ← h]
    apply sum_congr rfl; intro c _; push_cast; ring_nf

/-- Shifting the index of a full-period sum by any integer changes nothing. -/
theorem sum_range_shift_int {N : ℕ} (g : ℤ → R) (hg : ∀ t, g (t + N) = g t) (m : ℤ) :
    ∑ c ∈ range N, g ((c : ℤ) + m) = ∑ c ∈ range N, g c := by
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg m
  · exact sum_range_shift_nat g hg n
  · have h := sum_range_shift_nat (fun t => g (t - n)) (fun t => by
      show g (t + N - n) = g (t - n)
      rw [show t + (N : ℤ) - n = (t - n) + N by ring]; exact hg _) n
    simp only [add_sub_cancel_right] at h
    rw [h]; simp only [sub_eq_add_neg]

/-- `c ↦ ω^{c²}` has period `2ℓ` when `ω` is a primitive `4ℓ`-th root: `(t+2ℓ)² − t² = 4ℓ(t+ℓ)`. -/
theorem sq_add_period_zpow {ω : Rˣ} {ℓ : ℕ} (hω : IsPrimitiveRoot ω (4 * ℓ)) (t : ℤ) :
    ω ^ ((t + ((2 * ℓ : ℕ) : ℤ)) ^ 2) = ω ^ (t ^ 2) := by
  have h : ω ^ (((4 * ℓ : ℕ) : ℤ) * (t + ℓ)) = 1 := by
    rw [zpow_mul, zpow_natCast, hω.pow_eq_one, one_zpow]
  rw [show (t + ((2 * ℓ : ℕ) : ℤ)) ^ 2 = t ^ 2 + ((4 * ℓ : ℕ) : ℤ) * (t + ℓ) by push_cast; ring,
    zpow_add, h, mul_one]

/-- **Completing the square.** `Σ_{c<2ℓ} ζ^{mc}·ω^{c²} = ω^{−m²}·G`, `ζ = ω²`. -/
theorem sum_twisted_character {ω : Rˣ} {ℓ : ℕ} (hω : IsPrimitiveRoot ω (4 * ℓ)) (m : ℤ) :
    ∑ c ∈ range (2 * ℓ), (((ω ^ 2) ^ (m * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R) =
      ((ω ^ (-m ^ 2) : Rˣ) : R) * gaussSum ω (2 * ℓ) := by
  have hterm : ∀ c : ℕ, (((ω ^ 2) ^ (m * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R) =
      ((ω ^ (-m ^ 2) : Rˣ) : R) * ((ω ^ (((c : ℤ) + m) ^ 2) : Rˣ) : R) := by
    intro c
    rw [← zpow_natCast ω 2, ← zpow_mul, val_zpow_mul_val_zpow, val_zpow_mul_val_zpow]
    congr 2; push_cast; ring
  simp_rw [hterm, ← mul_sum]
  congr 1
  unfold gaussSum
  exact sum_range_shift_int (N := 2 * ℓ) (fun t => ((ω ^ (t ^ 2) : Rˣ) : R))
    (fun t => congrArg Units.val (sq_add_period_zpow hω t)) m

/-- The twist is invariant under the reflection `c ↦ 2ℓ − c`. -/
theorem thetaW_reflect {ω : Rˣ} {ℓ : ℕ} (hω : IsPrimitiveRoot ω (4 * ℓ)) (c : ℕ)
    (hc : c ≤ 2 * ℓ) : thetaW ω (2 * ℓ - c) = thetaW ω c := by
  unfold thetaW
  have h : ω ^ (((4 * ℓ : ℕ) : ℤ) * ((ℓ : ℤ) - c)) = 1 := by
    rw [zpow_mul, zpow_natCast, hω.pow_eq_one, one_zpow]
  rw [Nat.cast_sub hc, show (((2 * ℓ : ℕ) : ℤ) - c) ^ 2 =
      (c : ℤ) ^ 2 + ((4 * ℓ : ℕ) : ℤ) * ((ℓ : ℤ) - c) by push_cast; ring, zpow_add, h, mul_one]

/-- **Weighted folding.** For a weight `w` invariant under `c ↦ 2ℓ − c`, the full sum over `ℤ/2ℓ`
is twice the sum over the simple weights `1, …, k+1`. -/
theorem sum_full_weighted_eq_two_mul_half {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2)))
    (w : ℕ → R) (hw : ∀ c, c ≤ 2 * (k + 2) → w (2 * (k + 2) - c) = w c) (a b : ℕ) :
    ∑ c ∈ range (2 * (k + 2)), tildeS ζ a c * w c * tildeS ζ c b =
      2 * ∑ j ∈ range (k + 1), tildeS ζ a (j + 1) * w (j + 1) * tildeS ζ (j + 1) b := by
  set N := 2 * (k + 2) with hNdef
  set f : ℕ → R := fun c => tildeS ζ a c * w c * tildeS ζ c b with hf
  have hrefl : ∀ c, c ≤ N → f (N - c) = f c := by
    intro c hc
    simp only [hf]
    rw [tildeS_reflect hζ.primitive a c hc, tildeS_comm ζ (N - c) b,
      tildeS_reflect hζ.primitive b c hc,
      tildeS_comm ζ b c, hw c hc]
    ring
  have hsplit : N = (k + 3) + (k + 1) := by omega
  change ∑ c ∈ range N, f c = 2 * ∑ j ∈ range (k + 1), f (j + 1)
  rw [hsplit, sum_range_add, sum_range_succ', sum_range_succ]
  have hf0 : f 0 = 0 := by simp [hf]
  have hfl : f (k + 1 + 1) = 0 := by
    simp only [hf]
    rw [show k + 1 + 1 = k + 2 by omega, tildeS_half_left (by omega) hζ b, mul_zero]
  rw [hf0, hfl, add_zero, add_zero]
  have hsecond : ∑ c ∈ range (k + 1), f (k + 3 + c) = ∑ j ∈ range (k + 1), f (j + 1) := by
    rw [← sum_range_reflect (fun j => f (j + 1)) (k + 1)]
    apply sum_congr rfl
    intro c hc
    rw [mem_range] at hc
    rw [← hrefl (k + 3 + c) (by omega)]
    congr 1
    omega
  rw [hsecond]; ring

theorem val_sq_zpow (ω : Rˣ) (z : ℤ) : (((ω ^ 2) ^ z : Rˣ) : R) = ((ω ^ (2 * z) : Rˣ) : R) := by
  rw [← zpow_natCast ω 2, ← zpow_mul]; norm_num

/-- **Full twisted sum.** `Σ_{c<2ℓ} S̃(a,c)·ω^{c²}·S̃(c,b) = −2G·ω^{−a²−b²}·S̃(a,b)`. -/
theorem sum_tildeS_twist_full {ω : Rˣ} {ℓ : ℕ} (hω : IsPrimitiveRoot ω (4 * ℓ)) (a b : ℕ) :
    ∑ c ∈ range (2 * ℓ), tildeS (ω ^ 2) a c * thetaW ω c * tildeS (ω ^ 2) c b =
      -(2 * gaussSum ω (2 * ℓ)) * ((ω ^ (-((a : ℤ) ^ 2 + (b : ℤ) ^ 2)) : Rˣ) : R) *
        tildeS (ω ^ 2) a b := by
  have hexp : ∀ c : ℕ, tildeS (ω ^ 2) a c * thetaW ω c * tildeS (ω ^ 2) c b =
      (((ω ^ 2) ^ (((a : ℤ) + b) * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R)
        + (((ω ^ 2) ^ (-((a : ℤ) + b) * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R)
        - (((ω ^ 2) ^ (((a : ℤ) - b) * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R)
        - (((ω ^ 2) ^ (((b : ℤ) - a) * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R) := by
    intro c; rw [mul_right_comm, tildeS_mul_expand]; unfold thetaW; ring
  simp_rw [hexp, sum_sub_distrib, sum_add_distrib, sum_twisted_character hω]
  have e1 : (-((a : ℤ) + b)) ^ 2 = ((a : ℤ) + b) ^ 2 := by ring
  have e2 : ((b : ℤ) - a) ^ 2 = ((a : ℤ) - b) ^ 2 := by ring
  rw [e1, e2]
  unfold tildeS
  rw [val_sq_zpow, val_sq_zpow]
  have h1 : ((ω ^ (-((a : ℤ) ^ 2 + (b : ℤ) ^ 2)) : Rˣ) : R) * ((ω ^ (2 * ((a : ℤ) * b)) : Rˣ) : R)
      = ((ω ^ (-((a : ℤ) - b) ^ 2) : Rˣ) : R) := by
    rw [val_zpow_mul_val_zpow]; congr 2; ring
  have h2 : ((ω ^ (-((a : ℤ) ^ 2 + (b : ℤ) ^ 2)) : Rˣ) : R) *
      ((ω ^ (2 * -((a : ℤ) * b)) : Rˣ) : R) = ((ω ^ (-((a : ℤ) + b) ^ 2) : Rˣ) : R) := by
    rw [val_zpow_mul_val_zpow]; congr 2; ring
  linear_combination (2 * gaussSum ω (2 * ℓ)) * h1 - (2 * gaussSum ω (2 * ℓ)) * h2

/-- `ζ = ω²` is a primitive `2(k+2)`-th root when `ω` is a primitive `4(k+2)`-th root. -/
theorem isPrimitiveRoot_sq {ω : Rˣ} (k : ℕ) (hω : IsPrimitiveRoot ω (4 * (k + 2))) :
    IsPrimitiveRoot (ω ^ 2) (2 * (k + 2)) :=
  hω.pow (by omega) (by ring)

/-- `ζ = ω²` is a regular root of order `2(k+2)` when `ω` is one of order `4(k+2)`. -/
theorem regularRoot_sq {ω : Rˣ} (k : ℕ) (hω : RegularRoot ω (4 * (k + 2))) :
    RegularRoot (ω ^ 2) (2 * (k + 2)) :=
  RegularRoot.pow two_pos (by omega) (by rwa [← mul_assoc])

/-- **Twisted orthogonality on the simples.** For all `a, b`,
`Σ_{j=0}^{k} S̃(a,j+1)·ω^{(j+1)²}·S̃(j+1,b) = −G·ω^{−a²−b²}·S̃(a,b)`. -/
theorem tildeS_twist_tildeS {ω : Rˣ} (k : ℕ) (hω : RegularRoot ω (4 * (k + 2))) (a b : ℕ) :
    ∑ j ∈ range (k + 1), tildeS (ω ^ 2) a (j + 1) * thetaW ω (j + 1) * tildeS (ω ^ 2) (j + 1) b =
      -gaussSum ω (2 * (k + 2)) * ((ω ^ (-((a : ℤ) ^ 2 + (b : ℤ) ^ 2)) : Rˣ) : R) *
        tildeS (ω ^ 2) a b := by
  have hζ := regularRoot_sq k hω
  have h2 := two_regular k hζ
  have hfull := sum_tildeS_twist_full hω.primitive a b
  rw [sum_full_weighted_eq_two_mul_half k hζ (thetaW ω) (fun c hc => thetaW_reflect hω.primitive c hc)]
    at hfull
  apply cancel_regular h2
  rw [hfull]; ring

/-- The twist matrix `T = diag(ω^{(j+1)²})` on the simples `f_0, …, f_k`. -/
def tMatrix (ω : Rˣ) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) R :=
  Matrix.diagonal fun j => thetaW ω (j.val + 1)

/-- Its inverse `T⁻¹ = diag(ω^{−(j+1)²})`. -/
def tInvMatrix (ω : Rˣ) (k : ℕ) : Matrix (Fin (k + 1)) (Fin (k + 1)) R :=
  Matrix.diagonal fun j => thetaInv ω (j.val + 1)

theorem tInvMatrix_mul_tMatrix (ω : Rˣ) (k : ℕ) : tInvMatrix ω k * tMatrix ω k = 1 := by
  unfold tInvMatrix tMatrix
  rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1; funext j; exact thetaInv_mul_thetaW ω _

/-- Entry form of the twisted relation, cleared of denominators:
`δ²·Σ_j [a(j+1)]·ω^{(j+1)²}·[(j+1)b] = −G·ω^{−a²}·ω^{−b²}·δ·[ab]`, `δ = ζ − ζ⁻¹`. -/
theorem qInt_twist_qInt {ω : Rˣ} (k : ℕ) (hω : RegularRoot ω (4 * (k + 2))) (a b : ℕ) :
    qDelta (ω ^ 2) * (qDelta (ω ^ 2) * ∑ j ∈ range (k + 1),
        qIntBal (ω ^ 2) (a * (j + 1)) * thetaW ω (j + 1) * qIntBal (ω ^ 2) ((j + 1) * b)) =
      qDelta (ω ^ 2) * (-gaussSum ω (2 * (k + 2)) *
        (thetaInv ω a * qIntBal (ω ^ 2) (a * b) * thetaInv ω b)) := by
  have key := tildeS_twist_tildeS k hω a b
  have hsum : qDelta (ω ^ 2) * (qDelta (ω ^ 2) * ∑ j ∈ range (k + 1),
        qIntBal (ω ^ 2) (a * (j + 1)) * thetaW ω (j + 1) * qIntBal (ω ^ 2) ((j + 1) * b)) =
      ∑ j ∈ range (k + 1),
        tildeS (ω ^ 2) a (j + 1) * thetaW ω (j + 1) * tildeS (ω ^ 2) (j + 1) b := by
    rw [mul_sum, mul_sum]; apply sum_congr rfl; intro j _
    rw [tildeS_eq_qDelta_mul_qInt, tildeS_eq_qDelta_mul_qInt]; ring
  have hw : ((ω ^ (-((a : ℤ) ^ 2 + (b : ℤ) ^ 2)) : Rˣ) : R) = thetaInv ω a * thetaInv ω b := by
    unfold thetaInv; rw [val_zpow_mul_val_zpow, neg_add]
  rw [hsum, key, hw, tildeS_eq_qDelta_mul_qInt]; ring

/-- **The twisted `S`-relation** `δ·STS = −G·T⁻¹ST⁻¹` (`δ = ζ − ζ⁻¹`, `ζ = ω²`), every level. -/
theorem sMatrix_twist {ω : Rˣ} (k : ℕ) (hω : RegularRoot ω (4 * (k + 2))) :
    qDelta (ω ^ 2) • (sMatrix (ω ^ 2) k * tMatrix ω k * sMatrix (ω ^ 2) k) =
      (-gaussSum ω (2 * (k + 2))) •
        (tInvMatrix ω k * sMatrix (ω ^ 2) k * tInvMatrix ω k) := by
  have hδ := qDelta_regular k (regularRoot_sq k hω)
  ext i m
  simp only [tMatrix, tInvMatrix, Matrix.smul_apply, smul_eq_mul, Matrix.mul_diagonal,
    Matrix.diagonal_mul]
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal, sMatrix]
  apply cancel_regular hδ
  rw [Fin.sum_univ_eq_sum_range (fun j => qIntBal (ω ^ 2) ((i.val + 1) * (j + 1)) *
      thetaW ω (j + 1) * qIntBal (ω ^ 2) ((j + 1) * (m.val + 1))) (k + 1)]
  exact qInt_twist_qInt k hω (i.val + 1) (m.val + 1)

/-- **The modular relation** `δ·(ST)³ = −G·S²`, every level: with `S² = D²·1` this is
`(ST)³ = p₊·S²`, `p₊ = −G/δ`, the second defining relation of the projective `SL₂(ℤ)` action. -/
theorem sMatrix_tMatrix_cube {ω : Rˣ} (k : ℕ) (hω : RegularRoot ω (4 * (k + 2))) :
    qDelta (ω ^ 2) • (sMatrix (ω ^ 2) k * tMatrix ω k) ^ 3 =
      (-gaussSum ω (2 * (k + 2))) • (sMatrix (ω ^ 2) k * sMatrix (ω ^ 2) k) := by
  have hζ := regularRoot_sq k hω
  have hδ := qDelta_regular k hζ
  set S := sMatrix (ω ^ 2) k with hS
  set T := tMatrix ω k with hT
  set T' := tInvMatrix ω k with hT'
  set δ := qDelta (ω ^ 2) with hδdef
  set G := gaussSum ω (2 * (k + 2)) with hG
  have hTw : δ • (S * T * S) = (-G) • (T' * S * T') := sMatrix_twist k hω
  have hTT : T' * T = 1 := tInvMatrix_mul_tMatrix ω k
  have hS2 : δ ^ 2 • (S * S) = (-(2 * ((k : R) + 2))) • 1 := sMatrix_mul_self k hζ
  have hcube : (S * T) ^ 3 = (S * T * S) * (T * S * T) := by simp only [pow_three, mul_assoc]
  have step1 : δ • (S * T) ^ 3 = (-G) • (T' * (S * S) * T) := by
    rw [hcube, ← Matrix.smul_mul, hTw, Matrix.smul_mul]
    congr 1
    rw [show T' * S * T' * (T * S * T) = T' * S * (T' * T) * S * T by simp only [mul_assoc], hTT,
      mul_one]
    simp only [mul_assoc]
  have step2 : δ ^ 2 • (δ • (S * T) ^ 3) = δ ^ 2 • ((-G) • (S * S)) := by
    calc δ ^ 2 • (δ • (S * T) ^ 3) = δ ^ 2 • ((-G) • (T' * (S * S) * T)) := by rw [step1]
      _ = (-G) • (T' * (δ ^ 2 • (S * S)) * T) := by
        rw [smul_comm, Matrix.mul_smul, Matrix.smul_mul]
      _ = (-G) • ((-(2 * ((k : R) + 2))) • (T' * T)) := by
        rw [hS2, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]
      _ = (-G) • (δ ^ 2 • (S * S)) := by rw [hTT, hS2]
      _ = δ ^ 2 • ((-G) • (S * S)) := smul_comm _ _ _
  ext i j
  have h := congrFun (congrFun step2 i) j
  simp only [Matrix.smul_apply, smul_eq_mul] at h ⊢
  exact cancel_regular (pow_mem hδ 2) h

/-- **The Gauss sum is not a zero divisor**, so `p₊ = −G/δ` is a genuine nonzero scalar. -/
theorem gaussSum_regular {ω : Rˣ} (k : ℕ) (hω : RegularRoot ω (4 * (k + 2))) :
    gaussSum ω (2 * (k + 2)) ∈ nonZeroDivisors R := by
  have hζ := regularRoot_sq k hω
  have h := congrArg Matrix.det (sMatrix_twist k hω)
  rw [Matrix.det_smul, Matrix.det_smul, Matrix.det_mul, Matrix.det_mul, Fintype.card_fin] at h
  have hT : (tMatrix ω k).det ∈ nonZeroDivisors R := by
    rw [tMatrix, Matrix.det_diagonal]
    exact prod_mem fun j _ => (Units.isUnit _).mem_nonZeroDivisors
  have hS := sMatrix_det_regular k hζ
  have hl := mul_mem (pow_mem (qDelta_regular k hζ) (k + 1)) (mul_mem (mul_mem hS hT) hS)
  rw [h, neg_pow, pow_succ (gaussSum ω (2 * (k + 2)))] at hl
  exact (mul_mem_nonZeroDivisors.1
    (mul_mem_nonZeroDivisors.1 (mul_mem_nonZeroDivisors.1 hl).1).2).2

/-- `2` is a primitive `8`-th root of unity in `𝔽₁₇` (`2⁴ = −1`). -/
theorem two_isPrimitiveRoot_eight_zmod17 : IsPrimitiveRoot (2 : ZMod 17) 8 := by
  refine IsPrimitiveRoot.mk_of_lt (2 : ZMod 17) (by norm_num) (by decide) ?_
  intro l h0 hl
  interval_cases l <;> decide

instance fact_prime_seventeen : Fact (Nat.Prime 17) := ⟨by norm_num⟩

/-- The unit `2 ∈ 𝔽₁₇ˣ`. -/
def two17 : (ZMod 17)ˣ := ⟨2, 9, by decide, by decide⟩

/-- **Non-vacuity of the twist relation.** At level `k = 0` over `𝔽₁₇` with `ω = 2` the hypotheses
hold, so the modular relation is not conditional on `False`. -/
example : gaussSum two17 (2 * (0 + 2)) ≠ 0 :=
  nonZeroDivisors.ne_zero (gaussSum_regular 0 (IsPrimitiveRoot.regularRoot
    (IsPrimitiveRoot.coe_units_iff.mp (by simpa [two17] using two_isPrimitiveRoot_eight_zmod17))))

/-! ### Verlinde fusion: the truncated Clebsch–Gordan rule

Label the simples by their dimensions `a = i + 1 ∈ {1, …, k+1}`. -/

/-- Clebsch–Gordan character `Σ_{s<min(a,b)} S̃(a+b−1−2s, x)`. Pointwise it equals the Verlinde
ratio `S̃(a,x)·S̃(b,x)/S̃(1,x)` (`tildeS_one_mul_cgChar`). -/
def cgChar (ζ : Rˣ) (a b x : ℕ) : R :=
  ∑ s ∈ range (min a b), tildeS ζ (a + b - 1 - 2 * s) x

/-- **Pointwise Clebsch–Gordan.** `S̃(1,x)·Σ_{s<min(a,b)} S̃(a+b−1−2s, x) = S̃(a,x)·S̃(b,x)`:
the `sl₂` character identity `χ_a·χ_b = Σ χ_t`, cleared of the denominator `S̃(1,x)`. -/
theorem tildeS_one_mul_cgChar (ζ : Rˣ) (a b x : ℕ) :
    tildeS ζ 1 x * cgChar ζ a b x = tildeS ζ a x * tildeS ζ b x := by
  wlog hab : b ≤ a generalizing a b
  · rw [show cgChar ζ a b x = cgChar ζ b a x by unfold cgChar; rw [min_comm, Nat.add_comm a b],
      this b a (by omega), mul_comm]
  set F : ℕ → R := fun s => ((ζ ^ (((a : ℤ) + b - 2 * s) * x) : Rˣ) : R) with hF
  set H : ℕ → R := fun s => ((ζ ^ ((-(a : ℤ) - b + 2 * s) * x) : Rˣ) : R) with hH
  have hterm : ∀ s ∈ range b, tildeS ζ 1 x * tildeS ζ (a + b - 1 - 2 * s) x =
      (F s - F (s + 1)) - (H (s + 1) - H s) := by
    intro s hs
    rw [mem_range] at hs
    have hcast : ((a + b - 1 - 2 * s : ℕ) : ℤ) = (a : ℤ) + b - 1 - 2 * s := by omega
    simp only [hF, hH]
    unfold tildeS
    rw [hcast]
    simp only [sub_mul, mul_sub, val_zpow_mul_val_zpow]
    push_cast
    ring_nf
  rw [cgChar, min_eq_right hab, mul_sum, sum_congr rfl hterm, sum_sub_distrib, sum_range_sub',
    sum_range_sub]
  simp only [hF, hH]
  unfold tildeS
  simp only [sub_mul, mul_sub, val_zpow_mul_val_zpow]
  push_cast
  ring_nf

theorem int_dvd_iff_eq_of_pos_lt {N x : ℤ} (hN : 0 < N) (h1 : 0 < x) (h2 : x < 2 * N) :
    N ∣ x ↔ x = N := by
  constructor
  · rintro ⟨q, rfl⟩
    have hq1 : 0 < q := by
      by_contra h; push_neg at h; nlinarith
    have hq2 : q < 2 := by
      by_contra h; push_neg at h; nlinarith
    have : q = 1 := by omega
    subst this; ring
  · rintro rfl; exact dvd_refl _

/-- **Orthogonality on all of `ℤ/2ℓ`.** For `1 ≤ t < 2ℓ` and a simple `c ≤ ℓ − 1`,
`Σ_j S̃(t,j+1)·S̃(j+1,c) = 2ℓ·([t = 2ℓ − c] − [t = c])`. -/
theorem tildeS_mul_tildeS_gen {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2)))
    {t c : ℕ} (ht1 : 1 ≤ t) (ht2 : t < 2 * (k + 2)) (hc1 : 1 ≤ c) (hc2 : c ≤ k + 1) :
    ∑ j ∈ range (k + 1), tildeS ζ t (j + 1) * tildeS ζ (j + 1) c =
      2 * ((k : R) + 2) *
        ((if t = 2 * (k + 2) - c then 1 else 0) - (if t = c then 1 else 0)) := by
  have h2 := two_regular k hζ
  have hfull := sum_tildeS_mul_full hζ t c
  rw [sum_full_eq_two_mul_half k hζ] at hfull
  have hN : (0 : ℤ) < ((2 * (k + 2) : ℕ) : ℤ) := by omega
  have hc1' : ((2 * (k + 2) : ℕ) : ℤ) ∣ ((t : ℤ) + c) ↔ t = 2 * (k + 2) - c := by
    rw [int_dvd_iff_eq_of_pos_lt hN (by omega) (by push_cast; omega)]
    constructor <;> intro h <;> push_cast at * <;> omega
  have hc2' : ((2 * (k + 2) : ℕ) : ℤ) ∣ (-((t : ℤ) + c)) ↔ t = 2 * (k + 2) - c := by
    rw [Int.dvd_neg]; exact hc1'
  have hc3 : ((2 * (k + 2) : ℕ) : ℤ) ∣ ((t : ℤ) - c) ↔ t = c := by
    constructor
    · intro h
      have := Int.eq_zero_of_abs_lt_dvd h (by rw [abs_lt]; constructor <;> push_cast <;> omega)
      omega
    · rintro rfl; simp
  have hc4 : ((2 * (k + 2) : ℕ) : ℤ) ∣ ((c : ℤ) - t) ↔ t = c := by
    rw [← dvd_neg, neg_sub]; exact hc3
  simp only [hc1', hc2', hc3, hc4] at hfull
  apply cancel_regular h2
  rw [hfull]
  split_ifs <;> push_cast <;> ring

theorem sum_range_ite_eq_target (n m d : ℕ) (hd : 1 ≤ d) :
    ∑ s ∈ range n, (if m - 2 * s = d then (1 : R) else 0) =
      if (m - d) / 2 < n ∧ m - 2 * ((m - d) / 2) = d then 1 else 0 := by
  by_cases hP : (m - d) / 2 < n
  · rw [sum_eq_single ((m - d) / 2)]
    · by_cases h : m - 2 * ((m - d) / 2) = d
      · rw [if_pos h, if_pos ⟨hP, h⟩]
      · rw [if_neg h, if_neg (fun h' => h h'.2)]
    · intro s _ hs; rw [if_neg]; omega
    · intro hs; exact absurd (mem_range.mpr hP) hs
  · rw [if_neg (fun h' => hP h'.1)]
    apply sum_eq_zero; intro s hs; rw [mem_range] at hs; rw [if_neg]; omega

/-- The **truncated Clebsch–Gordan rule** at level `k`, on dimensions `a, b, c ∈ {1, …, k+1}`:
`N_{ab}^c = 1` iff `|a − b| < c < a + b`, `a + b + c < 2(k+2)` and `a + b + c` is odd. -/
abbrev fusionRule (k a b c : ℕ) : Prop :=
  a < b + c ∧ b < a + c ∧ c < a + b ∧ a + b + c < 2 * (k + 2) ∧ (a + b + c) % 2 = 1

/-- **Verlinde formula, every level.** For simples `a, b, c ∈ {1, …, k+1}`,
`Σ_j (S̃(a,j+1)S̃(b,j+1)/S̃(1,j+1))·S̃(j+1,c) = −2ℓ·N_{ab}^c`, with the Verlinde ratio written
division-free as `cgChar` and `N_{ab}^c ∈ {0, 1}` the truncated Clebsch–Gordan rule. Since
`S̃ = δ·S` and `−2ℓ = δ²D²`, this is `N_{ab}^c = Σ_x S_{ax}S_{bx}S_{cx}/(S_{0x}·D²)`. -/
theorem verlinde_fusion {ζ : Rˣ} (k : ℕ) (hζ : RegularRoot ζ (2 * (k + 2)))
    {a b c : ℕ} (ha1 : 1 ≤ a) (ha2 : a ≤ k + 1) (hb1 : 1 ≤ b) (hb2 : b ≤ k + 1)
    (hc1 : 1 ≤ c) (hc2 : c ≤ k + 1) :
    ∑ j ∈ range (k + 1), cgChar ζ a b (j + 1) * tildeS ζ (j + 1) c =
      -(2 * ((k : R) + 2)) * (if fusionRule k a b c then 1 else 0) := by
  simp only [cgChar, sum_mul]
  rw [sum_comm]
  rw [sum_congr rfl (fun s hs => tildeS_mul_tildeS_gen k hζ (t := a + b - 1 - 2 * s) (c := c)
    (by have := mem_range.mp hs; omega) (by have := mem_range.mp hs; omega) hc1 hc2)]
  rw [← mul_sum, sum_sub_distrib,
    sum_range_ite_eq_target (min a b) (a + b - 1) (2 * (k + 2) - c) (by omega),
    sum_range_ite_eq_target (min a b) (a + b - 1) c hc1]
  split_ifs <;> simp only [fusionRule] at * <;> first | ring1 | (exfalso; omega)

/-- Sanity check of the rule. Example at level `k = 2` (Ising): `f_1 ⊗ f_1 = f_0 ⊕ f_2` and `f_2 ⊗ f_2 = f_0`, i.e.
`N_{22}^1 = N_{22}^3 = N_{33}^1 = 1` and `N_{33}^3 = 0`. -/
example :
    fusionRule 2 2 2 1 ∧ fusionRule 2 2 2 3 ∧ fusionRule 2 3 3 1 ∧ ¬ fusionRule 2 3 3 3 := by
  decide

end QOU.HeckeTemperleyLieb.TLRootOfUnity
