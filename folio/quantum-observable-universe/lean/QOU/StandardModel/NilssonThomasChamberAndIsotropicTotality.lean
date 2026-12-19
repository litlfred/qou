import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin

set_option autoImplicit false

/-!
# Nilsson–Thomas Chamber Placement, Jet-Ring Slot Totality, and `B₄` Isotropy (`qou-nt00`, Stage `T2`)

Division-free commutative-ring and strict-ordered-ring reductions for three Wave-2 Named-Choice
items under Milestone `qou-nt00` (*N-table to zero*) and Epic `qou-4iop` (*SM closure*):

1. **Section 1 — `N50` Raw-Normalised Thomas Candidate Inside Both `7`-Magic Cones (`qou-kewy`, `qou-nk50`).**
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, formalises the cleared
   raw-normalised Thomas centrifugal coefficient `4 q² D_Thomas = q - 1` (from `N43` clauses `(b)`
   `q⁻²` and `(d)` `(q - 1) / 4`) alongside the cleared Kenyon spin–orbit coupling
   `2 C_K = ρ (q - 1)` with `ρ² (q⁴ + 1) = q⁴ + q² + 1`:
   * Proves the exact strict-monotonicity identity
     `(4 q₁² q₂²)(D₂ - D₁) = (q₂ - q₁)(1 - (q₁ - 1)(q₂ - 1))` on `[1, 2)` and the wide Farey
     bracket `11 ≤ 10 q ∧ 8 q ≤ 9 → 2014 < 100000 D_Thomas ∧ 100000 D_Thomas < 2556`.
   * Proves `n50_thomas_in_seven_magic_chamber`: for `41 ≤ 37 q ∧ 100 q ≤ 111`, `(1, C_K, D_Thomas)`
     lies simultaneously inside `InMayerJensenIntruderCone 1 C_K D_Thomas` and
     `InZeroFPSevenMagicGapChamber 1 C_K D_Thomas` (hence by
     `zero_fp_seven_magic_gaps_dominate_all_nonmagic_up_to_184` strictly orders all `30` spherical
     subshells and makes all `7` Mayer–Jensen magic gaps `[2, 8, 20, 28, 50, 82, 126]` strictly
     dominate every non-magic gap up to `cum ≤ 184`), while satisfying
     `2014 < 100000 D_Thomas < 2556` and `|D_Thomas - 11 / 500| < 1 / 3000`
     (`-1 < 3000 D_Thomas - 66 < 1`).

2. **Section 2 — `N20` Artinian Jet-Ring Nilpotence & Borromean Markov Zero Bracket (`qou-4xi8`).**
   * Over `[CommRing R]` with `q · q⁻¹ = 1`, proves `q - q⁻¹ = q⁻¹(q + 1)(q - 1)` so nilpotence
     `(q - 1)^{N+1} = 0` in an Artinian jet quotient forces `(q - q⁻¹)^{N+1} = 0`
     (`skein_nilpotent_of_jet_nilpotent`), guaranteeing finite algebraic termination of every slot
     power series in `h = q - q⁻¹`.
   * Lifts the 2D Hecke Borromean representation `(σ₀ σ₁⁻¹)³` to arbitrary `[CommRing R]` with
     `q · q⁻¹ = 1`, proves `q⁷ ω_num(q, q⁻¹) = -P₁₂(q) (q² + 1)` and reduces the palindromic
     degree-`12` polynomial `P₁₂(q)` to the depressed cubic `y³ - 4 y - 1` in `y = q² + q⁻² - 1`
     (`borromean_p12_eq_depressed_cubic`).
   * Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, certifies the exact rational
     sign-change bracket of `-P₁₂(q)` across `(8 / 5, 83 / 50) ⊂ (111 / 100, 2)` while proving that
     the cleared fidelity energy denominator remains strictly positive for all `0 < q`.

3. **Section 3 — `N64` / `N65` 4D Hypercubic `B₄` Isotropy & Quartic Artefact (`qou-0qdl`).**
   Over `[CommRing R]` (with `2` regular: `∀ x : R, 2 * x = 0 → x = 0`), proves that bare `S₄`
   coordinate permutation symmetry leaves the two-parameter quadratic family
   `a ∑_μ k_μ² + b (∑_μ k_μ)²` (`s4_allows_anisotropic_sum_sq`), whereas adding single-axis sign
   reflections `k_μ ↦ -k_μ` (`B₄ = (ℤ/2)⁴ ⋊ S₄`) kills every off-diagonal bilinear coupling and
   forces the isotropic Euclidean symbol `c ∑_μ k_μ²` (`b4_forces_isotropic_euclidean_symbol`),
   pushing lattice anisotropy strictly to quartic order `∑_μ k_μ⁴` (`b4_quartic_anisotropy_witness`),
   together with the cleared imaginary-momentum Laplacian identity `q(2 - (q + q⁻¹)) = -(q - 1)²`.
-/

namespace QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality

private lemma nonneg_of_pos_mul_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with h | h
  · exact h
  · exfalso
    have hneg : a * b < 0 := mul_neg_of_pos_of_neg ha h
    linarith

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases le_or_gt b 0 with h | h
  · exfalso
    have hnp : a * b ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le h
    linarith
  · exact h

/-! ## Section 1: `N50` (`qou-kewy`, `qou-nk50`) — Raw-Normalised Thomas Candidate in `7`-Magic Chamber -/

/-- Spherical nuclear `(nOsc, ell, aligned)` subshell quantum numbers (`N50`). -/
structure NilssonSubshell where
  nOsc : Nat
  ell : Nat
  aligned : Bool
  deriving DecidableEq, Repr

/-- Fermionic `2j + 1` nucleon occupancy of `s : NilssonSubshell`. -/
def subshellDeg (s : NilssonSubshell) : Nat :=
  if s.ell = 0 then 2
  else if s.aligned then 2 * s.ell + 2
  else 2 * s.ell

/-- Denominator-free twice centroid-subtracted Nilsson subshell energy over `[CommRing R]`. -/
def twiceNilssonEnergy {R : Type*} [CommRing R] (ω C D : R) (s : NilssonSubshell) : R :=
  ((2 * s.nOsc : Nat) : R) * ω -
    (((2 * s.ell * (s.ell + 1) : Nat) : R) - ((s.nOsc * (s.nOsc + 3) : Nat) : R)) * D +
    if s.ell = 0 then 0
    else if s.aligned then -((2 * s.ell : Nat) : R) * C
    else ((2 * (s.ell + 1) : Nat) : R) * C

/-- Unsubtracted `7`-inequality Mayer–Jensen intruder cone (`N50`). -/
structure InMayerJensenIntruderCone {R : Type*} [CommRing R] [LinearOrder R] (ω C D : R) : Prop where
  c_pos : 0 < C
  d_nonneg : 0 ≤ D
  facet_h9_lt_g9 : 10 * C - 10 * D < ω
  facet_f5_lt_g9 : 8 * C + 8 * D < ω
  facet_f5_lt_j15 : 11 * C + 44 * D < 2 * ω
  facet_p1_lt_j15 : 9 * C + 54 * D < 2 * ω
  facet_p1_lt_i11 : -5 * C + 40 * D < ω

/-- Principal hexagonal zero-false-positive `7/7` magic-gap chamber (`cum ≤ 184`, `N50`). -/
structure InZeroFPSevenMagicGapChamber {R : Type*} [CommRing R] [LinearOrder R] (ω C D : R) : Prop where
  facet_1 : 12 * C + 5 * D < ω
  facet_2 : 8 * C + 18 * D < ω
  facet_3 : -3 * C + 47 * D < ω
  facet_4 : ω < 14 * C + 6 * D
  facet_5 : ω < 8 * C + 23 * D
  facet_6 : ω < 5 * C + 33 * D

/-- Energy-ordered `30` spherical subshells up to cumulative occupancy `196`. -/
def chamberOrderedSubshell : Nat → NilssonSubshell
  | 0 => ⟨0, 0, true⟩
  | 1 => ⟨1, 1, true⟩
  | 2 => ⟨1, 1, false⟩
  | 3 => ⟨2, 2, true⟩
  | 4 => ⟨2, 0, true⟩
  | 5 => ⟨2, 2, false⟩
  | 6 => ⟨3, 3, true⟩
  | 7 => ⟨3, 1, true⟩
  | 8 => ⟨3, 3, false⟩
  | 9 => ⟨3, 1, false⟩
  | 10 => ⟨4, 4, true⟩
  | 11 => ⟨4, 2, true⟩
  | 12 => ⟨4, 4, false⟩
  | 13 => ⟨4, 0, true⟩
  | 14 => ⟨4, 2, false⟩
  | 15 => ⟨5, 5, true⟩
  | 16 => ⟨5, 3, true⟩
  | 17 => ⟨5, 5, false⟩
  | 18 => ⟨6, 6, true⟩
  | 19 => ⟨5, 1, true⟩
  | 20 => ⟨5, 3, false⟩
  | 21 => ⟨5, 1, false⟩
  | 22 => ⟨6, 4, true⟩
  | 23 => ⟨7, 7, true⟩
  | 24 => ⟨6, 6, false⟩
  | 25 => ⟨6, 2, true⟩
  | 26 => ⟨6, 4, false⟩
  | 27 => ⟨6, 0, true⟩
  | 28 => ⟨6, 2, false⟩
  | _ => ⟨7, 5, true⟩

/-- Indices in `0..28` at which cumulative occupancy reaches `[2, 8, 20, 28, 50, 82, 126]`. -/
def magicCutIndices : List Nat := [0, 2, 5, 6, 10, 15, 21]

/-- Cumulative nucleon occupancies at `magicCutIndices` equal the seven Mayer–Jensen magic numbers
`[2, 8, 20, 28, 50, 82, 126]`. -/
theorem chamberSubshells30_cumulative_magic :
    magicCutIndices.map (fun idx =>
      ((((List.range (idx + 1)).map chamberOrderedSubshell).map subshellDeg).sum)) =
      [2, 8, 20, 28, 50, 82, 126] := by
  decide

/-- Adjacent subshell energy step along `chamberOrderedSubshell`. -/
def chamberStepGap {R : Type*} [CommRing R] (ω C D : R) (idx : Nat) : R :=
  twiceNilssonEnergy ω C D (chamberOrderedSubshell (idx + 1)) -
    twiceNilssonEnergy ω C D (chamberOrderedSubshell idx)

private lemma thomas_step_pos_0_9
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {C D : R} (hC_lo : 12 < 185 * C) (hC_hi : 160 * C < 11)
    (hD_lo : 37 ≤ 1681 * D) (hD_hi : 12321 * D ≤ 275) :
    ∀ idx < 10, 0 < chamberStepGap 1 C D idx ∧
      (idx ∉ magicCutIndices → 3 * chamberStepGap 1 C D idx < (2 : R)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  intro idx hidx
  interval_cases idx <;>
    refine ⟨by unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith,
      fun hnm => ?_⟩ <;>
    first
    | exact False.elim (hnm (by decide))
    | (unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith)

private lemma thomas_step_pos_10_19
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {C D : R} (hC_lo : 12 < 185 * C) (hC_hi : 160 * C < 11)
    (hD_lo : 37 ≤ 1681 * D) (hD_hi : 12321 * D ≤ 275) :
    ∀ idx, 10 ≤ idx → idx < 20 → 0 < chamberStepGap 1 C D idx ∧
      (idx ∉ magicCutIndices → 3 * chamberStepGap 1 C D idx < (2 : R)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  intro idx hlo hhi
  interval_cases idx <;>
    refine ⟨by unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith,
      fun hnm => ?_⟩ <;>
    first
    | exact False.elim (hnm (by decide))
    | (unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith)

private lemma thomas_step_pos_20_28
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {C D : R} (hC_lo : 12 < 185 * C) (hC_hi : 160 * C < 11)
    (hD_lo : 37 ≤ 1681 * D) (hD_hi : 12321 * D ≤ 275) :
    ∀ idx, 20 ≤ idx → idx < 29 → 0 < chamberStepGap 1 C D idx ∧
      (idx ∉ magicCutIndices → 3 * chamberStepGap 1 C D idx < (2 : R)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  intro idx hlo hhi
  interval_cases idx <;>
    refine ⟨by unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith,
      fun hnm => ?_⟩ <;>
    first
    | exact False.elim (hnm (by decide))
    | (unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith)

private lemma thomas_box_step_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {C D : R} (hC_lo : 12 < 185 * C) (hC_hi : 160 * C < 11)
    (hD_lo : 37 ≤ 1681 * D) (hD_hi : 12321 * D ≤ 275) :
    (∀ idx < 29, 0 < chamberStepGap 1 C D idx) ∧
      (∀ m ∈ magicCutIndices, (2 : R) < 3 * chamberStepGap 1 C D m) ∧
      (∀ n < 29, n ∉ magicCutIndices → 3 * chamberStepGap 1 C D n < (2 : R)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  refine ⟨?_, ?_, ?_⟩
  · intro idx hidx
    by_cases h10 : idx < 10
    · exact (thomas_step_pos_0_9 hC_lo hC_hi hD_lo hD_hi idx h10).1
    · by_cases h20 : idx < 20
      · exact (thomas_step_pos_10_19 hC_lo hC_hi hD_lo hD_hi idx (Nat.le_of_not_lt h10) h20).1
      · exact (thomas_step_pos_20_28 hC_lo hC_hi hD_lo hD_hi idx (Nat.le_of_not_lt h20) hidx).1
  · intro m hm
    simp only [magicCutIndices, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      (unfold chamberStepGap chamberOrderedSubshell twiceNilssonEnergy; norm_num; linarith)
  · intro n hn hnm
    by_cases h10 : n < 10
    · exact (thomas_step_pos_0_9 hC_lo hC_hi hD_lo hD_hi n h10).2 hnm
    · by_cases h20 : n < 20
      · exact (thomas_step_pos_10_19 hC_lo hC_hi hD_lo hD_hi n (Nat.le_of_not_lt h10) h20).2 hnm
      · exact (thomas_step_pos_20_28 hC_lo hC_hi hD_lo hD_hi n (Nat.le_of_not_lt h20) hn).2 hnm

/-- Exact cleared monotonicity factorisation of `D_Thomas(q) = (q - 1) / (4 q²)` on `[1, 2)`:
for `4 q₁² D₁ = q₁ - 1` and `4 q₂² D₂ = q₂ - 1`,
`(4 q₁² q₂²)(D₂ - D₁) = (q₂ - q₁)(1 - (q₁ - 1)(q₂ - 1))`. -/
theorem thomas_l2_monotone_identity
    {R : Type*} [CommRing R] {q₁ q₂ D₁ D₂ : R}
    (hD₁ : 4 * q₁ ^ 2 * D₁ = q₁ - 1)
    (hD₂ : 4 * q₂ ^ 2 * D₂ = q₂ - 1) :
    (4 * q₁ ^ 2 * q₂ ^ 2) * (D₂ - D₁) = (q₂ - q₁) * (1 - (q₁ - 1) * (q₂ - 1)) := by
  linear_combination q₁ ^ 2 * hD₂ - q₂ ^ 2 * hD₁

/-- Over `[11 / 10, 9 / 8]` (`11 ≤ 10 q ∧ 8 q ≤ 9`), the cleared raw-normalised Thomas candidate
`4 q² D = q - 1` satisfies `5 ≤ 242 D` and `81 D ≤ 2`, placing `D` strictly inside the
zero-false-positive rational interval `(2014 / 100000, 2556 / 100000)`. -/
theorem thomas_l2_wide_farey_window
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q D : R} (hq_lo : 11 ≤ 10 * q) (hq_hi : 8 * q ≤ 9)
    (hD : 4 * q ^ 2 * D = q - 1) :
    2014 < 100000 * D ∧ 100000 * D < 2556 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := by linarith
  have h4q2_pos : 0 < 4 * q ^ 2 := by
    have hq2 : 0 < q ^ 2 := by rw [sq]; exact mul_pos hq_pos hq_pos
    linarith
  have hlo_eq : (4 * q ^ 2) * (242 * D - 5) = (10 * q - 11) * (22 - 2 * q) := by
    linear_combination 242 * hD
  have hlo_nn : 0 ≤ 242 * D - 5 := by
    apply nonneg_of_pos_mul_nonneg h4q2_pos
    rw [hlo_eq]
    exact mul_nonneg (by linarith) (by linarith)
  have hhi_eq : (4 * q ^ 2) * (2 - 81 * D) = (9 - 8 * q) * (9 - q) := by
    linear_combination -81 * hD
  have hhi_nn : 0 ≤ 2 - 81 * D := by
    apply nonneg_of_pos_mul_nonneg h4q2_pos
    rw [hhi_eq]
    exact mul_nonneg (by linarith) (by linarith)
  exact ⟨by linarith, by linarith⟩

/-- **`N50` Chamber Placement & `1 / 3000` Nilsson Proximity Theorem (`qou-kewy`, `qou-nk50`).**
Over any strict ordered commutative ring `R`, whenever `41 ≤ 37 q` and `100 q ≤ 111` and `(ρ, C, D)`
satisfy the cleared Kenyon and raw-normalised Thomas equations
`0 < ρ`, `ρ² (q⁴ + 1) = q⁴ + q² + 1`, `2 C = ρ (q - 1)`, `4 q² D = q - 1`:
1. `2014 < 100000 * D ∧ 100000 * D < 2556` (`0.02014 < D < 0.02556`);
2. `-1 < 3000 * D - 66 ∧ 3000 * D - 66 < 1` (`|D - 11 / 500| < 1 / 3000`);
3. `(1, C, D)` lies in `InMayerJensenIntruderCone 1 C D`;
4. `(1, C, D)` lies in `InZeroFPSevenMagicGapChamber 1 C D`, so all `30` subshells are strictly
   ordered and all `7` Mayer–Jensen magic gaps `[2, 8, 20, 28, 50, 82, 126]` strictly dominate
   every non-magic gap up to `cum ≤ 184`. -/
theorem n50_thomas_in_seven_magic_chamber
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q ρ C D : R}
    (hq_lo : 41 ≤ 37 * q) (hq_hi : 100 * q ≤ 111)
    (hρ_pos : 0 < ρ) (hρ_sq : ρ ^ 2 * (q ^ 4 + 1) = q ^ 4 + q ^ 2 + 1)
    (hC : 2 * C = ρ * (q - 1))
    (hD : 4 * q ^ 2 * D = q - 1) :
    (2014 < 100000 * D ∧ 100000 * D < 2556) ∧
      (-1 < 3000 * D - 66 ∧ 3000 * D - 66 < 1) ∧
      InMayerJensenIntruderCone 1 C D ∧
      InZeroFPSevenMagicGapChamber 1 C D ∧
      ((∀ idx < 29, 0 < chamberStepGap 1 C D idx) ∧
        (∀ m ∈ magicCutIndices, ∀ n < 29, n ∉ magicCutIndices →
          chamberStepGap 1 C D n < chamberStepGap 1 C D m)) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := by linarith
  have hqm1_pos : 0 < q - 1 := by linarith
  have hq2_pos : 0 < q ^ 2 := by rw [sq]; exact mul_pos hq_pos hq_pos
  have h4q2_pos : 0 < 4 * q ^ 2 := by linarith
  have hD_lo_eq : (4 * q ^ 2) * (1681 * D - 37) = (37 * q - 41) * (41 - 4 * q) := by
    linear_combination 1681 * hD
  have hD_lo : 37 ≤ 1681 * D := by
    have hnn : 0 ≤ 1681 * D - 37 := by
      apply nonneg_of_pos_mul_nonneg h4q2_pos
      rw [hD_lo_eq]
      exact mul_nonneg (by linarith) (by linarith)
    linarith
  have hD_hi_eq : (4 * q ^ 2) * (275 - 12321 * D) = (111 - 100 * q) * (111 - 11 * q) := by
    linear_combination -12321 * hD
  have hD_hi : 12321 * D ≤ 275 := by
    have hnn : 0 ≤ 275 - 12321 * D := by
      apply nonneg_of_pos_mul_nonneg h4q2_pos
      rw [hD_hi_eq]
      exact mul_nonneg (by linarith) (by linarith)
    linarith
  have hq4p1_pos : 0 < q ^ 4 + 1 := by
    have hq4_nn : 0 ≤ q ^ 4 := by
      rw [show q ^ 4 = (q ^ 2) ^ 2 by ring]
      exact sq_nonneg (q ^ 2)
    linarith
  have hρ_hi : 4 * ρ < 5 := by
    have hρ_hi_eq :
        (q ^ 4 + 1) * ((5 - 4 * ρ) * (5 + 4 * ρ)) = 8 * (q ^ 2 - 1) ^ 2 + (q ^ 4 + 1) := by
      linear_combination -16 * hρ_sq
    have hsq_nn : 0 ≤ (q ^ 2 - 1) ^ 2 := sq_nonneg (q ^ 2 - 1)
    have hprod : 0 < (5 - 4 * ρ) * (5 + 4 * ρ) := by
      apply pos_of_pos_mul_pos hq4p1_pos
      rw [hρ_hi_eq]
      linarith
    have hsum_pos : 0 < 5 + 4 * ρ := by linarith
    have hprod_comm : (5 + 4 * ρ) * (5 - 4 * ρ) = (5 - 4 * ρ) * (5 + 4 * ρ) := by ring
    rw [← hprod_comm] at hprod
    have hsub : 0 < 5 - 4 * ρ := pos_of_pos_mul_pos hsum_pos hprod
    linarith
  have hρ_lo : 6 < 5 * ρ := by
    have hρ_lo_eq :
        (2 * (q ^ 4 + 1)) * ((5 * ρ - 6) * (5 * ρ + 6)) =
          (3 - 2 * q ^ 2) * (11 * q ^ 2 - 7) + (3 * q ^ 2 - 1) := by
      linear_combination 50 * hρ_sq
    have hq2_gt1 : 1 < q ^ 2 := by
      have hsub : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
      have hp : 0 < (q - 1) * (q + 1) := mul_pos hqm1_pos (by linarith)
      linarith
    have hq2_le : 10000 * q ^ 2 ≤ 12321 := by
      have hfac : 12321 - 10000 * q ^ 2 = (111 - 100 * q) * (111 + 100 * q) := by ring
      have hnn : 0 ≤ (111 - 100 * q) * (111 + 100 * q) := mul_nonneg (by linarith) (by linarith)
      linarith
    have hprod : 0 < (5 * ρ - 6) * (5 * ρ + 6) := by
      apply pos_of_pos_mul_pos (by linarith : 0 < 2 * (q ^ 4 + 1))
      rw [hρ_lo_eq]
      have hp1 : 0 < (3 - 2 * q ^ 2) * (11 * q ^ 2 - 7) := mul_pos (by linarith) (by linarith)
      linarith
    have hsum_pos : 0 < 5 * ρ + 6 := by linarith
    have hprod_comm : (5 * ρ + 6) * (5 * ρ - 6) = (5 * ρ - 6) * (5 * ρ + 6) := by ring
    rw [← hprod_comm] at hprod
    have hsub : 0 < 5 * ρ - 6 := pos_of_pos_mul_pos hsum_pos hprod
    linarith
  have hC_lo : 12 < 185 * C := by
    have h10C : 6 * (q - 1) < 10 * C := by
      have hm : 6 * (q - 1) < (5 * ρ) * (q - 1) := mul_lt_mul_of_pos_right hρ_lo hqm1_pos
      have heq : (5 * ρ) * (q - 1) = 10 * C := by linear_combination -5 * hC
      linarith
    linarith
  have hC_hi : 160 * C < 11 := by
    have h8C : 8 * C < 5 * (q - 1) := by
      have hm : (4 * ρ) * (q - 1) < 5 * (q - 1) := mul_lt_mul_of_pos_right hρ_hi hqm1_pos
      have heq : 8 * C = (4 * ρ) * (q - 1) := by linear_combination 4 * hC
      linarith
    linarith
  have hmj : InMayerJensenIntruderCone 1 C D :=
    ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
  have hch : InZeroFPSevenMagicGapChamber 1 C D :=
    ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩
  obtain ⟨hpos_all, hmag_gt, hnon_lt⟩ := thomas_box_step_bounds hC_lo hC_hi hD_lo hD_hi
  refine ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, hmj, hch, ⟨hpos_all, ?_⟩⟩
  intro m hm n hn hnm
  have hm2 : (2 : R) < 3 * chamberStepGap 1 C D m := hmag_gt m hm
  have hn2 : 3 * chamberStepGap 1 C D n < (2 : R) := hnon_lt n hn hnm
  linarith

/-! ## Section 2: `N20` (`qou-4xi8`) — Artinian Jet-Ring Totality & Borromean Markov Zero -/

/-- Exact factorisation `q - q⁻¹ = q⁻¹(q + 1)(q - 1)` over any commutative ring with `q · q⁻¹ = 1`. -/
theorem skein_factor_jet {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q - qi = qi * (q + 1) * (q - 1) := by
  linear_combination -q * hq

/-- **`N20` Artinian Jet-Ring Nilpotence (`qou-4xi8`).**
In any Artinian jet quotient `R` where `(q - 1)^{N+1} = 0` and `q · q⁻¹ = 1`, every skein power
`(q - q⁻¹)^k` with `N + 1 ≤ k` vanishes identically, so any slot series in `h = q - q⁻¹`
terminates algebraically after finitely many terms without analytic convergence hypotheses. -/
theorem skein_nilpotent_of_jet_nilpotent
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1)
    {N : Nat} (hjet : (q - 1) ^ (N + 1) = 0) :
    (q - qi) ^ (N + 1) = 0 ∧ ∀ k : Nat, N + 1 ≤ k → (q - qi) ^ k = 0 := by
  have hpow : (q - qi) ^ (N + 1) = 0 := by
    rw [skein_factor_jet q qi hq, mul_pow, mul_pow, hjet, mul_zero]
  refine ⟨hpow, fun k hk => ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [pow_add, hpow, zero_mul]

/-- Coordinate-free `2 × 2` endomorphism entries over `[CommRing R]`, avoiding linear-algebra
imports and transcendental types (`N20`). -/
structure BorEnd2 (R : Type*) where
  a00 : R
  a01 : R
  a10 : R
  a11 : R

namespace BorEnd2

def mul {R : Type*} [CommRing R] (A B : BorEnd2 R) : BorEnd2 R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10, A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10, A.a10 * B.a01 + A.a11 * B.a11⟩

def cube {R : Type*} [CommRing R] (A : BorEnd2 R) : BorEnd2 R :=
  A.mul (A.mul A)

def tr {R : Type*} [CommRing R] (A : BorEnd2 R) : R :=
  A.a00 + A.a11

def det {R : Type*} [CommRing R] (A : BorEnd2 R) : R :=
  A.a00 * A.a11 - A.a01 * A.a10

theorem tr_cube {R : Type*} [CommRing R] (A : BorEnd2 R) :
    A.cube.tr = A.tr ^ 3 - 3 * A.det * A.tr := by
  simp only [cube, mul, tr, det]
  ring

end BorEnd2

/-- Two-dimensional Hecke generator `σ₀` over `[CommRing R]`. -/
def hs1Ring {R : Type*} [CommRing R] (q qi : R) : BorEnd2 R :=
  ⟨q, 1, 0, -qi⟩

/-- Two-dimensional Hecke inverse generator `σ₁⁻¹` over `[CommRing R]`. -/
def hs2invRing {R : Type*} [CommRing R] (q qi : R) : BorEnd2 R :=
  ⟨-q, 0, 1, qi⟩

/-- Borromean elementary factor `σ₀ σ₁⁻¹` and trace `tr((σ₀ σ₁⁻¹)³)` over `[CommRing R]`. -/
def borTraceRing {R : Type*} [CommRing R] (q qi : R) : R :=
  ((hs1Ring q qi).mul (hs2invRing q qi)).cube.tr

/-- Colour-`1` Borromean Markov state numerator `[4]_q · 1 + [2]_q · tr((σ₀ σ₁⁻¹)³)` over `R`. -/
def borOmegaNumRing {R : Type*} [CommRing R] (q qi : R) : R :=
  (q ^ 3 + q + qi + qi ^ 3) + (q + qi) * borTraceRing q qi

/-- Cleared twice fidelity energy numerator `q⁷ (2 [4]_q + [2]_q · tr((σ₀ σ₁⁻¹)³)²)` over `R`. -/
def borTwoEnergyCleared {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 7 * (2 * (q ^ 3 + q + qi + qi ^ 3) + (q + qi) * (borTraceRing q qi) ^ 2)

/-- Palindromic degree-`12` Borromean Markov numerator polynomial `P₁₂(q)`. -/
def borromeanP12 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1

/-- Over any commutative ring `R` with `q · q⁻¹ = 1`, `tr((σ₀ σ₁⁻¹)³)` equals
`(1 - q² - q⁻²)³ - 3(1 - q² - q⁻²)` and `q⁷ ω_num(q, q⁻¹) = -P₁₂(q) (q² + 1)`. -/
theorem borromean_omegaNum_cleared
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    borTraceRing q qi = (1 - q ^ 2 - qi ^ 2) ^ 3 - 3 * (1 - q ^ 2 - qi ^ 2) ∧
      q ^ 7 * borOmegaNumRing q qi = -borromeanP12 q * (q ^ 2 + 1) := by
  have htrA : ((hs1Ring q qi).mul (hs2invRing q qi)).tr = 1 - q ^ 2 - qi ^ 2 := by
    simp only [hs1Ring, hs2invRing, BorEnd2.mul, BorEnd2.tr]
    ring
  have hdetA : ((hs1Ring q qi).mul (hs2invRing q qi)).det = 1 := by
    simp only [hs1Ring, hs2invRing, BorEnd2.mul, BorEnd2.det]
    linear_combination (q * qi + 1) * hq
  have htr3 : borTraceRing q qi = (1 - q ^ 2 - qi ^ 2) ^ 3 - 3 * (1 - q ^ 2 - qi ^ 2) := by
    unfold borTraceRing
    rw [BorEnd2.tr_cube, htrA, hdetA]
    ring
  refine ⟨htr3, ?_⟩
  unfold borOmegaNumRing borromeanP12
  rw [htr3]
  have h1 : (1 - q ^ 2 - qi ^ 2) * q ^ 2 = q ^ 2 - q ^ 4 - 1 := by
    linear_combination -(q * qi + 1) * hq
  have h2 : (q ^ 3 + q + qi + qi ^ 3) * q ^ 3 = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by
    linear_combination ((q * qi) ^ 2 + q * qi + q ^ 2 + 1) * hq
  have h3 : (q + qi) * q = q ^ 2 + 1 := by
    linear_combination hq
  calc
    q ^ 7 * ((q ^ 3 + q + qi + qi ^ 3) +
        (q + qi) * ((1 - q ^ 2 - qi ^ 2) ^ 3 - 3 * (1 - q ^ 2 - qi ^ 2)))
      = ((q ^ 3 + q + qi + qi ^ 3) * q ^ 3) * q ^ 4 +
          ((q + qi) * q) * (((1 - q ^ 2 - qi ^ 2) * q ^ 2) ^ 3 -
            3 * q ^ 4 * ((1 - q ^ 2 - qi ^ 2) * q ^ 2)) := by ring
    _ = -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) *
          (q ^ 2 + 1) := by
      rw [h1, h2, h3]
      ring

/-- Exact reduction of the degree-`12` palindromic Borromean polynomial `P₁₂(q)` to the depressed
cubic `y³ - 4 y - 1` in `y = q² + q⁻² - 1` over `[CommRing R]`. -/
theorem borromean_p12_eq_depressed_cubic
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    borromeanP12 q = (q ^ 4 - q ^ 2 + 1) ^ 3 - 4 * q ^ 4 * (q ^ 4 - q ^ 2 + 1) - q ^ 6 ∧
      borromeanP12 q =
        q ^ 6 * ((q ^ 2 + qi ^ 2 - 1) ^ 3 - 4 * (q ^ 2 + qi ^ 2 - 1) - 1) := by
  have hpoly :
      borromeanP12 q = (q ^ 4 - q ^ 2 + 1) ^ 3 - 4 * q ^ 4 * (q ^ 4 - q ^ 2 + 1) - q ^ 6 := by
    unfold borromeanP12
    ring
  refine ⟨hpoly, ?_⟩
  have hqy : q ^ 2 * (q ^ 2 + qi ^ 2 - 1) = q ^ 4 - q ^ 2 + 1 := by
    linear_combination (q * qi + 1) * hq
  rw [hpoly, ← hqy]
  ring

/-- **`N20` Borromean Markov Sign-Change Bracket & Positive Fidelity Energy (`qou-4xi8`).**
Over any strict ordered commutative ring `R`, the cleared Borromean Markov factor `-P₁₂(q)` is
strictly positive at `q = 111 / 100` (`100 q = 111`) and `q = 8 / 5` (`5 q = 8`) and strictly
negative at `q = 83 / 50` (`50 q = 83`) and `q = 2`, certifying the real Markov zero inside
`(8 / 5, 83 / 50) ⊂ (111 / 100, 2)`, whereas the cleared fidelity energy denominator
`borTwoEnergyCleared q qi` remains strictly positive for every `0 < q` (`q · q⁻¹ = 1`). -/
theorem borromean_markov_numerator_sign_change_and_energy_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ q : R, 100 * q = 111 → 0 < (100 : R) ^ 12 * (-borromeanP12 q)) ∧
      (∀ q : R, 5 * q = 8 → 0 < (5 : R) ^ 12 * (-borromeanP12 q)) ∧
      (∀ q : R, 50 * q = 83 → (50 : R) ^ 12 * (-borromeanP12 q) < 0) ∧
      (-borromeanP12 (2 : R) = -1301 ∧ (-borromeanP12 (2 : R)) < 0) ∧
      (∀ q qi : R, 0 < q → q * qi = 1 → 0 < borTwoEnergyCleared q qi) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro q hq111
    have heval : (100 : R) ^ 12 * (-borromeanP12 q) = 7552554210480276578260079 := by
      unfold borromeanP12
      calc
        (100 : R) ^ 12 * -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          = -((100 * q) ^ 12 - 3 * 100 ^ 2 * (100 * q) ^ 10 + 2 * 100 ^ 4 * (100 * q) ^ 8 -
              4 * 100 ^ 6 * (100 * q) ^ 6 + 2 * 100 ^ 8 * (100 * q) ^ 4 -
              3 * 100 ^ 10 * (100 * q) ^ 2 + 100 ^ 12) := by ring
        _ = 7552554210480276578260079 := by rw [hq111]; norm_num
    rw [heval]
    linarith
  · intro q hq85
    have heval : (5 : R) ^ 12 * (-borromeanP12 q) = 5654499439 := by
      unfold borromeanP12
      calc
        (5 : R) ^ 12 * -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          = -((5 * q) ^ 12 - 3 * 5 ^ 2 * (5 * q) ^ 10 + 2 * 5 ^ 4 * (5 * q) ^ 8 -
              4 * 5 ^ 6 * (5 * q) ^ 6 + 2 * 5 ^ 8 * (5 * q) ^ 4 -
              3 * 5 ^ 10 * (5 * q) ^ 2 + 5 ^ 12) := by ring
        _ = 5654499439 := by rw [hq85]; norm_num
    rw [heval]
    linarith
  · intro q hq8350
    have heval : (50 : R) ^ 12 * (-borromeanP12 q) = -173138635167736042661 := by
      unfold borromeanP12
      calc
        (50 : R) ^ 12 * -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          = -((50 * q) ^ 12 - 3 * 50 ^ 2 * (50 * q) ^ 10 + 2 * 50 ^ 4 * (50 * q) ^ 8 -
              4 * 50 ^ 6 * (50 * q) ^ 6 + 2 * 50 ^ 8 * (50 * q) ^ 4 -
              3 * 50 ^ 10 * (50 * q) ^ 2 + 50 ^ 12) := by ring
        _ = -173138635167736042661 := by rw [hq8350]; norm_num
    rw [heval]
    linarith
  · unfold borromeanP12
    exact ⟨by norm_num, by linarith⟩
  · intro q qi hq0 hq
    have hsplit :
        borTwoEnergyCleared q qi =
          2 * q ^ 4 * (q ^ 6 + q ^ 4 + q ^ 2 + 1) +
            (q ^ 2 + 1) * (q ^ 3 * borTraceRing q qi) ^ 2 := by
      unfold borTwoEnergyCleared
      have h2 : (q ^ 3 + q + qi + qi ^ 3) * q ^ 3 = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by
        linear_combination ((q * qi) ^ 2 + q * qi + q ^ 2 + 1) * hq
      have h3 : (q + qi) * q = q ^ 2 + 1 := by
        linear_combination hq
      calc
        q ^ 7 * (2 * (q ^ 3 + q + qi + qi ^ 3) + (q + qi) * (borTraceRing q qi) ^ 2)
          = 2 * q ^ 4 * ((q ^ 3 + q + qi + qi ^ 3) * q ^ 3) +
              ((q + qi) * q) * (q ^ 3 * borTraceRing q qi) ^ 2 := by ring
        _ = 2 * q ^ 4 * (q ^ 6 + q ^ 4 + q ^ 2 + 1) +
              (q ^ 2 + 1) * (q ^ 3 * borTraceRing q qi) ^ 2 := by rw [h2, h3]
    rw [hsplit]
    have hq2 : 0 < q ^ 2 := by rw [sq]; exact mul_pos hq0 hq0
    have hq4 : 0 < q ^ 4 := by
      rw [show q ^ 4 = q ^ 2 * q ^ 2 by ring]
      exact mul_pos hq2 hq2
    have hq6 : 0 < q ^ 6 := by
      rw [show q ^ 6 = q ^ 4 * q ^ 2 by ring]
      exact mul_pos hq4 hq2
    have hfirst : 0 < 2 * q ^ 4 * (q ^ 6 + q ^ 4 + q ^ 2 + 1) :=
      mul_pos (by linarith) (by linarith)
    have hsecond : 0 ≤ (q ^ 2 + 1) * (q ^ 3 * borTraceRing q qi) ^ 2 :=
      mul_nonneg (by linarith) (sq_nonneg _)
    linarith

/-! ## Section 3: `N64` / `N65` (`qou-0qdl`) — 4D Hypercubic `B₄` Isotropy & Quartic Artefact -/

/-- General bilinear momentum symbol `∑_{μ,ν} c_{μν} k_μ k_ν` on `Fin 4 → R`. -/
def quadSymbol4 {R : Type*} [CommRing R] (c : Fin 4 → Fin 4 → R) (k : Fin 4 → R) : R :=
  ∑ μ : Fin 4, ∑ ν : Fin 4, c μ ν * k μ * k ν

/-- Isotropic 4D Euclidean quadratic symbol `k₀² + k₁² + k₂² + k₃²`. -/
def euclidSq4 {R : Type*} [CommRing R] (k : Fin 4 → R) : R :=
  k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2

/-- `S₄`-invariant anisotropic sum-squared symbol `(k₀ + k₁ + k₂ + k₃)²`. -/
def sumSq4 {R : Type*} [CommRing R] (k : Fin 4 → R) : R :=
  (k 0 + k 1 + k 2 + k 3) ^ 2

/-- Quartic 4D hypercubic invariant `k₀⁴ + k₁⁴ + k₂⁴ + k₃⁴`. -/
def quarticSum4 {R : Type*} [CommRing R] (k : Fin 4 → R) : R :=
  k 0 ^ 4 + k 1 ^ 4 + k 2 ^ 4 + k 3 ^ 4

/-- Coordinate basis vector `e_α` on `Fin 4 → R`. -/
def basisVec4 {R : Type*} [CommRing R] (α : Fin 4) : Fin 4 → R :=
  fun μ => if μ = α then 1 else 0

/-- Single-axis sign reflection `k_α ↦ -k_α` generating the hypercubic group `B₄ = (ℤ/2)⁴ ⋊ S₄`. -/
def flipAxis4 {R : Type*} [CommRing R] (α : Fin 4) (k : Fin 4 → R) : Fin 4 → R :=
  fun μ => if μ = α then -k μ else k μ

/-- Bare `S₄` coordinate-permutation invariance preserves the two-parameter quadratic family
`a · euclidSq4 k + b · sumSq4 k`, and `sumSq4` is not proportional to `euclidSq4` (`N64`). -/
theorem s4_allows_anisotropic_sum_sq
    {R : Type*} [CommRing R] [Nontrivial R]
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    (∀ (a b : R) (σ : Equiv.Perm (Fin 4)) (k : Fin 4 → R),
      a * euclidSq4 (k ∘ σ) + b * sumSq4 (k ∘ σ) = a * euclidSq4 k + b * sumSq4 k) ∧
      ¬ ∃ C : R, ∀ k : Fin 4 → R, sumSq4 k = C * euclidSq4 k := by
  constructor
  · intro a b σ k
    have he : euclidSq4 (k ∘ σ) = ∑ μ : Fin 4, (k (σ μ)) ^ 2 := by
      simp [euclidSq4, Fin.sum_univ_four]
    have he0 : euclidSq4 k = ∑ μ : Fin 4, (k μ) ^ 2 := by
      simp [euclidSq4, Fin.sum_univ_four]
    have hs : sumSq4 (k ∘ σ) = (∑ μ : Fin 4, k (σ μ)) ^ 2 := by
      simp [sumSq4, Fin.sum_univ_four]
    have hs0 : sumSq4 k = (∑ μ : Fin 4, k μ) ^ 2 := by
      simp [sumSq4, Fin.sum_univ_four]
    rw [he, he0, hs, hs0,
      Equiv.sum_comp σ (fun μ : Fin 4 => (k μ) ^ 2),
      Equiv.sum_comp σ k]
  · rintro ⟨C, hC⟩
    let w1 : Fin 4 → R := fun i => if i = 0 then 1 else 0
    let wm : Fin 4 → R := fun i => if i = 0 then 1 else if i = 1 then -1 else 0
    have h10 := hC w1
    have h1m := hC wm
    have hw1s : sumSq4 w1 = 1 := by unfold sumSq4 w1; simp
    have hw1e : euclidSq4 w1 = 1 := by unfold euclidSq4 w1; simp
    have hwms : sumSq4 wm = 0 := by unfold sumSq4 wm; simp
    have hwme : euclidSq4 wm = 2 := by unfold euclidSq4 wm; simp; ring
    rw [hw1s, hw1e] at h10
    rw [hwms, hwme] at h1m
    have hC1 : C = 1 := by linear_combination -h10
    have htwo : 2 * C = 0 := by linear_combination -h1m
    have hzero : C = 0 := h2 C htwo
    rw [hC1] at hzero
    exact one_ne_zero hzero

private lemma quadSymbol4_two_basis
    {R : Type*} [CommRing R] (c : Fin 4 → Fin 4 → R) (μ ν : Fin 4) (a b : R) :
    quadSymbol4 c (fun i => a * basisVec4 μ i + b * basisVec4 ν i) =
      a ^ 2 * c μ μ + a * b * c μ ν + b * a * c ν μ + b ^ 2 * c ν ν := by
  unfold quadSymbol4 basisVec4
  have hinner :
      ∀ i : Fin 4,
        (∑ j : Fin 4,
          c i j * (a * (if i = μ then (1 : R) else 0) + b * (if i = ν then 1 else 0)) *
            (a * (if j = μ then 1 else 0) + b * (if j = ν then 1 else 0))) =
          (a * (if i = μ then 1 else 0) + b * (if i = ν then 1 else 0)) *
            (a * c i μ + b * c i ν) := by
    intro i
    have hterm :
        ∀ j : Fin 4,
          c i j * (a * (if i = μ then (1 : R) else 0) + b * (if i = ν then 1 else 0)) *
              (a * (if j = μ then 1 else 0) + b * (if j = ν then 1 else 0)) =
            (if j = μ then (a * (if i = μ then 1 else 0) + b * (if i = ν then 1 else 0)) * (a * c i j)
              else 0) +
              (if j = ν then (a * (if i = μ then 1 else 0) + b * (if i = ν then 1 else 0)) * (b * c i j)
                else 0) := by
      intro j
      by_cases hjm : j = μ <;> by_cases hjn : j = ν <;> simp [hjm, hjn] <;> split_ifs <;> ring
    simp_rw [hterm, Finset.sum_add_distrib]
    simp [mul_add]
  simp_rw [hinner]
  have houter :
      ∀ i : Fin 4,
        (a * (if i = μ then (1 : R) else 0) + b * (if i = ν then 1 else 0)) *
            (a * c i μ + b * c i ν) =
          (if i = μ then a * (a * c i μ + b * c i ν) else 0) +
            (if i = ν then b * (a * c i μ + b * c i ν) else 0) := by
    intro i
    by_cases him : i = μ <;> by_cases hin : i = ν <;> simp [him, hin] <;> split_ifs <;> ring
  simp_rw [houter, Finset.sum_add_distrib]
  simp
  ring

/-- **`N64` Hypercubic `B₄` Isotropy Theorem (`qou-0qdl`).**
Over any commutative ring `R` with `2` regular (`∀ x, 2 * x = 0 → x = 0`), any symmetric bilinear
momentum symbol `quadSymbol4 c` invariant under 4D coordinate permutations (`S₄`) and single-axis
sign reflections `flipAxis4` (`B₄ = (ℤ/2)⁴ ⋊ S₄`) has vanishing off-diagonal couplings
`c μ ν = 0` (`μ ≠ ν`), equal diagonal weights `c μ μ = c 0 0`, and collapses identically to the
isotropic Euclidean symbol `c 0 0 * (k₀² + k₁² + k₂² + k₃²)`. -/
theorem b4_forces_isotropic_euclidean_symbol
    {R : Type*} [CommRing R]
    (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (c : Fin 4 → Fin 4 → R)
    (hsym : ∀ μ ν : Fin 4, c μ ν = c ν μ)
    (hperm : ∀ (σ : Equiv.Perm (Fin 4)) (k : Fin 4 → R), quadSymbol4 c (k ∘ σ) = quadSymbol4 c k)
    (hflip : ∀ (α : Fin 4) (k : Fin 4 → R), quadSymbol4 c (flipAxis4 α k) = quadSymbol4 c k) :
    (∀ μ ν : Fin 4, μ ≠ ν → c μ ν = 0) ∧
      (∀ μ : Fin 4, c μ μ = c 0 0) ∧
      (∀ k : Fin 4 → R, quadSymbol4 c k = c 0 0 * euclidSq4 k) := by
  have hbasis : ∀ μ : Fin 4, quadSymbol4 c (basisVec4 μ) = c μ μ := by
    intro μ
    have h := quadSymbol4_two_basis c μ μ 1 0
    have hvec : (fun i => (1 : R) * basisVec4 μ i + 0 * basisVec4 μ i) = basisVec4 μ := by
      funext i; ring
    rw [hvec] at h
    linear_combination h
  have hdiag : ∀ μ : Fin 4, c μ μ = c 0 0 := by
    intro μ
    have hcomp : basisVec4 (R := R) 0 ∘ Equiv.swap (0 : Fin 4) μ = basisVec4 μ := by
      funext i
      unfold Function.comp basisVec4
      by_cases hi : i = μ
      · subst hi; simp
      · by_cases h0 : i = 0
        · subst h0
          simp [Equiv.swap_apply_left, hi]
          intro h
          exact False.elim (hi h.symm)
        · simp [Equiv.swap_apply_of_ne_of_ne h0 hi, hi, h0]
    have hp := hperm (Equiv.swap 0 μ) (basisVec4 0)
    rw [hcomp, hbasis μ, hbasis 0] at hp
    exact hp
  have hoff : ∀ μ ν : Fin 4, μ ≠ ν → c μ ν = 0 := by
    intro μ ν hne
    let pPlus : Fin 4 → R := fun i => (1 : R) * basisVec4 μ i + (1 : R) * basisVec4 ν i
    let pMinus : Fin 4 → R := fun i => (-1 : R) * basisVec4 μ i + (1 : R) * basisVec4 ν i
    have hfl_vec : flipAxis4 μ pPlus = pMinus := by
      funext i
      unfold flipAxis4 pPlus pMinus basisVec4
      by_cases him : i = μ
      · subst him
        have hne' : i ≠ ν := hne
        simp [hne']
      · simp [him]
    have hfl := hflip μ pPlus
    rw [hfl_vec, quadSymbol4_two_basis c μ ν (-1) 1, quadSymbol4_two_basis c μ ν 1 1] at hfl
    have h4 : 2 * (2 * c μ ν) = 0 := by
      linear_combination 2 * (hsym μ ν) - hfl
    exact h2 (c μ ν) (h2 (2 * c μ ν) h4)
  refine ⟨hoff, hdiag, fun k => ?_⟩
  simp only [quadSymbol4, euclidSq4, Fin.sum_univ_four]
  rw [hdiag 1, hdiag 2, hdiag 3,
    hoff 0 1 (by decide), hoff 0 2 (by decide), hoff 0 3 (by decide),
    hoff 1 0 (by decide), hoff 1 2 (by decide), hoff 1 3 (by decide),
    hoff 2 0 (by decide), hoff 2 1 (by decide), hoff 2 3 (by decide),
    hoff 3 0 (by decide), hoff 3 1 (by decide), hoff 3 2 (by decide)]
  ring

/-- Quartic `B₄` invariant `quarticSum4` is invariant under all single-axis sign reflections and
coordinate permutations, yet is not proportional to `(euclidSq4 k)²`, proving anisotropy begins
strictly at quartic order `k⁴` (`N64`). -/
theorem b4_quartic_anisotropy_witness
    {R : Type*} [CommRing R] [Nontrivial R]
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    (∀ (α : Fin 4) (k : Fin 4 → R), quarticSum4 (flipAxis4 α k) = quarticSum4 k) ∧
      (∀ (σ : Equiv.Perm (Fin 4)) (k : Fin 4 → R), quarticSum4 (k ∘ σ) = quarticSum4 k) ∧
      ¬ ∃ C : R, ∀ k : Fin 4 → R, quarticSum4 k = C * (euclidSq4 k) ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · intro α k
    fin_cases α <;> (unfold quarticSum4 flipAxis4; simp; ring)
  · intro σ k
    have hq1 : quarticSum4 (k ∘ σ) = ∑ μ : Fin 4, (k (σ μ)) ^ 4 := by
      simp [quarticSum4, Fin.sum_univ_four]
    have hq0 : quarticSum4 k = ∑ μ : Fin 4, (k μ) ^ 4 := by
      simp [quarticSum4, Fin.sum_univ_four]
    rw [hq1, hq0, Equiv.sum_comp σ (fun μ : Fin 4 => (k μ) ^ 4)]
  · rintro ⟨C, hC⟩
    let v1 : Fin 4 → R := fun i => if i = 0 then 1 else 0
    let v2 : Fin 4 → R := fun i => if i = 0 ∨ i = 1 then 1 else 0
    have h1 := hC v1
    have h2v := hC v2
    have hv1q : quarticSum4 v1 = 1 := by unfold quarticSum4 v1; simp
    have hv1e : euclidSq4 v1 = 1 := by unfold euclidSq4 v1; simp
    have hv2q : quarticSum4 v2 = 2 := by unfold quarticSum4 v2; simp; ring
    have hv2e : euclidSq4 v2 = 2 := by unfold euclidSq4 v2; simp; ring
    rw [hv1q, hv1e] at h1
    rw [hv2q, hv2e] at h2v
    have hC1 : C = 1 := by linear_combination -h1
    have htwo : 2 * C = 0 := by linear_combination 2 * h1 - h2v
    have hzero : C = 0 := h2 C htwo
    rw [hC1] at hzero
    exact one_ne_zero hzero

/-- Cleared imaginary-momentum lattice Laplacian identity (`N65`):
`q · (2 - (q + q⁻¹)) = -(q - 1)²` whenever `q · q⁻¹ = 1`. -/
theorem cleared_imaginary_laplacian_eq_neg_sq
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q * (2 - (q + qi)) = -(q - 1) ^ 2 := by
  linear_combination -hq

end QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality
