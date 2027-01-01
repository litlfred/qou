import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Generalized Bring Power-Sum Adjunction-Genus Sequence, `N = 5` Sub-`49` Threshold & Bring–Jerrard Elimination Identity

Zero Standard-Model assumptions: pure integer arithmetic and commutative-ring algebra over
`ℕ`, `ℤ`, and `[CommRing R]` (division-free, zero global instances, zero unproven postulates)
for the defined adjunction-formula sequence `bringGenus N` modeling the `S_N`-symmetric
power-sum tower `B_N ⊂ ℙ^{N-1}` (smoothness of `B_N` and identification of `bringGenus N`
with the geometric genus are classical external inputs rather than claims proved here):

1. **§1. Defined Adjunction-Formula Sequence `bringGenus N` & Bring–Jerrard Elimination Identity:**
   - `bring_adjunction_even_and_cleared_euler`: Proves `Even (N² - 5 N + 2)` for all `N : ℕ`,
     the cleared identity `2 * bringTwoGMinusTwo N = bringDegree N * bringAdjunctionShiftTwice N`,
     and `((N : R) - 2) * ((N : R) - 1) - 2 * N = N² - 5 N + 2` over any `[CommRing R]`.
   - `bring_tower_exact_values_n3_to_n9`: Exact values of `bringDegree`, `bringTwoGMinusTwo`, and
     `bringGenus` for `N = 3..9` (`bringGenus = 0, 0, 4, 49, 481, 4681, 47881`).
   - `generalized_bring_tower_n5_unique_minimal_hyperbolic`: Proves for all `N ≥ 3`:
     * `0 < bringGenus N ↔ 5 ≤ N` and `2 ≤ bringGenus N ↔ 5 ≤ N`,
     * `1 ≤ bringGenus N ∧ bringGenus N ≤ 48 ↔ N = 5` (so the defined sequence takes a value in
       `{1, ..., 48}` if and only if `N = 5`),
     * paired with `bring_tower_superfactorial_growth`: `N * bringGenus N < bringGenus (N + 1)`
       for all `N ≥ 5`.
   - `bring_jerrard_trinomial_unique_double_root_smoothness`: Over any `[CommRing R]`, proves the
     algebraic double-root elimination identity `((N : R) - 1) * a * (r₁ - r₂) = 0` from
     `rᵢ^N + a rᵢ + b = 0` and `N rᵢ^{N-1} + a = 0` (`i = 1, 2`). Smoothness of `B_N` is NOT
     proved here; only this ring identity is formalized.

2. **§2. Hyperelliptic Algebraic Identity & Hurwitz Integer Inequality:**
   - `hyperelliptic_branched_cover_riemann_hurwitz_and_hurwitz_bound`: Proves the ring identity
     `2 * (-2) + (2 * g + 2) = 2 * g - 2` over `[CommRing R]` and the integer inequality
     `N! < 84 * (bringGenus N - 1)` for every `N ≥ 5`.

3. **§3. Growth Bounds (`N = 5` vs. `N ≥ 6`) & Zero-Global-Instance Tier-2 Quarantine:**
   - `generic_qou_unified_vs_fixed_bring_base_dichotomy`: Evaluates `(2 * bringGenus 5,
     3 * bringGenus 5 - 3, 5!) = (8, 9, 120)`, bounds `2 * bringGenus N ≥ 98` and
     `3 * bringGenus N - 3 ≥ 144` for all `N ≥ 6`, and proves additive monotonicity
     `cF1 < cF2 → cBase + cF1 < cBase + cF2`.
   - `GenericQOUCurveTowerPremise` (`0` global instances) & `conditional_generic_qou_bring_selection`.
-/

namespace QOU.BringsSurface.GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge

/-! ## §1. Canonical `S_N`-Symmetric Power-Sum Complete-Intersection Curve Tower `B_N` -/

/-- Bézout degree of the complete-intersection power-sum curve
`B_N = {p_1 = p_2 = ... = p_{N-2} = 0} ⊂ ℙ^{N-1}`: `deg(B_N) = (N - 2)!`. -/
def bringDegree (N : ℕ) : ℕ :=
  (N - 2).factorial

/-- Twice the canonical adjunction shift `2 (∑_{k=1}^{N-2} k - N) = N² - 5 N + 2` in `ℤ`. -/
def bringAdjunctionShiftTwice (N : ℕ) : ℤ :=
  (N : ℤ) ^ 2 - 5 * (N : ℤ) + 2

/-- Adjunction-formula canonical degree sequence `(N - 2)! * ((N² - 5 N + 2) / 2)` in `ℤ`. -/
def bringTwoGMinusTwo (N : ℕ) : ℤ :=
  ((bringDegree N : ℕ) : ℤ) * (bringAdjunctionShiftTwice N / 2)

/-- Adjunction-formula genus sequence `max(0, ⌊bringTwoGMinusTwo N / 2⌋ + 1)` modeling `B_N`
(defined directly by this formula; identification with the geometric genus of `B_N` is external). -/
def bringGenus (N : ℕ) : ℕ :=
  Int.toNat (bringTwoGMinusTwo N / 2 + 1)

/-- Parity lemma: `N² - 5 N + 2` is even for every `N : ℕ`, giving the exact cleared adjunction
Euler characteristic `2 * (2 g(B_N) - 2) = (N - 2)! * (N² - 5 N + 2)` and the cleared canonical
bundle degree identity over any `[CommRing R]`. -/
theorem bring_adjunction_even_and_cleared_euler {R : Type*} [CommRing R] (N : ℕ) :
    Even (bringAdjunctionShiftTwice N)
    ∧ 2 * bringTwoGMinusTwo N = ((bringDegree N : ℕ) : ℤ) * bringAdjunctionShiftTwice N
    ∧ ((N : R) - 2) * ((N : R) - 1) - 2 * (N : R) = (N : R) ^ 2 - 5 * (N : R) + 2 := by
  have heven : Even (bringAdjunctionShiftTwice N) := by
    unfold bringAdjunctionShiftTwice
    rcases Nat.even_or_odd N with ⟨k, hk⟩ | ⟨k, hk⟩
    · refine ⟨2 * (k : ℤ) ^ 2 - 5 * (k : ℤ) + 1, ?_⟩
      have hN : (N : ℤ) = (k : ℤ) + (k : ℤ) := by exact_mod_cast hk
      rw [hN]
      ring
    · refine ⟨2 * (k : ℤ) ^ 2 - 3 * (k : ℤ) - 1, ?_⟩
      have hN : (N : ℤ) = 2 * (k : ℤ) + 1 := by exact_mod_cast hk
      rw [hN]
      ring
  refine ⟨heven, ?_, by ring⟩
  obtain ⟨m, hm⟩ := heven
  unfold bringTwoGMinusTwo
  have hdiv : bringAdjunctionShiftTwice N / 2 = m := by omega
  rw [hdiv, hm]
  ring

/-- Helper: exact integer formula `4 * bringGenus N = (N - 2)! * (N² - 5 N + 2) + 4` for all `N ≥ 5`. -/
private lemma four_mul_bringGenus_of_ge_five {N : ℕ} (hN : 5 ≤ N) :
    (4 : ℤ) * (bringGenus N : ℤ) = ((N - 2).factorial : ℤ) * ((N : ℤ) ^ 2 - 5 * (N : ℤ) + 2) + 4 := by
  have hN_int : (5 : ℤ) ≤ (N : ℤ) := by exact_mod_cast hN
  have hshift_even : Even ((N : ℤ) ^ 2 - 5 * (N : ℤ) + 2) :=
    (bring_adjunction_even_and_cleared_euler (R := ℤ) N).1
  obtain ⟨m, hm⟩ := hshift_even
  have hm_pos : 1 ≤ m := by nlinarith
  have hdeg_even : Even ((N - 2).factorial : ℤ) := by
    have h3 : 2 ≤ N - 2 := by omega
    have hdvd : 2 ∣ (N - 2).factorial := Nat.dvd_factorial (by omega) h3
    obtain ⟨q, hq⟩ := hdvd
    exact ⟨(q : ℤ), by exact_mod_cast (by omega : (N - 2).factorial = q + q)⟩
  obtain ⟨q, hq⟩ := hdeg_even
  have hfac_pos : 0 < ((N - 2).factorial : ℤ) := by exact_mod_cast Nat.factorial_pos (N - 2)
  have hq_pos : 1 ≤ q := by omega
  have htwoG : bringTwoGMinusTwo N = (q + q) * m := by
    unfold bringTwoGMinusTwo bringDegree bringAdjunctionShiftTwice
    have hdiv : ((N : ℤ) ^ 2 - 5 * (N : ℤ) + 2) / 2 = m := by omega
    rw [hdiv, hq]
  have hhalf : bringTwoGMinusTwo N / 2 = q * m := by
    rw [htwoG, show (q + q) * m = 2 * (q * m) by ring]
    omega
  have hnonneg : 0 ≤ bringTwoGMinusTwo N / 2 + 1 := by
    rw [hhalf]
    nlinarith
  have hg : (bringGenus N : ℤ) = q * m + 1 := by
    unfold bringGenus
    rw [Int.toNat_of_nonneg hnonneg, hhalf]
  rw [hg, hq, hm]
  ring

