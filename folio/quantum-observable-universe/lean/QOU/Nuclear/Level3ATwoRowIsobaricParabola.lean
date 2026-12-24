import HeckeTemperleyLieb.HoefsmitRep
import HeckeTemperleyLieb.OcneanuWeightBranching
import QOU.Nuclear.IsospinWeightMultiplicity
import QOU.Nuclear.IsobaricBetaWritheCoulombStep
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Level-`3A` Two-Row `T(T+1)` Isobaric Parabola & `FccPauliKineticSym` Symmetry Curvature

Beans `qou-tcl2` and `qou-o8lo` (parent epics `qou-tcl0` and `qou-myts`).

This module establishes — purely over `[CommRing R]`, ordered commutative rings, `ℕ`, `ℤ`, and `ℚ`
(`0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0 sorry`, `0` custom axioms,
`outside boundary: 0`) — the algebraic synthesis of the
level-`3A` Convention-D two-row `[3A - k, k]` (`k = 3A/2 - T`) Casimir difference, its exact
ballot-dimension partition of the `2^{3A}` quark-isospin state space, the `writhe / (3A(3A - 1))`
seminormal determinant scaling, and the discrete `Λ_FCC` Pauli exclusion combinatorics
(`FccPauliKineticSym`) supplying the Weyl Fermi kinetic symmetry slope:

1. **Exact `[3A - k, k]` (`2k = 3A - 2T`) Content-Casimir Difference (`[CommRing R]`):**
   - `twoRowContentTwo N k := (N - k)(N - k - 1) + k(k - 3)` and antisymmetric conjugate
     `fermionicTwoColContentTwo N k := -twoRowContentTwo N k`, bridged directly to
     `OcneanuWeightBranching.twoRow` (`HoefsmitRep.cellContent`) via
     `twoRowContentTwo_eq_cellContent_sum`.
   - `fermionicContent_diff_level3A_cleared`: whenever `2 k = 3 A - 2 T` and `2 k₀ = 3 A - 2 T₀`
     over `[CommRing R]`,
     `2 (fermionicTwoColContentTwo (3A) k - fermionicTwoColContentTwo (3A) k₀) = -4 T(T+1) + 4 T₀(T₀+1)`
     (`c_ferm(λ_T) - c_ferm(λ_0) = -T(T+1) + T₀(T₀+1)`).
   - `isobaric_casimir_second_diff_flank_and_cusp`: on the lowest block `2T = |d|` (`d = N_n - Z`),
     `-4 T(T+1) = -d² - 2|d|`, whose discrete isobaric second difference across `(d - 2, d, d + 2)`
     equals `-8` (`Δ²[-T(T+1)] = -2`) on both flanks `|d| ≥ 2` and `-16` (`-4`) at `d = 0`.

2. **Convention-D Level-`3A` Two-Row Block Count & Schur–Weyl State-Space Completeness (`qou-tcl2`):**
   - `activeTwoRowBlockCount A := (3 * A) / 2 + 1` (`19` active blocks at `A = 12` vs `17,977`
     unrestricted partitions of `36`).
   - `sum_spinMult_mul_twoRowDim_eq_two_pow`: proves over `ℤ` for every `N : ℕ` that summing
     `(N - 2k + 1) · twoRowDim N k` across `0 ≤ k ≤ ⌊N/2⌋` equals `2^N` (`2^{36}` at `A = 12`).

3. **`writhe / (3A(3A - 1))` Scaling, Casimir–Multiplicity Unification & Valley Balance (`qou-o8lo`):**
   - `writhe_scaled_casimir_diff_ring`, `writhe_scaled_casimir_diff_cancel_two`,
     `writhe_scaled_casimir_diff_units`, and `level3A_writhe_regime_bounds`: cancels `2`, scales by
     any unit `(den : Rˣ)`, and bounds the `3A(3A - 1)` Murphy-product strand-pair denominator
     across `e ∈ {0, A - 1, 6A, 3A(3A - 1)}` over ordered commutative rings.
   - `casimir_two_over_3A_sub_multiplicity_scale_cleared` &
     `casimir_two_over_3A_eq_multiplicity_add_cusp_cleared`: over `[CommRing R]`, when `2T = d`,
     `2 · (2 T(T+1)) = d² + 2d` and `6A · (2 T(T+1)) - (3A) · d² = 6 A d`, clearing
     `2 T(T+1)/(3A) = (N - Z)²/(6A) + |N - Z|/(3A)`.

4. **`FccPauliKineticSym` — `Λ_FCC` Parity `4`-Colouring, Tetrahedral `L¹` Shells & Weyl Kinetic Slope:**
   - `fccModTwoCoset_mem_fourCosets` & `fcc_nearest_neighbor_proper_coloring`: proves that the
     four even-parity `(x, y, z) mod 2` cosets `{(0,0,0), (1,1,0), (0,1,1), (1,0,1)}` biject with
     `(p_↑, p_↓, n_↑, n_↓)`, occupy half of every `2 × 2 × 2` period cube (`[ℤ³ : Λ_FCC] = 2`,
     fixing saturation cell volume `2 λ̄_π³` and `0.17692 < ρ_0 < 0.17693 fm⁻³` over `ℚ` in
     `fccSaturationDensityQ_enclosures`), and properly `4`-colour every nearest-neighbour
     contact `Δx² + Δy² + Δz² = 2` (so every unit-cube `K₄` tetrahedron carries a complete Pauli
     Wigner quartet).
   - `three_mul_tetrahedralL1ShellCumul` & `tetrahedralL1ShellCumul_magic_closures`: proves
     `3 · ∑_{k=0}^N (k + 1)(k + 2) = (N + 1)(N + 2)(N + 3)` and evaluates the cumulative closures
     `[2, 8, 20, 40, 70, 112, 168]` for `N = 0..6`.
   - `fccPauliKineticSym_cube_ring` & `fccPauliKineticSym_cube_cleared`: proves over `[CommRing R]`
     and, when `3` is not a zero divisor, the cleared Weyl Fermi kinetic symmetry cube law
     `384 · (a_sym^kin · m_p)³ = π⁴ · m_π⁶` (`a_sym^kin = (1/6)(3π²/4)^{2/3} m_π² / m_p ≈ 13.14258 MeV`;
     Archimedean `ℝ` evaluation and rational enclosure live in
     `QOU.Transcendental.Nuclear.FccPauliKineticSymReal`).

-- Ref: [ram1997] (3.20), Theorem 3.22
-- Ref: [murphy1992]
-- Ref: [wigner1937]
-- Ref: [cook-dallacasa1987]
-/

set_option autoImplicit false

namespace QOU.Nuclear.Level3ATwoRowIsobaricParabola

open QOU.SchurWeyl
open QOU.Nuclear.IsospinWeightMultiplicity
open QOU.Nuclear.IsobaricBetaWritheCoulombStep

/-! ## 1. `[3A - k, k]` (`2k = 3A - 2T`) Content-Casimir Difference Over `[CommRing R]` -/

section TwoRowCasimirRing

variable {R : Type*} [CommRing R]

/-- Twice the row-minus-column content sum `(N - k)(N - k - 1) + k(k - 3)` of the two-row Young
diagram `[N - k, k]` evaluated in an arbitrary commutative ring `R`. -/
def twoRowContentTwo (N k : R) : R :=
  (N - k) * (N - k - 1) + k * (k - 3)

/-- Twice the conjugate (column-minus-row / antisymmetric `[2^k, 1^{N - 2k}]`) content sum
`c_ferm(λ) = -c_row(λ)` over `[CommRing R]`, in which increasing isospin `T = N/2 - k` lowers
`c_ferm(λ_T)`. -/
def fermionicTwoColContentTwo (N k : R) : R :=
  -twoRowContentTwo N k

private lemma two_mul_sum_range_int_local (m : ℕ) :
    2 * ∑ j ∈ Finset.range m, (j : ℤ) = (m : ℤ) * ((m : ℤ) - 1) := by
  induction m with
  | zero => simp
  | succ m ih =>
      rw [Finset.sum_range_succ, mul_add, ih]
      push_cast
      ring

/-- **Bridge to `OcneanuWeightBranching.twoRow` and `HoefsmitRep.cellContent`:**
for any natural numbers `k ≤ N - k`, `twoRowContentTwo` over `ℤ` equals twice the cell content
sum `∑_{c ∈ [N - k, k]} (col - row)` of the Young diagram `twoRow (N - k) k`. -/
theorem twoRowContentTwo_eq_cellContent_sum {N k : ℕ} (hk : k ≤ N - k) :
    (2 * ∑ c ∈ (twoRow (N - k) k hk).cells, cellContent c : ℤ) =
      twoRowContentTwo (N : ℤ) (k : ℤ) := by
  rw [cells_twoRow hk, Finset.sum_union (by simp [Finset.disjoint_left]),
    Finset.sum_image (by intro a _ b _ hab; simpa using hab),
    Finset.sum_image (by intro a _ b _ hab; simpa using hab)]
  have h1 := two_mul_sum_range_int_local (N - k)
  have h2 := two_mul_sum_range_int_local k
  have e0 : ∑ j ∈ Finset.range (N - k), cellContent ((0 : ℕ), j) =
      ∑ j ∈ Finset.range (N - k), (j : ℤ) := by
    refine Finset.sum_congr rfl fun j _ => ?_
    simp [cellContent]
  have e1 : ∑ j ∈ Finset.range k, cellContent ((1 : ℕ), j) =
      ∑ j ∈ Finset.range k, (j : ℤ) - (k : ℤ) := by
    rw [Finset.sum_congr rfl (fun j _ => show cellContent ((1 : ℕ), j) = (j : ℤ) - 1 by
      simp [cellContent]), Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range]
    simp
  have hsub : ((N - k : ℕ) : ℤ) = (N : ℤ) - (k : ℤ) := Nat.cast_sub (by omega)
  rw [e0, e1]
  unfold twoRowContentTwo
  rw [← hsub]
  linear_combination h1 + h2

/-- **Direct `[N - k, k]` Content Difference in Row Index `k` (`[CommRing R]`):**
without division by `2`, changing the second-row length from `k₀` to `k` shifts
`fermionicTwoColContentTwo N` by `-2 (k₀ - k)(N - k - k₀ + 1)`. -/
theorem fermionicContent_diff_row_index (N k k₀ : R) :
    fermionicTwoColContentTwo N k - fermionicTwoColContentTwo N k₀ =
      -2 * (k₀ - k) * (N - k - k₀ + 1) := by
  unfold fermionicTwoColContentTwo twoRowContentTwo
  ring

/-- **Exact Level-`3A` `[3A - k, k]` Casimir Difference (`2k = 3A - 2T`, `[CommRing R]`):**
whenever `2 k = 3 A - 2 T` and `2 k₀ = 3 A - 2 T₀` in `[CommRing R]`, twice `2 (c_ferm(λ_T) - c_ferm(λ_{T₀}))`
equals `-4 T(T + 1) + 4 T₀(T₀ + 1)` (cleared by `2` so no `1/2` is required in arbitrary characteristic). -/
theorem fermionicContent_diff_level3A_cleared {A k k₀ T T₀ : R}
    (hk : 2 * k = 3 * A - 2 * T) (hk₀ : 2 * k₀ = 3 * A - 2 * T₀) :
    2 * (fermionicTwoColContentTwo (3 * A) k - fermionicTwoColContentTwo (3 * A) k₀) =
      -4 * T * (T + 1) + 4 * T₀ * (T₀ + 1) := by
  unfold fermionicTwoColContentTwo twoRowContentTwo
  linear_combination (-(2 * k + 3 * A - 2 * T) + (6 * A + 2)) * hk +
    ((2 * k₀ + 3 * A - 2 * T₀) - (6 * A + 2)) * hk₀

/-- **Dual Row-Minus-Column Sign Convention (`[CommRing R]`):**
under `twoRowContentTwo` (`col - row`), `2 * (2 c_row(λ_T) - 2 c_row(λ_{T₀})) = +4 T(T+1) - 4 T₀(T₀+1)`. -/
theorem twoRowContent_diff_level3A_cleared {A k k₀ T T₀ : R}
    (hk : 2 * k = 3 * A - 2 * T) (hk₀ : 2 * k₀ = 3 * A - 2 * T₀) :
    2 * (twoRowContentTwo (3 * A) k - twoRowContentTwo (3 * A) k₀) =
      4 * T * (T + 1) - 4 * T₀ * (T₀ + 1) := by
  have h := fermionicContent_diff_level3A_cleared hk hk₀
  unfold fermionicTwoColContentTwo at h
  linear_combination -h

/-- **Even-`A` Balanced Singlet Specialisation (`λ₀ = [3A/2, 3A/2]`, `k = k₀ - T`):**
when `3 A = 2 M` (`M = k₀`, `T₀ = 0`) and `k = M - T` over `[CommRing R]`,
`fermionicTwoColContentTwo (2M) (M - T) - fermionicTwoColContentTwo (2M) M = -2 T(T + 1)`. -/
theorem fermionicContent_diff_even_singlet (M T : R) :
    fermionicTwoColContentTwo (2 * M) (M - T) - fermionicTwoColContentTwo (2 * M) M =
      -2 * T * (T + 1) := by
  unfold fermionicTwoColContentTwo twoRowContentTwo
  ring

/-- **Odd-`A` Minimal Doublet Specialisation (`λ_{1/2} = [M + 1, M]`, `T = m + 1/2`):**
when `3 A = 2 M + 1` (`k₀ = M`, minimal isospin `T₀ = 1/2`) and `k = M - m` (`2T = 2m + 1`),
`fermionicTwoColContentTwo (2M + 1) (M - m) - fermionicTwoColContentTwo (2M + 1) M = -2 m(m + 2)`,
matching `-2 (T(T + 1) - 3/4)`. -/
theorem fermionicContent_diff_odd_doublet (M m : R) :
    fermionicTwoColContentTwo (2 * M + 1) (M - m) - fermionicTwoColContentTwo (2 * M + 1) M =
      -2 * m * (m + 2) ∧
    (2 * m + 1) * (2 * m + 3) - 3 = 4 * m * (m + 2) := by
  constructor
  · unfold fermionicTwoColContentTwo twoRowContentTwo
    ring
  · ring

end TwoRowCasimirRing

section IsobaricCuspAndSecondDiff

/-- **Negative Casimir Decomposition (`-4 T(T+1) = -(N - Z)² - 2|N - Z|`):**
on the lowest isospin block `2T = |d|` (`d = N_n - Z`), `-casimirFour |d|` splits into the smooth
quadratic parabola `-d²` plus the linear Wigner cusp `-2|d|`. -/
theorem neg_casimirFour_parabola_cusp (d : ℤ) :
    -casimirFour |d| = -tzSqFour d - 2 * |d| := by
  have h := casimirFour_wigner_cusp_split d
  linarith

/-- **Isobaric Second-Difference Curvature — Smooth Flanks vs `N = Z` Wigner Cusp:**
stepping along an isobar `d ↦ d ± 2` (`Z ↦ Z ∓ 1` at fixed `A = Z + N_n`):
1. `-tzSqFour d = -d²` has constant discrete second difference `-8` at every `d ∈ ℤ`;
2. On both flanks `d ≥ 2` and `d ≤ -2`, `-casimirFour |d| = -4 T(T+1)` has second difference `-8`;
3. At self-conjugate `d = 0` (`N_n = Z`), the Wigner `|d|` cusp doubles curvature to `-16`. -/
theorem isobaric_casimir_second_diff_flank_and_cusp :
    (∀ d : ℤ, (-tzSqFour (d + 2)) - 2 * (-tzSqFour d) + (-tzSqFour (d - 2)) = -8) ∧
    (∀ d : ℤ, 2 ≤ d →
      (-casimirFour |d + 2|) - 2 * (-casimirFour |d|) + (-casimirFour |d - 2|) = -8) ∧
    (∀ d : ℤ, d ≤ -2 →
      (-casimirFour |d + 2|) - 2 * (-casimirFour |d|) + (-casimirFour |d - 2|) = -8) ∧
    ((-casimirFour |(0 : ℤ) + 2|) - 2 * (-casimirFour |(0 : ℤ)|) +
      (-casimirFour |(0 : ℤ) - 2|) = -16) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro d
    unfold tzSqFour
    ring
  · intro d hd
    have h1 : 0 ≤ d + 2 := by omega
    have h2 : 0 ≤ d := by omega
    have h3 : 0 ≤ d - 2 := by omega
    rw [abs_of_nonneg h1, abs_of_nonneg h2, abs_of_nonneg h3]
    unfold casimirFour
    ring
  · intro d hd
    have h1 : d + 2 ≤ 0 := by omega
    have h2 : d ≤ 0 := by omega
    have h3 : d - 2 ≤ 0 := by omega
    rw [abs_of_nonpos h1, abs_of_nonpos h2, abs_of_nonpos h3]
    unfold casimirFour
    ring
  · decide

end IsobaricCuspAndSecondDiff

/-! ## 2. Convention-D Level-`3A` Active Block Count & Ballot Completeness (`qou-tcl2`) -/

section ConventionDCompleteness

/-- Number of active two-row Convention-D blocks `[3A - k, k]` (`0 ≤ k ≤ ⌊3A/2⌋`) at mass number `A`. -/
def activeTwoRowBlockCount (A : ℕ) : ℕ :=
  (3 * A) / 2 + 1

/-- At `A = 12` (`¹²C`, `3A = 36` quark strands), Convention D activates `19` two-row blocks. -/
theorem activeTwoRowBlockCount_carbon12 :
    activeTwoRowBlockCount 12 = 19 ∧
      activeTwoRowBlockCount 1 = 2 ∧
      activeTwoRowBlockCount 4 = 7 ∧
      activeTwoRowBlockCount 208 = 313 := by
  decide

/-- Helper: partial Abel-summation identity for `Σ_{k ≤ m} (N - 2k + 1) · twoRowDim N k` over `ℤ`. -/
theorem sum_spinMult_mul_twoRowDim_partial (N m : ℕ) :
    ∑ k ∈ Finset.range (m + 1), ((N : ℤ) - 2 * (k : ℤ) + 1) * twoRowDim N k =
      ((N : ℤ) - 2 * (m : ℤ) + 1) * (N.choose m : ℤ) +
        2 * ∑ j ∈ Finset.range m, (N.choose j : ℤ) := by
  induction m with
  | zero =>
      simp [twoRowDim]
  | succ m ih =>
      rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]
      simp only [twoRowDim, Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
      push_cast
      ring

private lemma two_mul_sum_choose_even (M : ℕ) :
    2 * ∑ j ∈ Finset.range M, ((2 * M).choose j : ℤ) + ((2 * M).choose M : ℤ) =
      (2 : ℤ) ^ (2 * M) := by
  have htot : ∑ j ∈ Finset.range (2 * M + 1), ((2 * M).choose j : ℤ) = (2 : ℤ) ^ (2 * M) := by
    exact_mod_cast Nat.sum_range_choose (2 * M)
  have hsplit1 : 2 * M + 1 = (M + 1) + M := by omega
  rw [hsplit1, Finset.sum_range_add, Finset.sum_range_succ] at htot
  have hreflect :
      ∑ x ∈ Finset.range M, ((2 * M).choose (M + 1 + x) : ℤ) =
        ∑ j ∈ Finset.range M, ((2 * M).choose j : ℤ) := by
    rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hxM : x < M := Finset.mem_range.mp hx
    have hsym : (2 * M).choose (M + 1 + (M - 1 - x)) = (2 * M).choose x := by
      have heq : M + 1 + (M - 1 - x) = 2 * M - x := by omega
      rw [heq]
      exact Nat.choose_symm (by omega)
    exact_mod_cast hsym
  linarith

private lemma two_mul_sum_choose_odd (M : ℕ) :
    2 * ∑ j ∈ Finset.range (M + 1), ((2 * M + 1).choose j : ℤ) =
      (2 : ℤ) ^ (2 * M + 1) := by
  have htot : ∑ j ∈ Finset.range (2 * M + 2), ((2 * M + 1).choose j : ℤ) =
      (2 : ℤ) ^ (2 * M + 1) := by
    exact_mod_cast Nat.sum_range_choose (2 * M + 1)
  have hsplit : 2 * M + 2 = (M + 1) + (M + 1) := by omega
  rw [hsplit, Finset.sum_range_add] at htot
  have hreflect :
      ∑ x ∈ Finset.range (M + 1), ((2 * M + 1).choose (M + 1 + x) : ℤ) =
        ∑ j ∈ Finset.range (M + 1), ((2 * M + 1).choose j : ℤ) := by
    rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun x hx => ?_
    have hxM : x < M + 1 := Finset.mem_range.mp hx
    have hsym : (2 * M + 1).choose (M + 1 + (M + 1 - 1 - x)) = (2 * M + 1).choose x := by
      have heq : M + 1 + (M + 1 - 1 - x) = (2 * M + 1) - x := by omega
      rw [heq]
      exact Nat.choose_symm (by omega)
    exact_mod_cast hsym
  linarith

/-- **Schur–Weyl Two-Row State-Space Completeness (`qou-tcl2`):**
for **every** strand count `N : ℕ`, summing `(N - 2k + 1) · twoRowDim N k` across `0 ≤ k ≤ ⌊N/2⌋`
exhausts `2^N` identically. -/
theorem sum_spinMult_mul_twoRowDim_eq_two_pow (N : ℕ) :
    ∑ k ∈ Finset.range (N / 2 + 1), ((N : ℤ) - 2 * (k : ℤ) + 1) * twoRowDim N k =
      (2 : ℤ) ^ N := by
  rw [sum_spinMult_mul_twoRowDim_partial N (N / 2)]
  rcases Nat.even_or_odd' N with ⟨M, rfl | rfl⟩
  · have hdiv : (2 * M) / 2 = M := by omega
    rw [hdiv]
    have hev := two_mul_sum_choose_even M
    push_cast at hev ⊢
    linarith
  · have hdiv : (2 * M + 1) / 2 = M := by omega
    rw [hdiv]
    have hodd := two_mul_sum_choose_odd M
    rw [Finset.sum_range_succ] at hodd
    push_cast at hodd ⊢
    linarith

/-- Level-`3A` specialisation: the `activeTwoRowBlockCount A = ⌊3A/2⌋ + 1` two-row blocks exhaust
all `2^{3A}` quark-isospin states (`2^{36} = 68,719,476,736` across `19` blocks at `A = 12`). -/
theorem level3A_twoRow_blocks_exhaust_state_space (A : ℕ) :
    ∑ k ∈ Finset.range (activeTwoRowBlockCount A),
        ((3 * A : ℤ) - 2 * (k : ℤ) + 1) * twoRowDim (3 * A) k =
      (2 : ℤ) ^ (3 * A) :=
  sum_spinMult_mul_twoRowDim_eq_two_pow (3 * A)

end ConventionDCompleteness

/-! ## 3. `writhe / (3A(3A - 1))` Scaling, Casimir–Multiplicity Identity & Valley Balance (`qou-o8lo`) -/

section WritheScalingAndUnification

/-- **Cleared `writhe / (3A(3A - 1))` Casimir Difference (`[CommRing R]`):**
for `2k = 3A - 2T` and `2k₀ = 3A - 2T₀` over `[CommRing R]`, multiplying the conjugate Casimir
shift by `2 · writhe` gives `-4 · writhe · (T(T + 1) - T₀(T₀ + 1))`. -/
theorem writhe_scaled_casimir_diff_ring {R : Type*} [CommRing R]
    {A k k₀ T T₀ : R} (writhe : R)
    (hk : 2 * k = 3 * A - 2 * T) (hk₀ : 2 * k₀ = 3 * A - 2 * T₀) :
    2 * writhe * (fermionicTwoColContentTwo (3 * A) k - fermionicTwoColContentTwo (3 * A) k₀) =
      -4 * writhe * (T * (T + 1) - T₀ * (T₀ + 1)) := by
  have h := fermionicContent_diff_level3A_cleared hk hk₀
  linear_combination writhe * h

/-- **`2`-Cancelled `writhe` Casimir Difference (`[CommRing R]`):**
in any commutative ring in which `2` is not a zero divisor, cancelling `2` gives
`writhe · (2 c_ferm(3A, k) - 2 c_ferm(3A, k₀)) = -2 · writhe · (T(T + 1) - T₀(T₀ + 1))`. -/
theorem writhe_scaled_casimir_diff_cancel_two {R : Type*} [CommRing R]
    (h2 : (2 : R) ∈ nonZeroDivisors R) {A k k₀ T T₀ : R} (writhe : R)
    (hk : 2 * k = 3 * A - 2 * T) (hk₀ : 2 * k₀ = 3 * A - 2 * T₀) :
    writhe * (fermionicTwoColContentTwo (3 * A) k - fermionicTwoColContentTwo (3 * A) k₀) =
      -2 * writhe * (T * (T + 1) - T₀ * (T₀ + 1)) := by
  apply (mul_cancel_left_mem_nonZeroDivisors h2).1
  linear_combination writhe_scaled_casimir_diff_ring writhe hk hk₀

/-- **Unit-Scaled `writhe / (3A(3A - 1))` Level-`3A` Identity (`den : Rˣ`):**
over any commutative ring `R` in which `2` is not a zero divisor, and invertible `den : Rˣ` (specialising to
`den = 3A(3A - 1)` whenever `3A(3A - 1)` is a unit in `R`), multiplying the writhe-weighted
conjugate content shift by `den⁻¹` gives `-(2 · writhe · den⁻¹) · (T(T + 1) - T₀(T₀ + 1))`. -/
theorem writhe_scaled_casimir_diff_units {R : Type*} [CommRing R]
    (h2 : (2 : R) ∈ nonZeroDivisors R) {A k k₀ T T₀ : R} (writhe : R) (den : Rˣ)
    (hk : 2 * k = 3 * A - 2 * T) (hk₀ : 2 * k₀ = 3 * A - 2 * T₀) :
    (↑den⁻¹ : R) *
        (writhe * (fermionicTwoColContentTwo (3 * A) k - fermionicTwoColContentTwo (3 * A) k₀)) =
      -(2 * writhe * (↑den⁻¹ : R)) * (T * (T + 1) - T₀ * (T₀ + 1)) := by
  rw [writhe_scaled_casimir_diff_cancel_two h2 writhe hk hk₀]
  ring

/-- **Ordered-Ring Cleared `Θ(1/A)` Bounds Across Corpus Writhe Regimes (`A ≥ 2`):**
over any strict linearly ordered commutative ring `R`, for `A ≥ 2`:
0. `0 < (3A)(3A - 1)` (the Murphy-twist letter denominator is strictly positive);
1. `e = 0` (`γγ`-selected zero-writhe words): `2 · 0 = 0`;
2. `e = A - 1` (1D chain): `(3A)(3A - 1) ≤ (9A)(2(A - 1)) < 2 · (3A)(3A - 1)`
   (clearing `1 / (9A) ≤ 2(A - 1) / (3A(3A - 1)) < 2 / (9A)`);
3. `e = 6A` (asymptotic 3D FCC edge count): `4 · (3A)(3A - 1) < (3A)(2(6A))`
   (clearing `4 / (3A) < 2(6A) / (3A(3A - 1))`);
4. `e = 3A(3A - 1)` (full twist): `2 e = 2 · (3A)(3A - 1)`. -/
theorem level3A_writhe_regime_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A : R) (hA2 : 2 ≤ A) :
    (0 : R) < (3 * A) * (3 * A - 1) ∧
      2 * (0 : R) = 0 ∧
      (3 * A) * (3 * A - 1) ≤ (9 * A) * (2 * (A - 1)) ∧
      (9 * A) * (2 * (A - 1)) < 2 * ((3 * A) * (3 * A - 1)) ∧
      4 * ((3 * A) * (3 * A - 1)) < (3 * A) * (2 * (6 * A)) ∧
      2 * ((3 * A) * (3 * A - 1)) = 2 * ((3 * A) * (3 * A - 1)) := by
  have h3A : (0 : R) < 3 * A := by linarith
  have h3A1 : (0 : R) < 3 * A - 1 := by linarith
  refine ⟨mul_pos h3A h3A1, by ring, by nlinarith, by nlinarith, by nlinarith, rfl⟩

/-- **Algebraic Unification of Level-`3A` Two-Row Casimir `2 T(T+1) / (3A)` and `q`-CLT
Multiplicity `(N - Z)² / (6A)` (`[CommRing R]`):**
when `2 T = d` (`d = |N_n - Z|`) over `[CommRing R]`,
`6 A · (2 T(T + 1)) - (3 A) · d² = 6 A d`, proving that `2 T(T+1)/(3A)` and
`IsospinCountLogShape.scale_eq`'s `(N - Z)²/(6A)` share the identical quadratic coefficient `1/(6A)`,
differing solely by the linear Wigner cusp `|N - Z|/(3A)`. -/
theorem casimir_two_over_3A_sub_multiplicity_scale_cleared {R : Type*} [CommRing R]
    (A T d : R) (hd : 2 * T = d) :
    (6 * A) * (2 * T * (T + 1)) - (3 * A) * d ^ 2 = 6 * A * d := by
  linear_combination 3 * A * (2 * T + d + 2) * hd

/-- Additive `[CommRing R]` form of `casimir_two_over_3A_sub_multiplicity_scale_cleared`
(clearing `2 T(T + 1) / (3A) = d² / (6A) + d / (3A)`). -/
theorem casimir_two_over_3A_eq_multiplicity_add_cusp_cleared {R : Type*} [CommRing R]
    (A T d : R) (hd : 2 * T = d) :
    2 * (2 * T * (T + 1)) = d ^ 2 + 2 * d ∧
      (6 * A) * (2 * T * (T + 1)) = (3 * A) * d ^ 2 + (6 * A) * d := by
  constructor
  · linear_combination (2 * T + d + 2) * hd
  · linear_combination 3 * A * (2 * T + d + 2) * hd

/-- **Cleared Isobaric Mass-Parabola Curvature & Valley Stationarity (`[CommRing R]`):**
for an isobaric atomic-mass law cleared by `A`,
`M_clr(Z) = A · M₀ - A · δ_np · Z + A · c_EM · Z(Z - 1) + a_sym · (A - 2Z)²`,
the discrete second difference across `(Z - 1, Z, Z + 1)` equals `2 A c_EM + 8 a_sym`, and the
forward step `M_clr(Z + 1) - M_clr(Z)` equals `2 A c_EM Z - A δ_np - 4 a_sym (A - 2Z - 1)`. -/
def clearedIsobaricMass {R : Type*} [CommRing R] (M₀ δnp cEM asym A Z : R) : R :=
  A * M₀ - A * δnp * Z + A * cEM * (Z * (Z - 1)) + asym * (A - 2 * Z) ^ 2

theorem isobaric_mass_parabola_second_diff_and_step {R : Type*} [CommRing R]
    (M₀ δnp cEM asym A Z : R) :
    clearedIsobaricMass M₀ δnp cEM asym A (Z + 1) -
        2 * clearedIsobaricMass M₀ δnp cEM asym A Z +
        clearedIsobaricMass M₀ δnp cEM asym A (Z - 1) =
      2 * A * cEM + 8 * asym ∧
    clearedIsobaricMass M₀ δnp cEM asym A (Z + 1) -
        clearedIsobaricMass M₀ δnp cEM asym A Z =
      2 * A * cEM * Z - A * δnp - 4 * asym * (A - 2 * Z - 1) := by
  constructor
  · unfold clearedIsobaricMass
    ring
  · unfold clearedIsobaricMass
    ring

end WritheScalingAndUnification

/-! ## 4. `FccPauliKineticSym` — `Λ_FCC` Parity `4`-Colouring, `L¹` Shells & Weyl Kinetic Slope -/

section FccPauliKineticSym

/-- Four spin-isospin nucleon states `(p_↑, p_↓, n_↑, n_↓)` of a Wigner `SU(4)` quartet. -/
inductive FccSpinIsospin : Type
  | pUp
  | pDown
  | nUp
  | nDown
  deriving DecidableEq, Repr

/-- Membership predicate for the face-centered cubic sublattice
`Λ_FCC = {(x, y, z) ∈ ℤ³ : (x + y + z) % 2 = 0}`. -/
def isFccSite (v : ℤ × ℤ × ℤ) : Prop :=
  (v.1 + v.2.1 + v.2.2) % 2 = 0

/-- Coordinate parity coset `(x mod 2, y mod 2, z mod 2) ∈ {0, 1}³` of an integer lattice point. -/
def fccModTwoCoset (v : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (v.1 % 2, v.2.1 % 2, v.2.2 % 2)

/-- Canonical assignment of `(p_↑, p_↓, n_↑, n_↓)` to the four even-parity `mod 2` cosets of `Λ_FCC`
(`p` on `{(0,0,0), (1,1,0)}` and `n` on `{(0,1,1), (1,0,1)}`, matching `p_pref` / `n_pref` in
`tetrahedral_3d_simplicial_binding.py`). -/
def fccSpinIsospinToCoset : FccSpinIsospin → ℤ × ℤ × ℤ
  | .pUp => (0, 0, 0)
  | .pDown => (1, 1, 0)
  | .nUp => (0, 1, 1)
  | .nDown => (1, 0, 1)

/-- The four even-parity `(x, y, z) mod 2` cosets of `Λ_FCC`. -/
def fccParityFourCosets : Finset (ℤ × ℤ × ℤ) :=
  {(0, 0, 0), (1, 1, 0), (0, 1, 1), (1, 0, 1)}

/-- The four spin-isospin labels map injectively onto the `4`-element coset set `fccParityFourCosets`,
and every `2 × 2 × 2` period cube of `ℤ³` (`8` integer sites) contains `4` `Λ_FCC` sites (`[ℤ³ : Λ_FCC] = 2`,
giving saturation cell volume `2 a_grid³` and `ρ_0 = 1 / (2 λ̄_π³)` at `a_grid = λ̄_π`). -/
theorem fccParityFourCosets_bijection_and_half_density :
    fccParityFourCosets.card = 4 ∧
      ({.pUp, .pDown, .nUp, .nDown} : Finset FccSpinIsospin).image fccSpinIsospinToCoset =
        fccParityFourCosets ∧
      Function.Injective fccSpinIsospinToCoset ∧
      (Finset.filter
          (fun v : Fin 2 × Fin 2 × Fin 2 => ((v.1 : ℕ) + (v.2.1 : ℕ) + (v.2.2 : ℕ)) % 2 = 0)
          Finset.univ).card = 4 ∧
      (Finset.univ : Finset (Fin 2 × Fin 2 × Fin 2)).card = 8 := by
  refine ⟨by decide, by decide, ?_, by decide, by decide⟩
  intro a b h
  cases a <;> cases b <;> simp [fccSpinIsospinToCoset] at h ⊢

/-- **Every `Λ_FCC` site reduces modulo `2` into one of the four `(p_↑, p_↓, n_↑, n_↓)` cosets.** -/
theorem fccModTwoCoset_mem_fourCosets {v : ℤ × ℤ × ℤ} (hv : isFccSite v) :
    fccModTwoCoset v ∈ fccParityFourCosets := by
  rcases v with ⟨x, y, z⟩
  simp only [isFccSite, fccModTwoCoset, fccParityFourCosets,
    Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hv ⊢
  omega

/-- **Proper `4`-Colouring of the `12`-Regular `Λ_FCC` Nearest-Neighbour Contact Graph:**
any two sites `u, w ∈ ℤ³` at nearest-neighbour `Λ_FCC` squared distance
`(u_x - w_x)² + (u_y - w_y)² + (u_z - w_z)² = 2` lie in **distinct** `(x, y, z) mod 2` cosets
(consequently every unit-cube `K₄` tetrahedron of mutually nearest-neighbour `Λ_FCC` sites carries
all four distinct `(p_↑, p_↓, n_↑, n_↓)` Pauli states). -/
theorem fcc_nearest_neighbor_proper_coloring {u w : ℤ × ℤ × ℤ}
    (hnn : (u.1 - w.1) ^ 2 + (u.2.1 - w.2.1) ^ 2 + (u.2.2 - w.2.2) ^ 2 = 2) :
    fccModTwoCoset u ≠ fccModTwoCoset w := by
  intro hsame
  unfold fccModTwoCoset at hsame
  rcases Prod.mk.inj hsame with ⟨hx, hrest⟩
  rcases Prod.mk.inj hrest with ⟨hy, hz⟩
  obtain ⟨a, ha⟩ : ∃ a : ℤ, u.1 - w.1 = 2 * a := ⟨(u.1 - w.1) / 2, by omega⟩
  obtain ⟨b, hb⟩ : ∃ b : ℤ, u.2.1 - w.2.1 = 2 * b := ⟨(u.2.1 - w.2.1) / 2, by omega⟩
  obtain ⟨c, hc⟩ : ∃ c : ℤ, u.2.2 - w.2.2 = 2 * c := ⟨(u.2.2 - w.2.2) / 2, by omega⟩
  have hdiv4 : 4 * (a ^ 2 + b ^ 2 + c ^ 2) = 2 := by
    calc 4 * (a ^ 2 + b ^ 2 + c ^ 2)
        = (2 * a) ^ 2 + (2 * b) ^ 2 + (2 * c) ^ 2 := by ring
      _ = (u.1 - w.1) ^ 2 + (u.2.1 - w.2.1) ^ 2 + (u.2.2 - w.2.2) ^ 2 := by
        rw [← ha, ← hb, ← hc]
      _ = 2 := hnn
  generalize a ^ 2 + b ^ 2 + c ^ 2 = s at hdiv4
  omega

/-- Spin-doubled `3D` tetrahedral `L¹` shell degeneracy `(k + 1)(k + 2) = 2 · C(k + 2, 2)`. -/
def tetrahedralL1ShellDeg (k : ℕ) : ℕ :=
  (k + 1) * (k + 2)

/-- Cumulative nucleon capacity `∑_{k=0}^N (k + 1)(k + 2)` across `L¹` shells `0..N` per isospin species. -/
def tetrahedralL1ShellCumul (N : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (N + 1), tetrahedralL1ShellDeg k

/-- **Exact Cleared Tetrahedral `L¹` Shell Polynomial Identity (`0 ℝ`):**
`3 · ∑_{k=0}^N (k + 1)(k + 2) = (N + 1)(N + 2)(N + 3)` for every `N : ℕ`. -/
theorem three_mul_tetrahedralL1ShellCumul (N : ℕ) :
    3 * tetrahedralL1ShellCumul N = (N + 1) * (N + 2) * (N + 3) := by
  induction N with
  | zero => decide
  | succ N ih =>
      unfold tetrahedralL1ShellCumul tetrahedralL1ShellDeg at ih ⊢
      rw [Finset.sum_range_succ, mul_add, ih]
      ring

/-- Closed-form natural division corollary `∑_{k=0}^N (k + 1)(k + 2) = (N + 1)(N + 2)(N + 3) / 3`. -/
theorem tetrahedralL1ShellCumul_closed_form (N : ℕ) :
    tetrahedralL1ShellCumul N = ((N + 1) * (N + 2) * (N + 3)) / 3 := by
  have h := three_mul_tetrahedralL1ShellCumul N
  omega

/-- Exact cumulative `3D` tetrahedral `L¹` shell closures `{2, 8, 20, 40, 70, 112, 168}` for `N = 0..6`. -/
theorem tetrahedralL1ShellCumul_magic_closures :
    List.map tetrahedralL1ShellCumul [0, 1, 2, 3, 4, 5, 6] = [2, 8, 20, 40, 70, 112, 168] := by
  decide

/-- **Cleared `[CommRing R]` Weyl Fermi Kinetic Symmetry Cube Law (`FccPauliKineticSym`):**
at `Λ_FCC` saturation density `ρ_0 = 1 / (2 λ̄_π³)`, dimensionless Fermi wave-number `u_F = k_F λ̄_π`
satisfies `4 u_F³ = 3 π²`, Fermi kinetic energy satisfies `2 m_p ε_F = (u_F m_π)²`, and quadratic
symmetry curvature satisfies `3 a_sym^kin = ε_F`; in any `[CommRing R]`,
`16 · (6 a_sym^kin m_p)³ = (3 π²)² · m_π⁶`. -/
theorem fccPauliKineticSym_cube_ring {R : Type*} [CommRing R]
    {u_F pi_sq m_p m_pi eps_F a_kin : R}
    (hu : 4 * u_F ^ 3 = 3 * pi_sq)
    (heps : 2 * m_p * eps_F = (u_F * m_pi) ^ 2)
    (ha : 3 * a_kin = eps_F) :
    16 * (6 * a_kin * m_p) ^ 3 = (3 * pi_sq) ^ 2 * m_pi ^ 6 := by
  have h1 : 6 * a_kin * m_p = u_F ^ 2 * m_pi ^ 2 := by
    calc 6 * a_kin * m_p = 2 * m_p * (3 * a_kin) := by ring
      _ = 2 * m_p * eps_F := by rw [ha]
      _ = (u_F * m_pi) ^ 2 := heps
      _ = u_F ^ 2 * m_pi ^ 2 := by ring
  calc 16 * (6 * a_kin * m_p) ^ 3
      = 16 * (u_F ^ 2 * m_pi ^ 2) ^ 3 := by rw [h1]
    _ = (4 * u_F ^ 3) ^ 2 * m_pi ^ 6 := by ring
    _ = (3 * pi_sq) ^ 2 * m_pi ^ 6 := by rw [hu]

/-- **Cancelled Form of `FccPauliKineticSym`:**
cancelling `9 = 3²` in any commutative ring `R` in which `3` is not a zero divisor yields
`384 · (a_sym^kin · m_p)³ = π⁴ · m_π⁶` (clearing
`a_sym^kin = (1/6) · (3 π² / 4)^{2/3} · (m_π² / m_p)`), alongside the exact `1/3` rational
quadratic Taylor coefficient `(3/5) · (1/2) · 2 · C(5/3, 2) = 1/3` of
`½[(1 + δ)^{5/3} + (1 - δ)^{5/3}]`. -/
theorem fccPauliKineticSym_cube_cleared {R : Type*} [CommRing R]
    (h3 : (3 : R) ∈ nonZeroDivisors R) {u_F pi_sq m_p m_pi eps_F a_kin : R}
    (hu : 4 * u_F ^ 3 = 3 * pi_sq)
    (heps : 2 * m_p * eps_F = (u_F * m_pi) ^ 2)
    (ha : 3 * a_kin = eps_F) :
    384 * (a_kin * m_p) ^ 3 = pi_sq ^ 2 * m_pi ^ 6 ∧
      ((3 / 5 : ℚ) * ((1 / 2) * (2 * ((1 / 2) * ((5 / 3) * (2 / 3))))) = 1 / 3) := by
  refine ⟨?_, by norm_num⟩
  have hring := fccPauliKineticSym_cube_ring hu heps ha
  apply (mul_cancel_left_mem_nonZeroDivisors (pow_mem h3 2)).1
  linear_combination hring

/-- Strict monotonicity reflection `a³ < b³ → a < b` for `0 ≤ b` over any strict linearly ordered
commutative ring (`0 ℝ`, used for cube-cleared Weyl kinetic enclosures). -/
theorem lt_of_cube_lt_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (hb : 0 ≤ b) (h : a ^ 3 < b ^ 3) : a < b := by
  by_contra hle
  push_neg at hle
  have hpow : b ^ 3 ≤ a ^ 3 := pow_le_pow_left₀ hb hle 3
  linarith

/-- Rational `Λ_FCC` saturation baryon density `ρ_0 = 1 / (2 λ̄_π³)` (`[ℤ³ : Λ_FCC] = 2`) under
the conditional `a_grid = λ̄_π` cubic grid-length reading (`0 ℝ`). -/
def fccSaturationDensityQ (lam_pi : ℚ) : ℚ :=
  1 / (2 * lam_pi ^ 3)

/-- **Certified Rational Enclosure for `Λ_FCC` Saturation Density `ρ_0 = 1 / (2 λ̄_π³)` (`0 ℝ`):**
at `λ̄_π = (1973269804152 / 10000000000) / (13957039 / 100000) fm`,
`0.17692 < ρ_0 < 0.17693 fm⁻³`. -/
theorem fccSaturationDensityQ_enclosures :
    let m_pi : ℚ := (13957039 : ℚ) / 100000
    let lam_pi : ℚ := ((1973269804152 : ℚ) / 10000000000) / m_pi
    (17692 : ℚ) / 100000 < fccSaturationDensityQ lam_pi ∧
      fccSaturationDensityQ lam_pi < (17693 : ℚ) / 100000 := by
  intro m_pi lam_pi
  refine ⟨?_, ?_⟩ <;> { unfold fccSaturationDensityQ; norm_num [lam_pi, m_pi] }

/-- **Combined Exchange-Potential + Pauli-Kinetic Symmetry Restoration (`[CommRing R]`):**
adding `a_kin` to `a_pot` increases cleared isobaric mass curvature from `2 A c_EM + 8 a_pot` to
`2 A c_EM + 8 a_pot + 8 a_kin` and increases cleared `β⁻` release `M_clr(Z) - M_clr(Z + 1)` on
neutron-rich isobars (`A - 2Z - 1 > 0`) by `+4 a_kin (A - 2Z - 1)`. -/
theorem isobaric_mass_parabola_pot_plus_kin {R : Type*} [CommRing R]
    (M₀ δnp cEM a_pot a_kin A Z : R) :
    clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A (Z + 1) -
        2 * clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A Z +
        clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A (Z - 1) =
      2 * A * cEM + 8 * a_pot + 8 * a_kin ∧
    clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A Z -
        clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A (Z + 1) =
      4 * (a_pot + a_kin) * (A - 2 * Z - 1) + A * δnp - 2 * A * cEM * Z := by
  constructor <;> { unfold clearedIsobaricMass; ring }

/-- **Master Package (`prop:level-3a-two-row-isobaric-parabola`):**
bundles (1) the `[CommRing R]` level-`3A` `[3A - k, k]` Casimir difference (`-T(T+1) + T₀(T₀+1)`),
(2) the `ℤ` Convention-D ballot completeness identity `Σ_{k ≤ ⌊3A/2⌋} (3A - 2k + 1) d(3A, k) = 2^{3A}`
(`19` blocks at `A = 12`), (3) the `[CommRing R]` `writhe / (3A(3A - 1))` scaling identity and
`2 T(T+1)/(3A) = (N - Z)²/(6A) + |N - Z|/(3A)` unification, and (4) `FccPauliKineticSym`
(`Λ_FCC` `4`-coset proper colouring, `(N+1)(N+2)(N+3)/3` tetrahedral `L¹` shells, and cleared Weyl
Fermi kinetic symmetry cube law). -/
theorem level_3a_two_row_isobaric_parabola_package
    {R : Type*} [CommRing R] {A k k₀ T T₀ d u_F pi_sq m_p m_pi eps_F a_kin : R} (writhe : R)
    (hk : 2 * k = 3 * A - 2 * T) (hk₀ : 2 * k₀ = 3 * A - 2 * T₀) (hd : 2 * T = d)
    (hu : 4 * u_F ^ 3 = 3 * pi_sq) (heps : 2 * m_p * eps_F = (u_F * m_pi) ^ 2)
    (ha : 3 * a_kin = eps_F) (Anat Nsh : ℕ) :
    (2 * (fermionicTwoColContentTwo (3 * A) k - fermionicTwoColContentTwo (3 * A) k₀) =
        -4 * T * (T + 1) + 4 * T₀ * (T₀ + 1)) ∧
      (∀ d_z : ℤ, -casimirFour |d_z| = -tzSqFour d_z - 2 * |d_z|) ∧
      ((∀ d_z : ℤ, 2 ≤ d_z →
          (-casimirFour |d_z + 2|) - 2 * (-casimirFour |d_z|) + (-casimirFour |d_z - 2|) = -8) ∧
        ((-casimirFour |(0 : ℤ) + 2|) - 2 * (-casimirFour |(0 : ℤ)|) +
          (-casimirFour |(0 : ℤ) - 2|) = -16)) ∧
      (∑ j ∈ Finset.range (activeTwoRowBlockCount Anat),
          ((3 * Anat : ℤ) - 2 * (j : ℤ) + 1) * twoRowDim (3 * Anat) j =
        (2 : ℤ) ^ (3 * Anat)) ∧
      (activeTwoRowBlockCount 12 = 19) ∧
      (2 * writhe * (fermionicTwoColContentTwo (3 * A) k - fermionicTwoColContentTwo (3 * A) k₀) =
        -4 * writhe * (T * (T + 1) - T₀ * (T₀ + 1))) ∧
      ((6 * A) * (2 * T * (T + 1)) - (3 * A) * d ^ 2 = 6 * A * d) ∧
      (fccParityFourCosets.card = 4) ∧
      (∀ u w : ℤ × ℤ × ℤ,
        (u.1 - w.1) ^ 2 + (u.2.1 - w.2.1) ^ 2 + (u.2.2 - w.2.2) ^ 2 = 2 →
          fccModTwoCoset u ≠ fccModTwoCoset w) ∧
      (3 * tetrahedralL1ShellCumul Nsh = (Nsh + 1) * (Nsh + 2) * (Nsh + 3)) ∧
      (List.map tetrahedralL1ShellCumul [0, 1, 2, 3, 4, 5, 6] = [2, 8, 20, 40, 70, 112, 168]) ∧
      (16 * (6 * a_kin * m_p) ^ 3 = (3 * pi_sq) ^ 2 * m_pi ^ 6) ∧
      (∀ M₀ δnp cEM a_pot Z : R,
        clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A (Z + 1) -
            2 * clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A Z +
            clearedIsobaricMass M₀ δnp cEM (a_pot + a_kin) A (Z - 1) =
          2 * A * cEM + 8 * a_pot + 8 * a_kin) :=
  ⟨fermionicContent_diff_level3A_cleared hk hk₀,
   neg_casimirFour_parabola_cusp,
   ⟨isobaric_casimir_second_diff_flank_and_cusp.2.1,
    isobaric_casimir_second_diff_flank_and_cusp.2.2.2⟩,
   level3A_twoRow_blocks_exhaust_state_space Anat,
   activeTwoRowBlockCount_carbon12.1,
   writhe_scaled_casimir_diff_ring writhe hk hk₀,
   casimir_two_over_3A_sub_multiplicity_scale_cleared A T d hd,
   fccParityFourCosets_bijection_and_half_density.1,
   fun _ _ h => fcc_nearest_neighbor_proper_coloring h,
   three_mul_tetrahedralL1ShellCumul Nsh,
   tetrahedralL1ShellCumul_magic_closures,
   fccPauliKineticSym_cube_ring hu heps ha,
   fun M₀ δnp cEM a_pot Z => (isobaric_mass_parabola_pot_plus_kin M₀ δnp cEM a_pot a_kin A Z).1⟩

end FccPauliKineticSym

end QOU.Nuclear.Level3ATwoRowIsobaricParabola
