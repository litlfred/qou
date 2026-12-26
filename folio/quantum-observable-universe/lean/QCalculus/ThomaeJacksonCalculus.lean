import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Thomae–Jackson Geometric-Grid `q`-Calculus Infrastructure

Over an arbitrary commutative ring `R` (§7c generic base-ring discipline, zero `ℝ`), with the ratio `r`
a unit, this module provides
reusable forward and backward discrete `q`-calculus on geometric grids `t_k = t₀ * r^k`
(crediting Johannes Thomae 1869 and Frank Hilton Jackson 1910):

1. **Geometric Grid & Step Weights (`geomGrid`, `fwdStep`, `bwdStep`):**
   Forward step `(r - 1) * t_k = t_{k+1} - t_k` and backward step `(1 - r⁻¹) * t_k`, satisfying
   the exact pointwise ratio `bwdStep t₀ r k = r⁻¹ * fwdStep t₀ r k` (`bwdStep_eq_inv_mul_fwdStep`).
2. **Forward & Backward `q`-Derivatives and `q`-Leibniz Product Rules:**
   `qDerivFwd` and `qDerivBwd`, together with unconditional `q`-Leibniz product rules
   (`qDeriv_fwd_mul`, `qDeriv_fwd_mul_symm`, `qDeriv_bwd_mul`).
3. **Both Fundamental Theorems of `q`-Calculus:**
   - `qIntegral_fwd_qDeriv_fwd`: `qIntegralFwd t₀ r N (qDerivFwd r F) = F (t₀ * r^N) - F t₀`.
   - `qIntegral_bwd_qDeriv_bwd`: `qIntegralBwd (r * t₀) r N (qDerivBwd r F) = F (t₀ * r^N) - F t₀`
     (and unshifted `N + 1` form `qIntegral_bwd_qDeriv_bwd_succ`).
4. **Universal Backward-to-Forward Scaling (`qIntegral_bwd_eq_inv_mul_fwd`):**
   `qIntegralBwd t₀ r N f = r⁻¹ * qIntegralFwd t₀ r N f` for **every** integrand `f : R → R`,
   specializing on the proper-time lattice `r = q²` to `q⁻¹ ^ 2 * qIntegralFwd t₀ (q²) N f`
   (`qIntegral_bwd_qSq_eq_q_inv_sq_mul_fwd`).
-/

namespace QOU.MathlibInfra.ThomaeJacksonCalculus

open BigOperators

section CommRingGrid

variable {R : Type*} [CommRing R]

/-- Geometric grid `t_k = t₀ * r^k` (`k : ℕ`). -/
def geomGrid (t0 r : R) (k : ℕ) : R :=
  t0 * r ^ k

/-- Forward geometric step weight `Δ_+ t_k = (r - 1) * t_k`. -/
def fwdStep (t0 r : R) (k : ℕ) : R :=
  (r - 1) * geomGrid t0 r k

theorem geomGrid_zero (t0 r : R) : geomGrid t0 r 0 = t0 := by
  simp [geomGrid]

theorem geomGrid_succ (t0 r : R) (k : ℕ) :
    geomGrid t0 r (k + 1) = r * geomGrid t0 r k := by
  simp only [geomGrid, pow_succ]
  ring

/-- Forward step equals the adjacent grid difference `t_{k+1} - t_k`. -/
theorem fwdStep_eq_sub (t0 r : R) (k : ℕ) :
    fwdStep t0 r k = geomGrid t0 r (k + 1) - geomGrid t0 r k := by
  rw [fwdStep, geomGrid_succ]
  ring

/-- Telescoping sum of forward step weights over `Finset.range N`:
`∑_{k < N} (r - 1) * (t₀ * r^k) = t₀ * r^N - t₀`. -/
theorem sum_fwdStep_eq (t0 r : R) (N : ℕ) :
    (∑ k ∈ Finset.range N, fwdStep t0 r k) = geomGrid t0 r N - t0 := by
  induction N with
  | zero => simp [geomGrid]
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, fwdStep_eq_sub]
    ring

end CommRingGrid

section Calculus

variable {R : Type*} [CommRing R]

/-- Backward geometric step weight `Δ_- t_k = (1 - r⁻¹) * t_k`. -/
def bwdStep (t0 : R) (r : Rˣ) (k : ℕ) : R :=
  (1 - ↑r⁻¹) * geomGrid t0 (r : R) k

/-- Backward step equals `t_k - r⁻¹ * t_k` (`t_k - t_{k-1}`). -/
theorem bwdStep_eq_sub (t0 : R) (r : Rˣ) (k : ℕ) :
    bwdStep t0 r k = geomGrid t0 (r : R) k - ↑r⁻¹ * geomGrid t0 (r : R) k := by
  unfold bwdStep
  ring

/-- **Pointwise Backward-to-Forward Step Scaling:**
For a unit `r`, `(1 - r⁻¹) * t_k = r⁻¹ * ((r - 1) * t_k)`. -/
theorem bwdStep_eq_inv_mul_fwdStep (t0 : R) (r : Rˣ) (k : ℕ) :
    bwdStep t0 r k = ↑r⁻¹ * fwdStep t0 (r : R) k := by
  unfold bwdStep fwdStep
  have hri : (↑r⁻¹ : R) * r = 1 := r.inv_mul
  linear_combination -geomGrid t0 (r : R) k * hri

/-- Telescoping sum of backward step weights over `Finset.range N`:
`∑_{k < N} (1 - r⁻¹) * (t₀ * r^k) = r⁻¹ * (t₀ * r^N - t₀)`. -/
theorem sum_bwdStep_eq (t0 : R) (r : Rˣ) (N : ℕ) :
    (∑ k ∈ Finset.range N, bwdStep t0 r k) = ↑r⁻¹ * (geomGrid t0 (r : R) N - t0) := by
  calc
    (∑ k ∈ Finset.range N, bwdStep t0 r k)
        = ∑ k ∈ Finset.range N, ↑r⁻¹ * fwdStep t0 (r : R) k := by
          refine Finset.sum_congr rfl fun k _ => bwdStep_eq_inv_mul_fwdStep t0 r k
    _ = ↑r⁻¹ * ∑ k ∈ Finset.range N, fwdStep t0 (r : R) k := by rw [← Finset.mul_sum]
    _ = ↑r⁻¹ * (geomGrid t0 (r : R) N - t0) := by rw [sum_fwdStep_eq]

/-- Forward `q`-difference derivative `(D_{r,+} F)(x) = (F(r * x) - F(x)) / ((r - 1) * x)`. -/
noncomputable def qDerivFwd (r : R) (F : R → R) (x : R) : R :=
  (F (r * x) - F x) * Ring.inverse ((r - 1) * x)

/-- Backward `q`-difference derivative `(D_{r,-} F)(x) = (F(x) - F(r⁻¹ * x)) / ((1 - r⁻¹) * x)`. -/
noncomputable def qDerivBwd (r : Rˣ) (F : R → R) (x : R) : R :=
  (F x - F (↑r⁻¹ * x)) * Ring.inverse ((1 - ↑r⁻¹) * x)

/-- Finite forward Thomae–Jackson `q`-integral on `t_0, ..., t_{N-1}`:
`I_{r,+}^{[t₀, N]}(f) = ∑_{k < N} f(t₀ * r^k) * ((r - 1) * t₀ * r^k)`. -/
def qIntegralFwd (t0 r : R) (N : ℕ) (f : R → R) : R :=
  ∑ k ∈ Finset.range N, f (geomGrid t0 r k) * fwdStep t0 r k

/-- Finite backward Thomae–Jackson `q`-integral on `t_0, ..., t_{N-1}`:
`I_{r,-}^{[t₀, N]}(f) = ∑_{k < N} f(t₀ * r^k) * ((1 - r⁻¹) * t₀ * r^k)`. -/
def qIntegralBwd (t0 : R) (r : Rˣ) (N : ℕ) (f : R → R) : R :=
  ∑ k ∈ Finset.range N, f (geomGrid t0 (r : R) k) * bwdStep t0 r k

/-- **Forward `q`-Leibniz Product Rule:**
`D_{r,+}(F * G)(x) = D_{r,+} F(x) * G(x) + F(r * x) * D_{r,+} G(x)`. -/
theorem qDeriv_fwd_mul (r : R) (F G : R → R) (x : R) :
    qDerivFwd r (fun y => F y * G y) x =
      qDerivFwd r F x * G x + F (r * x) * qDerivFwd r G x := by
  unfold qDerivFwd
  ring

/-- Symmetric forward `q`-Leibniz product rule:
`D_{r,+}(F * G)(x) = F(x) * D_{r,+} G(x) + D_{r,+} F(x) * G(r * x)`. -/
theorem qDeriv_fwd_mul_symm (r : R) (F G : R → R) (x : R) :
    qDerivFwd r (fun y => F y * G y) x =
      F x * qDerivFwd r G x + qDerivFwd r F x * G (r * x) := by
  unfold qDerivFwd
  ring

/-- **Backward `q`-Leibniz Product Rule:**
`D_{r,-}(F * G)(x) = D_{r,-} F(x) * G(x) + F(r⁻¹ * x) * D_{r,-} G(x)`. -/
theorem qDeriv_bwd_mul (r : Rˣ) (F G : R → R) (x : R) :
    qDerivBwd r (fun y => F y * G y) x =
      qDerivBwd r F x * G x + F (↑r⁻¹ * x) * qDerivBwd r G x := by
  unfold qDerivBwd
  ring

/-- **Universal Backward-to-Forward Thomae–Jackson Scaling (`I_{r,-} = r⁻¹ * I_{r,+}`):**
For every unit `r`, `N : ℕ`, and `f : R → R`,
`qIntegralBwd t₀ r N f = r⁻¹ * qIntegralFwd t₀ r N f`. -/
theorem qIntegral_bwd_eq_inv_mul_fwd (t0 : R) (r : Rˣ) (N : ℕ) (f : R → R) :
    qIntegralBwd t0 r N f = ↑r⁻¹ * qIntegralFwd t0 (r : R) N f := by
  unfold qIntegralBwd qIntegralFwd
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [bwdStep_eq_inv_mul_fwdStep t0 r k]
  ring

/-- Proper-time lattice specialization (`r = q²`): every backward Jackson sum carries an exact
overall `q⁻²` factor relative to the forward Jackson sum on the same nodes. -/
theorem qIntegral_bwd_qSq_eq_q_inv_sq_mul_fwd (t0 : R) (q : Rˣ) (N : ℕ)
    (f : R → R) :
    qIntegralBwd t0 (q ^ 2) N f = (↑q⁻¹ : R) ^ 2 * qIntegralFwd t0 ((q : R) ^ 2) N f := by
  rw [qIntegral_bwd_eq_inv_mul_fwd t0 (q ^ 2) N f, ← inv_pow, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val]

/-- **Forward Fundamental Theorem of `q`-Calculus:**
Whenever `t₀`, `r` and `r - 1` are units,
`qIntegralFwd t₀ r N (qDerivFwd r F) = F (geomGrid t₀ r N) - F t₀`. -/
theorem qIntegral_fwd_qDeriv_fwd {t0 : R} {r : Rˣ} (ht0 : IsUnit t0) (hr1 : IsUnit ((r : R) - 1))
    (N : ℕ) (F : R → R) :
    qIntegralFwd t0 (r : R) N (qDerivFwd (r : R) F) = F (geomGrid t0 (r : R) N) - F t0 := by
  induction N with
  | zero => simp [qIntegralFwd, geomGrid]
  | succ n ih =>
    rw [qIntegralFwd] at ih ⊢
    rw [Finset.sum_range_succ, ih]
    have hstep : IsUnit (((r : R) - 1) * geomGrid t0 (r : R) n) :=
      hr1.mul (ht0.mul (r.isUnit.pow n))
    have hterm : qDerivFwd (r : R) F (geomGrid t0 (r : R) n) * fwdStep t0 (r : R) n =
        F (geomGrid t0 (r : R) (n + 1)) - F (geomGrid t0 (r : R) n) := by
      unfold qDerivFwd fwdStep
      rw [Ring.inverse_mul_cancel_right _ _ hstep, geomGrid_succ]
    rw [hterm]
    ring

/-- **Backward Fundamental Theorem of `q`-Calculus (Interval `[t₀, t₀ * r^N]`):**
Whenever `t₀`, `r` and `r - 1` are units, summing `qDerivBwd r F` over the upper-endpoint
grid `r * t₀, r² * t₀, ..., r^N * t₀` recovers `F (geomGrid t₀ r N) - F t₀`. -/
theorem qIntegral_bwd_qDeriv_bwd {t0 : R} {r : Rˣ} (ht0 : IsUnit t0) (hr1 : IsUnit ((r : R) - 1))
    (N : ℕ) (F : R → R) :
    qIntegralBwd (r * t0) r N (qDerivBwd r F) = F (geomGrid t0 (r : R) N) - F t0 := by
  have h1r : IsUnit (1 - (↑r⁻¹ : R)) := by
    have h := (r⁻¹).isUnit.mul hr1
    rwa [mul_sub, mul_one, Units.inv_mul] at h
  induction N with
  | zero => simp [qIntegralBwd, geomGrid]
  | succ n ih =>
    rw [qIntegralBwd] at ih ⊢
    rw [Finset.sum_range_succ, ih]
    have hgrid_shift : geomGrid (r * t0) (r : R) n = geomGrid t0 (r : R) (n + 1) := by
      simp only [geomGrid, pow_succ]
      ring
    have hstep : IsUnit ((1 - (↑r⁻¹ : R)) * geomGrid (r * t0) (r : R) n) :=
      h1r.mul ((r.isUnit.mul ht0).mul (r.isUnit.pow n))
    have hprev : (↑r⁻¹ : R) * geomGrid (r * t0) (r : R) n = geomGrid t0 (r : R) n := by
      simp only [geomGrid]
      linear_combination t0 * (r : R) ^ n * r.inv_mul
    have hterm : qDerivBwd r F (geomGrid (r * t0) (r : R) n) * bwdStep (r * t0) r n =
        F (geomGrid t0 (r : R) (n + 1)) - F (geomGrid t0 (r : R) n) := by
      unfold qDerivBwd bwdStep
      rw [Ring.inverse_mul_cancel_right _ _ hstep, hprev, hgrid_shift]
    rw [hterm]
    ring

/-- Unshifted `N + 1`-node backward Fundamental Theorem of `q`-Calculus on `t₀, ..., t₀ * r^N`:
`qIntegralBwd t₀ r (N + 1) (qDerivBwd r F) = F (geomGrid t₀ r N) - F (r⁻¹ * t₀)`. -/
theorem qIntegral_bwd_qDeriv_bwd_succ {t0 : R} {r : Rˣ} (ht0 : IsUnit t0) (hr1 : IsUnit ((r : R) - 1))
    (N : ℕ) (F : R → R) :
    qIntegralBwd t0 r (N + 1) (qDerivBwd r F) =
      F (geomGrid t0 (r : R) N) - F (↑r⁻¹ * t0) := by
  have hmul : (r : R) * (↑r⁻¹ * t0) = t0 := r.mul_inv_cancel_left t0
  have hmain := qIntegral_bwd_qDeriv_bwd ((r⁻¹).isUnit.mul ht0) hr1 (N + 1) F
  rw [hmul] at hmain
  have hend : geomGrid (↑r⁻¹ * t0) (r : R) (N + 1) = geomGrid t0 (r : R) N := by
    simp only [geomGrid, pow_succ]
    linear_combination (r : R) ^ N * hmul
  rw [hend] at hmain
  exact hmain

end Calculus

end QOU.MathlibInfra.ThomaeJacksonCalculus