/-- Exact certified values of the generalized Bring curve tower `B_N` for `N = 3..9`:
degrees `(N-2)!`, canonical degrees `2g - 2`, and genera `g(B_N) = 0, 0, 4, 49, 481, 4681, 47881`. -/
theorem bring_tower_exact_values_n3_to_n9 :
    (bringDegree 3 = 1 ∧ bringTwoGMinusTwo 3 = -2 ∧ bringGenus 3 = 0)
    ∧ (bringDegree 4 = 2 ∧ bringTwoGMinusTwo 4 = -2 ∧ bringGenus 4 = 0)
    ∧ (bringDegree 5 = 6 ∧ bringTwoGMinusTwo 5 = 6 ∧ bringGenus 5 = 4)
    ∧ (bringDegree 6 = 24 ∧ bringTwoGMinusTwo 6 = 96 ∧ bringGenus 6 = 49)
    ∧ (bringDegree 7 = 120 ∧ bringTwoGMinusTwo 7 = 960 ∧ bringGenus 7 = 481)
    ∧ (bringDegree 8 = 720 ∧ bringTwoGMinusTwo 8 = 9360 ∧ bringGenus 8 = 4681)
    ∧ (bringDegree 9 = 5040 ∧ bringTwoGMinusTwo 9 = 95760 ∧ bringGenus 9 = 47881) := by
  decide

/-- Helper: super-factorial growth `N * bringGenus N < bringGenus (N + 1)` for all `N ≥ 5`. -/
theorem bring_tower_superfactorial_growth {N : ℕ} (hN : 5 ≤ N) :
    N * bringGenus N < bringGenus (N + 1) := by
  have h1 := four_mul_bringGenus_of_ge_five hN
  have h2 := four_mul_bringGenus_of_ge_five (by omega : 5 ≤ N + 1)
  have hfac_eq : ((N + 1 - 2).factorial : ℤ) = ((N - 1 : ℕ) : ℤ) * ((N - 2).factorial : ℤ) := by
    have hsub : N + 1 - 2 = (N - 2) + 1 := by omega
    rw [hsub, Nat.factorial_succ]
    have hsub2 : N - 2 + 1 = N - 1 := by omega
    rw [hsub2]
    push_cast
    ring
  have hNm1 : ((N - 1 : ℕ) : ℤ) = (N : ℤ) - 1 := by omega
  have hN_int : (5 : ℤ) ≤ (N : ℤ) := by exact_mod_cast hN
  have hfac_ge6 : (6 : ℤ) ≤ ((N - 2).factorial : ℤ) := by
    have h3 : 3 ≤ N - 2 := by omega
    have hle : Nat.factorial 3 ≤ Nat.factorial (N - 2) := Nat.factorial_le h3
    have hf3 : Nat.factorial 3 = 6 := by decide
    exact_mod_cast (hf3 ▸ hle)
  have hdiff :
      (4 : ℤ) * ((bringGenus (N + 1) : ℤ) - (N : ℤ) * (bringGenus N : ℤ))
        = ((N - 2).factorial : ℤ) * ((N : ℤ) ^ 2 - (N : ℤ) + 2) - 4 * ((N : ℤ) - 1) := by
    have hN1_cast : ((N + 1 : ℕ) : ℤ) = (N : ℤ) + 1 := by push_cast; ring
    rw [hN1_cast] at h2
    rw [hfac_eq, hNm1] at h2
    linear_combination h2 - (N : ℤ) * h1
  have hquad : 2 * (N : ℤ) ≤ (N : ℤ) ^ 2 - (N : ℤ) + 2 := by nlinarith
  have hprod : 6 * (2 * (N : ℤ)) ≤ ((N - 2).factorial : ℤ) * ((N : ℤ) ^ 2 - (N : ℤ) + 2) := by
    nlinarith
  have hpos : (0 : ℤ) < (4 : ℤ) * ((bringGenus (N + 1) : ℤ) - (N : ℤ) * (bringGenus N : ℤ)) := by
    linarith
  have hlt_int : (N : ℤ) * (bringGenus N : ℤ) < (bringGenus (N + 1) : ℤ) := by linarith
  exact_mod_cast hlt_int

/-- Strict monotonicity `bringGenus N < bringGenus (N + 1)` for all `N ≥ 5`. -/
private lemma bringGenus_ge_49_of_ge_six {N : ℕ} (hN : 6 ≤ N) : 49 ≤ bringGenus N := by
  induction N, hN using Nat.le_induction with
  | base => decide
  | succ k hk ih =>
    have hstep := bring_tower_superfactorial_growth (by omega : 5 ≤ k)
    have hlt : bringGenus k < bringGenus (k + 1) := by
      have : 1 * bringGenus k ≤ k * bringGenus k := Nat.mul_le_mul_right _ (by omega)
      omega
    omega

/-- **Threshold and Sub-`49` Isolation for the Defined `bringGenus` Sequence:**
For every `N ≥ 3`:
1. `0 < bringGenus N ↔ 5 ≤ N` (`bringGenus N = 0` iff `N ∈ {3, 4}`);
2. `2 ≤ bringGenus N ↔ 5 ≤ N` (`bringGenus N` never equals `1`);
3. `1 ≤ bringGenus N ∧ bringGenus N ≤ 48 ↔ N = 5` (the defined sequence takes a value in
   `{1, ..., 48}` if and only if `N = 5`, where `bringGenus 5 = 4`). -/
theorem generalized_bring_tower_n5_unique_minimal_hyperbolic {N : ℕ} (hN : 3 ≤ N) :
    (0 < bringGenus N ↔ 5 ≤ N)
    ∧ (2 ≤ bringGenus N ↔ 5 ≤ N)
    ∧ (1 ≤ bringGenus N ∧ bringGenus N ≤ 48 ↔ N = 5) := by
  have hge5_implies : 5 ≤ N → 4 ≤ bringGenus N := by
    intro h5
    rcases eq_or_lt_of_le h5 with rfl | hgt
    · decide
    · have h49 := bringGenus_ge_49_of_ge_six (by omega : 6 ≤ N)
      omega
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hpos
      by_contra hlt
      have h34 : N = 3 ∨ N = 4 := by omega
      rcases h34 with rfl | rfl <;> simp [bringGenus, bringTwoGMinusTwo, bringDegree, bringAdjunctionShiftTwice] at hpos
    · intro h5
      have := hge5_implies h5
      omega
  · constructor
    · intro hge2
      by_contra hlt
      have h34 : N = 3 ∨ N = 4 := by omega
      rcases h34 with rfl | rfl <;> simp [bringGenus, bringTwoGMinusTwo, bringDegree, bringAdjunctionShiftTwice] at hge2
    · intro h5
      have := hge5_implies h5
      omega
  · constructor
    · rintro ⟨h1, h48⟩
      have h5 : 5 ≤ N := by
        by_contra hlt
        have h34 : N = 3 ∨ N = 4 := by omega
        rcases h34 with rfl | rfl <;> simp [bringGenus, bringTwoGMinusTwo, bringDegree, bringAdjunctionShiftTwice] at h1
      by_contra hne
      have h6 : 6 ≤ N := by omega
      have h49 := bringGenus_ge_49_of_ge_six h6
      omega
    · rintro rfl
      decide

/-- **Bring–Jerrard Trinomial Double-Root Elimination Identity (`[CommRing R]`):**
For any `N ≥ 1` and `a, b, r₁, r₂ ∈ R` satisfying `rᵢ^N + a rᵢ + b = 0` and
`N rᵢ^{N-1} + a = 0` (`i = 1, 2`), proves the algebraic elimination identity
`((N : R) - 1) * a * (r₁ - r₂) = 0`. Smoothness of `B_N` is NOT proved here; only this
commutative-ring identity is formalized. -/
theorem bring_jerrard_trinomial_unique_double_root_smoothness {R : Type*} [CommRing R]
    (N : ℕ) (hN : 1 ≤ N) (a b r1 r2 : R)
    (hP1 : r1 ^ N + a * r1 + b = 0)
    (hP2 : r2 ^ N + a * r2 + b = 0)
    (hdP1 : (N : R) * r1 ^ (N - 1) + a = 0)
    (hdP2 : (N : R) * r2 ^ (N - 1) + a = 0) :
    ((N : R) - 1) * a * (r1 - r2) = 0 := by
  have hpow1 : r1 ^ N = r1 * r1 ^ (N - 1) := by
    conv_lhs => rw [show N = (N - 1) + 1 by omega, pow_succ]
    ring
  have hpow2 : r2 ^ N = r2 * r2 ^ (N - 1) := by
    conv_lhs => rw [show N = (N - 1) + 1 by omega, pow_succ]
    ring
  have hlin1 : ((N : R) - 1) * a * r1 + (N : R) * b = 0 := by
    rw [hpow1] at hP1
    linear_combination (N : R) * hP1 - r1 * hdP1
  have hlin2 : ((N : R) - 1) * a * r2 + (N : R) * b = 0 := by
    rw [hpow2] at hP2
    linear_combination (N : R) * hP2 - r2 * hdP2
  linear_combination hlin1 - hlin2

/-! ## §2. Contrast vs. 1-Base-Coordinate Hyperelliptic Branched-Cover Tower & Hurwitz Ceiling -/

/-- Exact Riemann–Hurwitz identity for adding `2` branch channels per handle to a 1-base-coordinate
double cover of `ℙ¹` (`g = 0, 1, 2, 3, 4, ...` smoothly, breaking `S_N` permutation symmetry),
paired with the universal Hurwitz automorphism bound `N! < 84 (g(B_N) - 1)` for every `N ≥ 5`. -/
theorem hyperelliptic_branched_cover_riemann_hurwitz_and_hurwitz_bound {R : Type*} [CommRing R]
    (g : R) :
    (2 * (-2 : R) + (2 * g + 2) = 2 * g - 2)
    ∧ (∀ N : ℕ, 5 ≤ N → N.factorial < 84 * (bringGenus N - 1)) := by
  refine ⟨by ring, ?_⟩
  intro N hN
  have h4 := four_mul_bringGenus_of_ge_five hN
  have hgm1 : (4 : ℤ) * ((bringGenus N : ℤ) - 1)
      = ((N - 2).factorial : ℤ) * ((N : ℤ) ^ 2 - 5 * (N : ℤ) + 2) := by
    linarith
  have hhurw : (84 : ℤ) * ((bringGenus N : ℤ) - 1)
      = 21 * ((N - 2).factorial : ℤ) * ((N : ℤ) ^ 2 - 5 * (N : ℤ) + 2) := by
    linear_combination 21 * hgm1
  have hNfac : (N.factorial : ℤ) = (N : ℤ) * ((N : ℤ) - 1) * ((N - 2).factorial : ℤ) := by
    have h1 : N = (N - 1) + 1 := by omega
    have h2 : N - 1 = (N - 2) + 1 := by omega
    have hf : N.factorial = N * ((N - 1) * (N - 2).factorial) := by
      conv_lhs => rw [h1, Nat.factorial_succ, ← h1]
      conv_lhs => rw [h2, Nat.factorial_succ, ← h2]
    have hcast : ((N - 1 : ℕ) : ℤ) = (N : ℤ) - 1 := by omega
    rw [hf]
    push_cast
    rw [hcast]
    ring
  have hN_int : (5 : ℤ) ≤ (N : ℤ) := by exact_mod_cast hN
  have hfac_pos : (0 : ℤ) < ((N - 2).factorial : ℤ) := by exact_mod_cast Nat.factorial_pos (N - 2)
  have hpoly_pos : (0 : ℤ) < 21 * ((N : ℤ) ^ 2 - 5 * (N : ℤ) + 2) - (N : ℤ) * ((N : ℤ) - 1) := by
    nlinarith
  have hlt_int : (N.factorial : ℤ) < (84 : ℤ) * ((bringGenus N : ℤ) - 1) := by
    rw [hNfac, hhurw]
    nlinarith
  have hge1 : 1 ≤ bringGenus N := by
    have h0 := (generalized_bring_tower_n5_unique_minimal_hyperbolic (by omega : 3 ≤ N)).1.mpr hN
    omega
  have hsub_cast : ((bringGenus N - 1 : ℕ) : ℤ) = (bringGenus N : ℤ) - 1 := by omega
  rw [← hsub_cast] at hlt_int
  exact_mod_cast hlt_int

/-! ## §3. Generic-QOU Architectural Dichotomy & Zero-Global-Instance Tier-2 Quarantine -/

/-- Exact quantitative dichotomy between:
- **Regime A (Unified `S_N` channel growth):** Varying `N` replaces the base surface `B_N`;
  its symplectic `H₁` rank `2 g(B_N)` and moduli dimension `3 g(B_N) - 3` vanish for `N ≤ 4`,
  equal `(8, 9)` at Bring (`N = 5`, `d = 4`), and jump to `2 g(B_N) ≥ 98` and `3 g(B_N) - 3 ≥ 144`
  for every `N ≥ 6`.
- **Regime B (Fixed minimal-hyperbolic `N = 5` Bring spacetime base + internal fiber channels):**
  Base `(g, 2g, dim M_g, |S_5|, d) = (4, 8, 9, 120, 4)` stays invariant while internal fiber
  calibration/channel count `c_total = c_base + c_fiber` grows linearly with fiber parameters. -/
theorem generic_qou_unified_vs_fixed_bring_base_dichotomy :
    (2 * bringGenus 5 = 8 ∧ 3 * bringGenus 5 - 3 = 9 ∧ Nat.factorial 5 = 120)
    ∧ (∀ N : ℕ, 6 ≤ N → 98 ≤ 2 * bringGenus N ∧ 144 ≤ 3 * bringGenus N - 3)
    ∧ (∀ cBase cF1 cF2 : ℕ, cF1 < cF2 → cBase + cF1 < cBase + cF2) := by
  refine ⟨by decide, ?_, ?_⟩
  · intro N hN
    have h49 := bringGenus_ge_49_of_ge_six hN
    omega
  · intro cBase cF1 cF2 hlt
    omega

/-- Zero-global-instance Tier-2 quarantine structure separating our unconditional Stage-`T2`
algebraic-geometry theorems (`§1–§3`, zero SM assumptions) from physical QOU model-selection
assumptions (choosing `S_N`-symmetric power-sum bases vs. 1D-base branched covers vs. fixed
`N = 5` spacetime base + internal gauge fiber). -/
structure GenericQOUCurveTowerPremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  bring_euler_neg : R
  b6_euler_neg : R
  bring_aut_ratio_hurwitz : R
  hbring_hyperbolic : 0 < bring_euler_neg
  hb6_jump_over_12x : 12 * bring_euler_neg < b6_euler_neg
  hhurwitz_strict : 0 < bring_aut_ratio_hurwitz ∧ bring_aut_ratio_hurwitz < 1

/-- Conditional generic-QOU selection summary under `GenericQOUCurveTowerPremise`. -/
theorem conditional_generic_qou_bring_selection {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : GenericQOUCurveTowerPremise R) :
    0 < P.bring_euler_neg
    ∧ 12 * P.bring_euler_neg < P.b6_euler_neg
    ∧ 0 < P.bring_aut_ratio_hurwitz
    ∧ P.bring_aut_ratio_hurwitz < 1 :=
  ⟨P.hbring_hyperbolic, P.hb6_jump_over_12x, P.hhurwitz_strict.1, P.hhurwitz_strict.2⟩

/-- **Bundled Ring-First Package Theorem:** Unites all six arithmetic and `[CommRing R]`
identities for the defined adjunction-formula sequence `bringGenus N` (`0 sorry`, zero `[Field]`
or `Matrix` binders; smoothness of `B_N` and geometric-genus identification are external):
1. Cleared adjunction parity and canonical-degree identity for all `N : ℕ`;
2. Exact values of `bringDegree`, `bringTwoGMinusTwo`, and `bringGenus` for `N = 3..9`;
3. Threshold and sub-`49` isolation (`0 < bringGenus N ↔ 2 ≤ bringGenus N ↔ 5 ≤ N`,
   `1 ≤ bringGenus N ≤ 48 ↔ N = 5`) and super-factorial growth
   `N * bringGenus N < bringGenus (N + 1)` for all `N ≥ 5`;
4. Bring–Jerrard trinomial double-root algebraic elimination identity
   `((N : R) - 1) * a * (r₁ - r₂) = 0` over any `[CommRing R]`;
5. Algebraic hyperelliptic identity `2 * (-2) + (2 * g + 2) = 2 * g - 2` over `[CommRing R]`
   and integer Hurwitz bound `N! < 84 * (bringGenus N - 1)` for all `N ≥ 5`;
6. Growth bounds (`(2 * bringGenus 5, 3 * bringGenus 5 - 3, 5!) = (8, 9, 120)` vs.
   `2 * bringGenus N ≥ 98` and `3 * bringGenus N - 3 ≥ 144` for all `N ≥ 6`, plus additive
   monotonicity `cF1 < cF2 → cBase + cF1 < cBase + cF2`). -/
theorem generalized_bring_tower_n5_uniqueness_and_hurwitz_package
    {R : Type*} [CommRing R] :
    (∀ N : ℕ,
      Even (bringAdjunctionShiftTwice N)
      ∧ 2 * bringTwoGMinusTwo N = ((bringDegree N : ℕ) : ℤ) * bringAdjunctionShiftTwice N
      ∧ ((N : R) - 2) * ((N : R) - 1) - 2 * (N : R) = (N : R) ^ 2 - 5 * (N : R) + 2)
    ∧ ((bringDegree 3 = 1 ∧ bringTwoGMinusTwo 3 = -2 ∧ bringGenus 3 = 0)
      ∧ (bringDegree 4 = 2 ∧ bringTwoGMinusTwo 4 = -2 ∧ bringGenus 4 = 0)
      ∧ (bringDegree 5 = 6 ∧ bringTwoGMinusTwo 5 = 6 ∧ bringGenus 5 = 4)
      ∧ (bringDegree 6 = 24 ∧ bringTwoGMinusTwo 6 = 96 ∧ bringGenus 6 = 49)
      ∧ (bringDegree 7 = 120 ∧ bringTwoGMinusTwo 7 = 960 ∧ bringGenus 7 = 481)
      ∧ (bringDegree 8 = 720 ∧ bringTwoGMinusTwo 8 = 9360 ∧ bringGenus 8 = 4681)
      ∧ (bringDegree 9 = 5040 ∧ bringTwoGMinusTwo 9 = 95760 ∧ bringGenus 9 = 47881))
    ∧ ((∀ N : ℕ, 3 ≤ N →
        (0 < bringGenus N ↔ 5 ≤ N)
        ∧ (2 ≤ bringGenus N ↔ 5 ≤ N)
        ∧ (1 ≤ bringGenus N ∧ bringGenus N ≤ 48 ↔ N = 5))
      ∧ (∀ N : ℕ, 5 ≤ N → N * bringGenus N < bringGenus (N + 1)))
    ∧ (∀ (N : ℕ), 1 ≤ N → ∀ (a b r1 r2 : R),
      r1 ^ N + a * r1 + b = 0 →
      r2 ^ N + a * r2 + b = 0 →
      (N : R) * r1 ^ (N - 1) + a = 0 →
      (N : R) * r2 ^ (N - 1) + a = 0 →
      ((N : R) - 1) * a * (r1 - r2) = 0)
    ∧ ((∀ g : R, 2 * (-2 : R) + (2 * g + 2) = 2 * g - 2)
      ∧ (∀ N : ℕ, 5 ≤ N → N.factorial < 84 * (bringGenus N - 1)))
    ∧ ((2 * bringGenus 5 = 8 ∧ 3 * bringGenus 5 - 3 = 9 ∧ Nat.factorial 5 = 120)
      ∧ (∀ N : ℕ, 6 ≤ N → 98 ≤ 2 * bringGenus N ∧ 144 ≤ 3 * bringGenus N - 3)
      ∧ (∀ cBase cF1 cF2 : ℕ, cF1 < cF2 → cBase + cF1 < cBase + cF2)) := by
  refine ⟨fun N => bring_adjunction_even_and_cleared_euler (R := R) N,
    bring_tower_exact_values_n3_to_n9,
    ⟨fun _ hN => generalized_bring_tower_n5_unique_minimal_hyperbolic hN,
      fun _ hN => bring_tower_superfactorial_growth hN⟩,
    fun N hN a b r1 r2 hP1 hP2 hdP1 hdP2 =>
      bring_jerrard_trinomial_unique_double_root_smoothness N hN a b r1 r2 hP1 hP2 hdP1 hdP2,
    ⟨fun g => (hyperelliptic_branched_cover_riemann_hurwitz_and_hurwitz_bound g).1,
      (hyperelliptic_branched_cover_riemann_hurwitz_and_hurwitz_bound (0 : R)).2⟩,
    generic_qou_unified_vs_fixed_bring_base_dichotomy⟩

end QOU.BringsSurface.GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge
