/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FiltrationDepth
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Tactic.Ring

/-!
# Graded Volume-Tower Filtration vs Ungraded Sums over Commutative Rings (`qou-zynz`)

Resolves the structural substrate gap behind bean `qou-zynz` (*"`VolumeTowerDecomposition` is
ungraded; a relation among plain sums imposes one scalar equation and cannot force termwise
vanishing"*):

1. **Section 1 — Formal Graded Tower Series & Jet Filtration (`[CommRing R]`):**
   - Associates to any tower level family `Φ : ℕ → R` its formal power series
     `towerPowerSeries Φ = ∑_{n ≥ 0} Φ_n X^n ∈ PowerSeries R` and bridges its vanishing order
     to `QOU.Core.Error.jetFiltration R` (`(n : WithTop ℕ) ≤ depth Φ ↔ ∀ m < n, coeff m = 0`).
   - Characterizes finite-height closure `ClosedAbove Φ H` (`∀ n ≥ H, Φ n = 0`) as membership
     in the polynomial truncation image `truncPoly Φ H : R[X] → PowerSeries R`.

2. **Section 2 — Ungraded Scalar Collapse vs Graded `PowerSeries R` Cauchy Recurrence:**
   - **Ungraded failure over `[CommRing R]` (`unit_geom_ungraded_relation_never_closes`):**
     For any unit `u : Rˣ` over `[CommRing R] [Nontrivial R]`, the unit-geometric towers
     `Φ₁ n = u^n`, `Φ₂ n = 2 u^n`, `Φ₃ n = u^n` never close at any finite height (`Φ_i n ≠ 0`
     for all `n` on `Φ₁, Φ₃`), yet satisfy the collapsed scalar relation
     `S₁(M) - S₂(M) + S₃(M) = 0` at every truncation `M : ℕ`.
   - **Graded Cauchy convolution (`poly_mul_towerPowerSeries_coeff_of_deg_le`,
     `graded_three_tower_cauchy_eq`):**
     When polynomials `P₁, P₂, P₃ : R[X]` of degree `≤ D` annihilate `(Φ₁, Φ₂, Φ₃)` in the
     graded ring `PowerSeries R`, `PowerSeries.coeff_mul` yields an exact order-`D` Cauchy
     equation at **every** filtration depth `n ≥ D`.
   - **Ring-generic window closure (`graded_window_closes_tower`):**
     Under `IsLeftRegular (P₁.coeff 0)` (no `[Field]` hypothesis required), once `Φ₂, Φ₃`
     have closed by `N - D` and `Φ₁` vanishes on the width-`D` seed window `[N - D, N)`,
     `ClosedAbove Φ₁ N` (`∀ n ≥ N, Φ₁ n = 0`) follows by strong induction.

3. **Section 3 — Cofinal Non-Dividing Obstruction Refutes Finite-Height Closure (`qou-lx8f`):**
   - For any modulus `m ≥ 2` (in particular `m = 6 = |χ(𝒳₅)|` for Bring's surface, `qou-lx8f`),
     the non-dividing locus `{n : ℕ | ¬ (m ∣ n)}` is cofinal (`∀ H, ∃ n ≥ H, ¬ (m ∣ n)` via
     `n = m * H + 1`), so any graded tower faithful on `{n | ¬ (m ∣ n)}` satisfies
     `¬ ∃ H, ClosedAbove Φ H`.

-- Ref: [yekutieli2010] Yekutieli, Central extensions of gerbes, Adv. Math. 225 (2010) 445-486
-- Ref: [yekutieli2015] Yekutieli, Nonabelian multiplicative integration on surfaces
-/

set_option autoImplicit false

namespace QOU.Core.GradedVolumeTowerFiltration

open Finset Polynomial

/-! ## Section 1: Formal Graded Tower Series, Jet Depth, & Polynomial Truncation -/

section TowerSeries

variable {R : Type*} [CommRing R]

/-- Formal `PowerSeries R` encoding of a graded tower level sequence `Φ : ℕ → R`. -/
noncomputable def towerPowerSeries (Φ : ℕ → R) : PowerSeries R :=
  PowerSeries.mk Φ

@[simp]
theorem coeff_towerPowerSeries (Φ : ℕ → R) (n : ℕ) :
    (PowerSeries.coeff n) (towerPowerSeries Φ) = Φ n :=
  PowerSeries.coeff_mk n Φ

/-- Equality in `PowerSeries R` is equivalent to grade-by-grade equality at every level `n`. -/
theorem towerPowerSeries_eq_iff (Φ Ψ : ℕ → R) :
    towerPowerSeries Φ = towerPowerSeries Ψ ↔ ∀ n : ℕ, Φ n = Ψ n := by
  rw [PowerSeries.ext_iff]
  simp only [coeff_towerPowerSeries]

@[simp]
theorem towerPowerSeries_zero : towerPowerSeries (fun _ : ℕ => (0 : R)) = 0 := by
  ext n
  simp

theorem towerPowerSeries_add (Φ Ψ : ℕ → R) :
    towerPowerSeries (fun n => Φ n + Ψ n) = towerPowerSeries Φ + towerPowerSeries Ψ := by
  ext n
  simp

theorem towerPowerSeries_smul (c : R) (Φ : ℕ → R) :
    towerPowerSeries (fun n => c * Φ n) = c • towerPowerSeries Φ := by
  ext n
  simp

/-- **Jet-Filtration Depth Bridge (`jetFiltration R ↔ PowerSeries.coeff`):**
`Φ` has filtration depth `≥ n` in `QOU.Core.Error.jetFiltration R` iff all power-series
coefficients below grade `n` vanish. -/
theorem jetFiltration_depth_iff_coeff_zero (Φ : ℕ → R) (n : ℕ) :
    (n : WithTop ℕ) ≤ (QOU.Core.Error.jetFiltration R).depth Φ ↔
      ∀ m : ℕ, m < n → (PowerSeries.coeff m) (towerPowerSeries Φ) = 0 := by
  exact (QOU.Core.Error.AddFiltration.coe_le_depth_iff
    (E := QOU.Core.Error.jetFiltration R)).trans
    (by simp [QOU.Core.Error.jetFiltration, QOU.Core.Error.vanishBelow])

/-- A tower sequence `Φ` closes above height `H` when `Φ n = 0` for every `n ≥ H`. -/
def ClosedAbove {α : Type*} [Zero α] (Φ : ℕ → α) (H : ℕ) : Prop :=
  ∀ n : ℕ, H ≤ n → Φ n = 0

/-- Height-`H` polynomial truncation `∑_{k < H} Φ_k X^k ∈ R[X]`. -/
noncomputable def truncPoly (Φ : ℕ → R) (H : ℕ) : R[X] :=
  ∑ k ∈ range H, Polynomial.monomial k (Φ k)

@[simp]
theorem coeff_truncPoly (Φ : ℕ → R) (H n : ℕ) :
    (truncPoly Φ H).coeff n = if n < H then Φ n else 0 := by
  simp only [truncPoly, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial]
  by_cases hn : n < H
  · rw [if_pos hn, Finset.sum_eq_single n]
    · simp
    · intro b _ hbn
      exact if_neg hbn
    · intro hmem
      exact absurd (Finset.mem_range.mpr hn) hmem
  · rw [if_neg hn]
    refine Finset.sum_eq_zero fun k hk => ?_
    have hkn : k ≠ n := by
      have hklt : k < H := Finset.mem_range.mp hk
      omega
    exact if_neg hkn

/-- **Polynomial Characterization of Finite-Height Closure (`ClosedAbove ↔ R[X]` Image):**
A graded tower `Φ : ℕ → R` closes above height `H` if and only if its formal series
`towerPowerSeries Φ` equals the coerced degree-`< H` polynomial `truncPoly Φ H`. -/
theorem closedAbove_iff_eq_coe_truncPoly (Φ : ℕ → R) (H : ℕ) :
    ClosedAbove Φ H ↔ towerPowerSeries Φ = ((truncPoly Φ H : R[X]) : PowerSeries R) := by
  rw [PowerSeries.ext_iff]
  simp only [coeff_towerPowerSeries, Polynomial.coeff_coe, coeff_truncPoly]
  constructor
  · intro hcl n
    by_cases hn : n < H
    · exact (if_pos hn).symm
    · rw [if_neg hn]
      exact hcl n (by omega)
  · intro heq n hn
    have h := heq n
    rw [if_neg (by omega : ¬ n < H)] at h
    exact h

end TowerSeries

/-! ## Section 2: Ungraded Collapse vs Graded `PowerSeries R` Cauchy Recurrence -/

section UngradedVsGraded

variable {R : Type*} [CommRing R]

/-- **Ungraded Scalar Relation Admits Non-Closing Towers over `[CommRing R]`:**
For any unit `u : Rˣ` in a nontrivial commutative ring `R`, the unit-geometric towers
`Φ₁ n = u^n`, `Φ₂ n = 2 u^n`, `Φ₃ n = u^n` satisfy `(∑_{k<M} Φ₁ k) - (∑_{k<M} Φ₂ k) + (∑_{k<M} Φ₃ k) = 0`
at every truncation `M`, while neither `Φ₁` nor `Φ₃` ever closes at finite height. -/
theorem unit_geom_ungraded_relation_never_closes [Nontrivial R] (u : Rˣ) :
    let Φ₁ : ℕ → R := fun n => (u : R) ^ n
    let Φ₂ : ℕ → R := fun n => 2 * (u : R) ^ n
    let Φ₃ : ℕ → R := fun n => (u : R) ^ n
    (∀ n : ℕ, Φ₁ n ≠ 0 ∧ Φ₃ n ≠ 0) ∧
    (¬ ∃ H : ℕ, ClosedAbove Φ₁ H) ∧
    (∀ M : ℕ, (∑ k ∈ range M, Φ₁ k) - (∑ k ∈ range M, Φ₂ k) + (∑ k ∈ range M, Φ₃ k) = 0) := by
  intro Φ₁ Φ₂ Φ₃
  have hne : ∀ n : ℕ, (u : R) ^ n ≠ 0 := fun n => Units.ne_zero (u ^ n)
  refine ⟨fun n => ⟨hne n, hne n⟩, ?_, fun M => ?_⟩
  · rintro ⟨H, hH⟩
    exact hne H (hH H le_rfl)
  · rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun k _ => ?_
    dsimp only [Φ₁, Φ₂, Φ₃]
    ring

/-- **Cauchy Coefficient Formula for `(P : PowerSeries R) * towerPowerSeries Φ` (`deg P ≤ D`):**
For any polynomial `P : R[X]` whose coefficients vanish above degree `D`, the `n`-th coefficient
of `(P : PowerSeries R) * towerPowerSeries Φ` (`D ≤ n`) is the finite convolution
`∑_{k ≤ D} P.coeff k * Φ (n - k)`. -/
theorem poly_mul_towerPowerSeries_coeff_of_deg_le
    (P : R[X]) (Φ : ℕ → R) {D n : ℕ}
    (hdeg : ∀ k : ℕ, D < k → P.coeff k = 0) (hDn : D ≤ n) :
    (PowerSeries.coeff n) ((P : PowerSeries R) * towerPowerSeries Φ) =
      ∑ k ∈ range (D + 1), P.coeff k * Φ (n - k) := by
  rw [PowerSeries.coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => (PowerSeries.coeff i) (P : PowerSeries R) *
        (PowerSeries.coeff j) (towerPowerSeries Φ)) n]
  simp only [Polynomial.coeff_coe, coeff_towerPowerSeries]
  symm
  refine Finset.sum_subset (Finset.range_mono (by omega : D + 1 ≤ n + 1)) ?_
  intro k _ hnot
  rw [Finset.mem_range] at hnot
  rw [hdeg k (by omega), zero_mul]

/-- **Graded Three-Tower `R[X]`-Linear Relation Yields Exact Order-`D` Cauchy Equations:**
If `(P₁ : PowerSeries R) * towerPowerSeries Φ₁ + (P₂ : PowerSeries R) * towerPowerSeries Φ₂ +
(P₃ : PowerSeries R) * towerPowerSeries Φ₃ = 0` with `deg P_i ≤ D`, then every grade `n ≥ D`
satisfies the exact order-`D` Cauchy convolution equation. -/
theorem graded_three_tower_cauchy_eq
    (P₁ P₂ P₃ : R[X]) (Φ₁ Φ₂ Φ₃ : ℕ → R) {D : ℕ}
    (hdeg₁ : ∀ k : ℕ, D < k → P₁.coeff k = 0)
    (hdeg₂ : ∀ k : ℕ, D < k → P₂.coeff k = 0)
    (hdeg₃ : ∀ k : ℕ, D < k → P₃.coeff k = 0)
    (hrel :
      (P₁ : PowerSeries R) * towerPowerSeries Φ₁ +
      (P₂ : PowerSeries R) * towerPowerSeries Φ₂ +
      (P₃ : PowerSeries R) * towerPowerSeries Φ₃ = 0)
    {n : ℕ} (hDn : D ≤ n) :
    ∑ k ∈ range (D + 1),
      (P₁.coeff k * Φ₁ (n - k) + P₂.coeff k * Φ₂ (n - k) + P₃.coeff k * Φ₃ (n - k)) = 0 := by
  have hc := congr_arg (PowerSeries.coeff (R := R) n) hrel
  simp only [map_add, map_zero,
    poly_mul_towerPowerSeries_coeff_of_deg_le P₁ Φ₁ hdeg₁ hDn,
    poly_mul_towerPowerSeries_coeff_of_deg_le P₂ Φ₂ hdeg₂ hDn,
    poly_mul_towerPowerSeries_coeff_of_deg_le P₃ Φ₃ hdeg₃ hDn] at hc
  simpa only [Finset.sum_add_distrib] using hc

/-- **Ring-Generic Order-`D` Window Closure (`IsLeftRegular`, Zero `[Field]` Required):**
Suppose `(P₁, P₂, P₃)` of degree `≤ D` annihilate `(Φ₁, Φ₂, Φ₃)` in `PowerSeries R` with
`IsLeftRegular (P₁.coeff 0)`. If `Φ₂` and `Φ₃` close above `N - D` (`D ≤ N`) and `Φ₁` vanishes
on the width-`D` window `[N - D, N)`, then `ClosedAbove Φ₁ N` (`∀ n ≥ N, Φ₁ n = 0`). -/
theorem graded_window_closes_tower
    (P₁ P₂ P₃ : R[X]) (Φ₁ Φ₂ Φ₃ : ℕ → R) {D N : ℕ}
    (hDN : D ≤ N)
    (hreg : IsLeftRegular (P₁.coeff 0))
    (hdeg₁ : ∀ k : ℕ, D < k → P₁.coeff k = 0)
    (hdeg₂ : ∀ k : ℕ, D < k → P₂.coeff k = 0)
    (hdeg₃ : ∀ k : ℕ, D < k → P₃.coeff k = 0)
    (hrel :
      (P₁ : PowerSeries R) * towerPowerSeries Φ₁ +
      (P₂ : PowerSeries R) * towerPowerSeries Φ₂ +
      (P₃ : PowerSeries R) * towerPowerSeries Φ₃ = 0)
    (hcl₂ : ClosedAbove Φ₂ (N - D))
    (hcl₃ : ClosedAbove Φ₃ (N - D))
    (hwin₁ : ∀ j : ℕ, N - D ≤ j → j < N → Φ₁ j = 0) :
    ClosedAbove Φ₁ N := by
  intro n hn
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have hDn : D ≤ n := le_trans hDN hn
    have hcauchy := graded_three_tower_cauchy_eq P₁ P₂ P₃ Φ₁ Φ₂ Φ₃ hdeg₁ hdeg₂ hdeg₃ hrel hDn
    have hsimp :
        ∑ k ∈ range (D + 1),
          (P₁.coeff k * Φ₁ (n - k) + P₂.coeff k * Φ₂ (n - k) + P₃.coeff k * Φ₃ (n - k)) =
        ∑ k ∈ range (D + 1), P₁.coeff k * Φ₁ (n - k) := by
      refine Finset.sum_congr rfl fun k hk => ?_
      have hkD : k ≤ D := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
      have hge : N - D ≤ n - k := by omega
      rw [hcl₂ (n - k) hge, hcl₃ (n - k) hge, mul_zero, mul_zero, add_zero, add_zero]
    rw [hsimp, Finset.sum_range_succ'] at hcauchy
    have htail : ∑ i ∈ range D, P₁.coeff (i + 1) * Φ₁ (n - (i + 1)) = 0 := by
      refine Finset.sum_eq_zero fun i hi => ?_
      have hiD : i < D := Finset.mem_range.mp hi
      have hsub : Φ₁ (n - (i + 1)) = 0 := by
        rcases lt_or_ge (n - (i + 1)) N with hlt | hge
        · exact hwin₁ (n - (i + 1)) (by omega) hlt
        · exact ih (n - (i + 1)) (by omega) hge
      rw [hsub, mul_zero]
    rw [htail, zero_add, Nat.sub_zero] at hcauchy
    have hmul0 : P₁.coeff 0 * Φ₁ n = P₁.coeff 0 * 0 := by rw [mul_zero]; exact hcauchy
    exact hreg hmul0

end UngradedVsGraded

/-! ## Section 3: Cofinal Non-Dividing Obstruction Refutes Finite-Height Closure -/

section CofinalObstruction

/-- **Cofinality of the Non-Dividing Kummer Locus (`{n | ¬ (m ∣ n)}` for `m ≥ 2`):**
For every `m ≥ 2` (in particular `m = 6 = |χ(𝒳₅)|` on Bring's surface, `qou-lx8f`) and every
threshold `H : ℕ`, `n = m * H + 1` satisfies `H ≤ n` and `¬ (m ∣ n)`. -/
theorem nondividing_locus_cofinal {m : ℕ} (hm : 2 ≤ m) (H : ℕ) :
    ∃ n : ℕ, H ≤ n ∧ ¬ (m ∣ n) := by
  refine ⟨m * H + 1, ?_, ?_⟩
  · have h1 : 1 * H ≤ m * H := Nat.mul_le_mul_right H (by omega)
    omega
  · intro hdvd
    have hmH : m ∣ m * H := ⟨H, rfl⟩
    have hd1 : m ∣ 1 := (Nat.dvd_add_right hmH).mp hdvd
    have hle1 : m ≤ 1 := Nat.le_of_dvd (by omega) hd1
    omega

/-- **Cofinal Obstruction Refutes `ClosedAbove` at Every Finite Height:**
Over any type with `0` (in particular any `[CommRing R]`), if `Φ n ≠ 0` whenever `¬ (m ∣ n)`
for some `m ≥ 2`, then `Φ` cannot close above any finite height `H`. -/
theorem cofinal_obstruction_not_closedAbove {α : Type*} [Zero α]
    {m : ℕ} (hm : 2 ≤ m) {Φ : ℕ → α}
    (hfaith : ∀ n : ℕ, ¬ (m ∣ n) → Φ n ≠ 0) :
    ¬ ∃ H : ℕ, ClosedAbove Φ H := by
  rintro ⟨H, hH⟩
  obtain ⟨n, hnH, hndvd⟩ := nondividing_locus_cofinal hm H
  exact hfaith n hndvd (hH n hnH)

end CofinalObstruction

end QOU.Core.GradedVolumeTowerFiltration
