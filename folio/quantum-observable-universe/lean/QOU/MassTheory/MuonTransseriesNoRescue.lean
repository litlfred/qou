/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-26-muon-nonperturbative-sectors.md
-/
import Mathlib.RingTheory.MvPowerSeries.Basic
import QOU.MassTheory.MuonSeriesCollapse

/-!
# QOU.MassTheory.MuonTransseriesNoRescue — exponential sectors cannot repair a power-series defect

`MuonSeriesCollapse` shows that the volume readout of the figure-eight series is not exactly its
leading term in the chart `ħ_q`. This file adds every exponentially small sector and shows that
the conclusion does not change.

A *transseries* is a formal power series in symbols `E_i`, `i ∈ ι`, with coefficients in `R⟦t⟧`. The
symbol `E_i` stands for `exp(−a_i/t)·(series)`: the operator `θ = t²·d/dt` acts on it by a multiplier
`A_i ∈ R⟦t⟧` (`A_i = a_i` for a pure exponential). Any number of sectors, any actions and any
coefficients (Stokes constants) are allowed. Proved over every commutative ring:

* `theta_mul`: `θ` satisfies the Leibniz rule, and `theta_symbol`: `θ E_i = A_i·E_i`;
* `collapses_of_transCollapses`: if the readout of a transseries equals its leading term exactly,
  then so does the readout of its power-series part, in the power-series part of the chart;
* `not_transCollapses_hbar_chart`: with the two-loop value `±1/54` of the figure-eight knot, no
  transseries completion makes the law exact in the chart `ħ_q`;
* `transCollapses_of_collapses`: a collapsing power series is a collapsing transseries, so the
  notion is not empty.

The value `1/54` is a hypothesis taken from the literature, as in `MuonSeriesCollapse`. No measured
value appears.
-/

namespace QOU.MassTheory.MuonTransseriesNoRescue

open PowerSeries QOU.MassTheory.MuonSeriesCollapse

variable {R ι : Type*} [CommRing R]

/-- Transseries: power series in the exponential symbols `E_i` over `R⟦t⟧`. -/
abbrev Trans (ι R : Type*) [CommRing R] := MvPowerSeries ι R⟦X⟧

/-- The multiplier of the monomial `∏ E_i^{n_i}` under `θ = t²·d/dt`. -/
noncomputable def weight (A : ι → R⟦X⟧) (n : ι →₀ ℕ) : R⟦X⟧ := n.sum fun i k => (k : R⟦X⟧) * A i

theorem weight_add [DecidableEq ι] (A : ι → R⟦X⟧) (m n : ι →₀ ℕ) : weight A (m + n) = weight A m + weight A n := by
  unfold weight
  exact Finsupp.sum_add_index' (by simp) (by intros; push_cast; ring)

/-- `θ = t²·d/dt` on transseries, sector by sector. -/
noncomputable def theta (A : ι → R⟦X⟧) (f : Trans ι R) : Trans ι R :=
  fun n => X ^ 2 * derivativeFun (MvPowerSeries.coeff n f) + weight A n * MvPowerSeries.coeff n f

theorem coeff_theta (A : ι → R⟦X⟧) (f : Trans ι R) (n : ι →₀ ℕ) :
    MvPowerSeries.coeff n (theta A f)
      = X ^ 2 * derivativeFun (MvPowerSeries.coeff n f) + weight A n * MvPowerSeries.coeff n f :=
  rfl

/-- `θ` is a derivation: the Leibniz rule. -/
theorem theta_mul [DecidableEq ι] (A : ι → R⟦X⟧) (f g : Trans ι R) :
    theta A (f * g) = theta A f * g + f * theta A g := by
  ext1 n
  have hd : ∀ s : Finset ((ι →₀ ℕ) × (ι →₀ ℕ)), ∀ F : (ι →₀ ℕ) × (ι →₀ ℕ) → R⟦X⟧,
      derivativeFun (∑ p ∈ s, F p) = ∑ p ∈ s, derivativeFun (F p) := by
    exact fun s F => map_sum (derivative (R := R)) F s
  rw [coeff_theta, map_add, MvPowerSeries.coeff_mul, MvPowerSeries.coeff_mul,
    MvPowerSeries.coeff_mul, hd, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [← Finset.mem_antidiagonal.mp hp, weight_add, coeff_theta, coeff_theta, derivativeFun_mul,
    smul_eq_mul, smul_eq_mul]
  ring

/-- `θ E_i = A_i·E_i`: the symbol `E_i` behaves as an exponential with action `A_i`. -/
theorem theta_symbol [DecidableEq ι] (A : ι → R⟦X⟧) (i : ι) :
    theta A (MvPowerSeries.X i) = MvPowerSeries.C (A i) * MvPowerSeries.X i := by
  ext1 n
  rw [coeff_theta, MvPowerSeries.coeff_C_mul, MvPowerSeries.coeff_X]
  split_ifs with h
  · subst h
    have h1 : derivativeFun (1 : R⟦X⟧) = 0 := (derivative_one (R := R) : d⁄dX (1 : R⟦X⟧) = 0)
    simp [weight, h1]
  · have h0 : derivativeFun (0 : R⟦X⟧) = 0 := (map_zero (derivative (R := R)) : d⁄dX (0 : R⟦X⟧) = 0)
    simp [h0]

/-- On the power-series part `θ` is `t²·d/dt`: no sector feeds back into it. -/
theorem constantCoeff_theta (A : ι → R⟦X⟧) (f : Trans ι R) :
    MvPowerSeries.constantCoeff (theta A f)
      = X ^ 2 * derivativeFun (MvPowerSeries.constantCoeff f) := by
  have := coeff_theta A f 0
  simpa [weight] using this

/-- The readout of `V/t + κ·log t + S`, with `S` a transseries, equals `V/u²` exactly in the chart
`u = t·W`, itself allowed to be a transseries. This is `Collapses` multiplied by `t`, with
`t²·d/dt` read as `θ`. -/
def TransCollapses (A : ι → R⟦X⟧) (V κ : R) (S W : Trans ι R) : Prop :=
  (MvPowerSeries.C (C V - C κ * X) - theta A S) * (MvPowerSeries.C X * W ^ 2)
    = MvPowerSeries.C (C V) * (MvPowerSeries.C X * W + theta A W)

/-- **Exponential sectors cannot repair the power series.** Whatever the sectors, their actions and
their coefficients, an exact law for the transseries is an exact law for its power-series part. -/
theorem collapses_of_transCollapses {A : ι → R⟦X⟧} {V κ : R} {S W : Trans ι R}
    (h : TransCollapses A V κ S W) :
    Collapses V κ (MvPowerSeries.constantCoeff S) (MvPowerSeries.constantCoeff W) := by
  have e := congrArg MvPowerSeries.constantCoeff h
  simp only [map_mul, map_sub, map_add, map_pow, MvPowerSeries.constantCoeff_C,
    constantCoeff_theta] at e
  unfold Collapses
  refine PowerSeries.X_mul_cancel ?_
  linear_combination e

/-- A collapsing power series is a collapsing transseries: the notion is not empty. -/
theorem transCollapses_of_collapses [DecidableEq ι] (A : ι → R⟦X⟧) {V κ : R} {S w : R⟦X⟧}
    (h : Collapses V κ S w) :
    TransCollapses A V κ (MvPowerSeries.C S) (MvPowerSeries.C w) := by
  have hC : ∀ f : R⟦X⟧, theta A (MvPowerSeries.C f) = MvPowerSeries.C (X ^ 2 * derivativeFun f) := by
    intro f
    ext1 n
    rw [coeff_theta, MvPowerSeries.coeff_C, MvPowerSeries.coeff_C]
    split_ifs with hn
    · subst hn; simp [weight]
    · have h0 : derivativeFun (0 : R⟦X⟧) = 0 := (map_zero (derivative (R := R)) : d⁄dX (0 : R⟦X⟧) = 0)
      simp [h0]
  unfold TransCollapses Collapses at *
  rw [hC, hC]
  simp only [← map_mul, ← map_sub, ← map_add, ← map_pow]
  congr 1
  linear_combination X * h

/-- **No transseries completion of the figure-eight series makes the law exact in `ħ_q`.** The chart
is `ħ_q = 1 − e^{−t}` (first coefficients `1, −1/2, 1/6, −1/24`, without fractions) and the
two-loop coefficient is `±1/54`, written `(54·s₂)² = 1`. -/
theorem not_transCollapses_hbar_chart [IsAddTorsionFree R] [Nontrivial R] (A : ι → R⟦X⟧)
    {V : R} {S W : Trans ι R}
    (hS : constantCoeff (MvPowerSeries.constantCoeff S) = 0)
    (w0 : constantCoeff (MvPowerSeries.constantCoeff W) = 1)
    (w1 : 2 * coeff 1 (MvPowerSeries.constantCoeff W) = -1)
    (w2 : 6 * coeff 2 (MvPowerSeries.constantCoeff W) = 1)
    (w3 : 24 * coeff 3 (MvPowerSeries.constantCoeff W) = -1)
    (h54 : (54 * coeff 2 (MvPowerSeries.constantCoeff S)) ^ 2 = 1) :
    ¬ TransCollapses A V 0 S W := fun h =>
  not_collapses_hbar_chart hS w0 w1 w2 w3 h54 (collapses_of_transCollapses h)

/-- **A logarithmic term cannot be removed either**, by any chart and any set of sectors. -/
theorem logCoeff_eq_zero_of_transCollapses {A : ι → R⟦X⟧} {V κ : R} {S W : Trans ι R}
    (hW : constantCoeff (MvPowerSeries.constantCoeff W) = 1) (h : TransCollapses A V κ S W) :
    κ = 0 :=
  logCoeff_eq_zero_of_collapses hW (collapses_of_transCollapses h)

end QOU.MassTheory.MuonTransseriesNoRescue
