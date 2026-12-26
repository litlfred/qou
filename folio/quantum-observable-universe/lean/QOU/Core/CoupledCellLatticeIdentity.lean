/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Coupled-Cell Finite Lattice Dispersion & Telescoping Identities (`[CommRing R]`)

Pure commutative-ring (`[CommRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`, zero `Matrix`, zero `sorry`)
formalization of `M2` Route 3 finite-volume coupled-cell lattice identities on a periodic `N`-cell
ring `ZMod N` (`N ≥ 1`), with NO infinite-volume continuum limit:

1. **§1 Discrete Operators & Finite-Volume Telescoping (Gauss Divergence):**
   - `discLap f i = 2 * f i - f (i + 1) - f (i - 1)` factors as `bwdDiff f i - fwdDiff f i`.
   - `sum_fwdDiff_eq_zero`, `sum_discLap_eq_zero`: exact zero total divergence on `ZMod N`.

2. **§2 Discrete Green's First Identity (Summation by Parts & Dirichlet Energy):**
   - `discLap_summation_by_parts`:
     `∑ i, g i * discLap f i = ∑ i, fwdDiff g i * fwdDiff f i`.
   - `discLap_symmetric`: `∑ i, g i * discLap f i = ∑ i, f i * discLap g i`.
   - `discLap_energy_nonneg`: over any ordered ring, `0 ≤ ∑ i, f i * discLap f i`.

3. **§3 Exact Algebraic Bloch Dispersion Eigenvalue (Zero `ℂ`, Zero `sin`):**
   - For any discrete Bloch mode `ω : ZMod N → R` satisfying `ω (i + 1) = ζ * ω i` and
     `ω (i - 1) = ζi * ω i` with `ζ * ζi = 1`:
     - `discLap_bloch_eigenvalue`: `discLap ω i = (1 - ζ) * (1 - ζi) * ω i`,
     - `discLap_bloch_half_angle`: when `ζ = u²`, `ζi = ui²`, `u * ui = 1`, the eigenvalue equals
       `-(u - ui)²` (unifying the Euclidean `-h²` and unitary `4 sin²(ka/2)` dispersions).

4. **§4 Finite-Step Geometric Filtration Telescoping:**
   - `finite_filtration_telescope`: for any `K : ℕ` and constant step `δ`, a discrete progression
     `g (k + 1) - g k = δ` satisfies `g K - g 0 = (K : R) * δ` (directly supporting the strictly
     finite `K = 44`-step `q₀`-filtration RG sum for `Δ_R^V` without UV/IR infinity).
-/

set_option autoImplicit false

namespace QOU.Core.CoupledCellLatticeIdentity

open Finset

section PeriodicLattice

variable {R : Type*} [CommRing R] {N : ℕ} [NeZero N]

/-- Forward finite difference on a periodic `N`-cell ring. -/
def fwdDiff (f : ZMod N → R) (i : ZMod N) : R :=
  f (i + 1) - f i

/-- Backward finite difference on a periodic `N`-cell ring. -/
def bwdDiff (f : ZMod N → R) (i : ZMod N) : R :=
  f i - f (i - 1)

/-- Discrete 1D coupled-cell Laplacian `(Δ f)(i) = 2 f(i) - f(i + 1) - f(i - 1)`. -/
def discLap (f : ZMod N → R) (i : ZMod N) : R :=
  2 * f i - f (i + 1) - f (i - 1)

omit [NeZero N] in
theorem discLap_eq_bwd_sub_fwd (f : ZMod N → R) (i : ZMod N) :
    discLap f i = bwdDiff f i - fwdDiff f i := by
  unfold discLap bwdDiff fwdDiff
  ring

/-- Shift-invariance of finite sums on `ZMod N`. -/
theorem sum_shift_right (f : ZMod N → R) (a : ZMod N) :
    ∑ i : ZMod N, f (i + a) = ∑ i : ZMod N, f i :=
  Equiv.sum_comp (Equiv.addRight a) f

theorem sum_shift_sub_one (f : ZMod N → R) :
    ∑ i : ZMod N, f (i - 1) = ∑ i : ZMod N, f i := by
  have h : (fun i : ZMod N => f (i - 1)) = (fun i : ZMod N => f (i + (-1))) := by
    funext i
    rw [sub_eq_add_neg]
  rw [h]
  exact sum_shift_right f (-1)

/-- **Finite-volume telescoping (discrete Gauss theorem):** the sum of forward differences around
the `N`-cell ring vanishes identically. -/
theorem sum_fwdDiff_eq_zero (f : ZMod N → R) :
    ∑ i : ZMod N, fwdDiff f i = 0 := by
  unfold fwdDiff
  rw [Finset.sum_sub_distrib, sum_shift_right f 1, sub_self]

theorem sum_discLap_eq_zero (f : ZMod N → R) :
    ∑ i : ZMod N, discLap f i = 0 := by
  unfold discLap
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
    sum_shift_right f 1, sum_shift_sub_one f]
  ring

/-- **Discrete Green's First Identity (summation by parts on `ZMod N`):**
`∑ g(i) (Δ f)(i) = ∑ (g(i + 1) - g(i)) (f(i + 1) - f(i))`. -/
theorem discLap_summation_by_parts (f g : ZMod N → R) :
    ∑ i : ZMod N, g i * discLap f i = ∑ i : ZMod N, fwdDiff g i * fwdDiff f i := by
  have hshift1 :
      ∑ i : ZMod N, g i * f (i - 1) = ∑ i : ZMod N, g (i + 1) * f i := by
    have h := sum_shift_right (fun i : ZMod N => g i * f (i - 1)) 1
    simpa [add_sub_cancel_right] using h.symm
  have hshift2 :
      ∑ i : ZMod N, g (i + 1) * f (i + 1) = ∑ i : ZMod N, g i * f i :=
    sum_shift_right (fun i : ZMod N => g i * f i) 1
  have hL :
      ∑ i : ZMod N, g i * discLap f i =
        2 * (∑ i : ZMod N, g i * f i)
        - (∑ i : ZMod N, g i * f (i + 1))
        - (∑ i : ZMod N, g i * f (i - 1)) := by
    unfold discLap
    have hexp : ∀ i : ZMod N,
        g i * (2 * f i - f (i + 1) - f (i - 1)) =
          2 * (g i * f i) - g i * f (i + 1) - g i * f (i - 1) := fun i => by ring
    simp_rw [hexp]
    rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  have hR :
      ∑ i : ZMod N, fwdDiff g i * fwdDiff f i =
        (∑ i : ZMod N, g (i + 1) * f (i + 1))
        - (∑ i : ZMod N, g (i + 1) * f i)
        - (∑ i : ZMod N, g i * f (i + 1))
        + (∑ i : ZMod N, g i * f i) := by
    unfold fwdDiff
    have hexp : ∀ i : ZMod N,
        (g (i + 1) - g i) * (f (i + 1) - f i) =
          g (i + 1) * f (i + 1) - g (i + 1) * f i - g i * f (i + 1) + g i * f i :=
      fun i => by ring
    simp_rw [hexp]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  rw [hL, hR, hshift1, hshift2]
  ring

/-- Symmetry of the discrete Laplacian bilinear form over any `[CommRing R]`. -/
theorem discLap_symmetric (f g : ZMod N → R) :
    ∑ i : ZMod N, g i * discLap f i = ∑ i : ZMod N, f i * discLap g i := by
  rw [discLap_summation_by_parts, discLap_summation_by_parts]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- Non-negativity of the discrete Dirichlet energy over any strictly ordered commutative ring. -/
theorem discLap_energy_nonneg {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (f : ZMod N → S) :
    0 ≤ ∑ i : ZMod N, f i * discLap f i := by
  rw [discLap_summation_by_parts]
  exact Finset.sum_nonneg fun i _ => mul_self_nonneg (fwdDiff f i)

omit [NeZero N] in
/-- **Exact algebraic Bloch eigenvalue:** any discrete mode satisfying `ω(i + 1) = ζ ω(i)` and
`ω(i - 1) = ζi ω(i)` with `ζ * ζi = 1` is an exact eigenfunction of `discLap` with eigenvalue
`2 - ζ - ζi = (1 - ζ) * (1 - ζi)`. -/
theorem discLap_bloch_eigenvalue (ω : ZMod N → R) (ζ ζi : R)
    (hinv : ζ * ζi = 1)
    (hpos : ∀ i, ω (i + 1) = ζ * ω i)
    (hneg : ∀ i, ω (i - 1) = ζi * ω i) (i : ZMod N) :
    discLap ω i = (1 - ζ) * (1 - ζi) * ω i := by
  unfold discLap
  rw [hpos i, hneg i]
  linear_combination -ω i * hinv

/-- **Half-angle factorization of the discrete dispersion eigenvalue:** when `ζ = u²` and `ζi = ui²`
with `u * ui = 1`, the dispersion eigenvalue factors as `-(u - ui)²`. -/
theorem discLap_bloch_half_angle (u ui : R) (hinv : u * ui = 1) :
    (1 - u ^ 2) * (1 - ui ^ 2) = -(u - ui) ^ 2 := by
  linear_combination (u * ui - 1) * hinv

end PeriodicLattice

section FiniteFiltration

variable {R : Type*} [CommRing R]

/-- **Finite-step geometric/RG filtration telescoping:** a discrete progression with constant step
`δ` reaches `g K - g 0 = K * δ` in exactly `K` finite steps, with no continuum limit. -/
theorem finite_filtration_telescope (g : ℕ → R) (δ : R)
    (hstep : ∀ k, g (k + 1) - g k = δ) (K : ℕ) :
    g K - g 0 = (K : R) * δ := by
  induction K with
  | zero => simp
  | succ n ih =>
    have hs := hstep n
    rw [Nat.cast_succ]
    linear_combination ih + hs

/-- Constant finite filtration sum over `Finset.range K`. -/
theorem finite_filtration_sum (K : ℕ) (δ : R) :
    ∑ _k ∈ Finset.range K, δ = (K : R) * δ := by
  simp [Finset.sum_const, nsmul_eq_mul]

end FiniteFiltration

end QOU.Core.CoupledCellLatticeIdentity
