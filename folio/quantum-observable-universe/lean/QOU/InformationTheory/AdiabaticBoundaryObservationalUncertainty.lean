/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.RingTheory.Nilpotent.Defs
import Mathlib.Tactic.Ring
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

/-!
# Adiabatic Switching Boundary Errors, `[CommRing R]` Discrete Abel–Kato Telescoping, Window Saturation, & Dynamical-vs-Berry Observational Uncertainty (`qou-adbu`)

Formalises over arbitrary commutative rings `[CommRing R]`, non-commutative rings `[Ring A]`, and
strict ordered commutative rings `[IsStrictOrderedRing R]` (**zero `sorry`**, **zero custom
axioms**, **zero `[Field]` / `field_simp`**, **zero `Real.*` / transcendental tokens**) the exact
algebraic theory of finite-duration observation switching and observational uncertainty:

1. **§1 Denominator-Free `[CommRing R]` Discrete Abel–Kato Summation-by-Parts & $k$-th Order Boundary Cancellation:**
   - `boxcar_mandelstam_tamm_boundary_jump` (`k = 0` base case) and `rectangular_probe_boundary_jump`:
     for any oscillatory eigenpair evolution `u (t + 1) - u t = lam * u t`, proves
     `lam * ∑_{t < N} V t * u t = (V N * u N - V 0 * u 0) - ∑_{t < N} fwdDiff V t * u (t + 1)`.
   - `discrete_abel_kato_boundary_telescoping` (all $k \ge 0$): proves by induction on $k$ the exact
     denominator-free $k$-fold super-adiabatic identity expressing `lam ^ (k + 1) * ∑_{t < N} V t * u t`
     as a boundary jet sum at `t = 0` and `t = N` plus `(-1)^(k+1) * ∑_{t < N} iterFwdDiff (k + 1) V t * u (t + k + 1)`.
   - `boundary_smoothing_cancels_defects`: when `iterFwdDiff r V 0 = 0` and `iterFwdDiff r V N = 0`
     for all `r ≤ k`, the entire boundary defect sum vanishes identically over `[CommRing R]`.

2. **§2 Finite-Tick Window Saturation (`2(k + 1) > N ⟹ V = 0`) & Optimal Binomial Pulse (`N ≥ 2(k + 1)`):**
   - `vanishing_initial_fwdDiffs_iff` & `vanishing_terminal_fwdDiffs_iff`: proves Newton's discrete
     endpoint vanishing equivalences `(∀ r ≤ k, iterFwdDiff r V 0 = 0) ↔ (∀ t ≤ k, V t = 0)` and
     `(∀ r ≤ k, iterFwdDiff r V (N - r) = 0) ↔ (∀ s ≤ k, V (N - s) = 0)` (`k ≤ N`).
   - `window_vanishes_of_oversmoothed_boundaries`: proves that if `N < 2 * (k + 1)` and both
     endpoint $k$-jets vanish, then `V t = 0` for all `t ≤ N` (and in particular for all `t < N`).
   - `binomialWindow` & `binomialWindow_pos_at_interior`: constructs for `2 * (k + 1) ≤ N` the
     explicit non-zero adiabatic pulse `C(t, k + 1) * C(N - t, k + 1)` vanishing to order `k` at
     both boundaries while taking a strictly positive interior value at `t = k + 1 < N`.

3. **§3 Gevrey-1 / Factorial Super-Adiabatic Optimal Truncation & Stokes Floor (`[IsStrictOrderedRing R]`):**
   - Formalises the denominator-cleared factorial asymptotic sequence
     `stokesTermCleared Λ M k = k! * Λ ^ (M - k)` (`k ≤ M`), proving strict adiabatic decrease below
     `k* = Λ - 1` (`stokes_strict_decrease_below_optimal`), exact consecutive plateau at `k* = Λ - 1`
     (`stokes_plateau_at_optimal`), strict factorial divergence above `k*`
     (`stokes_strict_increase_above_optimal`), and strict positivity + global optimality of the
     Stokes floor over any `[IsStrictOrderedRing R]` (`stokes_optimal_floor_pos_and_minimal`).

4. **§4 Non-Abelian `def:probe-increment` Parallelogram Holonomy (`[w₁, w₂]`) & Uncertainty Split (`[Ring A]`):**
   - Constructs the second-order jet ring `Jet2 A` (`A[ε]/(ε³)`) and doubled truncated exponentials
     `exp2Plus X = (2, 2X, X²)` and `exp2Minus X = (2, -2X, X²)` over **every `[Ring A]`**, proving
     `exp2_mul_inv_eq_four` (`= (4, 0, 0)`) and `observation_parallelogram_berry_commutator`
     (`exp2Plus X₁ * exp2Plus X₂ * exp2Minus X₁ * exp2Minus X₂ = (16, 0, 16 * (X₁ * X₂ - X₂ * X₁))`).
   - Instantiates on `Matrix (Fin 2) (Fin 2) R` (`berry_holonomy_nonvanishing_iff`) and proves the
     `H_3(q)` Hoefsmit Berry curvature polynomial `(q - q⁻¹)^4 * (q² + 1 + q⁻²)` is strictly positive
     for `1 < q`, concluding with `observational_uncertainty_decomposition`.

-- Ref: [kato1950] Kato, On the adiabatic theorem of quantum mechanics, J. Phys. Soc. Jpn. 5 (1950) 435-439
-- Ref: [berry1984] Berry, Quantal phase factors accompanying adiabatic changes, Proc. R. Soc. Lond. A 392 (1984) 45-57
-- Ref: [berry1990] Berry, Histories of adiabatic quantum transitions, Proc. R. Soc. Lond. A 429 (1990) 61-72
-- Ref: [nenciu1993] Nenciu, Linear adiabatic theory: exponential estimates, Commun. Math. Phys. 152 (1993) 479-496
-/

set_option autoImplicit false

namespace QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty

open scoped BigOperators

/-! ## §1 Denominator-Free `[CommRing R]` Discrete Abel–Kato Summation-by-Parts & Boundary Cancellation -/

section DiscreteAbelKato

/-- Discrete forward difference operator `(Δ V)_t = V(t + 1) - V(t)` over `[CommRing R]`. -/
def fwdDiff {R : Type*} [CommRing R] (V : ℕ → R) (t : ℕ) : R :=
  V (t + 1) - V t

/-- Iterated discrete forward difference `Δ^k V` over `[CommRing R]`. -/
def iterFwdDiff {R : Type*} [CommRing R] : ℕ → (ℕ → R) → (ℕ → R)
  | 0, V => V
  | k + 1, V => fwdDiff (iterFwdDiff k V)

@[simp] theorem iterFwdDiff_zero {R : Type*} [CommRing R] (V : ℕ → R) (t : ℕ) :
    iterFwdDiff 0 V t = V t := rfl

theorem iterFwdDiff_succ {R : Type*} [CommRing R] (k : ℕ) (V : ℕ → R) (t : ℕ) :
    iterFwdDiff (k + 1) V t = iterFwdDiff k V (t + 1) - iterFwdDiff k V t := rfl

/-- **Base (`k = 0`) Discrete Mandelstam–Tamm / Abel Summation-by-Parts (`[CommRing R]`):**
For any sequence `u : ℕ → R` satisfying the eigenpair phase-step relation `u (t + 1) - u t = lam * u t`
and any switching envelope `V : ℕ → R`, multiplying the finite-tick transition sum by the gap factor
`lam` separates the abrupt endpoint jump `V N * u N - V 0 * u 0` from the discrete derivative bulk. -/
theorem boxcar_mandelstam_tamm_boundary_jump {R : Type*} [CommRing R]
    (N : ℕ) (V u : ℕ → R) (lam : R)
    (hu : ∀ t : ℕ, u (t + 1) - u t = lam * u t) :
    lam * (∑ t ∈ Finset.range N, V t * u t) =
      (V N * u N - V 0 * u 0) - ∑ t ∈ Finset.range N, fwdDiff V t * u (t + 1) := by
  induction N with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ, mul_add, ih]
    have hstep : lam * (V m * u m) = V m * (lam * u m) := by ring
    rw [hstep, ← hu m, fwdDiff]
    ring

/-- **Abrupt Rectangular Boxcar Probe (`V ≡ c`):**
A constant probe turned on abruptly across `0..N-1` has zero interior derivative (`fwdDiff = 0`),
so its off-diagonal response `lam * ∑_{t < N} c * u t` is governed purely by `c * (u N - u 0)`. -/
theorem rectangular_probe_boundary_jump {R : Type*} [CommRing R]
    (N : ℕ) (c : R) (u : ℕ → R) (lam : R)
    (hu : ∀ t : ℕ, u (t + 1) - u t = lam * u t) :
    lam * (∑ t ∈ Finset.range N, c * u t) = c * (u N - u 0) := by
  have h := boxcar_mandelstam_tamm_boundary_jump N (fun _ => c) u lam hu
  have hzero : ∀ t : ℕ, fwdDiff (fun _ : ℕ => c) t = 0 := fun _ => sub_self c
  simp only [hzero, zero_mul, Finset.sum_const_zero, sub_zero] at h
  rw [h]
  ring

/-- **All-Order `[CommRing R]` Discrete Abel–Kato Super-Adiabatic Telescoping (`0 [Field]`):**
For every `k, N : ℕ`, multiplying `∑_{t < N} V t * u t` by `lam ^ (k + 1)` produces the exact
alternating sum of boundary jets `iterFwdDiff r V` (`0 ≤ r ≤ k`) at `t = 0` and `t = N` plus the
`(k + 1)`-st difference bulk `(-1)^(k + 1) * ∑_{t < N} iterFwdDiff (k + 1) V t * u (t + k + 1)`. -/
theorem discrete_abel_kato_boundary_telescoping {R : Type*} [CommRing R]
    (k N : ℕ) (V u : ℕ → R) (lam : R)
    (hu : ∀ t : ℕ, u (t + 1) - u t = lam * u t) :
    lam ^ (k + 1) * (∑ t ∈ Finset.range N, V t * u t) =
      (∑ r ∈ Finset.range (k + 1),
        (-1 : R) ^ r * lam ^ (k - r) *
          (iterFwdDiff r V N * u (N + r) - iterFwdDiff r V 0 * u r)) +
      (-1 : R) ^ (k + 1) *
        (∑ t ∈ Finset.range N, iterFwdDiff (k + 1) V t * u (t + k + 1)) := by
  induction k with
  | zero =>
    simp only [zero_add, pow_one, Finset.range_one, Finset.sum_singleton, pow_zero, one_mul,
      Nat.sub_zero, add_zero]
    rw [boxcar_mandelstam_tamm_boundary_jump N V u lam hu]
    have h1 : iterFwdDiff 1 V = fwdDiff V := rfl
    simp only [iterFwdDiff_zero, h1]
    ring
  | succ m ih =>
    have hpow : lam ^ (m + 2) * (∑ t ∈ Finset.range N, V t * u t) =
        lam * (lam ^ (m + 1) * (∑ t ∈ Finset.range N, V t * u t)) := by
      rw [pow_succ' lam (m + 1), mul_assoc]
    rw [hpow, ih, mul_add]
    have hsum_scale :
        lam * (∑ r ∈ Finset.range (m + 1),
          (-1 : R) ^ r * lam ^ (m - r) *
            (iterFwdDiff r V N * u (N + r) - iterFwdDiff r V 0 * u r)) =
        ∑ r ∈ Finset.range (m + 1),
          (-1 : R) ^ r * lam ^ (m + 1 - r) *
            (iterFwdDiff r V N * u (N + r) - iterFwdDiff r V 0 * u r) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun r hr => ?_
      have hrm : r ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hr)
      have hsub : m + 1 - r = (m - r) + 1 := by omega
      rw [hsub, pow_succ lam (m - r)]
      ring
    have hu_shift : ∀ t : ℕ, u (t + 1 + (m + 1)) - u (t + (m + 1)) = lam * u (t + (m + 1)) := by
      intro t
      have h1 : t + 1 + (m + 1) = (t + (m + 1)) + 1 := by omega
      rw [h1]
      exact hu (t + (m + 1))
    have hstep := boxcar_mandelstam_tamm_boundary_jump N (iterFwdDiff (m + 1) V)
      (fun t => u (t + (m + 1))) lam hu_shift
    have hbulk_mul :
        lam * ((-1 : R) ^ (m + 1) *
          (∑ t ∈ Finset.range N, iterFwdDiff (m + 1) V t * u (t + (m + 1)))) =
        (-1 : R) ^ (m + 1) *
          (lam * (∑ t ∈ Finset.range N, iterFwdDiff (m + 1) V t * u (t + (m + 1)))) := by
      ring
    have halign :
        (∑ t ∈ Finset.range N, fwdDiff (iterFwdDiff (m + 1) V) t * u (t + 1 + (m + 1))) =
        (∑ t ∈ Finset.range N, iterFwdDiff (m + 2) V t * u (t + (m + 2))) := by
      refine Finset.sum_congr rfl fun t _ => ?_
      have ht : t + 1 + (m + 1) = t + (m + 2) := by omega
      rw [ht]
      rfl
    rw [show (∑ t ∈ Finset.range N, iterFwdDiff (m + 1) V t * u (t + m + 1)) =
          (∑ t ∈ Finset.range N, iterFwdDiff (m + 1) V t * u (t + (m + 1))) by
          refine Finset.sum_congr rfl fun t _ => by rw [Nat.add_assoc]]
    rw [hsum_scale, hbulk_mul, hstep, halign]
    rw [show 0 + (m + 1) = m + 1 by omega,
      Finset.sum_range_succ _ (m + 1), Nat.sub_self (m + 1), pow_zero, pow_succ (-1 : R) (m + 1),
      show (∑ t ∈ Finset.range N, iterFwdDiff (m + 1 + 1) V t * u (t + (m + 1) + 1)) =
        (∑ t ∈ Finset.range N, iterFwdDiff (m + 2) V t * u (t + (m + 2))) by
        refine Finset.sum_congr rfl fun t _ => by
          rw [show t + (m + 1) + 1 = t + (m + 2) by omega]]
    ring

/-- **Exact Cancellation of Boundary Switching Defects (`[CommRing R]`):**
Whenever `iterFwdDiff r V 0 = 0` and `iterFwdDiff r V N = 0` for all `0 ≤ r ≤ k`, every boundary
defect term in `discrete_abel_kato_boundary_telescoping` vanishes identically. -/
theorem boundary_smoothing_cancels_defects {R : Type*} [CommRing R]
    (k N : ℕ) (V u : ℕ → R) (lam : R)
    (hu : ∀ t : ℕ, u (t + 1) - u t = lam * u t)
    (hvan : ∀ r : ℕ, r ≤ k → iterFwdDiff r V 0 = 0 ∧ iterFwdDiff r V N = 0) :
    lam ^ (k + 1) * (∑ t ∈ Finset.range N, V t * u t) =
      (-1 : R) ^ (k + 1) *
        (∑ t ∈ Finset.range N, iterFwdDiff (k + 1) V t * u (t + k + 1)) := by
  rw [discrete_abel_kato_boundary_telescoping k N V u lam hu]
  have hbnd :
      (∑ r ∈ Finset.range (k + 1),
        (-1 : R) ^ r * lam ^ (k - r) *
          (iterFwdDiff r V N * u (N + r) - iterFwdDiff r V 0 * u r)) = 0 := by
    refine Finset.sum_eq_zero fun r hr => ?_
    rcases hvan r (Nat.lt_succ_iff.mp (Finset.mem_range.mp hr)) with ⟨h0, hN⟩
    rw [h0, hN]
    ring
  rw [hbnd, zero_add]

end DiscreteAbelKato

/-! ## §2 Finite-Tick Window Saturation (`2(k + 1) > N ⟹ V = 0`) & Non-Zero Binomial Pulse -/

section WindowSaturationAndBinomialPulse

private theorem iterFwdDiff_zero_of_interval_zero {R : Type*} [CommRing R]
    (r : ℕ) (V : ℕ → R) :
    ∀ a : ℕ, (∀ s ≤ r, V (a + s) = 0) → iterFwdDiff r V a = 0 := by
  induction r with
  | zero =>
    intro a h
    simpa using h 0 (le_refl 0)
  | succ m ih =>
    intro a h
    rw [iterFwdDiff_succ]
    have h1 : iterFwdDiff m V (a + 1) = 0 := by
      refine ih (a + 1) fun s hs => ?_
      have heq : a + 1 + s = a + (s + 1) := by omega
      rw [heq]
      exact h (s + 1) (by omega)
    have h0 : iterFwdDiff m V a = 0 := ih a fun s hs => h s (by omega)
    rw [h1, h0, sub_zero]

private theorem vanishing_fwdDiffs_at_iff {R : Type*} [CommRing R]
    (k : ℕ) (V : ℕ → R) :
    ∀ a : ℕ, (∀ r ≤ k, iterFwdDiff r V a = 0) ↔ (∀ s ≤ k, V (a + s) = 0) := by
  induction k with
  | zero =>
    intro a
    constructor
    · intro h s hs
      have hs0 : s = 0 := by omega
      subst hs0
      simpa using h 0 (le_refl 0)
    · intro h r hr
      have hr0 : r = 0 := by omega
      subst hr0
      simpa using h 0 (le_refl 0)
  | succ m ih =>
    intro a
    constructor
    · intro h s hs
      have ha0 : V a = 0 := h 0 (by omega)
      have hshift : ∀ r ≤ m, iterFwdDiff r V (a + 1) = 0 := by
        intro r hr
        have hstep := h (r + 1) (by omega)
        have hbase := h r (by omega)
        rw [iterFwdDiff_succ, hbase, sub_zero] at hstep
        exact hstep
      have htail := (ih (a + 1)).mp hshift
      cases s with
      | zero => simpa using ha0
      | succ j =>
        have heq : a + (j + 1) = a + 1 + j := by omega
        rw [heq]
        exact htail j (by omega)
    · intro h r hr
      exact iterFwdDiff_zero_of_interval_zero r V a fun s hs => h s (by omega)

/-- **Newton Forward Vanishing Equivalence at `t = 0` (`[CommRing R]`):**
`(∀ r ≤ k, iterFwdDiff r V 0 = 0) ↔ (∀ t ≤ k, V t = 0)`. -/
theorem vanishing_initial_fwdDiffs_iff {R : Type*} [CommRing R]
    (k : ℕ) (V : ℕ → R) :
    (∀ r ≤ k, iterFwdDiff r V 0 = 0) ↔ (∀ t ≤ k, V t = 0) := by
  simpa using vanishing_fwdDiffs_at_iff k V 0

private theorem iterFwdDiff_of_tail_zero {R : Type*} [CommRing R]
    (m : ℕ) (V : ℕ → R) (a : ℕ)
    (htail : ∀ j : ℕ, 1 ≤ j → j ≤ m → V (a + j) = 0) :
    iterFwdDiff m V a = (-1 : R) ^ m * V a := by
  induction m with
  | zero => simp
  | succ r ih =>
    rw [iterFwdDiff_succ]
    have hshift : iterFwdDiff r V (a + 1) = 0 := by
      refine iterFwdDiff_zero_of_interval_zero r V (a + 1) fun s hs => ?_
      have heq : a + 1 + s = a + (s + 1) := by omega
      rw [heq]
      exact htail (s + 1) (by omega) (by omega)
    have hprev : iterFwdDiff r V a = (-1 : R) ^ r * V a :=
      ih fun j hj1 hjr => htail j hj1 (by omega)
    rw [hshift, hprev, pow_succ (-1 : R) r]
    ring

/-- **Newton Terminal / Backward Vanishing Equivalence at `t = N` (`[CommRing R]`):**
For `k ≤ N`, `(∀ r ≤ k, iterFwdDiff r V (N - r) = 0) ↔ (∀ s ≤ k, V (N - s) = 0)`. -/
theorem vanishing_terminal_fwdDiffs_iff {R : Type*} [CommRing R]
    (N k : ℕ) (V : ℕ → R) (hk : k ≤ N) :
    (∀ r ≤ k, iterFwdDiff r V (N - r) = 0) ↔ (∀ s ≤ k, V (N - s) = 0) := by
  induction k with
  | zero =>
    constructor
    · intro h s hs
      have hs0 : s = 0 := by omega
      subst hs0
      simpa using h 0 (le_refl 0)
    · intro h r hr
      have hr0 : r = 0 := by omega
      subst hr0
      simpa using h 0 (le_refl 0)
  | succ m ih =>
    constructor
    · intro h
      have hprev : ∀ s ≤ m, V (N - s) = 0 :=
        (ih (by omega)).mp fun r hr => h r (by omega)
      have htop_diff : iterFwdDiff (m + 1) V (N - (m + 1)) = 0 :=
        h (m + 1) (le_refl (m + 1))
      have htail : ∀ j : ℕ, 1 ≤ j → j ≤ m + 1 → V (N - (m + 1) + j) = 0 := by
        intro j hj1 hjm
        have heq : N - (m + 1) + j = N - (m + 1 - j) := by omega
        rw [heq]
        exact hprev (m + 1 - j) (by omega)
      rw [iterFwdDiff_of_tail_zero (m + 1) V (N - (m + 1)) htail] at htop_diff
      have hsign_sq : (-1 : R) ^ (m + 1) * (-1 : R) ^ (m + 1) = 1 := by
        rw [← mul_pow]
        norm_num
      have hval_zero : V (N - (m + 1)) = 0 := by
        calc V (N - (m + 1))
            = 1 * V (N - (m + 1)) := by ring
          _ = ((-1 : R) ^ (m + 1) * (-1 : R) ^ (m + 1)) * V (N - (m + 1)) := by rw [hsign_sq]
          _ = (-1 : R) ^ (m + 1) * ((-1 : R) ^ (m + 1) * V (N - (m + 1))) := by ring
          _ = (-1 : R) ^ (m + 1) * 0 := by rw [htop_diff]
          _ = 0 := by ring
      intro s hs
      by_cases hsm : s ≤ m
      · exact hprev s hsm
      · have hseq : s = m + 1 := by omega
        subst hseq
        exact hval_zero
    · intro h r hr
      refine iterFwdDiff_zero_of_interval_zero r V (N - r) fun s hs => ?_
      have heq : N - r + s = N - (r - s) := by omega
      rw [heq]
      exact h (r - s) (by omega)

/-- **Finite-Tick Super-Adiabatic Window Saturation (`2 * (k + 1) > N ⟹ V = 0`, `[CommRing R]`):**
On an $N$-step observation window (`0 ≤ t ≤ N`), requiring `k + 1` vanishing boundary differences
at both `t = 0` (`iterFwdDiff r V 0 = 0` for `r ≤ k`) and `t = N` (`iterFwdDiff r V (N - r) = 0`
for `r ≤ k`) when `N < 2 * (k + 1)` forces `V t = 0` for every `t ≤ N` (hence `∑_{t < N} V t * u t = 0`):
no non-zero observation coupling exists above smoothing order `k_max = ⌊N / 2⌋ - 1`. -/
theorem window_vanishes_of_oversmoothed_boundaries {R : Type*} [CommRing R]
    (N k : ℕ) (V : ℕ → R)
    (hover : N < 2 * (k + 1))
    (hinit : ∀ r ≤ k, iterFwdDiff r V 0 = 0)
    (hterm : ∀ r ≤ k, iterFwdDiff r V (N - r) = 0) :
    (∀ t ≤ N, V t = 0) ∧ (∀ t < N, V t = 0) := by
  have h0 := (vanishing_initial_fwdDiffs_iff k V).mp hinit
  have hall : ∀ t ≤ N, V t = 0 := by
    intro t htN
    by_cases htk : t ≤ k
    · exact h0 t htk
    · have hkN : k ≤ N := by omega
      have hN := (vanishing_terminal_fwdDiffs_iff N k V hkN).mp hterm
      have hs : N - t ≤ k := by omega
      have hrestore : N - (N - t) = t := by omega
      rw [← hrestore]
      exact hN (N - t) hs
  exact ⟨hall, fun t ht => hall t (Nat.le_of_lt ht)⟩

/-- Explicit discrete binomial adiabatic switching pulse
`binomialWindow N k t = C(t, k + 1) * C(N - t, k + 1)` (`t ≤ N`, `0` for `t > N`). -/
def binomialWindow (N k t : ℕ) : ℕ :=
  if t ≤ N then t.choose (k + 1) * (N - t).choose (k + 1) else 0

/-- **Constructive Non-Vacuity & Sharpness at `2 * (k + 1) ≤ N` (`binomialWindow_pos_at_interior`):**
Whenever `2 * (k + 1) ≤ N`, `binomialWindow N k` (cast into any `[CommRing R]`) satisfies **all**
order-`k` initial (`iterFwdDiff r V 0 = 0`), terminal-backward (`iterFwdDiff r V (N - r) = 0`),
and terminal-forward (`iterFwdDiff r V N = 0`) boundary conditions, while taking a **strictly
positive** value at the interior tick `t = k + 1 < N` (`binomialWindow (2*(k+1)) k (k+1) = 1`). -/
theorem binomialWindow_pos_at_interior {R : Type*} [CommRing R]
    (N k : ℕ) (hN : 2 * (k + 1) ≤ N) :
    let V : ℕ → R := fun t => (binomialWindow N k t : R)
    (∀ r ≤ k, iterFwdDiff r V 0 = 0) ∧
      (∀ r ≤ k, iterFwdDiff r V (N - r) = 0) ∧
      (∀ r ≤ k, iterFwdDiff r V N = 0) ∧
      k + 1 < N ∧
      0 < binomialWindow N k (k + 1) ∧
      binomialWindow (2 * (k + 1)) k (k + 1) = 1 := by
  dsimp only
  have hkN : k ≤ N := by omega
  have hinit : ∀ r ≤ k, iterFwdDiff r (fun t => (binomialWindow N k t : R)) 0 = 0 := by
    rw [vanishing_initial_fwdDiffs_iff]
    intro t htk
    have htN : t ≤ N := by omega
    have hlt : t < k + 1 := by omega
    simp [binomialWindow, htN, Nat.choose_eq_zero_of_lt hlt]
  have hterm_bwd : ∀ r ≤ k, iterFwdDiff r (fun t => (binomialWindow N k t : R)) (N - r) = 0 := by
    rw [vanishing_terminal_fwdDiffs_iff N k _ hkN]
    intro s hsk
    have hsN : N - s ≤ N := Nat.sub_le N s
    have hsub : N - (N - s) = s := by omega
    have hlt : s < k + 1 := by omega
    simp [binomialWindow, hsN, hsub, Nat.choose_eq_zero_of_lt hlt]
  have hterm_fwd : ∀ r ≤ k, iterFwdDiff r (fun t => (binomialWindow N k t : R)) N = 0 := by
    rw [vanishing_fwdDiffs_at_iff]
    intro s _
    by_cases hs0 : s = 0
    · subst hs0
      simp [binomialWindow]
    · have hgt : ¬ (N + s ≤ N) := by omega
      simp [binomialWindow, hgt]
  have hltN : k + 1 < N := by omega
  have hpos : 0 < binomialWindow N k (k + 1) := by
    have hleN : k + 1 ≤ N := by omega
    have hrem : k + 1 ≤ N - (k + 1) := by omega
    simp only [binomialWindow, hleN, ↓reduceIte, Nat.choose_self, one_mul]
    exact Nat.choose_pos hrem
  have hexact : binomialWindow (2 * (k + 1)) k (k + 1) = 1 := by
    have hle2 : k + 1 ≤ 2 * (k + 1) := by omega
    have hsub2 : 2 * (k + 1) - (k + 1) = k + 1 := by omega
    simp [binomialWindow, hle2, hsub2, Nat.choose_self]
  exact ⟨hinit, hterm_bwd, hterm_fwd, hltN, hpos, hexact⟩

end WindowSaturationAndBinomialPulse

/-! ## §3 Gevrey-1 / Factorial Super-Adiabatic Optimal Truncation & Stokes Floor -/

section GevreyStokesOptimalTruncation

/-- Denominator-cleared Gevrey-1 / Landau–Zener super-adiabatic remainder term
`stokesTermCleared Λ M k = k! * Λ ^ (M - k)` (`0 ≤ k ≤ M`, clearing `Λ ^ M` from `k! / Λ^k`). -/
def stokesTermCleared (Λ M k : ℕ) : ℕ :=
  k.factorial * Λ ^ (M - k)

/-- **Strict Super-Adiabatic Decrease Below Optimal Order `k* = Λ - 1`:**
Whenever `k + 1 < Λ` and `k + 1 ≤ M`, increasing the boundary smoothing order from `k` to `k + 1`
strictly decreases the asymptotic remainder. -/
theorem stokes_strict_decrease_below_optimal
    (Λ M k : ℕ) (hBelow : k + 1 < Λ) (hM : k + 1 ≤ M) :
    stokesTermCleared Λ M (k + 1) < stokesTermCleared Λ M k := by
  unfold stokesTermCleared
  have hΛ : 0 < Λ := by omega
  have hsub : M - k = (M - (k + 1)) + 1 := by omega
  rw [Nat.factorial_succ, hsub, pow_succ Λ (M - (k + 1))]
  have hbase_pos : 0 < k.factorial * Λ ^ (M - (k + 1)) :=
    Nat.mul_pos (Nat.factorial_pos k) (Nat.pow_pos hΛ)
  calc (k + 1) * k.factorial * Λ ^ (M - (k + 1))
      = (k.factorial * Λ ^ (M - (k + 1))) * (k + 1) := by ring
    _ < (k.factorial * Λ ^ (M - (k + 1))) * Λ :=
        Nat.mul_lt_mul_of_pos_left hBelow hbase_pos
    _ = k.factorial * (Λ ^ (M - (k + 1)) * Λ) := by ring

/-- **Exact Consecutive Minimum Plateau at `k* = Λ - 1` (`stokesTermCleared Λ M Λ = stokesTermCleared Λ M (Λ - 1)`):** -/
theorem stokes_plateau_at_optimal (Λ M : ℕ) (hΛ : 0 < Λ) (hM : Λ ≤ M) :
    stokesTermCleared Λ M Λ = stokesTermCleared Λ M (Λ - 1) := by
  unfold stokesTermCleared
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hΛ)
  have hsub : M - m = (M - (m + 1)) + 1 := by omega
  rw [Nat.succ_sub_one, Nat.succ_eq_add_one, Nat.factorial_succ, hsub,
    pow_succ (m + 1) (M - (m + 1))]
  ring

/-- **Strict Factorial Divergence Above Optimal Order `k* = Λ`:**
Whenever `0 < Λ`, `Λ < k + 1`, and `k + 1 ≤ M`, factorial growth `(k + 1)!` overwhelms `Λ`, so
higher truncation orders strictly worsen the error. -/
theorem stokes_strict_increase_above_optimal
    (Λ M k : ℕ) (hΛ : 0 < Λ) (hAbove : Λ < k + 1) (hM : k + 1 ≤ M) :
    stokesTermCleared Λ M k < stokesTermCleared Λ M (k + 1) := by
  unfold stokesTermCleared
  have hsub : M - k = (M - (k + 1)) + 1 := by omega
  rw [Nat.factorial_succ, hsub, pow_succ Λ (M - (k + 1))]
  have hbase_pos : 0 < k.factorial * Λ ^ (M - (k + 1)) :=
    Nat.mul_pos (Nat.factorial_pos k) (Nat.pow_pos hΛ)
  calc k.factorial * (Λ ^ (M - (k + 1)) * Λ)
      = (k.factorial * Λ ^ (M - (k + 1))) * Λ := by ring
    _ < (k.factorial * Λ ^ (M - (k + 1))) * (k + 1) :=
        Nat.mul_lt_mul_of_pos_left hAbove hbase_pos
    _ = (k + 1) * k.factorial * Λ ^ (M - (k + 1)) := by ring

