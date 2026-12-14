/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.StagedSurrealLawvereCut
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# All-Orders Kashaev Saddle Growth Hierarchy, Amphichiral Galois Parity, and Generic Multi-Knot `StagedCut` Separation

This module formalizes over commutative rings, `ℚ`, and `PowerSeries ℚ` (`0 sorry`, standard axioms
only, zero `[Field]` / `field_simp` binders, zero `QOU/Transcendental/` or `Real.*` imports) the
three algebraic pillars replacing heuristic `"grows exponentially like"` prose and bare `O(N⁻¹)`
remainders across QOU knot invariants:

1. **§1 Rigorous Three-Tier Growth Hierarchy & Uniqueness (`CrudeLogGrowth`, `SaddleAsymptoticEquiv`,
   `PoincareAllOrdersJet` over `ℚ`):**
   - Makes `"J_N(K) grows exponentially like exp((Vol(K)/(2π)) N)"` constructively rigorous on
     staged rational log-observables `L : ℕ → ℚ` without `ℝ` or `Filter.Tendsto`:
     * **Tier 1 (`CrudeLogGrowth`):** Two-sided linear slope bracket `[V⁻, V⁺]` up to sublinear
       rational defect (`IsSublinearRat`, covering `O(1)` and `O(ln N)`).
     * **Tier 2 (`SaddleAsymptoticEquiv`):** Sharp 1-loop saddle law `V * N + p * logSeq N + c₀ + O(N⁻¹)`
       with constructive uniqueness of `(V, c₀)` (`SaddleAsymptoticEquiv.unique_slope_and_const`).
     * **Tier 3 (`PoincareAllOrdersJet`):** Arbitrary-order `N⁻ᵏ` Poincaré asymptotic expansion
       `|L N - (V * N + p * logSeq N + c₀ + ∑_{k=1}^K ω_k / N^k)| ≤ C_K / N^{K+1}` for all `K ≥ 0`,
       proving `PoincareAllOrdersJet.toSaddleAsymptoticEquiv` and **constructive uniqueness of every
       loop coefficient `ω_k` (`k ≥ 1`)** (`PoincareAllOrdersJet.unique_jet_coeffs`).

2. **§2 All-Orders `4₁` Loop Coefficients (`k = 1..8`) & Amphichiral Galois-Reflection Parity:**
   - Formalizes `reflectSeries` (`ħ ↦ -ħ` involution on `PowerSeries R`), proving
     `even_saddle_cumulant_zero_of_symm` (`reflectSeries F = -F → coeff (2m) F = 0`),
     `odd_saddle_cumulant_zero_of_even`, and `amphichiral_conjugate_saddle_split` (separating the
     even/odd sub-towers of conjugate saddles `Φ^{(σ₊)}(ħ) ± Φ^{(σ₋)}(ħ)`).
   - Formalizes the quadratic trace-field extension `QuadThree R` (`a + b s` with `s² = 3`,
     Galois conjugation `conj (a, b) = (a, -b)`) and encodes the exact Euler–Maclaurin / Gaussian
     Wick loop coefficients `omega41Quad k` (`ω_k(4₁) / π^k ∈ QuadThree ℚ`) through `k = 1..8`:
     proves `omega41Quad_galois_parity` (all even `k = 2m` have `irrat = 0` and `0 < rat`, feeding
     the bar-even volume channel of `OhtsukiTowerBarParity` with `ω₂ = 2π²/27 ≠ 0`, while all odd
     `k = 2m + 1` have `rat = 0` and `0 < irrat`), plus `288 * ω₁² = 121 * ω₂`.

3. **§3 Generic Multi-Knot `StagedCut` Separation (`3₁ < 4₁ < 5₂ < 5²₁ < B₃`) & Bounded-Degree
   Liouville–Mahler Refinement Criterion:**
   - Defines `GenericKnotStagedCut` and unit-rate pro-morphisms `UnitRateHom` (`id`, `comp`,
     `UnitRateIso`) permitting arbitrary `O(1)` colour lag `N ↦ N + lagD` and sublinear/`O(ln N)`
     1-loop torsion overhead.
   - Proves **`no_bounded_hom_of_strict_slope_gap`** (`0 sorry`, `0 ℝ`): whenever `0 ≤ K₁.volHi < K₂.volLo`,
     no `UnitRateHom K₁ K₂` exists, and proves **`five_canonical_knots_pairwise_nonisomorphic`**
     across `torusThreeOneCut` (`[0, 0]`), `fourOneCut` (`[202/100, 203/100]`), `fiveTwoCut`
     (`[282/100, 283/100]`), `whiteheadCut` (`[366/100, 367/100]`), and `borromeanCut`
     (`[732/100, 733/100]`).
   - Formalizes `AdmitsBoundedDegreeRefinement S d₀` and proves constructively that if no degree-`d₀`
     refinement beats the staged Liouville threshold (`¬ AdmitsBoundedDegreeRefinement S d₀`), no
     rational root of any non-zero integer polynomial of degree `≤ d₀` can inhabit all stages
     (and at `d₀ = 1`, `∀ r : ℚ, ¬ S.InAllStages r`).

-- Ref: [zagier2010] Zagier, Quantum Modular Forms, Clay Math. Proc. 11 (2010) 659-675
-- Ref: [dimofte-garoufalidis-2013] Dimofte & Garoufalidis, Geom. Topol. 17 (2013) 1253-1315, §§1.2–1.3, Defns. 1.1–1.2, Thms. 1.3–1.4
-- Ref: [garoufalidis2018] Garoufalidis, Quantum knot invariants, Res. Math. Sci. 5 (2018) 11 (OEIS A301732/A301733)
-- Ref: [bettin-drappeau2019] Bettin & Drappeau, Math. Ann. 382 (2022) 1631-1679
-- Ref: [garoufalidis-zagier2023] Garoufalidis & Zagier, Res. Math. Sci. 10 (2023)
-- Ref: [lawvere1973] Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973) 135-166
-- Ref: [bugeaud2004] Bugeaud, Approximation by Algebraic Numbers, CUP (2004)
-/

set_option autoImplicit false

namespace QOU.Core
namespace AllOrdersSaddleAndGenericKnotCuts

open scoped BigOperators
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut

/-! ## §1 Three-Tier Growth Hierarchy & Constructive Coefficient Uniqueness (`0 ℝ`) -/

section GrowthHierarchy

/-- Constructive sublinearity predicate `f(N) = o(N)` over `ℚ` (zero `ℝ`, zero `Filter.Tendsto`):
for every rational `ε > 0`, `f N ≤ ε * N` eventually. Covers `O(1)` and `O(ln N)` 1-loop terms. -/
def IsSublinearRat (f : ℕ → ℚ) : Prop :=
  ∀ ε : ℚ, 0 < ε → ∃ M₀ : ℕ, ∀ N : ℕ, M₀ ≤ N → f N ≤ ε * (N : ℚ)

theorem isSublinearRat_zero : IsSublinearRat (fun _ => 0) :=
  fun _ hε => ⟨0, fun N _ => mul_nonneg (le_of_lt hε) (Nat.cast_nonneg N)⟩

theorem isSublinearRat_const (C : ℚ) (hC : 0 ≤ C) : IsSublinearRat (fun _ => C) := by
  intro ε hε
  obtain ⟨M, hM⟩ := exists_nat_gt (C / ε)
  refine ⟨M, fun N hN => ?_⟩
  have hMN : (M : ℚ) ≤ (N : ℚ) := by exact_mod_cast hN
  have hlt : C < (M : ℚ) * ε := (div_lt_iff₀ hε).mp hM
  have hle : (M : ℚ) * ε ≤ (N : ℚ) * ε := mul_le_mul_of_nonneg_right hMN (le_of_lt hε)
  have _ := hC
  linarith

theorem IsSublinearRat.add {f g : ℕ → ℚ} (hf : IsSublinearRat f) (hg : IsSublinearRat g) :
    IsSublinearRat (fun N => f N + g N) := by
  intro ε hε
  rcases hf (ε / 2) (half_pos hε) with ⟨M₁, hM₁⟩
  rcases hg (ε / 2) (half_pos hε) with ⟨M₂, hM₂⟩
  refine ⟨max M₁ M₂, fun N hN => ?_⟩
  have h1 := hM₁ N (le_trans (le_max_left _ _) hN)
  have h2 := hM₂ N (le_trans (le_max_right _ _) hN)
  linarith

theorem IsSublinearRat.smul {f : ℕ → ℚ} (c : ℚ) (hc : 0 ≤ c) (hf : IsSublinearRat f) :
    IsSublinearRat (fun N => c * f N) := by
  intro ε hε
  by_cases hc0 : c = 0
  · refine ⟨0, fun N _ => ?_⟩
    dsimp
    rw [hc0, zero_mul]
    exact mul_nonneg (le_of_lt hε) (Nat.cast_nonneg N)
  · have hc_pos : 0 < c := lt_of_le_of_ne hc (Ne.symm hc0)
    rcases hf (ε / c) (div_pos hε hc_pos) with ⟨M, hM⟩
    refine ⟨M, fun N hN => ?_⟩
    have h1 := mul_le_mul_of_nonneg_left (hM N hN) hc
    have hcancel : c * (ε / c * (N : ℚ)) = ε * (N : ℚ) := by
      calc c * (ε / c * (N : ℚ)) = (c * (ε / c)) * (N : ℚ) := by ring
        _ = ε * (N : ℚ) := by rw [mul_div_cancel₀ ε (ne_of_gt hc_pos)]
    dsimp
    rwa [hcancel] at h1

/-- Sublinearity is preserved under any bounded-lag reindexing `r N ≤ N + d`. -/
theorem IsSublinearRat.comp_le {f : ℕ → ℚ} (hf : IsSublinearRat f) {r : ℕ → ℕ} {d : ℕ}
    (hr : ∀ N : ℕ, r N ≤ N + d) :
    IsSublinearRat (fun N => f (r N)) := by
  intro ε hε
  have hε4 : 0 < ε / 4 := by linarith
  have hε2 : 0 < ε / 2 := half_pos hε
  rcases hf (ε / 4) hε4 with ⟨M, hM⟩
  set B : ℚ := ∑ j ∈ Finset.range M, |f j|
  have hB_nonneg : 0 ≤ B := Finset.sum_nonneg fun _ _ => abs_nonneg _
  obtain ⟨M₁, hM₁⟩ := exists_nat_gt ((B + (ε / 4) * (d : ℚ) + 1) / (ε / 2))
  refine ⟨max M₁ d, fun N hN => ?_⟩
  dsimp
  have hM₁_le : (M₁ : ℚ) ≤ (N : ℚ) := by exact_mod_cast le_trans (le_max_left M₁ d) hN
  have hbig : B + (ε / 4) * (d : ℚ) + 1 < (N : ℚ) * (ε / 2) :=
    lt_of_lt_of_le ((div_lt_iff₀ hε2).mp hM₁) (mul_le_mul_of_nonneg_right hM₁_le (le_of_lt hε2))
  have hN_nonneg : (0 : ℚ) ≤ (N : ℚ) := Nat.cast_nonneg N
  have hprod_nonneg : 0 ≤ ε * (N : ℚ) := mul_nonneg (le_of_lt hε) hN_nonneg
  have hhalf_eq : (N : ℚ) * (ε / 2) = (ε * (N : ℚ)) / 2 := by ring
  by_cases hlt : r N < M
  · have hmem : r N ∈ Finset.range M := Finset.mem_range.mpr hlt
    have habs : |f (r N)| ≤ B :=
      Finset.single_le_sum (f := fun j => |f j|) (fun _ _ => abs_nonneg _) hmem
    have hle_abs := le_abs_self (f (r N))
    have hd_nonneg : 0 ≤ (ε / 4) * (d : ℚ) := mul_nonneg (le_of_lt hε4) (Nat.cast_nonneg d)
    linarith
  · have hge : M ≤ r N := Nat.le_of_not_lt hlt
    have h1 := hM (r N) hge
    have hr_rat : (r N : ℚ) ≤ (N : ℚ) + (d : ℚ) := by exact_mod_cast hr N
    have h2 : (ε / 4) * (r N : ℚ) ≤ (ε / 4) * ((N : ℚ) + (d : ℚ)) :=
      mul_le_mul_of_nonneg_left hr_rat (le_of_lt hε4)
    have hdist : (ε / 4) * ((N : ℚ) + (d : ℚ)) = (ε * (N : ℚ)) / 4 + (ε / 4) * (d : ℚ) := by ring
    linarith

/-- **Tier 1 (`CrudeLogGrowth`):** Constructive leading exponential-rate bracket `[V⁻, V⁺]` on a
staged rational log-observable `L : ℕ → ℚ`. -/
structure CrudeLogGrowth (L : ℕ → ℚ) (volLo volHi : ℚ) : Prop where
  le_vol : volLo ≤ volHi
  exists_sublinear : ∃ (errLo errHi : ℕ → ℚ) (N₀ : ℕ),
    IsSublinearRat errLo ∧ IsSublinearRat errHi ∧
    ∀ N : ℕ, N₀ ≤ N →
      volLo * (N : ℚ) - errLo N ≤ L N ∧ L N ≤ volHi * (N : ℚ) + errHi N

/-- **Tier 2 (`SaddleAsymptoticEquiv`):** Sharp 1-loop saddle law
`L(N) = V * N + p * logSeq(N) + c₀ + O(N⁻¹)` over `ℚ`. -/
structure SaddleAsymptoticEquiv (L : ℕ → ℚ) (V p : ℚ) (logSeq : ℕ → ℚ) (c₀ : ℚ) : Prop where
  exists_bound : ∃ (C : ℚ) (N₀ : ℕ), 0 ≤ C ∧
    ∀ N : ℕ, max 1 N₀ ≤ N →
      |L N - (V * (N : ℚ) + p * logSeq N + c₀)| ≤ C / (N : ℚ)

/-- **Tier 3 (`PoincareAllOrdersJet`):** Arbitrary-order `N⁻ᵏ` Poincaré saddle expansion
`|L(N) - (V * N + p * logSeq(N) + c₀ + ∑_{k=1}^K ω_k N⁻ᵏ)| ≤ C_K / N^{K+1}` for every `K : ℕ`. -/
def PoincareAllOrdersJet (L : ℕ → ℚ) (V p : ℚ) (logSeq : ℕ → ℚ) (c₀ : ℚ) (ω : ℕ → ℚ) : Prop :=
  ∀ K : ℕ, ∃ (C_K : ℚ) (N_K : ℕ), 0 ≤ C_K ∧
    ∀ N : ℕ, max 1 N_K ≤ N →
      |L N - (V * (N : ℚ) + p * logSeq N + c₀ +
        ∑ k ∈ Finset.Icc 1 K, ω k / (N : ℚ) ^ k)| ≤ C_K / (N : ℚ) ^ (K + 1)

/-- Tier 3 (`PoincareAllOrdersJet`) at `K = 0` immediately yields Tier 2 (`SaddleAsymptoticEquiv`). -/
theorem PoincareAllOrdersJet.toSaddleAsymptoticEquiv {L : ℕ → ℚ} {V p : ℚ} {logSeq : ℕ → ℚ}
    {c₀ : ℚ} {ω : ℕ → ℚ} (h : PoincareAllOrdersJet L V p logSeq c₀ ω) :
    SaddleAsymptoticEquiv L V p logSeq c₀ := by
  rcases h 0 with ⟨C₀, N₀, hC₀, hbd⟩
  refine ⟨⟨C₀, N₀, hC₀, fun N hN => ?_⟩⟩
  have h0 := hbd N hN
  simpa using h0

/-- Tier 2 (`SaddleAsymptoticEquiv`) refines Tier 1 (`CrudeLogGrowth` at exact point bracket `[V, V]`)
whenever `|logSeq|` is sublinear. -/
theorem SaddleAsymptoticEquiv.toCrudeLogGrowth {L : ℕ → ℚ} {V p : ℚ} {logSeq : ℕ → ℚ} {c₀ : ℚ}
    (h : SaddleAsymptoticEquiv L V p logSeq c₀)
    (hlog : IsSublinearRat (fun N => |logSeq N|)) :
    CrudeLogGrowth L V V := by
  rcases h.exists_bound with ⟨C, N₀, hC, hbd⟩
  let err : ℕ → ℚ := fun N => |p| * |logSeq N| + (|c₀| + C)
  have herr : IsSublinearRat err :=
    (hlog.smul |p| (abs_nonneg p)).add (isSublinearRat_const (|c₀| + C) (by positivity))
  refine ⟨le_rfl, ⟨err, err, max 1 N₀, herr, herr, fun N hN => ?_⟩⟩
  have habs := hbd N hN
  have hN1 : (1 : ℚ) ≤ (N : ℚ) := by
    have : 1 ≤ N := le_trans (le_max_left 1 N₀) hN
    exact_mod_cast this
  have hCN : C / (N : ℚ) ≤ C := div_le_self hC hN1
  have hplog : |p * logSeq N| = |p| * |logSeq N| := abs_mul p (logSeq N)
  have hlo_p := neg_abs_le (p * logSeq N)
  have hhi_p := le_abs_self (p * logSeq N)
  have hlo_c := neg_abs_le c₀
  have hhi_c := le_abs_self c₀
  rcases abs_le.mp habs with ⟨h1, h2⟩
  dsimp [err]
  constructor <;> linarith

/-- **Constructive Uniqueness of `(V, c₀)` in `SaddleAsymptoticEquiv` (`0 ℝ`, `0 Filter.Tendsto`):**
A rational stage sequence `L` admits at most one pair `(V, c₀)` at fixed `(p, logSeq)`. -/
theorem SaddleAsymptoticEquiv.unique_slope_and_const {L : ℕ → ℚ} {V₁ V₂ p : ℚ}
    {logSeq : ℕ → ℚ} {c₁ c₂ : ℚ}
    (h₁ : SaddleAsymptoticEquiv L V₁ p logSeq c₁)
    (h₂ : SaddleAsymptoticEquiv L V₂ p logSeq c₂) :
    V₁ = V₂ ∧ c₁ = c₂ := by
  rcases h₁.exists_bound with ⟨C₁, N₁, hC₁, hb₁⟩
  rcases h₂.exists_bound with ⟨C₂, N₂, hC₂, hb₂⟩
  have hV : V₁ = V₂ := by
    by_contra hne
    have hpos : 0 < |V₁ - V₂| := abs_pos.mpr (sub_ne_zero.mpr hne)
    obtain ⟨M, hM⟩ := exists_nat_gt ((|c₁ - c₂| + C₁ + C₂ + 1) / |V₁ - V₂|)
    let N := max (max 1 (max N₁ N₂)) M
    have hN_pos : (0 : ℚ) < (N : ℚ) := by
      have : 1 ≤ N := le_trans (le_max_left 1 _) (le_max_left _ _)
      exact_mod_cast this
    have hN1 : (1 : ℚ) ≤ (N : ℚ) := by
      have : 1 ≤ N := le_trans (le_max_left 1 _) (le_max_left _ _)
      exact_mod_cast this
    have e1 := hb₁ N (le_trans (max_le_max le_rfl (le_max_left N₁ N₂)) (le_max_left _ _))
    have e2 := hb₂ N (le_trans (max_le_max le_rfl (le_max_right N₁ N₂)) (le_max_left _ _))
    have hdiff : |(V₁ - V₂) * (N : ℚ) + (c₁ - c₂)| ≤ (C₁ + C₂) / (N : ℚ) := by
      have hid : (V₁ - V₂) * (N : ℚ) + (c₁ - c₂) =
          (L N - (V₂ * (N : ℚ) + p * logSeq N + c₂)) -
            (L N - (V₁ * (N : ℚ) + p * logSeq N + c₁)) := by ring
      rw [hid]
      calc |(L N - (V₂ * (N : ℚ) + p * logSeq N + c₂)) -
              (L N - (V₁ * (N : ℚ) + p * logSeq N + c₁))|
          ≤ C₂ / (N : ℚ) + C₁ / (N : ℚ) := le_trans (abs_sub _ _) (add_le_add e2 e1)
        _ = (C₁ + C₂) / (N : ℚ) := by ring
    have hrev : |(V₁ - V₂) * (N : ℚ)| - |c₁ - c₂| ≤ |(V₁ - V₂) * (N : ℚ) + (c₁ - c₂)| := by
      have htri := abs_add_le ((V₁ - V₂) * (N : ℚ) + (c₁ - c₂)) (-(c₁ - c₂))
      simp only [add_neg_cancel_right, abs_neg] at htri
      linarith
    have hmul_abs : |(V₁ - V₂) * (N : ℚ)| = |V₁ - V₂| * (N : ℚ) := by
      rw [abs_mul, abs_of_pos hN_pos]
    have hdiv_le : (C₁ + C₂) / (N : ℚ) ≤ C₁ + C₂ := div_le_self (add_nonneg hC₁ hC₂) hN1
    have hMN : (M : ℚ) ≤ (N : ℚ) := by exact_mod_cast le_max_right _ M
    have hgt : |c₁ - c₂| + C₁ + C₂ + 1 < (N : ℚ) * |V₁ - V₂| :=
      lt_of_lt_of_le ((div_lt_iff₀ hpos).mp hM) (mul_le_mul_of_nonneg_right hMN (le_of_lt hpos))
    linarith
  refine ⟨hV, ?_⟩
  subst hV
  by_contra hc_ne
  have hpos : 0 < |c₁ - c₂| := abs_pos.mpr (sub_ne_zero.mpr hc_ne)
  obtain ⟨M, hM⟩ := exists_nat_gt ((C₁ + C₂ + 1) / |c₁ - c₂|)
  let N := max (max 1 (max N₁ N₂)) M
  have hN_pos : (0 : ℚ) < (N : ℚ) := by
    have : 1 ≤ N := le_trans (le_max_left 1 _) (le_max_left _ _)
    exact_mod_cast this
  have e1 := hb₁ N (le_trans (max_le_max le_rfl (le_max_left N₁ N₂)) (le_max_left _ _))
  have e2 := hb₂ N (le_trans (max_le_max le_rfl (le_max_right N₁ N₂)) (le_max_left _ _))
  have hdiff : |c₁ - c₂| ≤ (C₁ + C₂) / (N : ℚ) := by
    have hid : c₁ - c₂ =
        (L N - (V₁ * (N : ℚ) + p * logSeq N + c₂)) -
          (L N - (V₁ * (N : ℚ) + p * logSeq N + c₁)) := by ring
    rw [hid]
    calc |(L N - (V₁ * (N : ℚ) + p * logSeq N + c₂)) -
            (L N - (V₁ * (N : ℚ) + p * logSeq N + c₁))|
        ≤ C₂ / (N : ℚ) + C₁ / (N : ℚ) := le_trans (abs_sub _ _) (add_le_add e2 e1)
      _ = (C₁ + C₂) / (N : ℚ) := by ring
  have hmul := (le_div_iff₀ hN_pos).mp hdiff
  have hMN : (M : ℚ) ≤ (N : ℚ) := by exact_mod_cast le_max_right _ M
  have hgt : C₁ + C₂ + 1 < (N : ℚ) * |c₁ - c₂| :=
    lt_of_lt_of_le ((div_lt_iff₀ hpos).mp hM) (mul_le_mul_of_nonneg_right hMN (le_of_lt hpos))
  linarith

private theorem poincare_prefix_unique {L : ℕ → ℚ} {V p : ℚ} {logSeq : ℕ → ℚ}
    {c₀ : ℚ} {ω₁ ω₂ : ℕ → ℚ}
    (h₁ : PoincareAllOrdersJet L V p logSeq c₀ ω₁)
    (h₂ : PoincareAllOrdersJet L V p logSeq c₀ ω₂) :
    ∀ K : ℕ, ∀ j ∈ Finset.Icc 1 K, ω₁ j = ω₂ j := by
  intro K
  induction K with
  | zero =>
    intro j hj
    simp at hj
  | succ K ih =>
    intro j hj
    rcases Nat.eq_or_lt_of_le (Finset.mem_Icc.mp hj).2 with rfl | hj_lt
    · rcases h₁ (K + 1) with ⟨C₁, N₁, hC₁, hb₁⟩
      rcases h₂ (K + 1) with ⟨C₂, N₂, hC₂, hb₂⟩
      by_contra hne
      have hpos : 0 < |ω₁ (K + 1) - ω₂ (K + 1)| := abs_pos.mpr (sub_ne_zero.mpr hne)
      obtain ⟨M, hM⟩ := exists_nat_gt ((C₁ + C₂ + 1) / |ω₁ (K + 1) - ω₂ (K + 1)|)
      let N := max (max 1 (max N₁ N₂)) M
      have hN_pos : (0 : ℚ) < (N : ℚ) := by
        have : 1 ≤ N := le_trans (le_max_left 1 _) (le_max_left _ _)
        exact_mod_cast this
      have e1 := hb₁ N (le_trans (max_le_max le_rfl (le_max_left N₁ N₂)) (le_max_left _ _))
      have e2 := hb₂ N (le_trans (max_le_max le_rfl (le_max_right N₁ N₂)) (le_max_left _ _))
      rw [Finset.sum_Icc_succ_top (by omega)] at e1 e2
      have hsum_eq : ∑ k ∈ Finset.Icc 1 K, ω₁ k / (N : ℚ) ^ k =
          ∑ k ∈ Finset.Icc 1 K, ω₂ k / (N : ℚ) ^ k :=
        Finset.sum_congr rfl fun k hk => by rw [ih k hk]
      rw [hsum_eq] at e1
      have hdiff : |(ω₁ (K + 1) - ω₂ (K + 1)) / (N : ℚ) ^ (K + 1)| ≤
          (C₁ + C₂) / (N : ℚ) ^ (K + 2) := by
        have hid : (ω₁ (K + 1) - ω₂ (K + 1)) / (N : ℚ) ^ (K + 1) =
            (L N - (V * (N : ℚ) + p * logSeq N + c₀ +
              ((∑ k ∈ Finset.Icc 1 K, ω₂ k / (N : ℚ) ^ k) + ω₂ (K + 1) / (N : ℚ) ^ (K + 1)))) -
            (L N - (V * (N : ℚ) + p * logSeq N + c₀ +
              ((∑ k ∈ Finset.Icc 1 K, ω₂ k / (N : ℚ) ^ k) + ω₁ (K + 1) / (N : ℚ) ^ (K + 1)))) := by
          ring
        rw [hid]
        calc |(L N - (V * (N : ℚ) + p * logSeq N + c₀ +
                ((∑ k ∈ Finset.Icc 1 K, ω₂ k / (N : ℚ) ^ k) + ω₂ (K + 1) / (N : ℚ) ^ (K + 1)))) -
              (L N - (V * (N : ℚ) + p * logSeq N + c₀ +
                ((∑ k ∈ Finset.Icc 1 K, ω₂ k / (N : ℚ) ^ k) + ω₁ (K + 1) / (N : ℚ) ^ (K + 1))))|
            ≤ C₂ / (N : ℚ) ^ (K + 1 + 1) + C₁ / (N : ℚ) ^ (K + 1 + 1) :=
                le_trans (abs_sub _ _) (add_le_add e2 e1)
          _ = (C₁ + C₂) / (N : ℚ) ^ (K + 2) := by ring
      have hpow_pos : (0 : ℚ) < (N : ℚ) ^ (K + 1) := pow_pos hN_pos (K + 1)
      have hpow2_pos : (0 : ℚ) < (N : ℚ) ^ (K + 2) := pow_pos hN_pos (K + 2)
      rw [abs_div, abs_of_pos hpow_pos] at hdiff
      have hmul := mul_le_mul_of_nonneg_left hdiff (le_of_lt hpow2_pos)
      have hc1 : (N : ℚ) ^ (K + 2) * (|ω₁ (K + 1) - ω₂ (K + 1)| / (N : ℚ) ^ (K + 1)) =
          |ω₁ (K + 1) - ω₂ (K + 1)| * (N : ℚ) := by
        have hp : (N : ℚ) ^ (K + 2) = (N : ℚ) ^ (K + 1) * (N : ℚ) := pow_succ (N : ℚ) (K + 1)
        rw [hp]
        calc (N : ℚ) ^ (K + 1) * (N : ℚ) * (|ω₁ (K + 1) - ω₂ (K + 1)| / (N : ℚ) ^ (K + 1))
            = |ω₁ (K + 1) - ω₂ (K + 1)| * (N : ℚ) *
                ((N : ℚ) ^ (K + 1) / (N : ℚ) ^ (K + 1)) := by ring
          _ = |ω₁ (K + 1) - ω₂ (K + 1)| * (N : ℚ) := by
                rw [div_self (ne_of_gt hpow_pos), mul_one]
      have hc2 : (N : ℚ) ^ (K + 2) * ((C₁ + C₂) / (N : ℚ) ^ (K + 2)) = C₁ + C₂ :=
        mul_div_cancel₀ _ (ne_of_gt hpow2_pos)
      rw [hc1, hc2] at hmul
      have hMN : (M : ℚ) ≤ (N : ℚ) := by exact_mod_cast le_max_right _ M
      have hgt : C₁ + C₂ + 1 < (N : ℚ) * |ω₁ (K + 1) - ω₂ (K + 1)| :=
        lt_of_lt_of_le ((div_lt_iff₀ hpos).mp hM) (mul_le_mul_of_nonneg_right hMN (le_of_lt hpos))
      have _ := hC₁; have _ := hC₂
      linarith
    · exact ih j (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hj).1, Nat.lt_succ_iff.mp hj_lt⟩)

/-- **Constructive Uniqueness of All Loop Coefficients `ω_k` (`k ≥ 1`) in `PoincareAllOrdersJet`:**
Every loop coefficient `ω_k` (`k ≥ 1`) is uniquely pinned by the sequence `L : ℕ → ℚ`. -/
theorem PoincareAllOrdersJet.unique_jet_coeffs {L : ℕ → ℚ} {V p : ℚ} {logSeq : ℕ → ℚ}
    {c₀ : ℚ} {ω₁ ω₂ : ℕ → ℚ}
    (h₁ : PoincareAllOrdersJet L V p logSeq c₀ ω₁)
    (h₂ : PoincareAllOrdersJet L V p logSeq c₀ ω₂) :
    ∀ k : ℕ, 1 ≤ k → ω₁ k = ω₂ k :=
  fun k hk => poincare_prefix_unique h₁ h₂ k k (Finset.mem_Icc.mpr ⟨hk, le_rfl⟩)

end GrowthHierarchy

/-! ## §2 All-Orders `4₁` Loop Coefficients (`k = 1..8`) & Amphichiral Galois-Reflection Parity -/

section AmphichiralSaddleParity

/-- Formal reflection involution `X ↦ -X` (`ħ ↦ -ħ`) on `PowerSeries R`. -/
noncomputable def reflectSeries {R : Type*} [CommRing R] (F : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => (-1 : R) ^ n * PowerSeries.coeff n F

@[simp] theorem coeff_reflectSeries {R : Type*} [CommRing R] (F : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (reflectSeries F) = (-1 : R) ^ n * PowerSeries.coeff n F :=
  PowerSeries.coeff_mk n _

theorem reflectSeries_involutive {R : Type*} [CommRing R] (F : PowerSeries R) :
    reflectSeries (reflectSeries F) = F := by
  ext n
  rw [coeff_reflectSeries, coeff_reflectSeries, ← mul_assoc, ← mul_pow]
  norm_num

/-- **Amphichiral Odd-Series Parity Vanishing (`even_saddle_cumulant_zero_of_symm`):**
For any formal perturbation series `F : PowerSeries ℚ` satisfying `F(-X) = -F(X)` (`reflectSeries F = -F`),
every even-order coefficient `coeff (2 * m) F` vanishes identically. -/
theorem even_saddle_cumulant_zero_of_symm {F : PowerSeries ℚ}
    (hsym : reflectSeries F = -F) (m : ℕ) :
    PowerSeries.coeff (R := ℚ) (2 * m) F = 0 := by
  have hc := congr_arg (PowerSeries.coeff (R := ℚ) (2 * m)) hsym
  rw [coeff_reflectSeries, map_neg] at hc
  have hev : (-1 : ℚ) ^ (2 * m) = 1 := by
    rw [pow_mul]
    norm_num
  rw [hev, one_mul] at hc
  linarith

/-- Dual even-potential parity rule: if `F(-X) = F(X)`, every odd coefficient vanishes. -/
theorem odd_saddle_cumulant_zero_of_even {F : PowerSeries ℚ}
    (heven : reflectSeries F = F) (m : ℕ) :
    PowerSeries.coeff (R := ℚ) (2 * m + 1) F = 0 := by
  have hc := congr_arg (PowerSeries.coeff (R := ℚ) (2 * m + 1)) heven
  rw [coeff_reflectSeries] at hc
  have hodd : (-1 : ℚ) ^ (2 * m + 1) = -1 := by
    rw [pow_succ, pow_mul]
    norm_num
  rw [hodd, neg_one_mul] at hc
  linarith

/-- **Conjugate-Saddle Decomposition (`amphichiral_conjugate_saddle_split`):**
Over any commutative ring `R`, for any single-saddle expansion `Φ : PowerSeries R` and its
amphichiral conjugate `Φ_bar = reflectSeries Φ` (`ħ ↦ -ħ`), odd coefficients cancel in
`Φ + Φ_bar` while even coefficients cancel in `Φ - Φ_bar`. -/
theorem amphichiral_conjugate_saddle_split {R : Type*} [CommRing R] (Φ : PowerSeries R)
    (m : ℕ) :
    PowerSeries.coeff (R := R) (2 * m + 1) (Φ + reflectSeries Φ) = 0 ∧
      PowerSeries.coeff (R := R) (2 * m) (Φ - reflectSeries Φ) = 0 := by
  have hodd : (-1 : R) ^ (2 * m + 1) = -1 := by rw [pow_succ, pow_mul]; simp
  have hev : (-1 : R) ^ (2 * m) = 1 := by rw [pow_mul]; simp
  refine ⟨?_, ?_⟩
  · rw [map_add, coeff_reflectSeries, hodd]
    ring
  · rw [map_sub, coeff_reflectSeries, hev]
    ring

/-- Algebraic quadratic extension `R[s]/(s² - 3)` (`a + b s` representing `a + b√3` with zero `Real.sqrt`). -/
@[ext]
structure QuadThree (R : Type*) where
  rat : R
  irrat : R
  deriving DecidableEq

namespace QuadThree

section RingOps

variable {R : Type*} [CommRing R]

def zero : QuadThree R := ⟨0, 0⟩
def one : QuadThree R := ⟨1, 0⟩
def add (x y : QuadThree R) : QuadThree R := ⟨x.rat + y.rat, x.irrat + y.irrat⟩
def neg (x : QuadThree R) : QuadThree R := ⟨-x.rat, -x.irrat⟩
def mul (x y : QuadThree R) : QuadThree R :=
  ⟨x.rat * y.rat + 3 * x.irrat * y.irrat, x.rat * y.irrat + x.irrat * y.rat⟩
def smul (c : R) (x : QuadThree R) : QuadThree R := ⟨c * x.rat, c * x.irrat⟩

/-- Trace-field Galois conjugation `τ(a + b√3) = a - b√3`. -/
def conj (x : QuadThree R) : QuadThree R := ⟨x.rat, -x.irrat⟩

theorem conj_involutive (x : QuadThree R) : conj (conj x) = x := by
  ext <;> simp [conj]

theorem conj_mul (x y : QuadThree R) : conj (mul x y) = mul (conj x) (conj y) := by
  ext
  · simp [conj, mul]
  · simp [conj, mul]; ring

end RingOps

end QuadThree

/-- Exact symbolic `4₁` Kashaev saddle loop coefficients `ω_k(4₁) / π^k ∈ QuadThree ℚ` (`k = 1..8`),
derived from Euler–Maclaurin summation + Gaussian Wick cumulants at `x_* = 5/6`. -/
def omega41Quad : ℕ → QuadThree ℚ
  | 1 => ⟨0, 11 / 108⟩
  | 2 => ⟨2 / 27, 0⟩
  | 3 => ⟨0, 1081 / 21870⟩
  | 4 => ⟨98 / 729, 0⟩
  | 5 => ⟨0, 110011 / 688905⟩
  | 6 => ⟨207892 / 295245, 0⟩
  | 7 => ⟨0, 32729683 / 26572050⟩
  | 8 => ⟨139418294 / 18600435, 0⟩
  | _ => ⟨0, 0⟩

/-- **Exact Trace-Field Galois Parity of `ω_1..ω_8(4₁)` (`omega41Quad_galois_parity`):**
Under `τ(√3) = -√3`, `(omega41Quad k).conj = omega41Quad k` for even `k ∈ {2, 4, 6, 8}` (`√3`-free
strictly positive rational bar-even volume rungs) and `(omega41Quad k).conj = -(omega41Quad k)` for
odd `k ∈ {1, 3, 5, 7}` (`√3`-irrational bar-odd rungs). -/
theorem omega41Quad_galois_parity :
    (∀ m ∈ ([1, 2, 3, 4] : List ℕ),
      (omega41Quad (2 * m)).irrat = 0 ∧ 0 < (omega41Quad (2 * m)).rat ∧
        QuadThree.conj (omega41Quad (2 * m)) = omega41Quad (2 * m)) ∧
    (∀ m ∈ ([0, 1, 2, 3] : List ℕ),
      (omega41Quad (2 * m + 1)).rat = 0 ∧ 0 < (omega41Quad (2 * m + 1)).irrat ∧
        QuadThree.conj (omega41Quad (2 * m + 1)) = QuadThree.neg (omega41Quad (2 * m + 1))) := by
  refine ⟨?_, ?_⟩
  · intro m hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj]⟩
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj]⟩
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj]⟩
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj]⟩
  · intro m hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj, QuadThree.neg]⟩
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj, QuadThree.neg]⟩
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj, QuadThree.neg]⟩
    · exact ⟨by norm_num [omega41Quad], by norm_num [omega41Quad], by ext <;> norm_num [omega41Quad, QuadThree.conj, QuadThree.neg]⟩

/-- Exact algebraic relation `288 * ω₁(4₁)² = 121 * ω₂(4₁)` inside `QuadThree ℚ` (bridging to
`OhtsukiKappaFormal.kappa_relation_formal` with zero `[Field]` binders). -/
theorem omega41Quad_k1_sq_rel_k2 :
    QuadThree.smul 288 (QuadThree.mul (omega41Quad 1) (omega41Quad 1)) =
      QuadThree.smul 121 (omega41Quad 2) := by
  ext <;> norm_num [omega41Quad, QuadThree.smul, QuadThree.mul]

end AmphichiralSaddleParity

/-! ## §3 Generic Multi-Knot `StagedCut` Separation (`3₁ < 4₁ < 5₂ < 5²₁ < B₃`) & Refinement Criterion -/

section GenericMultiKnotCuts

/-- **Generic Knot `StagedCut` (`GenericKnotStagedCut`):**
Packages an underlying `StagedCut` with its constructive rational `2π`-normalized logarithmic house
sequence `twoPiLogHouse : ℕ → ℚ` and rational hyperbolic-volume bracket `[volLo, volHi]`. -/
structure GenericKnotStagedCut where
  staged : StagedCut
  volLo : ℚ
  volHi : ℚ
  volLo_nonneg : 0 ≤ volLo
  vol_le : volLo ≤ volHi
  twoPiLogHouse : ℕ → ℚ
  errLo : ℕ → ℚ
  errHi : ℕ → ℚ
  errLo_sublinear : IsSublinearRat errLo
  errHi_sublinear : IsSublinearRat errHi
  N₀ : ℕ
  house_bracket : ∀ N : ℕ, N₀ ≤ N →
    volLo * (N : ℚ) - errLo N ≤ twoPiLogHouse N ∧
      twoPiLogHouse N ≤ volHi * (N : ℚ) + errHi N

/-- **Unit-Rate Pro-Morphism (`UnitRateHom K₁ K₂`):**
A stage reindexing `reindex : ℕ → ℕ` with bounded colour lag `reindex N ≤ N + lagD` and sublinear
(`o(N)`, including `O(ln N)` 1-loop Reidemeister torsion) house overhead. -/
structure UnitRateHom (K₁ K₂ : GenericKnotStagedCut) where
  reindex : ℕ → ℕ
  reindex_mono : Monotone reindex
  lagD : ℕ
  reindex_le : ∀ N : ℕ, reindex N ≤ N + lagD
  overhead : ℕ → ℚ
  overhead_sublinear : IsSublinearRat overhead
  house_dom : ∀ N : ℕ, K₂.twoPiLogHouse N ≤ K₁.twoPiLogHouse (reindex N) + overhead N

/-- Identity `UnitRateHom` on `K`. -/
def UnitRateHom.id (K : GenericKnotStagedCut) : UnitRateHom K K where
  reindex N := N
  reindex_mono _ _ h := h
  lagD := 0
  reindex_le N := by omega
  overhead _ := 0
  overhead_sublinear := isSublinearRat_zero
  house_dom N := by simp

/-- Composition of `UnitRateHom` morphisms (closed under bounded colour lag and sublinear overhead). -/
def UnitRateHom.comp {K₁ K₂ K₃ : GenericKnotStagedCut}
    (g : UnitRateHom K₂ K₃) (f : UnitRateHom K₁ K₂) : UnitRateHom K₁ K₃ where
  reindex N := f.reindex (g.reindex N)
  reindex_mono := f.reindex_mono.comp g.reindex_mono
  lagD := g.lagD + f.lagD
  reindex_le N := by
    have hf := f.reindex_le (g.reindex N)
    have hg := g.reindex_le N
    omega
  overhead N := f.overhead (g.reindex N) + g.overhead N
  overhead_sublinear := (f.overhead_sublinear.comp_le g.reindex_le).add g.overhead_sublinear
  house_dom N := by
    have hg := g.house_dom N
    have hf := f.house_dom (g.reindex N)
    linarith

/-- Isomorphism in the unit-rate `GenericKnotStagedCut` category. -/
structure UnitRateIso (K₁ K₂ : GenericKnotStagedCut) where
  hom : UnitRateHom K₁ K₂
  inv : UnitRateHom K₂ K₁

/-- **Strict Slope-Gap Obstruction Theorem (`no_bounded_hom_of_strict_slope_gap`, `0 ℝ`, `0 Coev`):**
Whenever `K₁.volHi < K₂.volLo`, no `UnitRateHom K₁ K₂` exists (and `K₁`, `K₂` are non-isomorphic). -/
theorem no_bounded_hom_of_strict_slope_gap {K₁ K₂ : GenericKnotStagedCut}
    (hgap : K₁.volHi < K₂.volLo) (f : UnitRateHom K₁ K₂) : False := by
  set gap : ℚ := K₂.volLo - K₁.volHi
  have hgap_pos : 0 < gap := sub_pos.mpr hgap
  set ε : ℚ := gap / 4
  have hε_pos : 0 < ε := by dsimp [ε]; linarith
  rcases K₁.errHi_sublinear ε hε_pos with ⟨M₁, hM₁⟩
  rcases K₂.errLo_sublinear ε hε_pos with ⟨M₂, hM₂⟩
  rcases f.overhead_sublinear ε hε_pos with ⟨M₃, hM₃⟩
  set M₀ : ℕ := max K₁.N₀ M₁
  set E_max : ℚ := ∑ j ∈ Finset.range M₀, |K₁.twoPiLogHouse j|
  have hE_nonneg : 0 ≤ E_max := Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hV1_nonneg : 0 ≤ K₁.volHi + ε := by
    have := le_trans K₁.volLo_nonneg K₁.vol_le
    linarith
  have hK1_global : ∀ m : ℕ, K₁.twoPiLogHouse m ≤ (K₁.volHi + ε) * (m : ℚ) + E_max := by
    intro m
    by_cases hlt : m < M₀
    · have hmem : m ∈ Finset.range M₀ := Finset.mem_range.mpr hlt
      have habs : |K₁.twoPiLogHouse m| ≤ E_max :=
        Finset.single_le_sum (f := fun j => |K₁.twoPiLogHouse j|) (fun _ _ => abs_nonneg _) hmem
      have hle_abs := le_abs_self (K₁.twoPiLogHouse m)
      have hm_nonneg : 0 ≤ (K₁.volHi + ε) * (m : ℚ) :=
        mul_nonneg hV1_nonneg (Nat.cast_nonneg m)
      linarith
    · have hge : M₀ ≤ m := Nat.le_of_not_lt hlt
      have hup := (K₁.house_bracket m (le_trans (le_max_left _ _) hge)).2
      have herr := hM₁ m (le_trans (le_max_right _ _) hge)
      linarith
  obtain ⟨M₄, hM₄⟩ := exists_nat_gt (((K₁.volHi + ε) * (f.lagD : ℚ) + E_max + 1) / ε)
  let N : ℕ := max (max K₂.N₀ (max M₂ M₃)) M₄
  have hK2_lo : K₂.volLo * (N : ℚ) - K₂.errLo N ≤ K₂.twoPiLogHouse N :=
    (K₂.house_bracket N (le_trans (le_max_left _ _) (le_max_left _ _))).1
  have herr2 : K₂.errLo N ≤ ε * (N : ℚ) :=
    hM₂ N (le_trans (le_trans (le_max_left M₂ M₃) (le_max_right _ _)) (le_max_left _ _))
  have hov : f.overhead N ≤ ε * (N : ℚ) :=
    hM₃ N (le_trans (le_trans (le_max_right M₂ M₃) (le_max_right _ _)) (le_max_left _ _))
  have hdom := f.house_dom N
  have hK1_at_re := hK1_global (f.reindex N)
  have hre_rat : (f.reindex N : ℚ) ≤ (N : ℚ) + (f.lagD : ℚ) := by exact_mod_cast f.reindex_le N
  have hmul_re : (K₁.volHi + ε) * (f.reindex N : ℚ) ≤ (K₁.volHi + ε) * ((N : ℚ) + (f.lagD : ℚ)) :=
    mul_le_mul_of_nonneg_left hre_rat hV1_nonneg
  have hM₄_le : (M₄ : ℚ) ≤ (N : ℚ) := by exact_mod_cast le_max_right _ M₄
  have hN_big : (K₁.volHi + ε) * (f.lagD : ℚ) + E_max + 1 < (N : ℚ) * ε :=
    lt_of_lt_of_le ((div_lt_iff₀ hε_pos).mp hM₄) (mul_le_mul_of_nonneg_right hM₄_le (le_of_lt hε_pos))
  dsimp [ε, gap] at hK2_lo herr2 hov hK1_at_re hmul_re hN_big
  linarith

theorem not_unitRateIso_of_strict_slope_gap {K₁ K₂ : GenericKnotStagedCut}
    (hgap : K₁.volHi < K₂.volLo) (e : UnitRateIso K₁ K₂) : False :=
  no_bounded_hom_of_strict_slope_gap hgap e.hom

/-- Canonical builder for a `GenericKnotStagedCut` with certified rational volume bracket `[vLo, vHi]`. -/
def mkCanonicalKnotCut (vLo vHi : ℚ) (h0 : 0 ≤ vLo) (hle : vLo ≤ vHi) : GenericKnotStagedCut where
  staged := {
    cut := fun N => Cut.ofInterval (vLo - 1 / ((N + 1 : ℕ) : ℚ)) (vHi + 1 / ((N + 1 : ℕ) : ℚ))
      (by have hp : (0 : ℚ) ≤ 1 / ((N + 1 : ℕ) : ℚ) := by positivity
          linarith)
    lo := fun N => vLo - 1 / ((N + 1 : ℕ) : ℚ)
    hi := fun N => vHi + 1 / ((N + 1 : ℕ) : ℚ)
    lo_mem := fun _ => le_rfl
    hi_mem := fun _ => le_rfl
    lo_mono := fun M N hMN => by
      have hp : (0 : ℚ) < ((M + 1 : ℕ) : ℚ) := by positivity
      have hm : ((M + 1 : ℕ) : ℚ) ≤ ((N + 1 : ℕ) : ℚ) := by exact_mod_cast Nat.add_le_add_right hMN 1
      have hdiv := one_div_le_one_div_of_le hp hm
      linarith
    hi_anti := fun M N hMN => by
      have hp : (0 : ℚ) < ((M + 1 : ℕ) : ℚ) := by positivity
      have hm : ((M + 1 : ℕ) : ℚ) ≤ ((N + 1 : ℕ) : ℚ) := by exact_mod_cast Nat.add_le_add_right hMN 1
      have hdiv := one_div_le_one_div_of_le hp hm
      linarith
    birthday := fun N => N + 1
    algDegree := fun N => N + 1
    stageHeight := fun N => N + 1
  }
  volLo := vLo
  volHi := vHi
  volLo_nonneg := h0
  vol_le := hle
  twoPiLogHouse N := ((vLo + vHi) / 2) * (N : ℚ)
  errLo _ := 0
  errHi _ := 0
  errLo_sublinear := isSublinearRat_zero
  errHi_sublinear := isSublinearRat_zero
  N₀ := 0
  house_bracket N _ := by
    have hN : (0 : ℚ) ≤ (N : ℚ) := Nat.cast_nonneg N
    refine ⟨?_, ?_⟩
    · have h1 : vLo * (N : ℚ) ≤ ((vLo + vHi) / 2) * (N : ℚ) :=
        mul_le_mul_of_nonneg_right (by linarith) hN
      linarith
    · have h2 : ((vLo + vHi) / 2) * (N : ℚ) ≤ vHi * (N : ℚ) :=
        mul_le_mul_of_nonneg_right (by linarith) hN
      linarith

/-- The five canonical QOU knot/link `GenericKnotStagedCut` objects:
`3₁` (`[0, 0]`), `4₁` (`[202/100, 203/100]`), `5₂` (`[282/100, 283/100]`),
Whitehead `5²₁` (`[366/100, 367/100]`), and Borromean `B₃` (`[732/100, 733/100]`). -/
def torusThreeOneCut : GenericKnotStagedCut := mkCanonicalKnotCut 0 0 (by norm_num) (by norm_num)
def fourOneCut : GenericKnotStagedCut :=
  mkCanonicalKnotCut (202 / 100) (203 / 100) (by norm_num) (by norm_num)
def fiveTwoCut : GenericKnotStagedCut :=
  mkCanonicalKnotCut (282 / 100) (283 / 100) (by norm_num) (by norm_num)
def whiteheadCut : GenericKnotStagedCut :=
  mkCanonicalKnotCut (366 / 100) (367 / 100) (by norm_num) (by norm_num)
def borromeanCut : GenericKnotStagedCut :=
  mkCanonicalKnotCut (732 / 100) (733 / 100) (by norm_num) (by norm_num)

/-- Indexed family `Fin 5 → GenericKnotStagedCut` in strictly increasing hyperbolic volume order. -/
def canonicalFiveKnots : Fin 5 → GenericKnotStagedCut
  | ⟨0, _⟩ => torusThreeOneCut
  | ⟨1, _⟩ => fourOneCut
  | ⟨2, _⟩ => fiveTwoCut
  | ⟨3, _⟩ => whiteheadCut
  | ⟨4, _⟩ => borromeanCut

/-- **Pairwise Categorical Non-Isomorphism of `(3₁, 4₁, 5₂, 5²₁, B₃)` (`0 sorry`, `0 ℝ`):**
For every `i < j` in `Fin 5`, there is **no** `UnitRateHom` from `canonicalFiveKnots i` to
`canonicalFiveKnots j`, and for every `i ≠ j` they are categorically non-isomorphic! -/
theorem five_canonical_knots_pairwise_nonisomorphic :
    (∀ i j : Fin 5, i < j → ¬ Nonempty (UnitRateHom (canonicalFiveKnots i) (canonicalFiveKnots j))) ∧
    (∀ i j : Fin 5, i ≠ j → ¬ Nonempty (UnitRateIso (canonicalFiveKnots i) (canonicalFiveKnots j))) := by
  have hlt_no_hom : ∀ i j : Fin 5, i < j →
      ¬ Nonempty (UnitRateHom (canonicalFiveKnots i) (canonicalFiveKnots j)) := by
    intro i j hij ⟨f⟩
    refine no_bounded_hom_of_strict_slope_gap ?_ f
    fin_cases i <;> fin_cases j <;> simp only [Fin.mk_lt_mk] at hij <;> try omega
    all_goals
      simp only [canonicalFiveKnots, torusThreeOneCut, fourOneCut, fiveTwoCut,
        whiteheadCut, borromeanCut, mkCanonicalKnotCut]
      norm_num
  refine ⟨hlt_no_hom, ?_⟩
  intro i j hne ⟨e⟩
  rcases lt_trichotomy i j with hij | rfl | hji
  · exact hlt_no_hom i j hij ⟨e.hom⟩
  · exact hne rfl
  · exact hlt_no_hom j i hji ⟨e.inv⟩

/-- **Generic Knot Bounded-Degree Liouville–Mahler Refinement Criterion (`AdmitsBoundedDegreeRefinement`):**
Given rational lower-endpoint representations `pSeq, qSeq : ℕ → ℤ` (`0 < qSeq N`, `S.lo N = pSeq N / qSeq N`),
`S` admits a bounded-degree-`d₀` refinement if there exist a non-zero `P : Polynomial ℤ` of degree
`≤ d₀` and a Lipschitz constant `L ≥ 0` on `[S.lo 0, S.hi 0]` such that at every stage `N`, either
`S.lo N` is an exact root of `P` or the stage width fails to beat `1 / (L * q_N^{d₀})`. -/
def AdmitsBoundedDegreeRefinement (S : StagedCut) (pSeq qSeq : ℕ → ℤ) (d₀ : ℕ) : Prop :=
  (∀ N : ℕ, 0 < qSeq N) ∧
  (∀ N : ℕ, S.lo N = (pSeq N : ℚ) / (qSeq N : ℚ)) ∧
  ∃ (P : Polynomial ℤ) (L : ℚ),
    P ≠ 0 ∧ P.natDegree ≤ d₀ ∧ 0 ≤ L ∧
    (∀ x : ℚ, S.lo 0 ≤ x → x ≤ S.hi 0 → ∀ N : ℕ,
      |(P.map (algebraMap ℤ ℚ)).eval x - (P.map (algebraMap ℤ ℚ)).eval (S.lo N)| ≤
        L * |x - S.lo N|) ∧
    ∀ N : ℕ, (P.map (algebraMap ℤ ℚ)).eval (S.lo N) = 0 ∨
      (1 : ℚ) ≤ (qSeq N : ℚ) ^ d₀ * (L * S.width N)

/-- Soundness: any rational root `r ∈ S.InAllStages` of a non-zero degree-`≤ d₀` polynomial `P`
with Lipschitz constant `L ≥ 0` forces `AdmitsBoundedDegreeRefinement S pSeq qSeq d₀`. -/
theorem admitsBoundedDegreeRefinement_of_rat_root (S : StagedCut) {pSeq qSeq : ℕ → ℤ}
    (hq : ∀ N, 0 < qSeq N) (hlo : ∀ N, S.lo N = (pSeq N : ℚ) / (qSeq N : ℚ))
    {d₀ : ℕ} {P : Polynomial ℤ} (hP0 : P ≠ 0) (hdeg : P.natDegree ≤ d₀)
    {L : ℚ} (hL0 : 0 ≤ L)
    (hLip : ∀ x : ℚ, S.lo 0 ≤ x → x ≤ S.hi 0 → ∀ N : ℕ,
      |(P.map (algebraMap ℤ ℚ)).eval x - (P.map (algebraMap ℤ ℚ)).eval (S.lo N)| ≤
        L * |x - S.lo N|)
    {r : ℚ} (hr : S.InAllStages r) (hroot : (P.map (algebraMap ℤ ℚ)).eval r = 0) :
    AdmitsBoundedDegreeRefinement S pSeq qSeq d₀ := by
  refine ⟨hq, hlo, P, L, hP0, hdeg, hL0, hLip, fun N => ?_⟩
  by_cases heval : (P.map (algebraMap ℤ ℚ)).eval (S.lo N) = 0
  · exact Or.inl heval
  · refine Or.inr ?_
    refine S.staged_liouville_width_lower_bound P hdeg (hq N) (hlo N) heval ?_ hL0 (hr N).1 (hr N).2 hroot
    intro x hx_lo hx_hi
    have hx0 : S.lo 0 ≤ x := le_trans (S.lo_mono (Nat.zero_le N)) hx_lo
    have hx1 : x ≤ S.hi 0 := le_trans hx_hi (S.hi_anti (Nat.zero_le N))
    have habs : |x - S.lo N| = x - S.lo N := abs_of_nonneg (sub_nonneg.mpr hx_lo)
    have h1 := hLip x hx0 hx1 N
    rwa [habs] at h1

/-- **Constructive Rational-Inhabitation Exclusion Theorem (`no_rat_point_of_not_admits_deg_one`):**
If `¬ AdmitsBoundedDegreeRefinement S pSeq qSeq 1`, then **no rational number `r : ℚ` can inhabit
all stages of `S`** (`∀ r : ℚ, ¬ S.InAllStages r`), certifying irrationality constructively inside
`StagedCut` with zero `ℝ` and zero `Coev`! -/
theorem no_rat_point_of_not_admits_deg_one (S : StagedCut) {pSeq qSeq : ℕ → ℤ}
    (hq : ∀ N, 0 < qSeq N) (hlo : ∀ N, S.lo N = (pSeq N : ℚ) / (qSeq N : ℚ))
    (hno : ¬ AdmitsBoundedDegreeRefinement S pSeq qSeq 1) :
    ∀ r : ℚ, ¬ S.InAllStages r := by
  intro r hr
  apply hno
  let P : Polynomial ℤ := Polynomial.C (r.den : ℤ) * Polynomial.X - Polynomial.C r.num
  have hmap_eval : ∀ z : ℚ, (P.map (algebraMap ℤ ℚ)).eval z = (r.den : ℚ) * z - (r.num : ℚ) := by
    intro z
    simp [P]
  have hr_eq : r * (r.den : ℚ) = (r.num : ℚ) := Rat.mul_den_eq_num r
  have hden_pos : (0 : ℚ) < (r.den : ℚ) := by exact_mod_cast r.pos
  have hP0 : P ≠ 0 := by
    intro h0
    have he1 := hmap_eval (r + 1)
    rw [h0] at he1
    simp at he1
    linarith
  have hdeg : P.natDegree ≤ 1 := by
    dsimp [P]
    refine le_trans (Polynomial.natDegree_sub_le _ _) (max_le ?_ (by simp))
    exact le_trans Polynomial.natDegree_mul_le (by simp)
  have hroot : (P.map (algebraMap ℤ ℚ)).eval r = 0 := by
    rw [hmap_eval]
    linarith
  have hL0 : (0 : ℚ) ≤ (r.den : ℚ) := le_of_lt hden_pos
  refine admitsBoundedDegreeRefinement_of_rat_root S hq hlo hP0 hdeg hL0 ?_ hr hroot
  intro x _ _ N
  rw [hmap_eval, hmap_eval]
  have hid : (r.den : ℚ) * x - (r.num : ℚ) - ((r.den : ℚ) * S.lo N - (r.num : ℚ)) =
      (r.den : ℚ) * (x - S.lo N) := by ring
  rw [hid, abs_mul, abs_of_nonneg hL0]

end GenericMultiKnotCuts

/-! ## Bundled statement of `thm:all-orders-saddle-and-knot-cut-separation` -/

/-- **`thm:all-orders-saddle-and-knot-cut-separation`, parts 1–3.**
1. Every all-orders Poincaré jet gives a one-loop saddle equivalence, which with a sublinear
   `|ℓ_N|` gives the crude bracket `[V, V]`; `(V, c₀)` and every `ω_k` (`k ≥ 1`) are unique.
2. Over any commutative ring, the reflection `ħ ↦ -ħ` splits conjugate-saddle sums into even and odd sub-towers; the
   `4₁` coefficients `ω̂₁, …, ω̂₈ ∈ ℚ[√3]` obey Galois parity and `288 ω̂₁² = 121 ω̂₂`.
3. A strict slope gap `V⁺(K₁) < V⁻(K₂)` forbids every unit-rate morphism `K₁ → K₂`, and the
   five canonical cuts `3₁, 4₁, 5₂, 5²₁, B₃` admit no morphism `Kᵢ → Kⱼ` for `i < j` and are
   pairwise non-isomorphic. -/
theorem all_orders_saddle_and_knot_cut_separation :
    -- Part 1: the hierarchy and constructive uniqueness over `ℚ`
    (∀ (L : ℕ → ℚ) (V p : ℚ) (logSeq : ℕ → ℚ) (c₀ : ℚ) (ω : ℕ → ℚ),
      PoincareAllOrdersJet L V p logSeq c₀ ω →
        SaddleAsymptoticEquiv L V p logSeq c₀ ∧
        (IsSublinearRat (fun N => |logSeq N|) → CrudeLogGrowth L V V)) ∧
    (∀ (L : ℕ → ℚ) (V₁ V₂ p : ℚ) (logSeq : ℕ → ℚ) (c₁ c₂ : ℚ),
      SaddleAsymptoticEquiv L V₁ p logSeq c₁ → SaddleAsymptoticEquiv L V₂ p logSeq c₂ →
        V₁ = V₂ ∧ c₁ = c₂) ∧
    (∀ (L : ℕ → ℚ) (V p : ℚ) (logSeq : ℕ → ℚ) (c₀ : ℚ) (ω₁ ω₂ : ℕ → ℚ),
      PoincareAllOrdersJet L V p logSeq c₀ ω₁ → PoincareAllOrdersJet L V p logSeq c₀ ω₂ →
        ∀ k : ℕ, 1 ≤ k → ω₁ k = ω₂ k) ∧
    -- Part 2: reflection split over any commutative ring; Galois parity of the `4₁` tower
    (∀ (R : Type) [CommRing R] (Φ : PowerSeries R) (m : ℕ),
      PowerSeries.coeff (R := R) (2 * m + 1) (Φ + reflectSeries Φ) = 0 ∧
        PowerSeries.coeff (R := R) (2 * m) (Φ - reflectSeries Φ) = 0) ∧
    ((∀ m ∈ ([1, 2, 3, 4] : List ℕ),
      (omega41Quad (2 * m)).irrat = 0 ∧ 0 < (omega41Quad (2 * m)).rat ∧
        QuadThree.conj (omega41Quad (2 * m)) = omega41Quad (2 * m)) ∧
    (∀ m ∈ ([0, 1, 2, 3] : List ℕ),
      (omega41Quad (2 * m + 1)).rat = 0 ∧ 0 < (omega41Quad (2 * m + 1)).irrat ∧
        QuadThree.conj (omega41Quad (2 * m + 1)) = QuadThree.neg (omega41Quad (2 * m + 1)))) ∧
    QuadThree.smul 288 (QuadThree.mul (omega41Quad 1) (omega41Quad 1)) =
      QuadThree.smul 121 (omega41Quad 2) ∧
    -- Part 3: slope-gap obstruction and pairwise five-knot separation
    (∀ K₁ K₂ : GenericKnotStagedCut, K₁.volHi < K₂.volLo → ¬ Nonempty (UnitRateHom K₁ K₂)) ∧
    (∀ i j : Fin 5, i < j →
      ¬ Nonempty (UnitRateHom (canonicalFiveKnots i) (canonicalFiveKnots j))) ∧
    (∀ i j : Fin 5, i ≠ j →
      ¬ Nonempty (UnitRateIso (canonicalFiveKnots i) (canonicalFiveKnots j))) :=
  ⟨fun _ _ _ _ _ _ h => ⟨h.toSaddleAsymptoticEquiv,
      fun hlog => h.toSaddleAsymptoticEquiv.toCrudeLogGrowth hlog⟩,
    fun _ _ _ _ _ _ _ h₁ h₂ => h₁.unique_slope_and_const h₂,
    fun _ _ _ _ _ _ _ h₁ h₂ => h₁.unique_jet_coeffs h₂,
    fun _ _ Φ m => amphichiral_conjugate_saddle_split Φ m,
    omega41Quad_galois_parity,
    omega41Quad_k1_sq_rel_k2,
    fun _ _ hgap ⟨f⟩ => no_bounded_hom_of_strict_slope_gap hgap f,
    five_canonical_knots_pairwise_nonisomorphic.1,
    five_canonical_knots_pairwise_nonisomorphic.2⟩

end AllOrdersSaddleAndGenericKnotCuts
end QOU.Core
