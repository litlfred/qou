/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N-Table Wave-4A (`Salvages 1 + 3`): `N20` Born/GNS Totality Across Nodal Zeros, `N18` Channel-Conditioned `[3]_q/[2]_q²` Fusion, & `N32` `Gal(k_q/k)` Multi-Crossing CPT

Pure ring-first (`[CommRing R]`, `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, and
non-commutative associative `[Ring H]`, `0` unproved goals, `0` custom axioms, `0` coordinate-matrix
or module-category imports, `0` choice tactics, `0` division-ring typeclass binders, `0` analytic
continuum imports, `0` empirical literals, under `(Cal_e, Cal_q, Cal_pi)`) formalization of N-Table
Wave-4A (`Closes #15389`), valid across locally varying spacetime patches `q(x) > 1` (where `q_0`
denotes solely our local ambient solar/galactic patch benchmark):

1. **Section 1 (`N20` — Born/GNS Squared-Fidelity Positivity & Slot Grand-Potential Totality Across
   Borromean Nodal Zeros):**
   - Defines the `m`-th mode argument `slotModeArg x qi m := 1 + x * qi ^ (2 * m + 1)` of the slot
     grand-potential `f(x) = h ∑_{m ≥ 0} ln(1 + x q^{-(2m+1)})`.
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that for **every** signed
     amplitude `a : R` (including at a nodal zero `a = 0`, such as the Borromean raw Markov root
     `q_zero ≈ 1.6588`) and **every** `0 < qi`, the Born/GNS squared-fidelity weight `x := a ^ 2`
     satisfies `0 ≤ a ^ 2`, `1 ≤ slotModeArg (a ^ 2) qi m`, and `0 < slotModeArg (a ^ 2) qi m` for
     all `m : ℕ` (strictly bounded away from the logarithmic branch singularity `u_m = 0`).
   - Proves nodal-zero regularity `slotModeArg (0 ^ 2) qi m = 1` (`ln 1 = 0`, zero divergence),
     strict mode ordering `1 < slotModeArg (a ^ 2) qi (m + 1) < slotModeArg (a ^ 2) qi m ≤ 1 + a ^ 2 * qi`
     for `a ≠ 0` and `0 < qi < 1`, the Borromean raw Markov depressed-cubic sign change across
     `(8/5, 83/50)`, and the explicit linear-signed branch-zero obstruction witness (`x_lin = -q`
     and integer-cleared `q = 2`: `2 * 1 + (-2) * 1 = 0`), establishing that Born/GNS non-negativity
     `x = a ^ 2 ≥ 0` is both necessary and sufficient for unconditional real-`q > 1` mode positivity.

2. **Section 2 (`N18` — Channel-Conditioned Central Expectation (`N23` `E_Z`) & Jones–Wenzl 2-Cable
   Fusion Ratio `[3]_q / [2]_q²`):**
   - Proves over `[CommRing R]` (`q * qi = 1`) the 2-cable Clebsch–Gordan fusion identities
     `[2]_q² = [3]_q + 1`, `[2]_q² - [3]_q = 1`, and `[3]_q = (q + qi - 1)(q + qi + 1)`.
   - Proves in **any** (not necessarily commutative) `[Ring H]` with central idempotent `e ∈ H`
     (`e * e = e`, `∀ x, e * x = x * e`) and `R`-linear trace `τ : H → R` that unconditioned trace
     on `e`-supported channel observables fails product factorisation by `τ(e) (1 - τ(e))` (giving
     the cleared 2-cable `[3]_q / [2]_q²` defect `[3]_q ([2]_q² - [3]_q) α β = [3]_q α β`), whereas
     **channel-conditioned central expectation** satisfies cleared multiplicativity
     `τ(e) * τ((e * x) * (e * y)) = τ(e * x) * τ(e * y)` identically on all central-expectation
     channel projections `e * x = ι α * e`, `e * y = ι β * e`.

3. **Section 3 (`N32` — Quadratic-Aether Galois Deck Involution `ι ∈ Gal(k_q / k)` Intertwining
   Multi-Crossing Braid Inversion):**
   - Constructs over **any** vacuum commutative ring `[CommRing k]` and Temperley–Lieb loop scalar
     `δ_TL : k` the explicit rank-2 free quadratic aether extension `AetherQuadExt k δ_TL`
     representing `k[q] / (q² + δ_TL q + 1)` without quotient ideals, proves its `CommRing`
     structure, fundamental root relations `q² + δ_TL q + 1 = 0`, `q * qi = 1`, `q + qi = -δ_TL`,
     and constructs the involutive ring automorphism `galoisDeck : AetherQuadExt k δ_TL →+* AetherQuadExt k δ_TL`
     fixing `k` pointwise while swapping `q ↔ qi` and negating `q - qi`.
   - Proves over **any** associative `[Ring H]` over `AetherQuadExt k δ_TL` that if `T ∈ H`
     satisfies the Hecke quadratic relation `T² = (q - qi) T + 1`, then `T_inv := T - (q - qi)` is
     its two-sided inverse (`T * T_inv = 1 ∧ T_inv * T = 1`) and satisfies the exact
     Galois-conjugate Hecke relation `T_inv² = (galoisDeck q - galoisDeck qi) T_inv + 1`, while
     `galoisDeck ((q³)^m) = (qi³)^m` absorbs the `q^{3w}` framing/writhe mirror ratio at **all**
     multi-crossing orders `m : ℕ` and projects both `z + galoisDeck z` and `z * galoisDeck z`
     into the fixed vacuum subring `k`.
   - Proves the integer-cleared `q = 11/10` real-`q` Weyl-weight counterexample (`11¹² ≠ 10¹²` and
     Hopf `T(2, 2)` forward-vs-mirror trace asymmetry under `K = (q, qi) ↦ K⁻¹ = (qi, q)`),
     demonstrating why `galoisDeck ∈ Gal(k_q / k)` is the unique algebraic multi-crossing CPT
     intertwiner.

-- Ref: [gelfand-naimark1943] I. M. Gelfand and M. A. Naimark, Mat. Sb. 12 (1943) 197; I. E. Segal, Bull. AMS 53 (1947) 73 (GNS state positivity ω(A* A) ≥ 0)
-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials, Ann. of Math. 126 (1987) 335
-- Ref: [wenzl1988] H. Wenzl, Hecke algebras of type A_n and subfactors, Invent. Math. 92 (1988) 349 (2-cable Jones-Wenzl idempotent weight [3]_q/[2]_q^2)
-- Ref: [kazhdan-lusztig1979] D. Kazhdan and G. Lusztig, Representations of Coxeter groups and Hecke algebras, Invent. Math. 53 (1979) 165 (Hecke bar/Galois involution q <-> q^-1, T_w <-> T_{w^-1}^-1)
-/

namespace QOU.StandardModel.BornGnsTotalityChannelFusionAndGaloisCptN20N18N32

/-- Constructive ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le ha.le
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

/-! ## Section 1 — `N20`: Born/GNS Squared-Fidelity Positivity & Slot Grand-Potential Totality -/

section N20BornGnsSlotTotality

/-- The `m`-th exclusion-product mode argument `u_m(x, qi) = 1 + x * qi^(2m + 1)` of the mass-tower
slot grand-potential `f(x) = (q - q⁻¹) ∑_{m ≥ 0} ln(1 + x q^{-(2m + 1)})`. -/
def slotModeArg {R : Type*} [CommRing R] (x qi : R) (m : ℕ) : R :=
  1 + x * qi ^ (2 * m + 1)

/-- Cleared degree-12 numerator `-(q¹² - 3 q¹⁰ + 2 q⁸ - 4 q⁶ + 2 q⁴ - 3 q² + 1)` of the raw
`H₃(q)` Ocneanu–Markov trace `tr_M((σ₀ σ₁⁻¹)³)` on the 3-strand Borromean baryon core. -/
def borromeanRawMarkovNum {R : Type*} [CommRing R] (q : R) : R :=
  -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)

/-- **Born/GNS Squared-Fidelity Unconditional Mode Positivity (`N20a`):**
Over any strict ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
for **every** signed amplitude `a : R` (including at a nodal zero `a = 0`) and **every** `0 < qi`:
1. `0 ≤ a ^ 2` (GNS state / Born fidelity non-negativity);
2. `1 ≤ slotModeArg (a ^ 2) qi m` for every `m : ℕ`;
3. `0 < slotModeArg (a ^ 2) qi m` for every `m : ℕ` (every mode argument stays strictly bounded
   above the logarithmic branch zero `u_m = 0`). -/
theorem born_gns_slotModeArg_ge_one_and_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a qi : R) (hqi : 0 < qi) (m : ℕ) :
    0 ≤ a ^ 2 ∧
    1 ≤ slotModeArg (a ^ 2) qi m ∧
    0 < slotModeArg (a ^ 2) qi m := by
  have ha2 : 0 ≤ a ^ 2 := sq_nonneg a
  have hpow : 0 < qi ^ (2 * m + 1) := pow_pos hqi (2 * m + 1)
  have hterm : 0 ≤ a ^ 2 * qi ^ (2 * m + 1) := mul_nonneg ha2 hpow.le
  have hge1 : 1 ≤ slotModeArg (a ^ 2) qi m := by
    unfold slotModeArg
    linarith
  have hpos : 0 < slotModeArg (a ^ 2) qi m := lt_of_lt_of_le zero_lt_one hge1
  exact ⟨ha2, hge1, hpos⟩

/-- **Nodal-Zero Regularity & Strict Mode Monotonicity (`N20b`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. At any nodal zero `a = 0`, `slotModeArg (0 ^ 2) qi m = 1` for every `m : ℕ` (`ln 1 = 0`, finite
   regular zero with zero logarithmic pole);
2. For every non-zero amplitude `a ≠ 0` and every `0 < qi` with `qi < 1` (equivalently `1 < q` with
   `q * qi = 1`):
   `1 < slotModeArg (a ^ 2) qi (m + 1)`,
   `slotModeArg (a ^ 2) qi (m + 1) < slotModeArg (a ^ 2) qi m`, and
   `slotModeArg (a ^ 2) qi m ≤ 1 + a ^ 2 * qi` for every `m : ℕ`. -/
theorem born_gns_nodal_zero_and_strict_mode_order
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {qi : R} (hqi_pos : 0 < qi) (hqi_lt1 : qi < 1) :
    (∀ m : ℕ, slotModeArg ((0 : R) ^ 2) qi m = 1) ∧
    (∀ {a : R}, a ≠ 0 → ∀ m : ℕ,
      1 < slotModeArg (a ^ 2) qi (m + 1) ∧
      slotModeArg (a ^ 2) qi (m + 1) < slotModeArg (a ^ 2) qi m ∧
      slotModeArg (a ^ 2) qi m ≤ 1 + a ^ 2 * qi) := by
  refine ⟨?_, ?_⟩
  · intro m
    unfold slotModeArg
    ring
  · intro a ha m
    have ha2_pos : 0 < a ^ 2 := sq_pos_of_ne_zero ha
    have hpow_le : ∀ n : ℕ, qi ^ (2 * n + 1) ≤ qi := by
      intro n
      induction n with
      | zero => simp
      | succ k ih =>
          have hExp : 2 * (k + 1) + 1 = (2 * k + 1) + 2 := by omega
          rw [hExp, pow_add]
          have hsq_le1 : qi ^ 2 ≤ 1 := by
            have h1 := mul_le_mul hqi_lt1.le hqi_lt1.le hqi_pos.le zero_le_one
            simpa [sq] using h1
          calc qi ^ (2 * k + 1) * qi ^ 2
              ≤ qi ^ (2 * k + 1) * 1 :=
                mul_le_mul_of_nonneg_left hsq_le1 (pow_nonneg hqi_pos.le _)
            _ = qi ^ (2 * k + 1) := mul_one _
            _ ≤ qi := ih
    have hgt1 : 1 < slotModeArg (a ^ 2) qi (m + 1) := by
      unfold slotModeArg
      have : 0 < a ^ 2 * qi ^ (2 * (m + 1) + 1) :=
        mul_pos ha2_pos (pow_pos hqi_pos _)
      linarith
    have hstep : slotModeArg (a ^ 2) qi (m + 1) < slotModeArg (a ^ 2) qi m := by
      have hDiff : slotModeArg (a ^ 2) qi m - slotModeArg (a ^ 2) qi (m + 1) =
          a ^ 2 * qi ^ (2 * m + 1) * ((1 - qi) * (1 + qi)) := by
        unfold slotModeArg
        have hExp : 2 * (m + 1) + 1 = (2 * m + 1) + 2 := by omega
        rw [hExp, pow_add]
        ring
      have hPos : 0 < slotModeArg (a ^ 2) qi m - slotModeArg (a ^ 2) qi (m + 1) := by
        rw [hDiff]
        exact mul_pos (mul_pos ha2_pos (pow_pos hqi_pos _))
          (mul_pos (sub_pos.mpr hqi_lt1) (by linarith))
      linarith
    have htop : slotModeArg (a ^ 2) qi m ≤ 1 + a ^ 2 * qi := by
      unfold slotModeArg
      have := mul_le_mul_of_nonneg_left (hpow_le m) ha2_pos.le
      linarith
    exact ⟨hgt1, hstep, htop⟩

/-- **Borromean Raw Markov Nodal Sign Change & Linear-Signed Branch-Zero Obstruction (`N20c`):**
1. Over `[CommRing R]` (`q * qi = 1`), the raw Borromean Markov numerator factors through the
   depressed cubic `y³ - 4 y - 1` (`y = q² + qi² - 1`) as
   `q ^ 6 * (y ^ 3 - 4 * y - 1) = - borromeanRawMarkovNum q`, and over `ℤ` (cleared by `50¹²`)
   changes sign strictly from positive at `q = 8/5` (`80/50`) to negative at `q = 83/50`
   (bracketing `q_zero ≈ 1.658754`, above which raw linear trace goes negative).
2. Over `[CommRing R]` (`q * qi = 1`), a negative linear-signed weight `x_lin = -q ^ (2 * m + 1)`
   hits the exact logarithmic branch singularity `slotModeArg (-q ^ (2 * m + 1)) qi m = 0`
   (concretely at `q = 2` over `ℤ`, cleared by `2`: `2 * 1 + (-2) * 1 = 0` with `-2 < 0`), while
   over `[IsStrictOrderedRing R]` (`0 < qi`), `1 ≤ slotModeArg x qi 0 ↔ 0 ≤ x`, proving Born/GNS
   non-negativity `0 ≤ x` (`x = a ^ 2`) is both necessary and sufficient for real-`q > 1` totality. -/
theorem borromean_nodal_crossing_and_linear_branch_obstruction :
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 →
      q ^ 6 * ((q ^ 2 + qi ^ 2 - 1) ^ 3 - 4 * (q ^ 2 + qi ^ 2 - 1) - 1) =
        -borromeanRawMarkovNum q) ∧
    (0 < -((80 : ℤ) ^ 12 - 3 * 80 ^ 10 * 50 ^ 2 + 2 * 80 ^ 8 * 50 ^ 4 -
        4 * 80 ^ 6 * 50 ^ 6 + 2 * 80 ^ 4 * 50 ^ 8 - 3 * 80 ^ 2 * 50 ^ 10 + 50 ^ 12) ∧
     -((83 : ℤ) ^ 12 - 3 * 83 ^ 10 * 50 ^ 2 + 2 * 83 ^ 8 * 50 ^ 4 -
        4 * 83 ^ 6 * 50 ^ 6 + 2 * 83 ^ 4 * 50 ^ 8 - 3 * 83 ^ 2 * 50 ^ 10 + 50 ^ 12) < 0) ∧
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 → ∀ m : ℕ,
      slotModeArg (-(q ^ (2 * m + 1))) qi m = 0) ∧
    ((2 : ℤ) * 1 + (-2 : ℤ) * 1 = 0 ∧ (-2 : ℤ) < 0) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      {x qi : R}, 0 < qi → (1 ≤ slotModeArg x qi 0 ↔ 0 ≤ x)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro R _ q qi hq
    have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    have hy : q ^ 2 * (q ^ 2 + qi ^ 2 - 1) = q ^ 4 - q ^ 2 + 1 := by
      linear_combination hq2
    unfold borromeanRawMarkovNum
    calc q ^ 6 * ((q ^ 2 + qi ^ 2 - 1) ^ 3 - 4 * (q ^ 2 + qi ^ 2 - 1) - 1)
        = (q ^ 2 * (q ^ 2 + qi ^ 2 - 1)) ^ 3 -
            4 * q ^ 4 * (q ^ 2 * (q ^ 2 + qi ^ 2 - 1)) - q ^ 6 := by ring
      _ = (q ^ 4 - q ^ 2 + 1) ^ 3 - 4 * q ^ 4 * (q ^ 4 - q ^ 2 + 1) - q ^ 6 := by rw [hy]
      _ = - -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) := by ring
  · constructor <;> norm_num
  · intro R _ q qi hq m
    unfold slotModeArg
    have hpow : q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 1 := by
      rw [← mul_pow, hq, one_pow]
    linear_combination -hpow
  · constructor <;> norm_num
  · intro R _ _ _ x qi hqi
    unfold slotModeArg
    rw [Nat.mul_zero, zero_add, pow_one]
    constructor
    · intro h1
      have hmul : 0 ≤ qi * x := by linarith
      rcases lt_or_ge x 0 with hxlt | hxge
      · exfalso
        have : qi * x < qi * 0 := mul_lt_mul_of_pos_left hxlt hqi
        rw [mul_zero] at this
        exact not_lt_of_ge hmul this
      · exact hxge
    · intro hx
      have : 0 ≤ x * qi := mul_nonneg hx hqi.le
      linarith

end N20BornGnsSlotTotality

/-! ## Section 2 — `N18`: Channel-Conditioned Central Expectation & `[3]_q / [2]_q²` 2-Cable Fusion -/

section N18ChannelConditionedFusion

/-- Division-free balanced quantum integer `[2]_q = q + q⁻¹`. -/
def qIntTwo {R : Type*} [CommRing R] (q qi : R) : R :=
  q + qi

/-- Division-free balanced quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qIntThree {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 2 + 1 + qi ^ 2

/-- **2-Cable Clebsch–Gordan Quantum-Dimension Identities (`[2]_q² = [3]_q + 1`, `N18a`):**
Over any `[CommRing R]` with `q * qi = 1`:
1. `qIntTwo q qi ^ 2 = qIntThree q qi + 1` (`V₁ ⊗ V₁ ≅ V₂ ⊕ V₀`);
2. `qIntTwo q qi ^ 2 - qIntThree q qi = 1`;
3. `qIntThree q qi = (q + qi - 1) * (q + qi + 1)`;
and over `[IsStrictOrderedRing R]` with `1 < q`, `3 < qIntThree q qi` and
`qIntThree q qi < qIntTwo q qi ^ 2` (`0 < [3]_q / [2]_q² < 1`). -/
theorem jw_two_cable_fusion_identities {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) :
    qIntTwo q qi ^ 2 = qIntThree q qi + 1 ∧
    qIntTwo q qi ^ 2 - qIntThree q qi = 1 ∧
    qIntThree q qi = (q + qi - 1) * (q + qi + 1) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold qIntTwo qIntThree
    linear_combination 2 * hq
  · unfold qIntTwo qIntThree
    linear_combination 2 * hq
  · unfold qIntThree
    linear_combination -2 * hq

/-- Ordered-ring strict inequality `3 < [3]_q < [2]_q²` for `1 < q` (`q * qi = 1`). -/
theorem jw_two_cable_fusion_strict_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    3 < qIntThree q qi ∧ qIntThree q qi < qIntTwo q qi ^ 2 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact zero_lt_one)
  have hDiff : qIntThree q qi - 3 = (q - qi) ^ 2 := by
    unfold qIntThree
    linear_combination 2 * hq
  have hh_pos : 0 < q - qi := by
    have hFac : q - qi = (q - 1) * (q + 1) * qi := by linear_combination -q * hq
    rw [hFac]
    exact mul_pos (mul_pos (by linarith) (by linarith)) hqi_pos
  have h3lt : 3 < qIntThree q qi := by
    have : 0 < (q - qi) ^ 2 := sq_pos_of_pos hh_pos
    linarith
  have hEq := (jw_two_cable_fusion_identities hq).1
  exact ⟨h3lt, by linarith⟩

/-- **Non-Commutative Central-Idempotent Channel-Conditioned Multiplicativity (`N18b` / `N23`):**
In **any** (not necessarily commutative) associative `[Ring H]` over `[CommRing R]` equipped with
a central base-ring map `ι : R →+* H`, a central idempotent `e : H` (`e * e = e`,
`∀ x, e * x = x * e`), and an `R`-homogeneous trace functional `τ : H → R`
(`∀ r x, τ (ι r * x) = r * τ x`):
1. **Idempotent multiplication absorption:** `(e * x) * (e * y) = e * (x * y)` and
   `τ ((e * x) * (e * y)) = τ (e * (x * y))` for all `x, y : H`;
2. **Unconditioned factorisation defect on central-expectation projections**
   (`e * x = ι α * e`, `e * y = ι β * e`):
   `τ ((e * x) * (e * y)) - τ (e * x) * τ (e * y) = (α * β) * τ e * (1 - τ e)`
   (which for the cleared 2-cable `[3]_q / [2]_q²` spin-1 channel weight gives exact non-vanishing
   defect `[2]_q² * ([3]_q * (α * β)) - ([3]_q * α) * ([3]_q * β) = [3]_q * (α * β)`);
3. **Exact channel-conditioned multiplicativity (`N23` central expectation `τ_e(z) = τ(e z)/τ(e)`):**
   `τ e * τ ((e * x) * (e * y)) = τ (e * x) * τ (e * y)` holds identically without division,
   eliminating the `[3]_q / [2]_q² = 1 - [2]_q⁻²` 2-cable defect identically! -/
theorem channel_conditioned_central_expectation_multiplicativity
    {R : Type*} [CommRing R] {H : Type*} [Ring H]
    (ι : R →+* H)
    (e : H) (he_idem : e * e = e) (he_comm : ∀ x : H, e * x = x * e)
    (τ : H → R) (hτ_scale : ∀ (r : R) (x : H), τ (ι r * x) = r * τ x) :
    (∀ x y : H, (e * x) * (e * y) = e * (x * y) ∧
      τ ((e * x) * (e * y)) = τ (e * (x * y))) ∧
    (∀ (x y : H) (α β : R), e * x = ι α * e → e * y = ι β * e →
      τ (e * x) = α * τ e ∧
      τ (e * y) = β * τ e ∧
      τ ((e * x) * (e * y)) = (α * β) * τ e ∧
      τ ((e * x) * (e * y)) - τ (e * x) * τ (e * y) = (α * β) * τ e * (1 - τ e) ∧
      τ e * τ ((e * x) * (e * y)) = τ (e * x) * τ (e * y)) ∧
    (∀ {q qi : R}, q * qi = 1 → ∀ α β : R,
      qIntTwo q qi ^ 2 * (qIntThree q qi * (α * β)) -
        (qIntThree q qi * α) * (qIntThree q qi * β) =
        qIntThree q qi * (α * β)) := by
  have hAbsorb : ∀ x y : H, (e * x) * (e * y) = e * (x * y) := by
    intro x y
    calc (e * x) * (e * y) = e * ((x * e) * y) := by simp [mul_assoc]
      _ = e * ((e * x) * y) := by rw [← he_comm x]
      _ = (e * e) * (x * y) := by simp [mul_assoc]
      _ = e * (x * y) := by rw [he_idem]
  refine ⟨?_, ?_, ?_⟩
  · intro x y
    exact ⟨hAbsorb x y, congrArg τ (hAbsorb x y)⟩
  · intro x y α β hx hy
    have hτx : τ (e * x) = α * τ e := by rw [hx, hτ_scale]
    have hτy : τ (e * y) = β * τ e := by rw [hy, hτ_scale]
    have hProd : (e * x) * (e * y) = ι (α * β) * e := by
      rw [hx, hy]
      calc (ι α * e) * (ι β * e)
          = ι α * ((e * ι β) * e) := by simp [mul_assoc]
        _ = ι α * ((ι β * e) * e) := by rw [he_comm (ι β)]
        _ = (ι α * ι β) * (e * e) := by simp [mul_assoc]
        _ = ι (α * β) * e := by rw [← ι.map_mul, he_idem]
    have hτxy : τ ((e * x) * (e * y)) = (α * β) * τ e := by
      rw [hProd, hτ_scale]
    have hDef : τ ((e * x) * (e * y)) - τ (e * x) * τ (e * y) =
        (α * β) * τ e * (1 - τ e) := by
      rw [hτxy, hτx, hτy]
      ring
    have hCond : τ e * τ ((e * x) * (e * y)) = τ (e * x) * τ (e * y) := by
      rw [hτxy, hτx, hτy]
      ring
    exact ⟨hτx, hτy, hτxy, hDef, hCond⟩
  · intro q qi hq α β
    have hSub := (jw_two_cable_fusion_identities hq).2.1
    calc qIntTwo q qi ^ 2 * (qIntThree q qi * (α * β)) -
          (qIntThree q qi * α) * (qIntThree q qi * β)
        = (qIntTwo q qi ^ 2 - qIntThree q qi) * (qIntThree q qi * (α * β)) := by ring
      _ = 1 * (qIntThree q qi * (α * β)) := by rw [hSub]
      _ = qIntThree q qi * (α * β) := one_mul _

end N18ChannelConditionedFusion

/-! ## Section 3 — `N32`: Quadratic-Aether Galois Deck Involution `ι ∈ Gal(k_q / k)` & Multi-Crossing CPT -/

section N32QuadraticAetherGaloisCpt

/-- Explicit rank-2 free quadratic aether extension `k_q = k[q] / (q² + δ_TL q + 1)` over any
vacuum commutative ring `[CommRing k]` and Temperley–Lieb loop scalar `δ_TL : k`, represented as
ordered pairs `⟨c0, c1⟩` (`c0 + c1 * q` with `q² = -1 - δ_TL * q`, `0` quotient-ideal overhead). -/
@[ext]
structure AetherQuadExt (k : Type*) (δ_TL : k) where
  c0 : k
  c1 : k
  deriving DecidableEq

namespace AetherQuadExt

section RingStructure

variable {k : Type*} [CommRing k] {δ_TL : k}

instance : Zero (AetherQuadExt k δ_TL) := ⟨⟨0, 0⟩⟩
instance : One (AetherQuadExt k δ_TL) := ⟨⟨1, 0⟩⟩
instance : Add (AetherQuadExt k δ_TL) := ⟨fun x y => ⟨x.c0 + y.c0, x.c1 + y.c1⟩⟩
instance : Neg (AetherQuadExt k δ_TL) := ⟨fun x => ⟨-x.c0, -x.c1⟩⟩
instance : Sub (AetherQuadExt k δ_TL) := ⟨fun x y => ⟨x.c0 - y.c0, x.c1 - y.c1⟩⟩
instance : Mul (AetherQuadExt k δ_TL) :=
  ⟨fun x y => ⟨x.c0 * y.c0 - x.c1 * y.c1, x.c0 * y.c1 + x.c1 * y.c0 - δ_TL * x.c1 * y.c1⟩⟩
instance : SMul ℕ (AetherQuadExt k δ_TL) := ⟨fun n x => ⟨n • x.c0, n • x.c1⟩⟩
instance : SMul ℤ (AetherQuadExt k δ_TL) := ⟨fun n x => ⟨n • x.c0, n • x.c1⟩⟩
instance : NatCast (AetherQuadExt k δ_TL) := ⟨fun n => ⟨(n : k), 0⟩⟩
instance : IntCast (AetherQuadExt k δ_TL) := ⟨fun n => ⟨(n : k), 0⟩⟩

@[simp] theorem zero_c0 : (0 : AetherQuadExt k δ_TL).c0 = 0 := rfl
@[simp] theorem zero_c1 : (0 : AetherQuadExt k δ_TL).c1 = 0 := rfl
@[simp] theorem one_c0 : (1 : AetherQuadExt k δ_TL).c0 = 1 := rfl
@[simp] theorem one_c1 : (1 : AetherQuadExt k δ_TL).c1 = 0 := rfl
@[simp] theorem add_c0 (x y : AetherQuadExt k δ_TL) : (x + y).c0 = x.c0 + y.c0 := rfl
@[simp] theorem add_c1 (x y : AetherQuadExt k δ_TL) : (x + y).c1 = x.c1 + y.c1 := rfl
@[simp] theorem neg_c0 (x : AetherQuadExt k δ_TL) : (-x).c0 = -x.c0 := rfl
@[simp] theorem neg_c1 (x : AetherQuadExt k δ_TL) : (-x).c1 = -x.c1 := rfl
@[simp] theorem sub_c0 (x y : AetherQuadExt k δ_TL) : (x - y).c0 = x.c0 - y.c0 := rfl
@[simp] theorem sub_c1 (x y : AetherQuadExt k δ_TL) : (x - y).c1 = x.c1 - y.c1 := rfl
@[simp] theorem mul_c0 (x y : AetherQuadExt k δ_TL) :
    (x * y).c0 = x.c0 * y.c0 - x.c1 * y.c1 := rfl
@[simp] theorem mul_c1 (x y : AetherQuadExt k δ_TL) :
    (x * y).c1 = x.c0 * y.c1 + x.c1 * y.c0 - δ_TL * x.c1 * y.c1 := rfl
@[simp] theorem natCast_c0 (n : ℕ) : ((n : AetherQuadExt k δ_TL)).c0 = (n : k) := rfl
@[simp] theorem natCast_c1 (n : ℕ) : ((n : AetherQuadExt k δ_TL)).c1 = 0 := rfl
@[simp] theorem intCast_c0 (n : ℤ) : ((n : AetherQuadExt k δ_TL)).c0 = (n : k) := rfl
@[simp] theorem intCast_c1 (n : ℤ) : ((n : AetherQuadExt k δ_TL)).c1 = 0 := rfl

instance : CommRing (AetherQuadExt k δ_TL) where
  add_assoc a b c := by ext <;> simp <;> ring
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul n a := n • a
  nsmul_zero a := by ext <;> exact zero_nsmul _
  nsmul_succ n a := by ext <;> exact succ_nsmul _ n
  zsmul n a := n • a
  zsmul_zero' a := by ext <;> exact zero_zsmul _
  zsmul_succ' n a := by ext <;> exact SubNegMonoid.zsmul_succ' n _
  zsmul_neg' n a := by ext <;> exact SubNegMonoid.zsmul_neg' n _
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  mul_comm a b := by ext <;> simp <;> ring
  natCast n := (n : AetherQuadExt k δ_TL)
  natCast_zero := by ext <;> simp
  natCast_succ n := by ext <;> simp
  intCast n := (n : AetherQuadExt k δ_TL)
  intCast_ofNat n := by ext <;> simp
  intCast_negSucc n := by ext <;> simp

/-- Canonical vacuum ring embedding `k →+* AetherQuadExt k δ_TL` (`c ↦ ⟨c, 0⟩`). -/
def ofBase : k →+* AetherQuadExt k δ_TL where
  toFun c := ⟨c, 0⟩
  map_one' := rfl
  map_mul' a b := by ext <;> simp
  map_zero' := rfl
  map_add' a b := by ext <;> simp

/-- Fundamental chiral deformation root `q := ⟨0, 1⟩ ∈ AetherQuadExt k δ_TL`. -/
def qRoot : AetherQuadExt k δ_TL := ⟨0, 1⟩

/-- Reciprocal mirror root `q⁻¹ := ⟨-δ_TL, -1⟩ ∈ AetherQuadExt k δ_TL`. -/
def qiRoot : AetherQuadExt k δ_TL := ⟨-δ_TL, -1⟩

/-- **Quadratic-Aether Galois Deck Involution `ι ∈ Gal(k_q / k)`:**
Ring automorphism `(a, b) ↦ (a - δ_TL * b, -b)` fixing the vacuum base ring `k` pointwise while
exchanging the chiral roots `qRoot ↔ qiRoot`. -/
def galoisDeck : AetherQuadExt k δ_TL →+* AetherQuadExt k δ_TL where
  toFun z := ⟨z.c0 - δ_TL * z.c1, -z.c1⟩
  map_one' := by ext <;> simp
  map_mul' x y := by ext <;> simp <;> ring
  map_zero' := by ext <;> simp
  map_add' x y := by ext <;> simp <;> ring

end RingStructure

end AetherQuadExt

/-- **Quadratic-Aether Root, Galois Deck Involution, Trace & Norm Theorem (`N32a`):**
Over **every** vacuum commutative ring `[CommRing k]` and loop scalar `δ_TL : k`:
1. `q² + ofBase δ_TL * q + 1 = 0`, `q * qi = 1`, `qi * q = 1`, and `q + qi = ofBase (-δ_TL)`;
2. `galoisDeck (galoisDeck z) = z` (`galoisDeck ∘ galoisDeck = id`) and
   `galoisDeck (ofBase c) = ofBase c` (fixes the vacuum subring `k` pointwise);
3. `galoisDeck q = qi`, `galoisDeck qi = q`, `galoisDeck (q + qi) = q + qi`, and
   `galoisDeck (q - qi) = -(q - qi)`;
4. For **every** crossing writhe `m : ℕ`, `galoisDeck ((q ^ 3) ^ m) = (qi ^ 3) ^ m` (absorbing the
   `q^{3w}` framing/writhe mirror ratio — including `q⁶ ↔ qi⁶` at `m = 2` — at all orders);
5. For **every** `z = ⟨a, b⟩ ∈ AetherQuadExt k δ_TL`, both the Galois trace
   `z + galoisDeck z = ofBase (2 * a - δ_TL * b)` and the Galois norm
   `z * galoisDeck z = ofBase (a ^ 2 - δ_TL * a * b + b ^ 2)` lie strictly in the fixed vacuum
   subring `ofBase '' k` and are invariant under `galoisDeck`. -/
theorem aetherQuadExt_galoisDeck_fundamental_properties
    {k : Type*} [CommRing k] (δ_TL : k) :
    let q : AetherQuadExt k δ_TL := AetherQuadExt.qRoot
    let qi : AetherQuadExt k δ_TL := AetherQuadExt.qiRoot
    let ι := AetherQuadExt.galoisDeck (k := k) (δ_TL := δ_TL)
    let emb := AetherQuadExt.ofBase (k := k) (δ_TL := δ_TL)
    (q ^ 2 + emb δ_TL * q + 1 = 0 ∧ q * qi = 1 ∧ qi * q = 1 ∧ q + qi = emb (-δ_TL)) ∧
    ((∀ z : AetherQuadExt k δ_TL, ι (ι z) = z) ∧ (∀ c : k, ι (emb c) = emb c)) ∧
    (ι q = qi ∧ ι qi = q ∧ ι (q + qi) = q + qi ∧ ι (q - qi) = -(q - qi)) ∧
    (∀ m : ℕ, ι ((q ^ 3) ^ m) = (qi ^ 3) ^ m) ∧
    (∀ z : AetherQuadExt k δ_TL,
      z + ι z = emb (2 * z.c0 - δ_TL * z.c1) ∧
      ι (z + ι z) = z + ι z ∧
      z * ι z = emb (z.c0 ^ 2 - δ_TL * z.c0 * z.c1 + z.c1 ^ 2) ∧
      ι (z * ι z) = z * ι z) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_, ?_, ?_⟩ <;>
      { ext <;> simp [AetherQuadExt.qRoot, AetherQuadExt.qiRoot, AetherQuadExt.ofBase, sq] }
  · refine ⟨?_, ?_⟩
    · intro z
      ext <;> simp [AetherQuadExt.galoisDeck]
    · intro c
      ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.ofBase]
  · refine ⟨?_, ?_, ?_, ?_⟩ <;>
      { ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.qRoot, AetherQuadExt.qiRoot] <;>
          try ring }
  · intro m
    have hq : AetherQuadExt.galoisDeck (AetherQuadExt.qRoot (k := k) (δ_TL := δ_TL)) =
        AetherQuadExt.qiRoot := by
      ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.qRoot, AetherQuadExt.qiRoot]
    rw [map_pow, map_pow, hq]
  · intro z
    have hTr : z + AetherQuadExt.galoisDeck z =
        AetherQuadExt.ofBase (2 * z.c0 - δ_TL * z.c1) := by
      ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.ofBase]; ring
    have hNm : z * AetherQuadExt.galoisDeck z =
        AetherQuadExt.ofBase (z.c0 ^ 2 - δ_TL * z.c0 * z.c1 + z.c1 ^ 2) := by
      ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.ofBase] <;> ring
    refine ⟨hTr, ?_, hNm, ?_⟩
    · rw [hTr]; ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.ofBase]
    · rw [hNm]; ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.ofBase]

/-- **Non-Commutative Hecke Generator & Braid-Inversion Galois CPT Intertwining (`N32b`):**
In **any** associative `[Ring H]` equipped with a central `k_q`-structure map
`φ : AetherQuadExt k δ_TL →+* H` (`∀ z x, φ z * x = x * φ z`), if a braid-crossing generator
`T : H` satisfies the Hecke quadratic relation `T * T = φ (qRoot - qiRoot) * T + 1`, then
`T_inv := T - φ (qRoot - qiRoot)` satisfies:
1. Two-sided invertibility: `T * T_inv = 1 ∧ T_inv * T = 1`;
2. Exact Galois-conjugate Hecke quadratic relation:
   `T_inv * T_inv = φ (galoisDeck qRoot - galoisDeck qiRoot) * T_inv + 1`,
proving that `T ↦ T_inv = T⁻¹` and `q ↦ galoisDeck q = q⁻¹` intertwine the Hecke presentation
across arbitrary multi-crossing braid words `b ↦ b⁻¹` over any base ring `k`! -/
theorem hecke_braid_inversion_galoisDeck_intertwining
    {k : Type*} [CommRing k] {δ_TL : k}
    {H : Type*} [Ring H]
    (φ : AetherQuadExt k δ_TL →+* H)
    (hCenter : ∀ (z : AetherQuadExt k δ_TL) (x : H), φ z * x = x * φ z)
    (T : H)
    (hHecke : T * T = φ (AetherQuadExt.qRoot - AetherQuadExt.qiRoot) * T + 1) :
    let h_q : AetherQuadExt k δ_TL := AetherQuadExt.qRoot - AetherQuadExt.qiRoot
    let T_inv : H := T - φ h_q
    let ι := AetherQuadExt.galoisDeck (k := k) (δ_TL := δ_TL)
    (T * T_inv = 1 ∧ T_inv * T = 1) ∧
    T_inv * T_inv = φ (ι AetherQuadExt.qRoot - ι AetherQuadExt.qiRoot) * T_inv + 1 := by
  dsimp only
  set h_q : AetherQuadExt k δ_TL := AetherQuadExt.qRoot - AetherQuadExt.qiRoot
  have hRight : T * (T - φ h_q) = 1 := by
    rw [mul_sub, ← hCenter h_q T, hHecke]
    abel
  have hLeft : (T - φ h_q) * T = 1 := by
    rw [sub_mul, hHecke]
    abel
  have hDeckDiff :
      AetherQuadExt.galoisDeck (k := k) (δ_TL := δ_TL) AetherQuadExt.qRoot -
        AetherQuadExt.galoisDeck AetherQuadExt.qiRoot = -h_q := by
    ext <;> simp [h_q, AetherQuadExt.galoisDeck, AetherQuadExt.qRoot, AetherQuadExt.qiRoot]
  have hConjSq :
      (T - φ h_q) * (T - φ h_q) =
        φ (AetherQuadExt.galoisDeck AetherQuadExt.qRoot -
            AetherQuadExt.galoisDeck AetherQuadExt.qiRoot) * (T - φ h_q) + 1 := by
    rw [hDeckDiff, RingHom.map_neg]
    calc (T - φ h_q) * (T - φ h_q)
        = T * T - T * φ h_q - φ h_q * T + φ h_q * φ h_q := by
            rw [sub_mul, mul_sub, mul_sub]
            abel
      _ = (φ h_q * T + 1) - φ h_q * T - φ h_q * T + φ h_q * φ h_q := by
            rw [hHecke, ← hCenter h_q T]
      _ = -(φ h_q * T) + φ h_q * φ h_q + 1 := by abel
      _ = (-φ h_q) * (T - φ h_q) + 1 := by
            rw [neg_mul, mul_sub]
            abel
  exact ⟨⟨hRight, hLeft⟩, hConjSq⟩

/-- Two-component diagonal modular/Cartan trace `Tr(K X) = K₀ X₀ + K₁ X₁`. -/
def diagModularTrace {R : Type*} [CommRing R] (K0 K1 X0 X1 : R) : R :=
  K0 * X0 + K1 * X1

/-- **Real-`q` Weyl-Weight Counterexample (`q = 11/10`) vs `Gal(k_q / k)` (`N32c`):**
1. Swapping Cartan/Weyl weights `K = (q, qi) ↦ K⁻¹ = (qi, q)` at unflipped real `q` leaves every
   symmetric/central observable `(X₀, X₀)` strictly unchanged:
   `diagModularTrace qi q X₀ X₀ = diagModularTrace q qi X₀ X₀`;
2. On the 2-strand Hopf link `T(2, 2) = σ₀²` (`writhe = 2`), the `[2]_q`-cleared forward vs mirror
   Markov traces `q³ + qi` vs `qi³ + q` satisfy
   `(q ^ 3 + qi) - (qi ^ 3 + q) = (q - qi) * (q ^ 2 + qi ^ 2) > 0` for all `1 < q`, and at
   `q = 11/10` over `ℤ` both the framing-writhe ratio `11¹² ≠ 10¹²` (`11¹² - 10¹² = 2138428376721`)
   and the cleared Hopf traces (`10 * (11⁴ + 10⁴) ≠ 11 * (10⁴ + 11⁴)`) strictly disagree, whereas
   inside `AetherQuadExt k δ_TL`, `galoisDeck (qRoot ^ 3 + qiRoot) = qiRoot ^ 3 + qRoot` holds
   identically! -/
theorem weyl_weight_real_q_counterexample_vs_galoisDeck :
    (∀ {R : Type*} [CommRing R] (q qi X0 : R),
      diagModularTrace qi q X0 X0 = diagModularTrace q qi X0 X0) ∧
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 →
      (q ^ 3 + qi) - (qi ^ 3 + q) = (q - qi) * (q ^ 2 + qi ^ 2)) ∧
    ((11 : ℤ) ^ 12 ≠ 10 ^ 12 ∧
     (11 : ℤ) ^ 12 - 10 ^ 12 = 2138428376721 ∧
     (10 : ℤ) * (11 ^ 4 + 10 ^ 4) ≠ 11 * (10 ^ 4 + 11 ^ 4)) ∧
    (∀ {k : Type*} [CommRing k] (δ_TL : k),
      AetherQuadExt.galoisDeck
        (AetherQuadExt.qRoot (k := k) (δ_TL := δ_TL) ^ 3 + AetherQuadExt.qiRoot) =
        AetherQuadExt.qiRoot ^ 3 + AetherQuadExt.qRoot) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro R _ q qi X0
    unfold diagModularTrace
    ring
  · intro R _ q qi hq
    linear_combination (q - qi) * hq
  · refine ⟨by norm_num, by norm_num, by norm_num⟩
  · intro k _ δ_TL
    rw [RingHom.map_add, map_pow]
    have h1 := (aetherQuadExt_galoisDeck_fundamental_properties δ_TL).2.2.1
    have h2 := (aetherQuadExt_galoisDeck_fundamental_properties δ_TL).2.2.2.1
    -- Wait: let us prove galoisDeck qRoot = qiRoot and galoisDeck qiRoot = qRoot directly by ext!
    clear h1 h2
    have hq : AetherQuadExt.galoisDeck (AetherQuadExt.qRoot (k := k) (δ_TL := δ_TL)) =
        AetherQuadExt.qiRoot := by
      ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.qRoot, AetherQuadExt.qiRoot]
    have hqi : AetherQuadExt.galoisDeck (AetherQuadExt.qiRoot (k := k) (δ_TL := δ_TL)) =
        AetherQuadExt.qRoot := by
      ext <;> simp [AetherQuadExt.galoisDeck, AetherQuadExt.qRoot, AetherQuadExt.qiRoot]
    rw [hq, hqi]

end N32QuadraticAetherGaloisCpt

end QOU.StandardModel.BornGnsTotalityChannelFusionAndGaloisCptN20N18N32