private theorem stokes_le_below_nat (Λ M : ℕ) (hΛ : 0 < Λ) (hM : Λ ≤ M) :
    ∀ d : ℕ, d ≤ Λ - 1 →
      stokesTermCleared Λ M (Λ - 1) ≤ stokesTermCleared Λ M (Λ - 1 - d) := by
  intro d hd
  induction d with
  | zero => simp
  | succ j ih =>
    have hj : j ≤ Λ - 1 := by omega
    have hstep_idx : (Λ - 1 - (j + 1)) + 1 = Λ - 1 - j := by omega
    have hlt : stokesTermCleared Λ M (Λ - 1 - j) < stokesTermCleared Λ M (Λ - 1 - (j + 1)) := by
      rw [← hstep_idx]
      exact stokes_strict_decrease_below_optimal Λ M (Λ - 1 - (j + 1)) (by omega) (by omega)
    exact le_trans (ih hj) (Nat.le_of_lt hlt)

private theorem stokes_le_above_nat (Λ M : ℕ) (hΛ : 0 < Λ) :
    ∀ d : ℕ, Λ + d ≤ M →
      stokesTermCleared Λ M Λ ≤ stokesTermCleared Λ M (Λ + d) := by
  intro d hdM
  induction d with
  | zero => simp
  | succ j ih =>
    have hjM : Λ + j ≤ M := by omega
    have hlt : stokesTermCleared Λ M (Λ + j) < stokesTermCleared Λ M (Λ + j + 1) :=
      stokes_strict_increase_above_optimal Λ M (Λ + j) hΛ (by omega) (by omega)
    exact le_trans (ih hjM) (Nat.le_of_lt hlt)

/-- **Strict Positivity & Global Optimality of the Stokes Floor over `[IsStrictOrderedRing R]`:**
Over every strict ordered commutative ring `R`, for `0 < Λ ≤ M`, the optimal truncation order
`k* = Λ - 1` achieves a **strictly positive** floor `(0 : R) < stokesTermCleared Λ M (Λ - 1)` that
is a **global minimum** across all `0 ≤ k ≤ M`. -/
theorem stokes_optimal_floor_pos_and_minimal
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Λ M k : ℕ) (hΛ : 0 < Λ) (hΛM : Λ ≤ M) (hkM : k ≤ M) :
    (0 : R) < (stokesTermCleared Λ M (Λ - 1) : R) ∧
      (stokesTermCleared Λ M (Λ - 1) : R) ≤ (stokesTermCleared Λ M k : R) := by
  have hpos_nat : 0 < stokesTermCleared Λ M (Λ - 1) :=
    Nat.mul_pos (Nat.factorial_pos (Λ - 1)) (Nat.pow_pos hΛ)
  have hmin_nat : stokesTermCleared Λ M (Λ - 1) ≤ stokesTermCleared Λ M k := by
    by_cases hk : k ≤ Λ - 1
    · have hd : Λ - 1 - (Λ - 1 - k) = k := by omega
      simpa [hd] using stokes_le_below_nat Λ M hΛ hΛM (Λ - 1 - k) (by omega)
    · have hk_ge : Λ ≤ k := by omega
      have hd : Λ + (k - Λ) = k := by omega
      have h1 := stokes_plateau_at_optimal Λ M hΛ hΛM
      have h2 := stokes_le_above_nat Λ M hΛ (k - Λ) (by omega)
      rw [hd] at h2
      omega
  exact ⟨Nat.cast_pos.mpr hpos_nat, Nat.cast_le.mpr hmin_nat⟩

end GevreyStokesOptimalTruncation

/-! ## §4 Non-Abelian `def:probe-increment` Parallelogram Holonomy (`[w₁, w₂]`) & Uncertainty Split -/

section NonAbelianObservationHolonomyAndUncertainty

/-- Second-order truncated jet algebra `Jet2 A ≅ A[ε]/(ε³)` over **any** `[Ring A]` (non-commutative). -/
@[ext]
structure Jet2 (A : Type*) where
  c0 : A
  c1 : A
  c2 : A
  deriving DecidableEq

/-- Truncated multiplication `(a₀ + a₁ ε + a₂ ε²)(b₀ + b₁ ε + b₂ ε²) mod ε³` over `[Ring A]`. -/
instance instMulJet2 {A : Type*} [Ring A] : Mul (Jet2 A) where
  mul x y :=
    ⟨x.c0 * y.c0,
     x.c0 * y.c1 + x.c1 * y.c0,
     x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0⟩

@[simp] theorem Jet2.mul_c0 {A : Type*} [Ring A] (x y : Jet2 A) :
    (x * y).c0 = x.c0 * y.c0 := rfl

@[simp] theorem Jet2.mul_c1 {A : Type*} [Ring A] (x y : Jet2 A) :
    (x * y).c1 = x.c0 * y.c1 + x.c1 * y.c0 := rfl

@[simp] theorem Jet2.mul_c2 {A : Type*} [Ring A] (x y : Jet2 A) :
    (x * y).c2 = x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0 := rfl

/-- Denominator-free doubled truncated exponential `2 exp(+ε X) ≡ (2, 2X, X²) (mod ε³)` over `[Ring A]`. -/
def exp2Plus {A : Type*} [Ring A] (X : A) : Jet2 A :=
  ⟨2, 2 * X, X * X⟩

/-- Denominator-free doubled truncated inverse exponential `2 exp(-ε X) ≡ (2, -2X, X²) (mod ε³)` over `[Ring A]`. -/
def exp2Minus {A : Type*} [Ring A] (X : A) : Jet2 A :=
  ⟨2, -(2 * X), X * X⟩

/-- **Exact Second-Order Inverse Identity (`exp2Plus X * exp2Minus X = (4, 0, 0)` over `[Ring A]`):** -/
theorem exp2_mul_inv_eq_four {A : Type*} [Ring A] (X : A) :
    exp2Plus X * exp2Minus X = ⟨4, 0, 0⟩ := by
  refine Jet2.ext ?_ ?_ ?_
  · simp [exp2Plus, exp2Minus]
    norm_num
  · simp [exp2Plus, exp2Minus]
    noncomm_ring
  · simp [exp2Plus, exp2Minus]
    noncomm_ring

/-- **Denominator-Free Non-Abelian `def:probe-increment` Parallelogram Holonomy (`[Ring A]`):**
Over **every** (possibly non-commutative) `[Ring A]`, the doubled two-observer parallelogram loop
`exp2Plus X₁ * exp2Plus X₂ * exp2Minus X₁ * exp2Minus X₂` equals `(16, 0, 16 * (X₁ * X₂ - X₂ * X₁))`,
establishing `e^{w₁} e^{w₂} e^{-w₁} e^{-w₂} = 1 + [w₁, w₂] + O(h³)` (`def:probe-increment`) with zero division! -/
theorem observation_parallelogram_berry_commutator {A : Type*} [Ring A] (X₁ X₂ : A) :
    exp2Plus X₁ * exp2Plus X₂ * exp2Minus X₁ * exp2Minus X₂ =
      ⟨16, 0, 16 * (X₁ * X₂ - X₂ * X₁)⟩ := by
  refine Jet2.ext ?_ ?_ ?_
  · simp [exp2Plus, exp2Minus]
    norm_num
  · simp [exp2Plus, exp2Minus]
    noncomm_ring
  · simp [exp2Plus, exp2Minus]
    noncomm_ring

/-- Canonical $2 \times 2$ diagonal probe generator `E₀₀` over `[CommRing R]`. -/
def probeGenDiag (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  fun i j => if i = 0 ∧ j = 0 then 1 else 0

/-- Canonical $2 \times 2$ off-diagonal probe generator `E₀₁` over `[CommRing R]`. -/
def probeGenRaise (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  fun i j => if i = 0 ∧ j = 1 then 1 else 0

/-- **`h²` Scaling & Non-Vanishing Equivalence of Berry Commutator Holonomy (`[CommRing R]`):**
For `wᵢ = h • Mᵢ` (`h = q - q⁻¹` in `def:probe-increment`), `[h • M₁, h • M₂] = (h ^ 2) • [M₁, M₂]`,
and on the canonical $2 \times 2$ probe pair `(probeGenDiag, probeGenRaise)` over any commutative
ring `R`, the Berry commutator vanishes **if and only if** `h² = 0`; in a reduced ring this says
`h = 0` (`pow_eq_zero_iff`). -/
theorem berry_holonomy_nonvanishing_iff {R : Type*} [CommRing R] (h : R) :
    (∀ M₁ M₂ : Matrix (Fin 2) (Fin 2) R,
      (h • M₁) * (h • M₂) - (h • M₂) * (h • M₁) =
        (h ^ 2) • (M₁ * M₂ - M₂ * M₁)) ∧
    (((h • probeGenDiag R) * (h • probeGenRaise R) -
      (h • probeGenRaise R) * (h • probeGenDiag R)) 0 1 = h ^ 2) ∧
    (((h • probeGenDiag R) * (h • probeGenRaise R) -
      (h • probeGenRaise R) * (h • probeGenDiag R) =
        (0 : Matrix (Fin 2) (Fin 2) R)) ↔ h ^ 2 = 0) := by
  have hscale : ∀ M₁ M₂ : Matrix (Fin 2) (Fin 2) R,
      (h • M₁) * (h • M₂) - (h • M₂) * (h • M₁) =
        (h ^ 2) • (M₁ * M₂ - M₂ * M₁) := by
    intro M₁ M₂
    rw [smul_mul_smul_comm, smul_mul_smul_comm, ← sq, ← smul_sub]
  have huniv : (Finset.univ : Finset (Fin 2)) = {0, 1} := by decide
  have h01 : (0 : Fin 2) ≠ 1 := by decide
  have hentry :
      (((h • probeGenDiag R) * (h • probeGenRaise R) -
        (h • probeGenRaise R) * (h • probeGenDiag R)) 0 1) = h ^ 2 := by
    rw [hscale, Matrix.smul_apply, Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply,
      huniv, Finset.sum_pair h01, Finset.sum_pair h01, smul_eq_mul]
    simp [probeGenDiag, probeGenRaise, h01, h01.symm]
  refine ⟨hscale, hentry, ?_⟩
  constructor
  · intro hzero
    have h0 :
        (((h • probeGenDiag R) * (h • probeGenRaise R) -
          (h • probeGenRaise R) * (h • probeGenDiag R)) 0 1) = 0 := by
      rw [hzero]
      rfl
    rw [hentry] at h0
    exact h0
  · intro hh
    rw [hscale, hh, zero_smul]

/-- Exact Laurent-polynomial squared Frobenius norm (halved) of `[h ρ(σ₀), h ρ(σ₁)]` in the 2D
Hoefsmit representation `(2, 1)` of `H_3(q)`:
`halfH3BerryNormSq q = (q - q⁻¹)^4 * (q² + 1 + q⁻²)`. -/
def halfH3BerryNormSq {R : Type*} [CommRing R] (q : Rˣ) : R :=
  ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 * ((q : R) ^ 2 + 1 + (((q⁻¹ : Rˣ) : R)) ^ 2)

/-- **Strict Positivity of the `H_3(q)` Photon-Probe Berry Curvature Floor for `1 < q`:** -/
theorem h3_photon_berry_floor_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : (1 : R) < (q : R)) :
    (0 : R) < halfH3BerryNormSq q := by
  unfold halfH3BerryNormSq
  have hq0 : (0 : R) < (q : R) := lt_trans zero_lt_one hq
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hqi_lt1 : ((q⁻¹ : Rˣ) : R) < 1 := by
    by_contra hge
    push_neg at hge
    have hm : (1 : R) * 1 < (q : R) * ((q⁻¹ : Rˣ) : R) :=
      mul_lt_mul hq hge zero_lt_one hq0.le
    rw [hqi] at hm
    linarith
  have hdiff_pos : 0 < (q : R) - ((q⁻¹ : Rˣ) : R) := by linarith
  have hq2_pos : 0 < (q : R) ^ 2 := pow_pos hq0 2
  have hqi2_nonneg : 0 ≤ (((q⁻¹ : Rˣ) : R)) ^ 2 := sq_nonneg _
  have hq3_pos : 0 < (q : R) ^ 2 + 1 + (((q⁻¹ : Rˣ) : R)) ^ 2 := by linarith
  exact mul_pos (pow_pos hdiff_pos 4) hq3_pos

/-- Total squared two-observer uncertainty `totalObsUncSq = dynBoundaryErrSq N + berryHolonomySq`. -/
def totalObsUncSq {R : Type*} [CommRing R]
    (dynBoundaryErrSq : ℕ → R) (berryHolonomySq : R) (N : ℕ) : R :=
  dynBoundaryErrSq N + berryHolonomySq

/-- **Dynamical-vs-Berry Observational Uncertainty Decomposition (`[IsStrictOrderedRing R]`):**
When dynamical boundary leakage `dynBoundaryErrSq N ≥ 0` is monotonically non-increasing in the
observation tick budget `N` and `berryHolonomySq ≥ 0` is the rate-independent two-observer
`def:probe-increment` holonomy floor, total squared uncertainty:
1. decreases monotonically with `N` (`N ≤ M → totalObsUncSq M ≤ totalObsUncSq N`);
2. is bounded below **for all `N`** by `berryHolonomySq`;
3. achieves `berryHolonomySq` **if and only if** `dynBoundaryErrSq N = 0`. -/
theorem observational_uncertainty_decomposition
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (dynBoundaryErrSq : ℕ → R) (berryHolonomySq : R)
    (hdyn_nonneg : ∀ N : ℕ, 0 ≤ dynBoundaryErrSq N)
    (hdyn_mono : ∀ N : ℕ, dynBoundaryErrSq (N + 1) ≤ dynBoundaryErrSq N) :
    (∀ N M : ℕ, N ≤ M →
      totalObsUncSq dynBoundaryErrSq berryHolonomySq M ≤
        totalObsUncSq dynBoundaryErrSq berryHolonomySq N) ∧
    (∀ N : ℕ, berryHolonomySq ≤ totalObsUncSq dynBoundaryErrSq berryHolonomySq N) ∧
    (∀ N : ℕ,
      totalObsUncSq dynBoundaryErrSq berryHolonomySq N = berryHolonomySq ↔
        dynBoundaryErrSq N = 0) := by
  have hmono_steps : ∀ N d : ℕ, dynBoundaryErrSq (N + d) ≤ dynBoundaryErrSq N := by
    intro N d
    induction d with
    | zero => simp
    | succ j ih =>
      have heq : N + (j + 1) = (N + j) + 1 := by omega
      rw [heq]
      exact le_trans (hdyn_mono (N + j)) ih
  refine ⟨?_, ?_, ?_⟩
  · intro N M hNM
    unfold totalObsUncSq
    have hd : N + (M - N) = M := by omega
    have hle := hmono_steps N (M - N)
    rw [hd] at hle
    linarith
  · intro N
    unfold totalObsUncSq
    have h0 := hdyn_nonneg N
    linarith
  · intro N
    unfold totalObsUncSq
    constructor
    · intro h
      linarith
    · intro h
      rw [h, zero_add]

end NonAbelianObservationHolonomyAndUncertainty


section H3BerryCommutator

/-- `ρ(σ₀)` in the two-dimensional representation of `H_3(q)` (`def:probe-increment`). -/
def h3RhoSigma0 {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  Matrix.of ![![(q : R), 0], ![0, -((q⁻¹ : Rˣ) : R)]]

/-- `ρ(σ₁) = (q + q⁻¹)⁻¹ [[-q⁻², β], [β, q²]]`, with `s` the unit `q + q⁻¹`. -/
def h3RhoSigma1 {R : Type*} [CommRing R] (q s : Rˣ) (β : R) : Matrix (Fin 2) (Fin 2) R :=
  ((s⁻¹ : Rˣ) : R) • Matrix.of ![![-(((q⁻¹ : Rˣ) : R)) ^ 2, β], ![β, (q : R) ^ 2]]

/-- The commutator `[ρ(σ₀), ρ(σ₁)] = [[0, β], [-β, 0]]`: the denominator `q + q⁻¹` cancels. -/
theorem h3_rho_commutator {R : Type*} [CommRing R] (q s : Rˣ) (β : R)
    (hs : (s : R) = q + ((q⁻¹ : Rˣ) : R)) :
    h3RhoSigma0 q * h3RhoSigma1 q s β - h3RhoSigma1 q s β * h3RhoSigma0 q =
      Matrix.of ![![0, β], ![-β, 0]] := by
  have hsi : ((s⁻¹ : Rˣ) : R) * (s : R) = 1 := Units.inv_mul s
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [h3RhoSigma0, h3RhoSigma1, Matrix.sub_apply, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.smul_apply, Matrix.of_apply, smul_eq_mul] <;>
    simp <;> ring_nf
  · linear_combination β * hsi - ((s⁻¹ : Rˣ) : R) * β * hs
  · linear_combination -(β * hsi) + ((s⁻¹ : Rˣ) : R) * β * hs

/-- **The two matrices satisfy the relations of `H₃(q)`**, over a commutative ring: both quadratic relations and the braid
relation. -/
theorem h3_relations {R : Type*} [CommRing R] (q s : Rˣ) (β : R) (hs : (s : R) = q + ((q⁻¹ : Rˣ) : R))
    (hβ : β ^ 2 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) :
    h3RhoSigma0 q * h3RhoSigma0 q = ((q : R) - ((q⁻¹ : Rˣ) : R)) • h3RhoSigma0 q + 1 ∧
    h3RhoSigma1 q s β * h3RhoSigma1 q s β = ((q : R) - ((q⁻¹ : Rˣ) : R)) • h3RhoSigma1 q s β + 1 ∧
    h3RhoSigma0 q * h3RhoSigma1 q s β * h3RhoSigma0 q = h3RhoSigma1 q s β * h3RhoSigma0 q * h3RhoSigma1 q s β := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ht : ((s⁻¹ : Rˣ) : R) * (q + ((q⁻¹ : Rˣ) : R)) = 1 := by rw [← hs]; exact s.inv_mul
  unfold h3RhoSigma0 h3RhoSigma1
  generalize ((q⁻¹ : Rˣ) : R) = p at *
  generalize ((s⁻¹ : Rˣ) : R) = t at *
  generalize (q : R) = q at *
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  all_goals grind

/-- **There is no invariant line.** Over an ordered commutative ring with `1 < q`, a common eigenvector of the two matrices is
zero. -/
theorem h3_no_common_eigenvector {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q s : Rˣ) (β : R)
    (hq : 1 < (q : R)) (hβ : β ^ 2 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) (v : Fin 2 → R) (a b : R)
    (h0 : ∀ i, ∑ j, h3RhoSigma0 q i j * v j = a * v i) (h1 : ∀ i, ∑ j, h3RhoSigma1 q s β i j * v j = b * v i) : v = 0 := by
  have hp : 0 < ((q⁻¹ : Rˣ) : R) := by
    have : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    exact pos_of_mul_pos_right (a := (q : R)) (by rw [this]; exact one_pos) (by linarith)
  have b0 : β ≠ 0 := by
    rintro rfl
    have := sq_nonneg ((q⁻¹ : Rˣ) : R)
    have := sq_nonneg (q : R)
    norm_num at hβ
    linarith
  have tb : ((s⁻¹ : Rˣ) : R) * β ≠ 0 := mul_ne_zero (Units.ne_zero _) b0
  have e0 := h0 0
  have e1 := h0 1
  have f0 := h1 0
  have f1 := h1 1
  simp [h3RhoSigma0, h3RhoSigma1, Fin.sum_univ_two, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] at e0 e1 f0 f1
  have k : v 0 * v 1 = 0 := by
    have h2 : ((q : R) + ((q⁻¹ : Rˣ) : R)) * (v 0 * v 1) = 0 := by linear_combination v 1 * e0 - v 0 * e1
    exact (mul_eq_zero.1 h2).resolve_left (by linarith)
  rcases mul_eq_zero.1 k with k | k
  · rw [k] at f0
    have : v 1 = 0 := (mul_eq_zero.1 (by linear_combination f0 : ((s⁻¹ : Rˣ) : R) * β * v 1 = 0)).resolve_left tb
    ext i; fin_cases i <;> simp [k, this]
  · rw [k] at f1
    have : v 0 = 0 := (mul_eq_zero.1 (by linear_combination f1 : ((s⁻¹ : Rˣ) : R) * β * v 0 = 0)).resolve_left tb
    ext i; fin_cases i <;> simp [k, this]

/-- **Berry curvature floor of `H_3(q)` computed from the representation.**  With
    `h = q − q⁻¹` and `β² = q² + 1 + q⁻²`, the squared Frobenius norm of
    `[h ρ(σ₀), h ρ(σ₁)]` is `2 (q − q⁻¹)⁴ (q² + 1 + q⁻²) = 2 · halfH3BerryNormSq q`. -/
theorem h3_berry_frobenius_norm_sq {R : Type*} [CommRing R] (q s : Rˣ) (β : R)
    (hs : (s : R) = q + ((q⁻¹ : Rˣ) : R))
    (hβ : β ^ 2 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    let C := (h • h3RhoSigma0 q) * (h • h3RhoSigma1 q s β) -
      (h • h3RhoSigma1 q s β) * (h • h3RhoSigma0 q)
    ∑ i : Fin 2, ∑ j : Fin 2, C i j ^ 2 = 2 * halfH3BerryNormSq q := by
  intro h C
  have hC : C = (h ^ 2) • (h3RhoSigma0 q * h3RhoSigma1 q s β -
      h3RhoSigma1 q s β * h3RhoSigma0 q) := by
    simp only [C, smul_mul_smul_comm, smul_sub, pow_two]
  rw [hC, h3_rho_commutator q s β hs]
  simp only [Fin.sum_univ_two, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul, halfH3BerryNormSq]
  simp
  linear_combination (2 * h ^ 4) * hβ


end H3BerryCommutator

section EveryItem

/-- **Every item of `thm:adiabatic-boundary-observational-uncertainty`.** (1) The telescoping identity, and that the boundary sum
vanishes if all differences up to order `k` vanish at `0` and `N`. (2) Too many boundary conditions force the window to vanish. The
binomial window meets them if `2(k + 1) ≤ N`, and is positive at `k + 1`. (3) The sequence `k! Λ^(M-k)` decreases strictly below
`Λ - 1`, has its positive minimum there and at `Λ`, and increases strictly above. (4) The product of the two truncated exponentials
and their loop. The commutator scales by `h²`, in every algebra, and on the elementary pair it vanishes exactly when `h² = 0`. The
two matrices satisfy the relations of `H₃(q)`, and for `1 < q` they have no common eigenvector other than `0`. The squared Frobenius
norm of their scaled commutator. The total uncertainty does not increase, is at least the floor, and equals
it exactly when the dynamical error is `0`. -/
theorem adiabatic_boundary_observational_uncertainty :
    (∀ {R : Type*} [CommRing R] (k N : ℕ) (V u : ℕ → R) (lam : R), (∀ t : ℕ, u (t + 1) - u t = lam * u t) →
      lam ^ (k + 1) * (∑ t ∈ Finset.range N, V t * u t) =
          (∑ r ∈ Finset.range (k + 1), (-1 : R) ^ r * lam ^ (k - r) *
            (iterFwdDiff r V N * u (N + r) - iterFwdDiff r V 0 * u r)) +
          (-1 : R) ^ (k + 1) * (∑ t ∈ Finset.range N, iterFwdDiff (k + 1) V t * u (t + k + 1)) ∧
        ((∀ r ≤ k, iterFwdDiff r V 0 = 0 ∧ iterFwdDiff r V N = 0) →
          ∑ r ∈ Finset.range (k + 1), (-1 : R) ^ r * lam ^ (k - r) *
            (iterFwdDiff r V N * u (N + r) - iterFwdDiff r V 0 * u r) = 0)) ∧
    (∀ {R : Type*} [CommRing R] (N k : ℕ),
      (∀ V : ℕ → R, N < 2 * (k + 1) → (∀ r ≤ k, iterFwdDiff r V 0 = 0) → (∀ r ≤ k, iterFwdDiff r V (N - r) = 0) →
        ∀ t ≤ N, V t = 0) ∧
      ((∀ t ≤ N, binomialWindow N k t = t.choose (k + 1) * (N - t).choose (k + 1)) ∧ ∀ t, N < t → binomialWindow N k t = 0) ∧
      (2 * (k + 1) ≤ N → (∀ r ≤ k, iterFwdDiff r (fun t => (binomialWindow N k t : R)) 0 = 0 ∧
          iterFwdDiff r (fun t => (binomialWindow N k t : R)) (N - r) = 0 ∧
          iterFwdDiff r (fun t => (binomialWindow N k t : R)) N = 0) ∧
        k + 1 < N ∧ 0 < binomialWindow N k (k + 1) ∧ binomialWindow (2 * (k + 1)) k (k + 1) = 1)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (Λ M : ℕ), 0 < Λ → Λ ≤ M →
      let T : ℕ → R := fun k => (k.factorial : R) * (Λ : R) ^ (M - k)
      (∀ k, k + 1 < Λ → T (k + 1) < T k) ∧ (0 < T (Λ - 1) ∧ ∀ k ≤ M, T (Λ - 1) ≤ T k) ∧ T Λ = T (Λ - 1) ∧
        ∀ k, Λ < k + 1 → k + 1 ≤ M → T k < T (k + 1)) ∧
    (∀ {A : Type*} [Ring A] (X Y : A), exp2Plus X = ⟨2, 2 * X, X * X⟩ ∧ exp2Minus X = ⟨2, -(2 * X), X * X⟩ ∧
      exp2Plus X * exp2Minus X = ⟨4, 0, 0⟩ ∧
      exp2Plus X * exp2Plus Y * exp2Minus X * exp2Minus Y = ⟨16, 0, 16 * (X * Y - Y * X)⟩) ∧
    (∀ {R : Type*} [CommRing R] (h : R),
      (∀ {A : Type*} [Ring A] [Algebra R A] (X Y : A), (h • X) * (h • Y) - (h • Y) * (h • X) = h ^ 2 • (X * Y - Y * X)) ∧
      ((h • probeGenDiag R) * (h • probeGenRaise R) - (h • probeGenRaise R) * (h • probeGenDiag R) = 0 ↔ h ^ 2 = 0) ∧
      (IsReduced R → (h ^ 2 = 0 ↔ h = 0))) ∧
    (∀ {R : Type*} [CommRing R] (q s : Rˣ) (β : R), (s : R) = q + ((q⁻¹ : Rˣ) : R) →
      β ^ 2 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 →
      h3RhoSigma0 q * h3RhoSigma0 q = ((q : R) - ((q⁻¹ : Rˣ) : R)) • h3RhoSigma0 q + 1 ∧
      h3RhoSigma1 q s β * h3RhoSigma1 q s β = ((q : R) - ((q⁻¹ : Rˣ) : R)) • h3RhoSigma1 q s β + 1 ∧
      h3RhoSigma0 q * h3RhoSigma1 q s β * h3RhoSigma0 q = h3RhoSigma1 q s β * h3RhoSigma0 q * h3RhoSigma1 q s β) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q s : Rˣ) (β : R), 1 < (q : R) →
      β ^ 2 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 → ∀ (v : Fin 2 → R) (a b : R),
      (∀ i, ∑ j, h3RhoSigma0 q i j * v j = a * v i) → (∀ i, ∑ j, h3RhoSigma1 q s β i j * v j = b * v i) → v = 0) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q s : Rˣ) (β : R), 1 < (q : R) →
      (s : R) = q + ((q⁻¹ : Rˣ) : R) → β ^ 2 = (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2 →
      let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
      let C := (h • h3RhoSigma0 q) * (h • h3RhoSigma1 q s β) - (h • h3RhoSigma1 q s β) * (h • h3RhoSigma0 q)
      ∑ i : Fin 2, ∑ j : Fin 2, C i j ^ 2 = 2 * h ^ 4 * ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2) ∧
        0 < 2 * h ^ 4 * ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2)) ∧
    ∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (dyn : ℕ → R) (B : R), (∀ N, 0 ≤ dyn N) → Antitone dyn →
      0 ≤ B → (∀ N M : ℕ, N ≤ M → dyn M + B ≤ dyn N + B) ∧ ∀ N, B ≤ dyn N + B ∧ (dyn N + B = B ↔ dyn N = 0) := by
  refine ⟨fun k N V u lam hu => ⟨discrete_abel_kato_boundary_telescoping k N V u lam hu, fun hv => ?_⟩,
    fun {R} _ N k => ⟨fun V h1 h2 h3 => (window_vanishes_of_oversmoothed_boundaries N k V h1 h2 h3).1,
      ⟨fun t ht => if_pos ht, fun t ht => if_neg (not_le.2 ht)⟩, fun hN => ?_⟩,
    fun {R} _ _ _ Λ M h0 hM => ?_, fun X Y => ⟨rfl, rfl, exp2_mul_inv_eq_four X, observation_parallelogram_berry_commutator X Y⟩,
    fun h => ⟨fun X Y => ?_, (berry_holonomy_nonvanishing_iff h).2.2,
      fun hr => ⟨fun k => hr.eq_zero _ ⟨2, k⟩, fun k => by rw [k, sq, zero_mul]⟩⟩,
    h3_relations, h3_no_common_eigenvector, fun q s β hq hs hβ => ?_,
    fun dyn B _ hm _ => ⟨fun N M h => by have := hm h; linarith, fun N => ⟨?_, by simp⟩⟩⟩
  · refine Finset.sum_eq_zero fun r hr => ?_
    have := hv r (Nat.lt_succ_iff.1 (Finset.mem_range.1 hr))
    rw [this.1, this.2]
    ring
  · obtain ⟨h1, h2, h3, h4, h5, h6⟩ := binomialWindow_pos_at_interior (R := R) N k hN
    exact ⟨fun r hr => ⟨h1 r hr, h2 r hr, h3 r hr⟩, h4, h5, h6⟩
  · intro T
    have hT : ∀ k, T k = (stokesTermCleared Λ M k : R) := fun k => by simp [T, stokesTermCleared]
    simp only [hT]
    refine ⟨fun k hk => Nat.cast_lt.2 (stokes_strict_decrease_below_optimal Λ M k hk (by omega)),
      ⟨(stokes_optimal_floor_pos_and_minimal (R := R) Λ M 0 h0 hM (Nat.zero_le _)).1,
        fun k hk => (stokes_optimal_floor_pos_and_minimal (R := R) Λ M k h0 hM hk).2⟩,
      congrArg _ (stokes_plateau_at_optimal Λ M h0 hM),
      fun k hk hk' => Nat.cast_lt.2 (stokes_strict_increase_above_optimal Λ M k h0 hk hk')⟩
  · rw [smul_mul_smul_comm, smul_mul_smul_comm, ← smul_sub, sq]
  · have h1 := h3_berry_frobenius_norm_sq q s β hs hβ
    have h2 := h3_photon_berry_floor_pos q hq
    unfold halfH3BerryNormSq at h1 h2
    exact ⟨h1.trans (by ring), by linarith⟩
  · have := ‹∀ N, 0 ≤ dyn N› N
    linarith

end EveryItem

end QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty
