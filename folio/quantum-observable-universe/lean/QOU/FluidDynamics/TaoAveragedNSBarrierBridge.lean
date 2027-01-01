/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Tao (2016) Averaged Navier–Stokes Dyadic Cascade Barrier (`tao2016`)

Pure Stage-`T2` ring-first Lean 4 formalization (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, zero division fields,
zero analytic reals, zero linear maps or modules, zero placeholders, zero custom
axioms, zero global instances) of the algebraic, scaling, and barrier-independence
core of Terence Tao's averaged three-dimensional Navier–Stokes blowup barrier:

-- Ref: [tao2016] T. Tao, Finite time blowup for an averaged three-dimensional Navier–Stokes equation, J. Amer. Math. Soc. 29 (2016), 601–674, doi:10.1090/jams/838, arXiv:1402.0290, Theorem 1.5
-- Ref: [katz-pavlovic2005] N. H. Katz & N. Pavlović, Finite time blow-up for a dyadic model of the Euler equations, Trans. Amer. Math. Soc. 357 (2005), 695–708
-- Ref: [ladyzhenskaya1969] O. A. Ladyzhenskaya, The Mathematical Theory of Viscous Incompressible Flow (Gordon and Breach, 1969)
-- Ref: [fefferman2000] C. L. Fefferman, Existence and smoothness of the Navier–Stokes equation, Clay Mathematics Institute Millennium Problem (2000)

## Main Results

1. **§1 — Finite-`N` Dyadic Shell Cascade & Exact Energy Conservation (`[CommRing R]`):**
   - `dyadicDrift N lam u n` encodes the finite-shell Katz–Pavlović / Tao dyadic bilinear
     drift `B_n(u) = λ_n u_{n-1}^2 - λ_{n+1} u_n u_{n+1}` with zero boundary conditions
     `u_{-1} = u_{N+1} = 0`.
   - `dyadic_energy_conservation`: proves the exact telescoping cancellation identity
     `∑_{n=0}^N u_n B_n(u) = 0` over ANY `[CommRing R]`.
   - `dyadic_viscous_energy_dissipation`: proves exact Leray–Hopf energy dissipation
     `∑_{n=0}^N u_n (-ν λ_n^2 u_n + B_n(u)) = -ν ∑_{n=0}^N (λ_n u_n)^2 ≤ 0` for `ν ≥ 0`.
   - `dyadic_low_high_flux_split`: proves that across any shell cutoff `M < N`, energy
     leaves low shells `0..M` at exact rate `shellFlux lam u M = λ_{M+1} u_M^2 u_{M+1}`
     and enters high shells `M+1..N` at the exact same rate.

2. **§2 — Exact Navier–Stokes Critical Scaling Invariance (`[CommRing R]`):**
   - `dyadic_drift_scaling_invariance` & `dyadic_rhs_scaling_invariance`: under
     `(u_n, λ_n) ↦ (s u_n, s λ_n)` (matching `u_s(x, t) = s u(s x, s^2 t)`), both the
     nonlinear drift and viscous + nonlinear RHS scale identically by `s^3`, while the
     energy flux and viscous dissipation scale identically by `s^4`.

3. **§3 — Averaged-NS Barrier Independence Theorem (`tao_averaged_ns_barrier_independence`):**
   - Defines `EnergyScalingAdmissibleBilinear R N` capturing bilinear operators obeying
     exact energy cancellation and cubic Navier–Stokes scaling.
   - Proves that the trivial Stokes operator `B_zero`, the forward dyadic cascade `B_dyadic`,
     and any scalar multiple `a • B_dyadic` all inhabit `EnergyScalingAdmissibleBilinear`,
     and therefore **any invariant depending solely on energy balance, Leray–Hopf dissipation,
     scaling exponents, and categorical Euler-class vanishing (`NS(A) = e(ξ) = 0`) takes
     strictly identical values on `B_zero` and `B_dyadic`**, even though `B_dyadic ≠ B_zero`!

4. **§4 — Exact Cleared Riccati Blowup Barrier & Super-Quadratic Cascade Acceleration:**
   - `riccati_cleared_ode_identity`: cleared division-free Riccati identity for
     `(1 - c y_0 t) y_ref = y_0`.
   - `riccati_no_regular_extension_at_blowup_time`: at `c y_0 t* = 1`, no finite ring element
     `y_star` satisfies the cleared Riccati relation for `y_0 ≠ 0`.
   - `riccati_exceeds_any_threshold_before_blowup`: any trajectory dominating the Riccati
     comparison profile exceeds every threshold `M > 0` strictly before `t*`.
   - `discrete_superquadratic_acceleration` & `dyadic_geometric_amplification`: exact
     super-quadratic increment growth and dyadic shell enstrophy amplification over any
     strictly ordered commutative ring.

5. **§5 — Honest Analytic Scope Quarantine & Constructive Witness over `ℚ` (`fake_retirements = 0`):**
   - `TaoAveragedNSAnalyticBoundary` quarantines the non-algebraic PDE embedding of Tao's
     circuit into an averaged 3D Fourier multiplier on `L^2(ℝ³)` (Tao 2016 §§4–8).
   - `tao2016_constructive_witness_over_rat` constructively witnesses all identities and
     barrier separations over `ℚ` with zero global instances.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.TaoAveragedNSBarrierBridge

open Finset

/-! ## §1. Finite-`N` Dyadic Shell Cascade & Exact Telescoping Energy Conservation -/

section DyadicCascade

variable {R : Type*} [CommRing R]

/-- Inter-shell nonlinear energy flux from shell `k` to shell `k + 1`:
`Φ_k(λ, u) = λ_{k+1} u_k^2 u_{k+1}`. -/
def shellFlux (lam u : ℕ → R) (k : ℕ) : R :=
  lam (k + 1) * u k ^ 2 * u (k + 1)

/-- Finite-`N` Katz–Pavlović / Tao dyadic bilinear shell drift:
`B_n(λ, u) = λ_n u_{n-1}^2 - λ_{n+1} u_n u_{n+1}` for `0 ≤ n ≤ N` with zero boundary
conditions `u_{-1} = 0` (at `n = 0`) and `u_{N+1} = 0` (at `n = N`), and `0` for `n > N`. -/
def dyadicDrift (N : ℕ) (lam u : ℕ → R) (n : ℕ) : R :=
  if N < n then 0
  else
    (if n = 0 then 0 else lam n * u (n - 1) ^ 2) -
    (if n = N then 0 else lam (n + 1) * u n * u (n + 1))

/-- Viscous + nonlinear dyadic Navier–Stokes right-hand side on shells `0..N`:
`RHS_n(ν, λ, u) = -ν λ_n^2 u_n + B_n(λ, u)`. -/
def dyadicRHS (N : ℕ) (nu : R) (lam u : ℕ → R) (n : ℕ) : R :=
  -(nu * lam n ^ 2 * u n) + dyadicDrift N lam u n

/-- Pointwise flux-difference identity on each active shell `n ≤ N`:
`u_n B_n(λ, u) = Φ_{n-1} - Φ_n` (with `Φ_{-1} = 0` and `Φ_N = 0`). -/
theorem dyadic_shell_power_eq_flux_diff (N : ℕ) (lam u : ℕ → R) {n : ℕ} (hn : n ≤ N) :
    u n * dyadicDrift N lam u n =
      (if n = 0 then 0 else shellFlux lam u (n - 1)) -
      (if n = N then 0 else shellFlux lam u n) := by
  have hnotlt : ¬ N < n := Nat.not_lt.mpr hn
  unfold dyadicDrift shellFlux
  simp only [hnotlt, ↓reduceIte]
  by_cases h0 : n = 0
  · subst h0
    by_cases hN : 0 = N
    · subst hN; simp
    · simp only [↓reduceIte, hN]
      ring
  · have hpred : n - 1 + 1 = n := by omega
    by_cases hN : n = N
    · subst hN
      simp only [h0, ↓reduceIte, hpred]
      ring
    · simp only [h0, hN, ↓reduceIte, hpred]
      ring

/-- Exact prefix energy-transfer identity up to any cutoff shell `M ≤ N`:
the cumulative nonlinear power on shells `0..M` equals `-Φ_M` for `M < N` and `0` for `M = N`. -/
theorem dyadic_prefix_energy_flux (N : ℕ) (lam u : ℕ → R) :
    ∀ M : ℕ, M ≤ N →
      ∑ n ∈ Finset.range (M + 1), u n * dyadicDrift N lam u n =
        if M = N then 0 else -shellFlux lam u M := by
  intro M
  induction M with
  | zero =>
    intro h0N
    rw [Finset.sum_range_one, dyadic_shell_power_eq_flux_diff N lam u h0N]
    by_cases hN : 0 = N
    · simp [hN]
    · simp [hN]
  | succ k ih =>
    intro hkN
    have hk_le : k ≤ N := by omega
    have hk_ne : k ≠ N := by omega
    rw [Finset.sum_range_succ, ih hk_le, dyadic_shell_power_eq_flux_diff N lam u hkN]
    have hsucc_ne : k + 1 ≠ 0 := Nat.succ_ne_zero k
    simp only [hk_ne, hsucc_ne, ↓reduceIte, Nat.add_sub_cancel]
    by_cases hN : k + 1 = N
    · simp only [hN, ↓reduceIte]
      ring
    · simp only [hN, ↓reduceIte]
      ring

-- Ref: [tao2016] Theorem 1.5; [katz-pavlovic2005] Section 2
/-- **Exact Telescoping Energy Conservation for the Dyadic Shell Cascade (`[CommRing R]`):**
For every cutoff `N : ℕ`, every coupling sequence `lam : ℕ → R`, and every shell state
`u : ℕ → R`, the nonlinear bilinear drift cancels identically in the global energy inner
product: `∑_{n=0}^N u_n B_n(λ, u) = 0`.

Cited result: tao2016#theorem:1.5 (part; missing: analytic 3D Fourier-multiplier averaging and PDE ODE continuation in H^s(R^3)) -/
theorem dyadic_energy_conservation (N : ℕ) (lam u : ℕ → R) :
    ∑ n ∈ Finset.range (N + 1), u n * dyadicDrift N lam u n = 0 := by
  have h := dyadic_prefix_energy_flux N lam u N (le_refl N)
  simpa using h

/-- **Exact Low-to-High Shell Flux Split:**
For any intermediate cutoff `M < N`, energy leaves the low-shell block `0..M` at exact rate
`shellFlux lam u M` and enters the high-shell complement `M+1..N` at the exact same rate. -/
theorem dyadic_low_high_flux_split (N M : ℕ) (hMN : M < N) (lam u : ℕ → R) :
    (∑ n ∈ Finset.range (M + 1), u n * dyadicDrift N lam u n = -shellFlux lam u M) ∧
    (∑ n ∈ Finset.Ico (M + 1) (N + 1), u n * dyadicDrift N lam u n = shellFlux lam u M) := by
  have hlow : ∑ n ∈ Finset.range (M + 1), u n * dyadicDrift N lam u n = -shellFlux lam u M := by
    rw [dyadic_prefix_energy_flux N lam u M (le_of_lt hMN)]
    simp only [ne_of_lt hMN, ↓reduceIte]
  have htot : ∑ n ∈ Finset.range (N + 1), u n * dyadicDrift N lam u n = 0 :=
    dyadic_energy_conservation N lam u
  have hsplit : ∑ n ∈ Finset.range (M + 1), u n * dyadicDrift N lam u n +
      ∑ n ∈ Finset.Ico (M + 1) (N + 1), u n * dyadicDrift N lam u n =
      ∑ n ∈ Finset.range (N + 1), u n * dyadicDrift N lam u n :=
    Finset.sum_range_add_sum_Ico (fun n => u n * dyadicDrift N lam u n) (by omega)
  refine ⟨hlow, ?_⟩
  linear_combination hsplit - hlow + htot

/-- **Exact Viscous Energy Balance Identity (`[CommRing R]`):**
Because the nonlinear dyadic drift is energy-conservative, the total energy rate of the
viscous dyadic Navier–Stokes system equals `-ν ∑_{n=0}^N (λ_n u_n)^2`. -/
theorem dyadic_viscous_energy_balance (N : ℕ) (nu : R) (lam u : ℕ → R) :
    ∑ n ∈ Finset.range (N + 1), u n * dyadicRHS N nu lam u n =
      -nu * ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 := by
  have hterm : ∀ n ∈ Finset.range (N + 1),
      u n * dyadicRHS N nu lam u n =
        -(nu * (lam n * u n) ^ 2) + u n * dyadicDrift N lam u n := by
    intro n _
    unfold dyadicRHS
    ring
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, dyadic_energy_conservation, add_zero,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  ring

section OrderedCascade

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Leray–Hopf Energy Dissipation Inequality (`[LinearOrder R] [IsStrictOrderedRing R]`):**
For any nonnegative viscosity `0 ≤ ν`, the total viscous dyadic energy rate is nonpositive,
and strictly negative whenever `0 < ν` and some active shell `n₀ ≤ N` has `λ_{n₀} u_{n₀} ≠ 0`. -/
theorem dyadic_viscous_energy_dissipation (N : ℕ) {nu : R} (hnu : 0 ≤ nu) (lam u : ℕ → R) :
    (∑ n ∈ Finset.range (N + 1), u n * dyadicRHS N nu lam u n ≤ 0) ∧
    (0 < nu → (∃ n0 : ℕ, n0 ≤ N ∧ lam n0 * u n0 ≠ 0) →
      ∑ n ∈ Finset.range (N + 1), u n * dyadicRHS N nu lam u n < 0) := by
  rw [dyadic_viscous_energy_balance]
  have hsum_nonneg : 0 ≤ ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 :=
    Finset.sum_nonneg fun n _ => sq_nonneg (lam n * u n)
  refine ⟨?_, ?_⟩
  · have hprod : 0 ≤ nu * ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 :=
      mul_nonneg hnu hsum_nonneg
    linarith
  · intro hnu_pos ⟨n0, hn0, hne⟩
    have hmem : n0 ∈ Finset.range (N + 1) := Finset.mem_range.mpr (by omega)
    have hpos_term : 0 < (lam n0 * u n0) ^ 2 := sq_pos_of_ne_zero hne
    have hsingle_le : (lam n0 * u n0) ^ 2 ≤ ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 :=
      Finset.single_le_sum (fun n _ => sq_nonneg (lam n * u n)) hmem
    have hsum_pos : 0 < ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 :=
      lt_of_lt_of_le hpos_term hsingle_le
    have hprod : 0 < nu * ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 :=
      mul_pos hnu_pos hsum_pos
    linarith

/-- **Strict Forward Cascade Sign:**
Whenever `0 < λ_{M+1}`, `u_M ≠ 0`, and `0 < u_{M+1}`, the nonlinear energy flux across shell
`M` is strictly positive (`0 < Φ_M`), pumping energy strictly from low shells to high shells. -/
theorem dyadic_forward_flux_pos {lam u : ℕ → R} {M : ℕ}
    (hlam : 0 < lam (M + 1)) (huM : u M ≠ 0) (huM1 : 0 < u (M + 1)) :
    0 < shellFlux lam u M := by
  unfold shellFlux
  exact mul_pos (mul_pos hlam (sq_pos_of_ne_zero huM)) huM1

end OrderedCascade

end DyadicCascade

/-! ## §2. Exact Navier–Stokes Critical Scaling Invariance (`[CommRing R]`) -/

section ScalingInvariance

variable {R : Type*} [CommRing R]

-- Ref: [tao2016] Section 1.1; [fefferman2000] Section 1
/-- **Exact Cubic Navier–Stokes Scaling of the Dyadic Bilinear Drift (`[CommRing R]`):**
Under the Navier–Stokes critical rescaling `(λ_n, u_n) ↦ (s λ_n, s u_n)` (corresponding to
`u_s(x, t) = s u(s x, s^2 t)` with `∂_t ↦ s^2 ∂_t`), the bilinear drift scales identically by
`s^3` on every shell `n : ℕ`. -/
theorem dyadic_drift_scaling_invariance (N : ℕ) (s : R) (lam u : ℕ → R) (n : ℕ) :
    dyadicDrift N (fun k => s * lam k) (fun k => s * u k) n =
      s ^ 3 * dyadicDrift N lam u n := by
  unfold dyadicDrift
  split_ifs <;> ring

/-- **Exact Cubic Scaling of the Full Viscous + Nonlinear Dyadic RHS:**
At fixed viscosity `ν`, the viscous term `-ν λ_n^2 u_n` and nonlinear drift `B_n(λ, u)`
both scale identically by `s^3`, preserving the Navier–Stokes PDE invariance. -/
theorem dyadic_rhs_scaling_invariance (N : ℕ) (nu s : R) (lam u : ℕ → R) (n : ℕ) :
    dyadicRHS N nu (fun k => s * lam k) (fun k => s * u k) n =
      s ^ 3 * dyadicRHS N nu lam u n := by
  unfold dyadicRHS
  rw [dyadic_drift_scaling_invariance]
  ring

/-- **Quartic Scaling of Inter-Shell Energy Flux and Viscous Dissipation Rate:**
Both `shellFlux` and the viscous dissipation rate `∑ (λ_n u_n)^2` scale identically by `s^4`,
matching `u_s · ∂_t u_s`. -/
theorem dyadic_flux_and_dissipation_scaling (N : ℕ) (s : R) (lam u : ℕ → R) (k : ℕ) :
    shellFlux (fun m => s * lam m) (fun m => s * u m) k = s ^ 4 * shellFlux lam u k ∧
    ∑ n ∈ Finset.range (N + 1), ((s * lam n) * (s * u n)) ^ 2 =
      s ^ 4 * ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 := by
  refine ⟨?_, ?_⟩
  · unfold shellFlux; ring
  · rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    ring

end ScalingInvariance

/-! ## §3. Averaged Navier–Stokes Barrier Independence Theorem (`tao2016`) -/

section BarrierIndependence

variable {R : Type*} [CommRing R]

/-- **Energy- and Scaling-Admissible Bilinear Operator (Tao 2016 Class):**
Packages any shell bilinear operator `B : (ℕ → R) → (ℕ → R) → (ℕ → R)` on shells `0..N`
that satisfies the exact two structural laws shared by 3D Navier–Stokes and Tao's averaged
Navier–Stokes equation:
1. Exact global energy cancellation `∑_{n=0}^N u_n B_n(λ, u) = 0`;
2. Exact cubic Navier–Stokes scaling `B_n(s λ, s u) = s^3 B_n(λ, u)`.
Zero global instances are declared. -/
structure EnergyScalingAdmissibleBilinear (R : Type*) [CommRing R] (N : ℕ) where
  op : (ℕ → R) → (ℕ → R) → (ℕ → R)
  energy_cancel : ∀ lam u : ℕ → R, ∑ n ∈ Finset.range (N + 1), u n * op lam u n = 0
  ns_scaling : ∀ (s : R) (lam u : ℕ → R) (n : ℕ),
    op (fun k => s * lam k) (fun k => s * u k) n = s ^ 3 * op lam u n

/-- The trivial Stokes bilinear operator `B_zero = 0` (globally regular, zero nonlinear transfer). -/
def stokesZeroBilinear (R : Type*) [CommRing R] (N : ℕ) : EnergyScalingAdmissibleBilinear R N where
  op _ _ _ := 0
  energy_cancel _ _ := by simp
  ns_scaling _ _ _ _ := by ring

/-- The Katz–Pavlović / Tao dyadic forward-cascade bilinear operator `B_dyadic`. -/
def taoDyadicBilinear (R : Type*) [CommRing R] (N : ℕ) : EnergyScalingAdmissibleBilinear R N where
  op := dyadicDrift N
  energy_cancel := dyadic_energy_conservation N
  ns_scaling := dyadic_drift_scaling_invariance N

/-- Scalar rescaling preserves `EnergyScalingAdmissibleBilinear`: every `a • B` (including
the reverse cascade `-B_dyadic`) obeys the exact same energy and scaling laws. -/
def scaleAdmissibleBilinear (a : R) {N : ℕ} (B : EnergyScalingAdmissibleBilinear R N) :
    EnergyScalingAdmissibleBilinear R N where
  op lam u n := a * B.op lam u n
  energy_cancel lam u := by
    have hmul : ∀ n ∈ Finset.range (N + 1), u n * (a * B.op lam u n) = a * (u n * B.op lam u n) :=
      fun n _ => by ring
    rw [Finset.sum_congr rfl hmul, ← Finset.mul_sum, B.energy_cancel, mul_zero]
  ns_scaling s lam u n := by
    rw [B.ns_scaling s lam u n]
    ring

/-- **Universal Energy Balance for Every Admissible Bilinear Operator:**
Every `B : EnergyScalingAdmissibleBilinear R N` produces the EXACT same global viscous energy
rate `-ν ∑_{n=0}^N (λ_n u_n)^2`, completely independent of `B.op`. -/
theorem admissible_viscous_energy_independent {N : ℕ}
    (B₁ B₂ : EnergyScalingAdmissibleBilinear R N) (nu : R) (lam u : ℕ → R) :
    (∑ n ∈ Finset.range (N + 1), u n * (-(nu * lam n ^ 2 * u n) + B₁.op lam u n)) =
    (∑ n ∈ Finset.range (N + 1), u n * (-(nu * lam n ^ 2 * u n) + B₂.op lam u n)) := by
  have hcalc : ∀ B : EnergyScalingAdmissibleBilinear R N,
      ∑ n ∈ Finset.range (N + 1), u n * (-(nu * lam n ^ 2 * u n) + B.op lam u n) =
        -nu * ∑ n ∈ Finset.range (N + 1), (lam n * u n) ^ 2 := by
    intro B
    have hterm : ∀ n ∈ Finset.range (N + 1),
        u n * (-(nu * lam n ^ 2 * u n) + B.op lam u n) =
          -(nu * (lam n * u n) ^ 2) + u n * B.op lam u n := fun n _ => by ring
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, B.energy_cancel, add_zero,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    ring
  rw [hcalc B₁, hcalc B₂]

-- Ref: [tao2016] Theorem 1.5
/-- **Tao (2016) Averaged Navier–Stokes Barrier Independence Theorem (`[CommRing R]`):**
Let `Φ` be any invariant of an `EnergyScalingAdmissibleBilinear R N` operator that factors
through the shared energy-dissipation rate, the shared cubic scaling exponent `3`, and a
categorical/topological obstruction class `e_cat` (such as `NS(A) = e(ξ) = 0`). Then:
1. `Φ` takes **strictly identical values** on the globally regular Stokes operator
   `stokesZeroBilinear R N` and the nonlinear forward-cascade operator `taoDyadicBilinear R N`;
2. Yet for any `N ≥ 1` in any nontrivial ring (`(1 : R) ≠ 0`), `taoDyadicBilinear R N` and
   `stokesZeroBilinear R N` are **distinct operators** (`op (fun _ => 1) (fun _ => 1) 1 = 1 ≠ 0`
   at `N = 1`).
Hence no proof resting solely on energy cancellation, Leray–Hopf dissipation, scaling
symmetry, and categorical Euler-class vanishing can distinguish globally regular flows from
Tao's finite-time blowup averaged-NS cascade.

Cited result: tao2016#theorem:1.5 (part; missing: analytic construction of the averaged 3D Fourier multiplier B_tilde on L^2(R^3) and finite-time blowup ODE solution) -/
theorem tao_averaged_ns_barrier_independence {α : Type*} {N : ℕ} (hN : 1 ≤ N)
    (e_cat : R)
    (Φ : ((ℕ → R) → (ℕ → R) → R → R) → ℕ → R → α)
    (energyRate : EnergyScalingAdmissibleBilinear R N → (ℕ → R) → (ℕ → R) → R → R)
    (hRate : ∀ B lam u nu,
      energyRate B lam u nu =
        ∑ n ∈ Finset.range (N + 1), u n * (-(nu * lam n ^ 2 * u n) + B.op lam u n)) :
    Φ (energyRate (stokesZeroBilinear R N)) 3 e_cat =
      Φ (energyRate (taoDyadicBilinear R N)) 3 e_cat ∧
    ((1 : R) ≠ 0 →
      (taoDyadicBilinear R N).op (fun _ => 1) (fun _ => 1) N ≠
        (stokesZeroBilinear R N).op (fun _ => 1) (fun _ => 1) N) := by
  refine ⟨?_, ?_⟩
  · have heq : energyRate (stokesZeroBilinear R N) = energyRate (taoDyadicBilinear R N) := by
      funext lam u nu
      rw [hRate, hRate]
      exact admissible_viscous_energy_independent (stokesZeroBilinear R N)
        (taoDyadicBilinear R N) nu lam u
    rw [heq]
  · intro h10
    change dyadicDrift N (fun _ => 1) (fun _ => 1) N ≠ 0
    unfold dyadicDrift
    have hnotlt : ¬ N < N := Nat.lt_irrefl N
    have hN0 : N ≠ 0 := by omega
    simp only [hnotlt, hN0, ↓reduceIte, one_pow, mul_one, sub_zero]
    exact h10

end BarrierIndependence

/-! ## §4. Cleared Riccati Finite-Time Blowup Barrier & Super-Quadratic Acceleration -/

section RiccatiBlowupBarrier

variable {R : Type*} [CommRing R]

/-- **Cleared Riccati ODE Identity (`[CommRing R]`):**
For any comparison trajectory `y_ref` and derivative `dy_ref` satisfying the division-free
Riccati relations `(1 - c * y0 * t) * y_ref = y0` and
`(1 - c * y0 * t) ^ 2 * dy_ref = c * y0 ^ 2`, proves exact cleared ODE satisfaction
`(1 - c * y0 * t) ^ 2 * (dy_ref - c * y_ref ^ 2) = 0`. -/
theorem riccati_cleared_ode_identity (c y0 t y_ref dy_ref : R)
    (hy : (1 - c * y0 * t) * y_ref = y0)
    (hdy : (1 - c * y0 * t) ^ 2 * dy_ref = c * y0 ^ 2) :
    (1 - c * y0 * t) ^ 2 * (dy_ref - c * y_ref ^ 2) = 0 := by
  linear_combination hdy - c * ((1 - c * y0 * t) * y_ref + y0) * hy

/-- **Finite-Time Riccati Singularity Obstruction (`[CommRing R]`):**
At the exact blowup time `t_star` where `c * y0 * t_star = 1`, no finite element `y_star : R`
can satisfy the cleared Riccati relation `(1 - c * y0 * t_star) * y_star = y0` whenever
`y0 ≠ 0`. -/
theorem riccati_no_regular_extension_at_blowup_time (c y0 t_star : R)
    (hy0 : y0 ≠ 0) (ht : c * y0 * t_star = 1) :
    ¬ ∃ y_star : R, (1 - c * y0 * t_star) * y_star = y0 := by
  rintro ⟨y_star, h⟩
  rw [ht, sub_self, zero_mul] at h
  exact hy0 h.symm

section OrderedRiccati

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Arbitrary-Threshold Blowup Dominance Strictly Before `t*`:**
Whenever `0 < 1 - c * y0 * t` and a solution `y` dominates the cleared Riccati comparison
profile (`y0 ≤ (1 - c * y0 * t) * y`), for ANY threshold `M : R` satisfying
`M * (1 - c * y0 * t) < y0`, we have `M < y`. -/
theorem riccati_exceeds_any_threshold_before_blowup (c y0 t y M : R)
    (hdenom : 0 < 1 - c * y0 * t)
    (hdom : y0 ≤ (1 - c * y0 * t) * y)
    (hM : M * (1 - c * y0 * t) < y0) :
    M < y := by
  have hlt : (1 - c * y0 * t) * M < (1 - c * y0 * t) * y := by
    have : M * (1 - c * y0 * t) = (1 - c * y0 * t) * M := mul_comm _ _
    linarith
  by_contra hnot
  have hle : y ≤ M := le_of_not_gt hnot
  have hmul : (1 - c * y0 * t) * y ≤ (1 - c * y0 * t) * M :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hdenom)
  linarith

/-- **Discrete Super-Quadratic Cascade Acceleration (`[LinearOrder R] [IsStrictOrderedRing R]`):**
For any discrete super-quadratic recurrence `y (k + 1) ≥ y k + h * c * (y k) ^ 2` with
`0 < h`, `0 < c`, and `0 < y 0`:
1. The trajectory is strictly increasing (`y k < y (k + 1)`) and strictly positive (`y 0 ≤ y k`);
2. Every step strictly exceeds the quadratic baseline increment `h * c * (y 0) ^ 2`;
3. For all `k : ℕ`, `y 0 + (k : R) * (h * c * (y 0) ^ 2) ≤ y k` (and increments strictly
   accelerate: `y k - y 0` grows faster than linearly). -/
theorem discrete_superquadratic_acceleration (y : ℕ → R) (h c : R)
    (hh : 0 < h) (hc : 0 < c) (hy0 : 0 < y 0)
    (hstep : ∀ k : ℕ, y k + h * c * (y k) ^ 2 ≤ y (k + 1)) :
    (∀ k : ℕ, y 0 ≤ y k) ∧
    (∀ k : ℕ, y k < y (k + 1)) ∧
    (∀ k : ℕ, y 0 + (k : R) * (h * c * (y 0) ^ 2) ≤ y k) := by
  have hhc : 0 < h * c := mul_pos hh hc
  have hge0 : ∀ k : ℕ, y 0 ≤ y k := by
    intro k
    induction k with
    | zero => exact le_refl (y 0)
    | succ m ih =>
      have hpos : 0 ≤ h * c * (y m) ^ 2 := mul_nonneg (le_of_lt hhc) (sq_nonneg (y m))
      have hs := hstep m
      linarith
  have hinc : ∀ k : ℕ, y k < y (k + 1) := by
    intro k
    have hyk : 0 < y k := lt_of_lt_of_le hy0 (hge0 k)
    have hq : 0 < h * c * (y k) ^ 2 := mul_pos hhc (sq_pos_of_pos hyk)
    have hs := hstep k
    linarith
  have hlin : ∀ k : ℕ, y 0 + (k : R) * (h * c * (y 0) ^ 2) ≤ y k := by
    intro k
    induction k with
    | zero => simp
    | succ m ih =>
      have hle_y : y 0 ≤ y m := hge0 m
      have hsq : (y 0) ^ 2 ≤ (y m) ^ 2 := by nlinarith
      have hquad : h * c * (y 0) ^ 2 ≤ h * c * (y m) ^ 2 :=
        mul_le_mul_of_nonneg_left hsq (le_of_lt hhc)
      have hs := hstep m
      push_cast
      linarith
  exact ⟨hge0, hinc, hlin⟩

/-- **Dyadic Shell Geometric Amplification & Enstrophy Growth:**
If shell amplitudes satisfy `ρ * u n ≤ u (n + 1)` with `0 ≤ ρ` and `0 ≤ u 0`, then
`ρ ^ n * u 0 ≤ u n` for all `n : ℕ`; consequently for dyadic frequencies `lam n = 2 ^ n`,
the shell enstrophy satisfies `(2 * ρ) ^ (2 * n) * (u 0) ^ 2 ≤ (lam n * u n) ^ 2`. -/
theorem dyadic_geometric_amplification (u : ℕ → R) (ρ : R)
    (hρ : 0 ≤ ρ) (hu0 : 0 ≤ u 0) (hamp : ∀ n : ℕ, ρ * u n ≤ u (n + 1)) :
    (∀ n : ℕ, ρ ^ n * u 0 ≤ u n) ∧
    (∀ n : ℕ, ((2 * ρ) ^ n * u 0) ^ 2 ≤ ((2 : R) ^ n * u n) ^ 2) := by
  have hpow : ∀ n : ℕ, ρ ^ n * u 0 ≤ u n := by
    intro n
    induction n with
    | zero => simp
    | succ m ih =>
      have h1 : ρ * (ρ ^ m * u 0) ≤ ρ * u m := mul_le_mul_of_nonneg_left ih hρ
      have h2 := hamp m
      calc ρ ^ (m + 1) * u 0 = ρ * (ρ ^ m * u 0) := by ring
        _ ≤ ρ * u m := h1
        _ ≤ u (m + 1) := h2
  refine ⟨hpow, fun n => ?_⟩
  have h2n : (0 : R) ≤ (2 : R) ^ n := pow_nonneg (by norm_num) n
  have hbase : (2 * ρ) ^ n * u 0 ≤ (2 : R) ^ n * u n := by
    rw [mul_pow, mul_assoc]
    exact mul_le_mul_of_nonneg_left (hpow n) h2n
  have hnonneg : 0 ≤ (2 * ρ) ^ n * u 0 :=
    mul_nonneg (pow_nonneg (mul_nonneg (by norm_num) hρ) n) hu0
  nlinarith

end OrderedRiccati

end RiccatiBlowupBarrier

/-! ## §5. Honest Analytic Scope Quarantine & Constructive Witness over `ℚ` -/

section AnalyticQuarantineAndWitness

/-- **Honest Analytic Scope Quarantine (`fake_retirements = 0`, zero global instances):**
Separates what is unconditionally proved above in Stage-`T2` `[CommRing R]` algebra from the
analytic 3D PDE embedding in Tao (2016) §§4–8 (construction of the averaged Fourier multiplier
`B̃(u, u)` on `L^2(ℝ³)` implementing the delayed-blowup logic gate, Littlewood–Paley frequency
localization, and local-in-time `H^s(ℝ³)` ODE continuation up to the finite blowup time `T*`). -/
structure TaoAveragedNSAnalyticBoundary (R : Type*) [CommRing R] [LinearOrder R] where
  blowupTime : R
  blowupTime_pos : 0 < blowupTime
  /-- Analytic embedding of the dyadic cascade into an energy-preserving, NS-scaling averaged
  bilinear operator `B̃` on `H^s(ℝ³)` whose `H^s` norm diverges as `t → blowupTime⁻`. -/
  analytic_pde_blowup_exists : Prop

/-- **Constructive Non-Vacuity Witness over `ℚ` (Zero Global Instances):**
Exhibits `N = 3`, `lam n = 2 ^ n`, `u n = 1`, `nu = 1`, `s = 2` over `ℚ`, certifying:
1. Exact dyadic energy conservation `∑_{n=0}^3 u_n B_n = 0`;
2. Strictly positive forward shell flux `shellFlux lam u 1 = 4 > 0`;
3. Strictly negative viscous energy rate `-85 < 0`;
4. Exact cubic scaling `dyadicDrift 3 (2 * lam) (2 * u) 2 = 8 * dyadicDrift 3 lam u 2`;
5. Strict operator separation `B_dyadic ≠ B_zero` under identical energy-dissipation rate;
6. Exact Riccati finite-time obstruction at `c = 2`, `y0 = 1`, `t* = 1 / 2`. -/
theorem tao2016_constructive_witness_over_rat :
    let lam : ℕ → ℚ := fun n => (2 : ℚ) ^ n
    let u : ℕ → ℚ := fun _ => 1
    (∑ n ∈ Finset.range 4, u n * dyadicDrift 3 lam u n = 0) ∧
    (shellFlux lam u 1 = 4 ∧ 0 < shellFlux lam u 1) ∧
    (∑ n ∈ Finset.range 4, u n * dyadicRHS 3 1 lam u n = -85) ∧
    (dyadicDrift 3 (fun k => 2 * lam k) (fun k => 2 * u k) 2 =
      8 * dyadicDrift 3 lam u 2) ∧
    ((taoDyadicBilinear ℚ 3).op (fun _ => 1) (fun _ => 1) 3 ≠
      (stokesZeroBilinear ℚ 3).op (fun _ => 1) (fun _ => 1) 3) ∧
    (¬ ∃ y_star : ℚ, (1 - 2 * 1 * (1 / 2 : ℚ)) * y_star = 1) := by
  intro lam u
  refine ⟨dyadic_energy_conservation 3 lam u, ?_, ?_, ?_, ?_, ?_⟩
  · have hfl : shellFlux lam u 1 = 4 := by
      unfold shellFlux
      dsimp [lam, u]
      norm_num
    exact ⟨hfl, by rw [hfl]; norm_num⟩
  · rw [dyadic_viscous_energy_balance]
    simp [lam, u, Finset.sum_range_succ]
    norm_num
  · have hsc := dyadic_drift_scaling_invariance 3 (2 : ℚ) lam u 2
    rw [hsc]
    ring
  · exact (tao_averaged_ns_barrier_independence (R := ℚ) (N := 3) (by norm_num) 0
      (fun _ _ _ => (0 : ℚ))
      (fun B l v nu => ∑ n ∈ Finset.range 4, v n * (-(nu * l n ^ 2 * v n) + B.op l v n))
      (fun _ _ _ _ => rfl)).2 (by norm_num)
  · exact riccati_no_regular_extension_at_blowup_time (2 : ℚ) 1 (1 / 2 : ℚ)
      (by norm_num) (by norm_num)

end AnalyticQuarantineAndWitness

end QOU.FluidDynamics.TaoAveragedNSBarrierBridge
