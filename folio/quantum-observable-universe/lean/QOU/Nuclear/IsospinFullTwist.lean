import HeckeTemperleyLieb.SeminormalFullTwistRing
import QOU.Nuclear.IsospinCasimirTwist

/-!
# The scalar of the full twist on two-row shapes, over a commutative ring

Let `K` be a commutative ring and `q` a unit of `K`. On the seminormal module of a shape `μ` the full
twist acts by the scalar `s_μ = scal q μ = q^{2c(μ)}`, with `c(μ)` the content sum
(`SeminormalFullTwistRing.rep_fullTwist`, when every `1 - q^m`, `m ≠ 0`, is a unit).

For a shape `(m, k)` with at most two rows, `t = m - k` and `N = m + k`:

* `s² = q^{t(t+2)} q^{N(N-4)}` (`scal_twoRow_sq`);
* two such shapes with the same `N` have `s = s' q^e` with `2e = t(t+2) - t'(t'+2)`
  (`scal_twoRow_ratio`);
* in an ordered commutative ring with `q > 1` and `N ≥ 4`, `s + s⁻¹` increases strictly with `t`
  (`scal_add_inv_strictMono`).

*Proof.* `four_contentSum_twoRow` and `(y + y⁻¹) - (x + x⁻¹) = (y - x)(1 - x⁻¹y⁻¹)`. ∎
-/

set_option autoImplicit false

namespace QOU.Nuclear.IsospinFullTwist

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalFullTwistRing
open QOU.Nuclear.IsospinCasimirTwist (four_contentSum_twoRow contentSum_twoRow_nonneg contentSum_twoRow_lt)

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ### Two rows -/

variable {m k m' k' : ℕ}

/-- `s² = q^{t(t+2)} q^{N(N-4)}` with `t = m - k` and `N = m + k`. -/
theorem scal_twoRow_sq (h : k ≤ m) : scal q (twoRow m k h) ^ 2
    = q ^ (((m : ℤ) - k) * ((m : ℤ) - k + 2)) * q ^ (((m : ℤ) + k) * ((m : ℤ) + k - 4)) := by
  rw [scal, ← zpow_natCast, ← zpow_mul, ← zpow_add, ← four_contentSum_twoRow h]
  congr 1; push_cast; ring

/-- At a fixed number of boxes the scalars differ by `q^e`, `2e = t(t+2) - t'(t'+2)`. -/
theorem scal_twoRow_ratio (h : k ≤ m) (h' : k' ≤ m') (hn : m + k = m' + k') :
    ∃ e : ℤ, 2 * e = ((m : ℤ) - k) * ((m : ℤ) - k + 2) - ((m' : ℤ) - k') * ((m' : ℤ) - k' + 2) ∧
      scal q (twoRow m k h) = scal q (twoRow m' k' h') * q ^ e := by
  refine ⟨2 * ∑ c ∈ (twoRow m k h).cells, cellContent c - 2 * ∑ c ∈ (twoRow m' k' h').cells, cellContent c, ?_, ?_⟩
  · have h1 := four_contentSum_twoRow h
    have h2 := four_contentSum_twoRow h'
    have hn' : (m : ℤ) + k = (m' : ℤ) + k' := by exact_mod_cast hn
    rw [hn'] at h1
    linear_combination h1 - h2
  · rw [scal, scal, ← zpow_add]; congr 1; ring

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : Rˣ}

/-- `c ↦ q^{2c} + q^{-2c}` increases strictly on `c ≥ 0` for `q > 1`. -/
theorem zpow_add_inv_lt (hq : 1 < (q : R)) {c c' : ℤ} (h0 : 0 ≤ c) (hc : c < c') :
    ((q ^ (2 * c) : Rˣ) : R) + (((q ^ (2 * c))⁻¹ : Rˣ) : R)
      < ((q ^ (2 * c') : Rˣ) : R) + (((q ^ (2 * c'))⁻¹ : Rˣ) : R) := by
  obtain ⟨a, ha⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ 2 * c by omega)
  obtain ⟨b, hb⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ 2 * (c' - c) by omega)
  have hx : 1 ≤ ((q ^ (2 * c) : Rˣ) : R) := by
    rw [ha]; simpa using one_le_pow₀ hq.le
  have hy : ((q ^ (2 * c') : Rˣ) : R) = ((q ^ (2 * c) : Rˣ) : R) * (q : R) ^ b := by
    rw [show 2 * c' = 2 * c + b by omega, zpow_add, Units.val_mul]; simp
  have hb1 : 1 < (q : R) ^ b := one_lt_pow₀ hq (by omega)
  set x := ((q ^ (2 * c) : Rˣ) : R)
  set y := ((q ^ (2 * c') : Rˣ) : R)
  have hxy : x < y := by rw [hy]; exact lt_mul_of_one_lt_right (by linarith) hb1
  have h1 : x * (((q ^ (2 * c))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  have h2 : y * (((q ^ (2 * c'))⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  set xi := (((q ^ (2 * c))⁻¹ : Rˣ) : R)
  set yi := (((q ^ (2 * c'))⁻¹ : Rˣ) : R)
  have hyi : 0 < yi := (mul_pos_iff_of_pos_left (by linarith : 0 < y)).1 (h2 ▸ one_pos)
  have hxi : 0 < xi := (mul_pos_iff_of_pos_left (by linarith : 0 < x)).1 (h1 ▸ one_pos)
  have hxi1 : xi ≤ 1 := by nlinarith
  have hyi1 : yi < 1 := by nlinarith
  have hlt : xi * yi < 1 := by nlinarith
  have key : y + yi - (x + xi) = (y - x) * (1 - xi * yi) := by
    linear_combination xi * h2 - yi * h1
  have := mul_pos (sub_pos.2 hxy) (sub_pos.2 hlt)
  linarith

/-- **At a fixed number `N ≥ 4` of boxes, `s + s⁻¹` increases strictly with `t = m - k`.** -/
theorem scal_add_inv_strictMono (hq : 1 < (q : R)) (h : k ≤ m) (h' : k' ≤ m') (hn : m + k = m' + k')
    (h4 : 4 ≤ m + k) (ht : (m : ℤ) - k < (m' : ℤ) - k') :
    (scal q (twoRow m k h) : R) + (((scal q (twoRow m k h))⁻¹ : Rˣ) : R)
      < (scal q (twoRow m' k' h') : R) + (((scal q (twoRow m' k' h'))⁻¹ : Rˣ) : R) :=
  zpow_add_inv_lt hq (contentSum_twoRow_nonneg h h4) (contentSum_twoRow_lt h h' hn ht)

end Order

end QOU.Nuclear.IsospinFullTwist
