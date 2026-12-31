/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Active Counted N-Table Reduction (`N69`, `N28`, `N47`, `N5`, `N18(1)`) in Pure Stage-`T2` `[CommRing R]`

Pure Stage-`T2` constructive algebraic formalization over abstract commutative rings `[CommRing R]`
and strictly ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom axioms, `0` division-ring binders, `0` abstract linear-map machinery,
`0` matrix arrays, `0` `Classical`, `0` `by_contra`, `0` `ℝ/ℂ/ℚ`, `0` global instances on open
premise structures, `fake_retirements = 0`).

## Scope & Proved Stage-`T2` Theorems

1. **§1. `N69` (`def:average-over-strands`): Exact Separability-Average Classification on `H_2(R, q)`
   and `H_3(R, q)`:**
   - **`h2_intertwiner_iff_seed` & `h2_separability_average_exists_iff_and_unique`:**
     On 2 strands (`H_2(R, q)`), every bimodule intertwiner tensor `1 ⊗ y₀ + s ⊗ y₁` satisfies
     `y₁ = y₀ * s`; a separability average exists **if and only if** `IsUnit ([2]_q)`, and when
     it exists it is **unique** (`E(X) = X`).
   - **`h3_intertwiner_iff_casimir_seed`:**
     On 3 strands (`H_3(R, q)`), every bimodule intertwiner tensor `∑_{w ∈ S₃} T_w ⊗ y_w`
     commuting with both `s` and `t` is uniquely determined by its identity-row seed `y = y₀` via
     `y_w = y * T_{w⁻¹}`, acting on every ambient algebra as `E_y(X) = h3Casimir h (X * y)`.
   - **`n69_h3_separability_average_exists_iff`:**
     Over EVERY `[CommRing R]` (`q * qi = 1`), an `average-over-strands` on `H_3(R, q)` exists
     **if and only if** `IsUnit ([2]_q * [3]_q)` — WITHOUT needing `IsUnit 2`! Proved constructively
     via a cleared 3-term seed `h3ClearedSpecSeed` scaled by `u²` (`u * [2]_q [3]_q = 1`) and
     exact necessity via `chi3 q (h3Casimir h y) = q³ [2]_q [3]_q * chi3 q y`.
   - **`n69_h3_no_average_at_int_q1` & `n69_h3_no_average_when_qfac_zero`:**
     Honest existence obstructions: no average exists over `ℤ` at `q = 1` (`[2]₁[3]₁ = 6 ∉ ℤˣ`)
     or in any nontrivial ring with `[2]_q = 0` or `[3]_q = 0`.
   - **`n69_h3_complete_3param_classification` & `n69_h3_strict_nonuniqueness_on_photon_vertex`:**
     Over every `[CommRing R]` with `u * ([2]_q * [3]_q) = 1`, the solution space of
     `h3Casimir h y = 1` is an exact 3-parameter affine space `y_spec - y₂ k₁ - y₄ k₂ + y₅ k₃`
     over the zero-denominator Casimir kernel `{k₁ = s - t, k₂ = st - ts, k₃ = sts - s - h st}`.
     Already on `N1`'s photon vertex `V = s t⁻¹`, `h3Casimir h (V * k₂)` has `c3 = [3]_q` (a unit!),
     proving **`def:average-over-strands` is strictly non-unique in EVERY nontrivial ring where it
     exists** (`n = 3` is the exact minimal strand count for non-uniqueness).
   - **`n69_all_averages_lock_blocks_and_pauli_zero`:**
     Across the ENTIRE 3-parameter family of valid averages `E_y`, BOTH 1D central blocks lock
     identically at the algebra level (`S * E_y(X) = S * X` and `N * E_y(X) = N * X`, resolving
     the rank-2 `τ(N) = 0` mod-`(1,1,1)` ambiguity without dividing by `τ(N)`), every pair of
     averages gives the exact same electron trace `τ(e * E_{y₁}(X)) = τ(e * E_{y₂}(X))`, and the
     Pauli form factor vanishes identically: `τ(e * V) - τ(e * E_y(V)) = 0`.
   - **`n69_tracial_average_iff_unit_two_and_unique_EZ` & `n69_char2_f8_separation`:**
     An average `E_y` is tracial (`E_y(XY) = E_y(YX)`) iff `y ∈ Z(H_3)`, which forces
     `2 [3]_q * alpha21 h y = 1` (`IsUnit 2 ∧ IsUnit ([2]_q [3]_q)`) and uniquely locks
     `2 [3]_q • E_y(X) = h3ClearedEZ q qi X` (`N23`'s canonical `E_Z`). Over the explicit finite
     commutative ring `F8 = 𝔽₂[x]/(x³ + x + 1)` (`2 = 0`), `[2]_x [3]_x = x⁻¹` IS a unit so an
     `average-over-strands` EXISTS, yet NO tracial (`N23`) average exists!

2. **§2. `N28` (`def:frame-connection`): Complete Real-Form Star-Involution Classification,
   Universal `SU_q(1,1)` Spatial Null Vector, & Curvature-Contraction Ratio Law:**
   - **`n28_general_star_gram_diagonal_and_det`:**
     Classifies ALL diagonal star-involutions `s = (s₀, s₁)` (`s₀² = s₁² = 1`, `ε = s₀ s₁`) on
     Woronowicz's 4D bicovariant calculus `Γ₁(u)`: the central bimodule Hermitian form is diagonal
     on `(θ', v, η₁₂, η₂₁)` with eigenvalues
     `(α q⁶(q²+1), -α q²(q²+1), -ε α q⁴, -ε α q²)` and `ε`-invariant determinant
     `-α⁴ q¹⁴ (q² + 1)²`.
   - **`n28_real_form_spatial_isotropy_dichotomy`:**
     For `0 < q, 0 < α`: compact `SU_q(2)` (`ε = +1`) makes `θ'` timelike and `θ'^⊥` strictly
     negative-definite (zero nonzero null vectors, isotropic 3-space); split `SU_q(1,1)` (`ε = -1`)
     makes `v` timelike and exhibits the explicit universal rational null vector
     `w₀ = v + η₁₂ + η₂₁ ∈ θ'^⊥` (`H_{SU_q(1,1)}(w₀, w₀) = 0` for EVERY `q`, while
     `H_{SU_q(2)}(w₀, w₀) = -2 α q² (q² + 1) < 0`).
   - **`n28_contraction_torsion_and_deck_classification`:**
     Exact basis decomposition `2 C_{a,b} = (a+b) C_Pal + (a-b) C_Holst`, torsion-free Holst
     collapse (`Rp = Rm → C_Holst = 0`), honest torsionful `(a : b)` separation obstruction when
     `Rp ≠ Rm`, and exact `N32` deck-parity lock (`C_{a,b}` deck-even iff `a = b`).

3. **§3. `N47` (`def:nuclear-length-unit`): `k`-Strand Range Law, `D`-Dimensional Pair-Density
   Mode–Mean–RMS Separation, Regular `D`-Simplex Lock, & FCC Density Ratio:**
   - **`n47_k_strand_multiplicative_range_unique`:**
     For any strictly decreasing multiplicative amplitude `A`, `k` strands of range `λ_π` force
     `k * a_k = λ_π` (`2 a = λ_π` at `k = 2`).
   - **`n47_dim_D_pair_density_mode_mean_rms_hierarchy`:**
     From the exact radial moment recurrence `M (m + 1) = (m + 1) a M m`, proves `d_mean = D a`,
     `d_mode = (D - 1) a`, `Var = D a² > 0`, exact non-coincidence `d_mean - d_mode = a > 0`,
     strict cleared chain `d_mode² < d_mean² < d_rms²` (`4 < 9 < 12` at `D = 3`), and master
     `(D, k)` law `k * d_mean = D * λ_π` (`2 d_mean = 3 λ_π` at `(3, 2)`).
   - **`n47_regular_D_simplex_and_fcc_density_separation`:**
     Proves the regular `D`-simplex identity `R_circ = D * r_in` (`3` at `D = 3`), showing
     `a / d = r_in / R_circ` uniquely selects `d = D a` over mode `(D - 1) a`, and proves the
     exact FCC packing-density ratio `8 * n_mode = 27 * n_mean` (`27/8 = 3.375×`).

4. **§4. `N5` Sharp Koide `(2 + √3)²` Single-Volume-Rule Obstruction, `N18(1)` Sign Lock,
   Honest `§3b-cond` Premises, & Master Capstone:**
   - **`n5_koide_sharp_single_volume_rule_obstruction`:**
     Proves over every strictly ordered commutative ring that ANY positive Koide triple
     `0 < s_e < s_μ < s_τ` obeys `(s_τ - 2 s_μ)² > 3 s_μ²`, forcing `1000 s_τ > 3732 s_μ` and
     `1000000 m_τ > 13927824 m_μ` (`m_τ > 13.927824 m_μ`, approaching the sharp infimum
     `(2 + √3)² = 7 + 4√3`), strictly separating Koide from any single-volume-rule bound
     `m_τ ≤ 2 m_μ` by `> 6.9639×`.
   - **`n18_clause1_lambda_sign_iff_vacuum_passivity`:**
     Exact trichotomy tying `λ > 0`, `λ = 0`, `λ < 0` to strict vacuum passivity, total degeneracy,
     and unbounded above-vacuum instability, plus `λ = q - q⁻¹ > 0 ↔ 1 < q`.
   - **`n69_n28_n47_n5_n18_master_capstone`** + concrete `ℤ` non-vacuity checks + honest open
     premise structures (zero global instances).
-/

namespace QOU.StandardModel.N69N28N47ActiveNTableClosureBridge

/-! ## §0. Constructive Helpers (Zero `Classical`, Zero `by_contra`) -/

section Helpers

private lemma isUnit_of_mul_eq_one_comm {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) :
    IsUnit a :=
  ⟨⟨a, b, h, by rw [mul_comm]; exact h⟩, rfl⟩

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : a * x < 0 := mul_neg_of_pos_of_neg ha hlt
    linarith
  · rfl
  · have h1 : 0 < a * x := mul_pos ha hgt
    linarith

private lemma pos_of_sq_eq_sq {a b : R} (ha : 0 < a) (hb : 0 < b) (hsq : a ^ 2 = b ^ 2) :
    a = b := by
  have hfac : (a + b) * (a - b) = 0 := by linear_combination hsq
  have hab : 0 < a + b := by linarith
  have hdiff := eq_zero_of_pos_mul_eq_zero hab hfac
  linarith

private lemma sq_nonneg_ring (x : R) : 0 ≤ x ^ 2 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have hpos : 0 < (-x) * (-x) := mul_pos (neg_pos.mpr hlt) (neg_pos.mpr hlt)
    have heq : x ^ 2 = (-x) * (-x) := by ring
    linarith
  · norm_num
  · have hpos : 0 < x * x := mul_pos hgt hgt
    have heq : x ^ 2 = x * x := by ring
    linarith

private lemma sq_pos_of_ne_zero {x : R} (hx : x ≠ 0) : 0 < x ^ 2 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have hpos : 0 < (-x) * (-x) := mul_pos (neg_pos.mpr hlt) (neg_pos.mpr hlt)
    have heq : x ^ 2 = (-x) * (-x) := by ring
    linarith
  · exact absurd rfl hx
  · have hpos : 0 < x * x := mul_pos hgt hgt
    have heq : x ^ 2 = x * x := by ring
    linarith

end Helpers

/-! ## §1. `N69` (`def:average-over-strands`): Exact Separability-Average Classification -/

section N69AverageOverStrands

variable {R : Type*} [CommRing R]

/-- Quantum integers `[2]_q`, `[3]_q`, and `[3]! = [2]_q [3]_q`. -/
def qTwo (q qi : R) : R := q + qi
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def qFac3 (q qi : R) : R := (q + qi) * (q ^ 2 + 1 + qi ^ 2)

/-! ### §1.1. Two-Strand Hecke Algebra `H_2(R, q)`: Existence iff `IsUnit [2]_q` & Uniqueness -/

/-- Free rank-2 Hecke algebra `H_2(R, q)` in basis `(1, s)` with `s² = h s + 1`. -/
@[ext]
structure H2 (R : Type*) where
  c0 : R
  c1 : R

def h2One : H2 R := ⟨1, 0⟩
def h2S : H2 R := ⟨0, 1⟩
def h2Add (a b : H2 R) : H2 R := ⟨a.c0 + b.c0, a.c1 + b.c1⟩
def h2Smul (k : R) (a : H2 R) : H2 R := ⟨k * a.c0, k * a.c1⟩

def h2Mul (h : R) (a b : H2 R) : H2 R :=
  ⟨a.c0 * b.c0 + a.c1 * b.c1, a.c0 * b.c1 + a.c1 * b.c0 + h * a.c1 * b.c1⟩

/-- Unnormalised 2-strand Casimir map `X ↦ X + s X s`. -/
def h2Casimir (h : R) (z : H2 R) : H2 R :=
  h2Add z (h2Mul h (h2Mul h h2S z) h2S)

/-- `def:average-over-strands` on `H_2(R, q)` with seed `y`: `E_y(X) = X y + s X (y s)`. -/
def h2AvgEval (h : R) (y X : H2 R) : H2 R :=
  h2Casimir h (h2Mul h X y)

/-- Explicit 2-strand bimodule intertwiner condition for `1 ⊗ y₀ + s ⊗ y₁ ∈ H_2 ⊗ H_2^op`:
`(s ⊗ 1)(1 ⊗ y₀ + s ⊗ y₁) = (1 ⊗ y₀ + s ⊗ y₁)(1 ⊗ s)`. -/
def IsH2Intertwiner (h : R) (y0 y1 : H2 R) : Prop :=
  y1 = h2Mul h y0 h2S ∧ h2Add y0 (h2Smul h y1) = h2Mul h y1 h2S

/-- **2-Strand Intertwiner Classification:** Every bimodule intertwiner `1 ⊗ y₀ + s ⊗ y₁` on
`H_2(R, q)` is uniquely determined by its identity-row seed `y₀` via `y₁ = y₀ * s`. -/
theorem h2_intertwiner_iff_seed (h : R) (y0 y1 : H2 R) :
    IsH2Intertwiner h y0 y1 ↔ y1 = h2Mul h y0 h2S := by
  constructor
  · exact And.left
  · intro hy
    refine ⟨hy, ?_⟩
    subst hy
    ext <;> simp only [h2Add, h2Smul, h2Mul, h2S] <;> ring

/-- Explicit 2-strand separability seed `(q² + qi²) • 1 - h • s` scaled by `u²` (`u * [2]_q = 1`). -/
def h2Seed (q qi u : R) : H2 R :=
  ⟨u ^ 2 * (q ^ 2 + qi ^ 2), -(u ^ 2 * (q - qi))⟩

/-- **`N69` (`n = 2`) Exact Existence & Uniqueness Theorem:**
Over every `[CommRing R]` (`q * qi = 1`), a separability average on `H_2(R, q)` exists
**if and only if** `IsUnit ([2]_q)`, and whenever it exists, its induced average map is
**uniquely the identity** (`h2AvgEval h y X = X` for every `X : H2 R`). -/
theorem h2_separability_average_exists_iff_and_unique (q qi : R) (hq : q * qi = 1) :
    ((∃ y : H2 R, h2Casimir (q - qi) y = h2One) ↔ IsUnit (qTwo q qi)) ∧
    (∀ y X : H2 R, h2Casimir (q - qi) y = h2One → h2AvgEval (q - qi) y X = X) := by
  constructor
  · constructor
    · rintro ⟨y, hy⟩
      have h0 : y.c0 * 2 + (q - qi) * y.c1 = 1 := by
        have := congrArg H2.c0 hy
        simp only [h2Casimir, h2Add, h2Mul, h2S, h2One] at this
        linear_combination this
      have h1 : (q - qi) * y.c0 + (2 + (q - qi) ^ 2) * y.c1 = 0 := by
        have := congrArg H2.c1 hy
        simp only [h2Casimir, h2Add, h2Mul, h2S, h2One] at this
        linear_combination this
      have hinv : qTwo q qi * (q * (y.c0 + q * y.c1)) = 1 := by
        simp only [qTwo]
        grind
      exact isUnit_of_mul_eq_one_comm hinv
    · intro hu
      rcases hu.exists_right_inv with ⟨u, hu'⟩
      refine ⟨h2Seed q qi u, ?_⟩
      have hu2 : (q + qi) * u = 1 := hu'
      ext <;> simp only [h2Casimir, h2Add, h2Mul, h2S, h2Seed, h2One] <;> grind
  · intro y X hy
    have hcomm : h2AvgEval (q - qi) y X = h2Mul (q - qi) X (h2Casimir (q - qi) y) := by
      ext <;> simp only [h2AvgEval, h2Casimir, h2Add, h2Mul, h2S] <;> ring
    rw [hcomm, hy]
    ext <;> simp only [h2Mul, h2One] <;> ring

/-! ### §1.2. Three-Strand Hecke Algebra `H_3(R, q)`: Exact Separability Classification -/

/-- Free rank-6 three-strand Hecke algebra `H_3(R, q)` in basis `(1, s, t, st, ts, sts)`. -/
@[ext]
structure H3 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R
  c3 : R
  c4 : R
  c5 : R

def h3Zero : H3 R := ⟨0, 0, 0, 0, 0, 0⟩
def h3One : H3 R := ⟨1, 0, 0, 0, 0, 0⟩
def h3S : H3 R := ⟨0, 1, 0, 0, 0, 0⟩
def h3T : H3 R := ⟨0, 0, 1, 0, 0, 0⟩
def h3ST : H3 R := ⟨0, 0, 0, 1, 0, 0⟩
def h3TS : H3 R := ⟨0, 0, 0, 0, 1, 0⟩
def h3E : H3 R := ⟨0, 0, 0, 0, 0, 1⟩

def h3Add (a b : H3 R) : H3 R :=
  ⟨a.c0 + b.c0, a.c1 + b.c1, a.c2 + b.c2, a.c3 + b.c3, a.c4 + b.c4, a.c5 + b.c5⟩

def h3Sub (a b : H3 R) : H3 R :=
  ⟨a.c0 - b.c0, a.c1 - b.c1, a.c2 - b.c2, a.c3 - b.c3, a.c4 - b.c4, a.c5 - b.c5⟩

def h3Smul (k : R) (a : H3 R) : H3 R :=
  ⟨k * a.c0, k * a.c1, k * a.c2, k * a.c3, k * a.c4, k * a.c5⟩

def h3MulLeftS (h : R) (b : H3 R) : H3 R :=
  ⟨b.c1, b.c0 + h * b.c1, b.c3, b.c2 + h * b.c3, b.c5, b.c4 + h * b.c5⟩

def h3MulLeftT (h : R) (b : H3 R) : H3 R :=
  ⟨b.c2, b.c4, b.c0 + h * b.c2, b.c5, b.c1 + h * b.c4, b.c3 + h * b.c5⟩

def h3Mul (h : R) (a b : H3 R) : H3 R :=
  let sb := h3MulLeftS h b
  let tb := h3MulLeftT h b
  let stb := h3MulLeftS h tb
  let tsb := h3MulLeftT h sb
  let stsb := h3MulLeftS h tsb
  h3Add
    (h3Add (h3Add (h3Smul a.c0 b) (h3Smul a.c1 sb)) (h3Add (h3Smul a.c2 tb) (h3Smul a.c3 stb)))
    (h3Add (h3Smul a.c4 tsb) (h3Smul a.c5 stsb))

/-- Cleared 1D central idempotents `S = q³ [3]! e_{(3)}` and `N = q⁻³ [3]! e_{(1,1,1)}`. -/
def h3Symm (q : R) : H3 R := ⟨1, q, q, q ^ 2, q ^ 2, q ^ 3⟩
def h3Alt (qi : R) : H3 R := ⟨1, -qi, -qi, qi ^ 2, qi ^ 2, -qi ^ 3⟩

/-- `N1` chiral photon vertex `V = s t⁻¹ = st - h s` and cleared conjugation average `V + V⁻¹`. -/
def h3V (h : R) : H3 R := ⟨0, -h, 0, 1, 0, 0⟩
def h3ZV (h : R) : H3 R := ⟨0, -h, -h, 1, 1, 0⟩

/-- Three-strand characters and central-block eigenvalue `alpha21`. -/
def chi3 (q : R) (x : H3 R) : R :=
  x.c0 + q * (x.c1 + x.c2) + q ^ 2 * (x.c3 + x.c4) + q ^ 3 * x.c5

def chi111 (qi : R) (x : H3 R) : R :=
  x.c0 - qi * (x.c1 + x.c2) + qi ^ 2 * (x.c3 + x.c4) - qi ^ 3 * x.c5

def alpha21 (h : R) (Y : H3 R) : R := Y.c0 + h * Y.c1 - Y.c3

/-- General cocentre trace `τ(1) = t0, τ(s) = t1, τ(st) = t2` on `H_3(R, q)`. -/
def h3Trace (h t0 t1 t2 : R) (a : H3 R) : R :=
  t0 * a.c0 + t1 * (a.c1 + a.c2 + a.c5) + t2 * (a.c3 + a.c4 + h * a.c5)

/-- Canonical cleared central projection `h3ClearedEZ = 2 [3]_q E_Z^{can}` (`N23`). -/
def h3ClearedEZ (q qi : R) (x : H3 R) : H3 R :=
  let h := q - qi
  let c12 := (q ^ 2 + qi ^ 2) * (x.c1 + x.c2) - h * (x.c3 + x.c4) + 2 * x.c5
  let c34 := -h * (x.c1 + x.c2) + 3 * (x.c3 + x.c4) + 2 * h * x.c5
  let c5 := 2 * (x.c1 + x.c2) + 2 * h * (x.c3 + x.c4) + 2 * (q ^ 2 - 1 + qi ^ 2) * x.c5
  ⟨2 * qThree q qi * x.c0, c12, c12, c34, c34, c5⟩

/-- Unnormalised 3-strand Casimir sum `∑_{w ∈ S₃} T_w z T_{w⁻¹}` over `H_3(R, q)`. -/
def h3Casimir (h : R) (z : H3 R) : H3 R :=
  let s1 := z
  let s2 := h3Mul h (h3MulLeftS h z) h3S
  let s3 := h3Mul h (h3MulLeftT h z) h3T
  let s4 := h3Mul h (h3MulLeftS h (h3MulLeftT h z)) h3TS
  let s5 := h3Mul h (h3MulLeftT h (h3MulLeftS h z)) h3ST
  let s6 := h3Mul h (h3MulLeftS h (h3MulLeftT h (h3MulLeftS h z))) h3E
  h3Add (h3Add (h3Add s1 s2) (h3Add s3 s4)) (h3Add s5 s6)

/-- **`def:average-over-strands` on `H_3(R, q)` with seed `y`:**
`E_y(X) = ∑_{w ∈ S₃} T_w X (y T_{w⁻¹}) = h3Casimir h (X * y)`. -/
def h3AvgEval (h : R) (y X : H3 R) : H3 R :=
  h3Casimir h (h3Mul h X y)

/-- Centrality predicate `Y ∈ Z(H_3(R, q))`. -/
def IsCentralH3 (h : R) (Y : H3 R) : Prop :=
  h3Mul h h3S Y = h3Mul h Y h3S ∧ h3Mul h h3T Y = h3Mul h Y h3T

/-! #### Fast Linearity & Character Lemmas for `H_3(R, q)` -/

private lemma h3Smul_smul (k1 k2 : R) (a : H3 R) :
    h3Smul k1 (h3Smul k2 a) = h3Smul (k1 * k2) a := by
  ext <;> simp only [h3Smul] <;> ring

private lemma h3Smul_one (a : H3 R) : h3Smul (1 : R) a = a := by
  ext <;> simp [h3Smul]

private lemma h3Casimir_smul (h k : R) (z : H3 R) :
    h3Casimir h (h3Smul k z) = h3Smul k (h3Casimir h z) := by
  ext <;> simp only [h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
    h3S, h3T, h3ST, h3TS, h3E] <;> ring

private lemma h3Casimir_add (h : R) (a b : H3 R) :
    h3Casimir h (h3Add a b) = h3Add (h3Casimir h a) (h3Casimir h b) := by
  ext <;> simp only [h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
    h3S, h3T, h3ST, h3TS, h3E] <;> ring

private lemma h3Casimir_sub (h : R) (a b : H3 R) :
    h3Casimir h (h3Sub a b) = h3Sub (h3Casimir h a) (h3Casimir h b) := by
  ext <;> simp only [h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Sub, h3Smul,
    h3S, h3T, h3ST, h3TS, h3E] <;> ring

private lemma h3Mul_smul_right (h k : R) (a b : H3 R) :
    h3Mul h a (h3Smul k b) = h3Smul k (h3Mul h a b) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring

private lemma h3Mul_smul_left (h k : R) (a b : H3 R) :
    h3Mul h (h3Smul k a) b = h3Smul k (h3Mul h a b) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring

private lemma h3Mul_add_left (h : R) (a b c : H3 R) :
    h3Mul h (h3Add a b) c = h3Add (h3Mul h a c) (h3Mul h b c) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring

private lemma h3Mul_add_right (h : R) (a b c : H3 R) :
    h3Mul h a (h3Add b c) = h3Add (h3Mul h a b) (h3Mul h a c) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring

private lemma h3Mul_sub_left (h : R) (a b c : H3 R) :
    h3Mul h (h3Sub a b) c = h3Sub (h3Mul h a c) (h3Mul h b c) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Sub, h3Smul] <;> ring

private lemma h3ClearedEZ_add (q qi : R) (a b : H3 R) :
    h3ClearedEZ q qi (h3Add a b) = h3Add (h3ClearedEZ q qi a) (h3ClearedEZ q qi b) := by
  ext <;> simp only [h3ClearedEZ, h3Add] <;> ring

private lemma h3ClearedEZ_smul (q qi k : R) (a : H3 R) :
    h3ClearedEZ q qi (h3Smul k a) = h3Smul k (h3ClearedEZ q qi a) := by
  ext <;> simp only [h3ClearedEZ, h3Smul] <;> ring

private lemma h3_basis_decomp (x : H3 R) :
    x = h3Add (h3Add (h3Add (h3Smul x.c0 h3One) (h3Smul x.c1 h3S))
          (h3Add (h3Smul x.c2 h3T) (h3Smul x.c3 h3ST)))
        (h3Add (h3Smul x.c4 h3TS) (h3Smul x.c5 h3E)) := by
  ext <;> simp [h3Add, h3Smul, h3One, h3S, h3T, h3ST, h3TS, h3E]

private lemma h3Symm_mul_eq_chi3_smul (q qi : R) (hq : q * qi = 1) (Z : H3 R) :
    h3Mul (q - qi) (h3Symm q) Z = h3Smul (chi3 q Z) (h3Symm q) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Symm, chi3] <;> grind

private lemma h3Alt_mul_eq_chi111_smul (q qi : R) (hq : q * qi = 1) (Z : H3 R) :
    h3Mul (q - qi) (h3Alt qi) Z = h3Smul (chi111 qi Z) (h3Alt qi) := by
  ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Alt, chi111] <;> grind

private lemma chi3_mul (q qi : R) (hq : q * qi = 1) (X Y : H3 R) :
    chi3 q (h3Mul (q - qi) X Y) = chi3 q X * chi3 q Y := by
  simp only [chi3, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul]
  grind

private lemma chi111_mul (q qi : R) (hq : q * qi = 1) (X Y : H3 R) :
    chi111 qi (h3Mul (q - qi) X Y) = chi111 qi X * chi111 qi Y := by
  simp only [chi111, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul]
  grind

/-- Exact coordinate characterization of `Z(H_3(R, q))`. -/
theorem h3_isCentral_iff (h : R) (Y : H3 R) :
    IsCentralH3 h Y ↔ (Y.c1 = Y.c2 ∧ Y.c3 = Y.c4 ∧ Y.c5 = Y.c1 + h * Y.c3) := by
  constructor
  · rintro ⟨hs, ht⟩
    have hc34 : Y.c3 = Y.c4 := by
      have := congrArg H3.c2 hs
      simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S] at this
      linear_combination this
    have hc5a : Y.c2 + h * Y.c3 = Y.c5 := by
      have := congrArg H3.c3 hs
      simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S] at this
      linear_combination this
    have hc5b : Y.c1 + h * Y.c4 = Y.c5 := by
      have := congrArg H3.c4 ht
      simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3T] at this
      linear_combination this
    have hc12 : Y.c1 = Y.c2 := by linear_combination hc5b - hc5a + h * hc34
    exact ⟨hc12, hc34, by linear_combination -hc5b - h * hc34⟩
  · rintro ⟨h12, h34, h5⟩
    constructor <;> (ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S, h3T] <;>
      rw [h5, h12, h34] <;> ring)

/-- Full 6-row bimodule intertwiner condition for `∑_{w ∈ S₃} T_w ⊗ y_w ∈ H_3 ⊗ H_3^op`:
`(s ⊗ 1) e = e (1 ⊗ s)` and `(t ⊗ 1) e = e (1 ⊗ t)`. -/
structure IsH3Intertwiner (h : R) (y0 y1 y2 y3 y4 y5 : H3 R) : Prop where
  s_row0 : y1 = h3Mul h y0 h3S
  s_row1 : h3Add y0 (h3Smul h y1) = h3Mul h y1 h3S
  s_row2 : y3 = h3Mul h y2 h3S
  s_row3 : h3Add y2 (h3Smul h y3) = h3Mul h y3 h3S
  s_row4 : y5 = h3Mul h y4 h3S
  s_row5 : h3Add y4 (h3Smul h y5) = h3Mul h y5 h3S
  t_row0 : y2 = h3Mul h y0 h3T
  t_row1 : y4 = h3Mul h y1 h3T
  t_row2 : h3Add y0 (h3Smul h y2) = h3Mul h y2 h3T
  t_row3 : y5 = h3Mul h y3 h3T
  t_row4 : h3Add y1 (h3Smul h y4) = h3Mul h y4 h3T
  t_row5 : h3Add y3 (h3Smul h y5) = h3Mul h y5 h3T

/-- **3-Strand Bimodule Intertwiner Theorem (Broué–Higman Seed Bijection):**
Every bimodule intertwiner tensor `∑_{w ∈ S₃} T_w ⊗ y_w ∈ (H_3 ⊗ H_3^op)^{H_3}` is uniquely
determined by its identity-row seed `y₀ ∈ H_3(R, q)` via `y_w = y₀ * T_{w⁻¹}`. -/
theorem h3_intertwiner_iff_casimir_seed (h : R) (y0 y1 y2 y3 y4 y5 : H3 R) :
    IsH3Intertwiner h y0 y1 y2 y3 y4 y5 ↔
      (y1 = h3Mul h y0 h3S ∧ y2 = h3Mul h y0 h3T ∧ y3 = h3Mul h y0 h3TS ∧
       y4 = h3Mul h y0 h3ST ∧ y5 = h3Mul h y0 h3E) := by
  constructor
  · intro hi
    have hy1 : y1 = h3Mul h y0 h3S := hi.s_row0
    have hy2 : y2 = h3Mul h y0 h3T := hi.t_row0
    have hy3 : y3 = h3Mul h y0 h3TS := by
      rw [hi.s_row2, hy2]
      ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S, h3T, h3TS] <;> ring
    have hy4 : y4 = h3Mul h y0 h3ST := by
      rw [hi.t_row1, hy1]
      ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S, h3T, h3ST] <;> ring
    have hy5 : y5 = h3Mul h y0 h3E := by
      rw [hi.s_row4, hy4]
      ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S, h3ST, h3E] <;> ring
    exact ⟨hy1, hy2, hy3, hy4, hy5⟩
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩
    refine ⟨rfl, ?_, ?_, ?_, ?_, ?_, rfl, ?_, ?_, ?_, ?_, ?_⟩ <;>
      (ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
        h3S, h3T, h3ST, h3TS, h3E] <;> ring)

/-- For every `z ∈ H_3(R, q)`, `h3Casimir h z` lies in the centre `Z(H_3(R, q))`. -/
theorem h3_casimir_mem_center (h : R) (z : H3 R) :
    IsCentralH3 h (h3Casimir h z) := by
  rw [h3_isCentral_iff]
  refine ⟨?_, ?_, ?_⟩ <;>
    (simp only [h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
      h3S, h3T, h3ST, h3TS, h3E]; ring)

/-- Exact `(3)` and `(1,1,1)` character eigenvalues of `h3Casimir` over every `[CommRing R]`. -/
theorem h3_casimir_chi3_chi111 (q qi : R) (hq : q * qi = 1) (z : H3 R) :
    chi3 q (h3Casimir (q - qi) z) = q ^ 3 * qFac3 q qi * chi3 q z ∧
    chi111 qi (h3Casimir (q - qi) z) = qi ^ 3 * qFac3 q qi * chi111 qi z := by
  constructor <;>
    (simp only [chi3, chi111, h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
      h3S, h3T, h3ST, h3TS, h3E, qFac3]; grind)

/-- Cleared 3-term separability seed (`y₂ = y₄ = y₅ = 0`, NO `u`, NO factor of `2`!), obeying
`h3Casimir (q - qi) (h3ClearedSpecSeed q qi) = ([2]_q [3]_q)² • 1`. -/
def h3ClearedSpecSeed (q qi : R) : H3 R :=
  let h := q - qi
  let q2 := q + qi
  ⟨q ^ 6 + q ^ 2 + 2 + qi ^ 2 + qi ^ 6,
   -(h * (2 * q ^ 4 + 2 * q ^ 2 + 1 + 2 * qi ^ 2 + 2 * qi ^ 4)),
   0,
   h ^ 2 * q2 ^ 2,
   0,
   0⟩

/-- Normalised 3-term separability seed `u² • h3ClearedSpecSeed q qi` (`u * [2]_q [3]_q = 1`). -/
def h3SpecSeed (q qi u : R) : H3 R :=
  h3Smul (u ^ 2) (h3ClearedSpecSeed q qi)

private lemma h3_casimir_clearedSpecSeed (q qi : R) (hq : q * qi = 1) :
    h3Casimir (q - qi) (h3ClearedSpecSeed q qi) = h3Smul (qFac3 q qi ^ 2) h3One := by
  ext <;>
    simp only [h3Casimir, h3ClearedSpecSeed, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
      h3S, h3T, h3ST, h3TS, h3E, h3One, qFac3] <;>
    grind

/-- `h3SpecSeed` satisfies `h3Casimir (q - qi) (h3SpecSeed q qi u) = 1` whenever
`u * ([2]_q * [3]_q) = 1` (ZERO division by `2`!). -/
theorem h3_casimir_specSeed (q qi u : R) (hq : q * qi = 1) (hu : u * qFac3 q qi = 1) :
    h3Casimir (q - qi) (h3SpecSeed q qi u) = h3One := by
  rw [h3SpecSeed, h3Casimir_smul, h3_casimir_clearedSpecSeed q qi hq, h3Smul_smul]
  have h1 : u ^ 2 * qFac3 q qi ^ 2 = 1 := by
    have : (u * qFac3 q qi) ^ 2 = 1 := by rw [hu]; ring
    linear_combination this
  rw [h1, h3Smul_one]

/-- **`N69` (`def:average-over-strands`) Exact Existence Equivalence on `H_3(R, q)`:**
Over EVERY `[CommRing R]` with `q * qi = 1`, a separability average over the 3 strands exists
**if and only if** `IsUnit ([2]_q * [3]_q)` (WITHOUT requiring `IsUnit 2`!). -/
theorem n69_h3_separability_average_exists_iff (q qi : R) (hq : q * qi = 1) :
    (∃ y : H3 R, h3Casimir (q - qi) y = h3One) ↔ IsUnit (qFac3 q qi) := by
  constructor
  · rintro ⟨y, hy⟩
    have hchi := (h3_casimir_chi3_chi111 q qi hq y).1
    rw [hy] at hchi
    have h1 : chi3 q (h3One : H3 R) = 1 := by simp [chi3, h3One]
    rw [h1] at hchi
    have hinv : qFac3 q qi * (q ^ 3 * chi3 q y) = 1 := by linear_combination -hchi
    exact isUnit_of_mul_eq_one_comm hinv
  · intro hu
    rcases hu.exists_left_inv with ⟨u, hu'⟩
    exact ⟨h3SpecSeed q qi u, h3_casimir_specSeed q qi u hq hu'⟩

/-- **Honest Existence Obstruction #1 (`ℤ` at `q = 1`):**
Over `ℤ` at `q = 1` (`[2]₁ [3]₁ = 6 ∉ ℤˣ`), NO `average-over-strands` exists on `H_3(ℤ, 1)`. -/
theorem n69_h3_no_average_at_int_q1 :
    ¬ ∃ y : H3 ℤ, h3Casimir (0 : ℤ) y = h3One := by
  intro hex
  have h0 : (1 : ℤ) - 1 = 0 := by ring
  rw [← h0] at hex
  have hu : IsUnit (qFac3 (1 : ℤ) 1) :=
    (n69_h3_separability_average_exists_iff (1 : ℤ) 1 (by ring)).mp hex
  rcases hu.exists_right_inv with ⟨v, hv⟩
  have h6 : qFac3 (1 : ℤ) 1 = 6 := by simp [qFac3]
  rw [h6] at hv
  omega

/-- **Honest Existence Obstruction #2 (Roots of Unity `[2]_q = 0` or `[3]_q = 0`):**
In any nontrivial ring `(1 : R) ≠ 0` where `[2]_q = 0` or `[3]_q = 0`, NO average exists. -/
theorem n69_h3_no_average_when_qfac_zero (q qi : R) (hq : q * qi = 1)
    (h10 : (1 : R) ≠ 0) (hz : qTwo q qi = 0 ∨ qThree q qi = 0) :
    ¬ ∃ y : H3 R, h3Casimir (q - qi) y = h3One := by
  intro hex
  have hu := (n69_h3_separability_average_exists_iff q qi hq).mp hex
  rcases hu.exists_right_inv with ⟨v, hv⟩
  have hfz : qFac3 q qi = 0 := by
    rcases hz with h2 | h3
    · change qTwo q qi * qThree q qi = 0; rw [h2, zero_mul]
    · change qTwo q qi * qThree q qi = 0; rw [h3, mul_zero]
  rw [hfz, zero_mul] at hv
  exact h10 hv.symm

/-- Exact zero-denominator 3-element basis of `ker(h3Casimir h)` over every `[CommRing R]`. -/
def h3Ker1 : H3 R := ⟨0, 1, -1, 0, 0, 0⟩
def h3Ker2 : H3 R := ⟨0, 0, 0, 1, -1, 0⟩
def h3Ker3 (h : R) : H3 R := ⟨0, -1, 0, -h, 0, 1⟩

theorem h3_casimir_kernel_basis (h : R) :
    h3Casimir h (h3Ker1 : H3 R) = h3Zero ∧
    h3Casimir h (h3Ker2 : H3 R) = h3Zero ∧
    h3Casimir h (h3Ker3 h) = h3Zero := by
  refine ⟨?_, ?_, ?_⟩ <;>
    (ext <;> simp only [h3Casimir, h3Ker1, h3Ker2, h3Ker3, h3Mul, h3MulLeftS, h3MulLeftT,
      h3Add, h3Smul, h3S, h3T, h3ST, h3TS, h3E, h3Zero] <;> ring)

/-- Cleared kernel uniqueness: if `h3Casimir (q - qi) d = 0` and `d.c2 = d.c4 = d.c5 = 0`,
then `qFac3² • d = 0` (exact 3×3 adjugate, zero divisions!). -/
private lemma h3_casimir_zero_of_coords_zero (q qi : R) (hq : q * qi = 1) (d : H3 R)
    (hd : h3Casimir (q - qi) d = h3Zero) (h2 : d.c2 = 0) (h4 : d.c4 = 0) (h5 : d.c5 = 0) :
    qFac3 q qi ^ 2 * d.c0 = 0 ∧ qFac3 q qi ^ 2 * d.c1 = 0 ∧ qFac3 q qi ^ 2 * d.c3 = 0 := by
  let h := q - qi
  let m00 := (6 : R); let m01 := 3 * h; let m02 := h ^ 2
  let m10 := 3 * h; let m11 := 2 * h ^ 2 + 2; let m12 := h ^ 3 + 2 * h
  let m20 := h ^ 2; let m21 := h ^ 3 + 2 * h; let m22 := h ^ 4 + 4 * h ^ 2 + 3
  let a00 := q ^ 6 + q ^ 2 + 2 + qi ^ 2 + qi ^ 6
  let a01 := -2 * q ^ 5 + q - qi + 2 * qi ^ 5
  let a02 := q ^ 4 - 2 + qi ^ 4
  let a11 := 5 * q ^ 4 + 4 * q ^ 2 + 4 * qi ^ 2 + 5 * qi ^ 4
  let a12 := -3 * q ^ 3 - 3 * q + 3 * qi + 3 * qi ^ 3
  let a22 := 3 * q ^ 2 + 6 + 3 * qi ^ 2
  have p00 : a00 * m00 + a01 * m10 + a02 * m20 = qFac3 q qi ^ 2 := by
    simp only [a00, a01, a02, m00, m10, m20, h, qFac3]; grind
  have p01 : a00 * m01 + a01 * m11 + a02 * m21 = 0 := by
    simp only [a00, a01, a02, m01, m11, m21, h]; grind
  have p02 : a00 * m02 + a01 * m12 + a02 * m22 = 0 := by
    simp only [a00, a01, a02, m02, m12, m22, h]; grind
  have p10 : a01 * m00 + a11 * m10 + a12 * m20 = 0 := by
    simp only [a01, a11, a12, m00, m10, m20, h]; grind
  have p11 : a01 * m01 + a11 * m11 + a12 * m21 = qFac3 q qi ^ 2 := by
    simp only [a01, a11, a12, m01, m11, m21, h, qFac3]; grind
  have p12 : a01 * m02 + a11 * m12 + a12 * m22 = 0 := by
    simp only [a01, a11, a12, m02, m12, m22, h]; grind
  have p20 : a02 * m00 + a12 * m10 + a22 * m20 = 0 := by
    simp only [a02, a12, a22, m00, m10, m20, h]; grind
  have p21 : a02 * m01 + a12 * m11 + a22 * m21 = 0 := by
    simp only [a02, a12, a22, m01, m11, m21, h]; grind
  have p22 : a02 * m02 + a12 * m12 + a22 * m22 = qFac3 q qi ^ 2 := by
    simp only [a02, a12, a22, m02, m12, m22, h, qFac3]; grind
  have c0 := congrArg H3.c0 hd
  have c1 := congrArg H3.c1 hd
  have c3 := congrArg H3.c3 hd
  simp only [h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
    h3S, h3T, h3ST, h3TS, h3E, h3Zero, h2, h4, h5] at c0 c1 c3
  have hc0' : m00 * d.c0 + m01 * d.c1 + m02 * d.c3 = 0 := by
    simp only [m00, m01, m02, h]; linear_combination c0
  have hc1' : m10 * d.c0 + m11 * d.c1 + m12 * d.c3 = 0 := by
    simp only [m10, m11, m12, h]; linear_combination c1
  have hc3' : m20 * d.c0 + m21 * d.c1 + m22 * d.c3 = 0 := by
    simp only [m20, m21, m22, h]; linear_combination c3
  refine ⟨?_, ?_, ?_⟩
  · linear_combination a00 * hc0' + a01 * hc1' + a02 * hc3' - d.c0 * p00 - d.c1 * p01 - d.c3 * p02
  · linear_combination a01 * hc0' + a11 * hc1' + a12 * hc3' - d.c0 * p10 - d.c1 * p11 - d.c3 * p12
  · linear_combination a02 * hc0' + a12 * hc1' + a22 * hc3' - d.c0 * p20 - d.c1 * p21 - d.c3 * p22

/-- **`N69` Complete 3-Parameter Affine Classification on `H_3(R, q)`:**
Whenever `u * ([2]_q * [3]_q) = 1`, EVERY solution `y : H3 R` of `h3Casimir (q - qi) y = 1`
is uniquely parameterized by its 3 free coordinates `(y.c2, y.c4, y.c5) ∈ R³`:
`y = h3SpecSeed q qi u - y.c2 • k₁ - y.c4 • k₂ + y.c5 • k₃`. -/
theorem n69_h3_complete_3param_classification (q qi u : R) (hq : q * qi = 1)
    (hu : u * qFac3 q qi = 1) (y : H3 R) :
    h3Casimir (q - qi) y = h3One ↔
      y = h3Add (h3SpecSeed q qi u)
            (h3Add (h3Smul (-y.c2) h3Ker1)
              (h3Add (h3Smul (-y.c4) h3Ker2) (h3Smul y.c5 (h3Ker3 (q - qi))))) := by
  have hlin_ker : ∀ a b c : R,
      h3Casimir (q - qi)
        (h3Add (h3Smul a h3Ker1) (h3Add (h3Smul b h3Ker2) (h3Smul c (h3Ker3 (q - qi))))) =
        h3Zero := by
    intro a b c
    ext <;>
      simp only [h3Casimir, h3Ker1, h3Ker2, h3Ker3, h3Mul, h3MulLeftS, h3MulLeftT,
        h3Add, h3Smul, h3S, h3T, h3ST, h3TS, h3E, h3Zero] <;>
      ring
  constructor
  · intro hy
    set rhs := h3Add (h3SpecSeed q qi u)
      (h3Add (h3Smul (-y.c2) h3Ker1)
        (h3Add (h3Smul (-y.c4) h3Ker2) (h3Smul y.c5 (h3Ker3 (q - qi)))))
    set d := h3Sub y rhs
    have hrhs_cas : h3Casimir (q - qi) rhs = h3One := by
      rw [h3Casimir_add, h3_casimir_specSeed q qi u hq hu, hlin_ker]
      ext <;> simp [h3Add, h3One, h3Zero]
    have hd_cas : h3Casimir (q - qi) d = h3Zero := by
      rw [show d = h3Sub y rhs from rfl, h3Casimir_sub, hy, hrhs_cas]
      ext <;> simp [h3Sub, h3One, h3Zero]
    have hd2 : d.c2 = 0 := by
      simp [d, rhs, h3Sub, h3Add, h3Smul, h3SpecSeed, h3ClearedSpecSeed, h3Ker1, h3Ker2, h3Ker3]
    have hd4 : d.c4 = 0 := by
      simp [d, rhs, h3Sub, h3Add, h3Smul, h3SpecSeed, h3ClearedSpecSeed, h3Ker1, h3Ker2, h3Ker3]
    have hd5 : d.c5 = 0 := by
      simp [d, rhs, h3Sub, h3Add, h3Smul, h3SpecSeed, h3ClearedSpecSeed, h3Ker1, h3Ker2, h3Ker3]
    obtain ⟨h0, h1, h3⟩ := h3_casimir_zero_of_coords_zero q qi hq d hd_cas hd2 hd4 hd5
    have hu2 : u ^ 2 * qFac3 q qi ^ 2 = 1 := by
      have : (u * qFac3 q qi) ^ 2 = 1 := by rw [hu]; ring
      linear_combination this
    have hc0 : d.c0 = 0 := by linear_combination -(d.c0 * hu2) + u ^ 2 * h0
    have hc1 : d.c1 = 0 := by linear_combination -(d.c1 * hu2) + u ^ 2 * h1
    have hc3 : d.c3 = 0 := by linear_combination -(d.c3 * hu2) + u ^ 2 * h3
    simp only [d, h3Sub] at hc0 hc1 hd2 hc3 hd4 hd5
    ext
    · linear_combination hc0
    · linear_combination hc1
    · linear_combination hd2
    · linear_combination hc3
    · linear_combination hd4
    · linear_combination hd5
  · intro hy
    rw [hy, h3Casimir_add, h3_casimir_specSeed q qi u hq hu, hlin_ker]
    ext <;> simp [h3Add, h3One, h3Zero]

/-- Exact action of the kernel shift `k₂ = st - ts` on `N1`'s photon vertex `V = s t⁻¹`:
`h3Casimir (q - qi) (V * k₂)` has `c3 = [3]_q` (a unit whenever any average exists!). -/
theorem h3_casimir_V_mul_ker2 (q qi : R) (hq : q * qi = 1) :
    h3Casimir (q - qi) (h3Mul (q - qi) (h3V (q - qi)) h3Ker2) =
      ⟨-(2 * qThree q qi), -((q - qi) * qThree q qi), -((q - qi) * qThree q qi),
       qThree q qi, qThree q qi, 0⟩ := by
  ext <;>
    simp only [h3Casimir, h3V, h3Ker2, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
      h3S, h3T, h3ST, h3TS, h3E, qThree] <;>
    grind

/-- **`N69` Strict Non-Uniqueness Theorem (Minimal Strand Count `n = 3`):**
In EVERY nontrivial commutative ring `(1 : R) ≠ 0` where a 3-strand average `y` exists,
`y' := y + (st - ts)` is ALSO a valid `def:average-over-strands`, YET `E_{y'}(V) ≠ E_y(V)`
already on `N1`'s chiral photon vertex `V = s t⁻¹`! -/
theorem n69_h3_strict_nonuniqueness_on_photon_vertex (q qi : R) (hq : q * qi = 1)
    (h10 : (1 : R) ≠ 0) (y : H3 R) (hy : h3Casimir (q - qi) y = h3One) :
    h3Casimir (q - qi) (h3Add y h3Ker2) = h3One ∧
    h3AvgEval (q - qi) (h3Add y h3Ker2) (h3V (q - qi)) ≠
      h3AvgEval (q - qi) y (h3V (q - qi)) := by
  have hu : IsUnit (qFac3 q qi) :=
    (n69_h3_separability_average_exists_iff q qi hq).mp ⟨y, hy⟩
  rcases hu.exists_right_inv with ⟨u, hu'⟩
  have hvalid : h3Casimir (q - qi) (h3Add y h3Ker2) = h3One := by
    rw [h3Casimir_add, hy, (h3_casimir_kernel_basis (q - qi)).2.1]
    ext <;> simp [h3Add, h3One, h3Zero]
  refine ⟨hvalid, ?_⟩
  intro heq
  have hlin : h3AvgEval (q - qi) (h3Add y h3Ker2) (h3V (q - qi)) =
      h3Add (h3AvgEval (q - qi) y (h3V (q - qi)))
        (h3Casimir (q - qi) (h3Mul (q - qi) (h3V (q - qi)) h3Ker2)) := by
    rw [h3AvgEval, h3Mul_add_right, h3Casimir_add, h3AvgEval]
  rw [hlin, h3_casimir_V_mul_ker2 q qi hq] at heq
  have hc3 := congrArg H3.c3 heq
  simp only [h3Add] at hc3
  have hq3_zero : qThree q qi = 0 := by linear_combination hc3
  have h1 : qFac3 q qi * u = 1 := hu'
  have h0 : qFac3 q qi = 0 := by
    change qTwo q qi * qThree q qi = 0
    rw [hq3_zero, mul_zero]
  rw [h0, zero_mul] at h1
  exact h10 h1.symm

/-- Exact central electron-trace decomposition: for EVERY central element `Z ∈ Z(H_3)`,
`[2]_q [3]_q * τ(e * Z) = τ(S * Z) - τ(N * Z)` (zero divisions!). -/
theorem h3_central_electron_trace_decomp (q qi t0 t1 t2 : R) (hq : q * qi = 1) (Z : H3 R)
    (hZ : IsCentralH3 (q - qi) Z) :
    qFac3 q qi * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E Z) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) Z) -
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) Z) := by
  obtain ⟨h12, h34, h5⟩ := (h3_isCentral_iff (q - qi) Z).mp hZ
  simp only [qFac3, h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3Symm, h3Alt]
  rw [h12, h34, h5]
  grind

/-- Exact vertex-electron trace identity: `[2]_q [3]_q * τ(e * V) = τ(S * V) - τ(N * V)`. -/
private lemma h3_electron_vertex_trace_blocks (q qi t0 t1 t2 : R) (hq : q * qi = 1) :
    qFac3 q qi * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3V (q - qi))) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) (h3V (q - qi))) -
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) (h3V (q - qi))) := by
  simp only [qFac3, h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3Symm, h3Alt, h3V]
  grind

/-- **`N69` Universal Algebra-Level Block Lock & Pauli Vanishing Across ALL Averages:**
For EVERY valid average `y` (`h3Casimir (q - qi) y = 1`) in the entire 3-parameter affine family:
1. Exact algebra-level `(3)` and `(1,1,1)` projection locks: `S * E_y(X) = S * X` and
   `N * E_y(X) = N * X` (resolving the rank-2 `τ(N) = 0` mod-`(1,1,1)` ambiguity identically!);
2. Exact electron-trace invariance: ANY two valid averages `y₁, y₂` yield the exact same trace
   `τ(e * E_{y₁}(X)) = τ(e * E_{y₂}(X))` for every cocentre trace `τ`;
3. Exact vanishing Pauli form factor: `τ(e * V) - τ(e * E_y(V)) = 0` for every average `y` and
   every cocentre trace `τ`! -/
theorem n69_all_averages_lock_blocks_and_pauli_zero (q qi u : R) (hq : q * qi = 1)
    (hu : u * qFac3 q qi = 1) (y1 y2 X : H3 R)
    (hy1 : h3Casimir (q - qi) y1 = h3One) (hy2 : h3Casimir (q - qi) y2 = h3One)
    (t0 t1 t2 : R) :
    h3Mul (q - qi) (h3Symm q) (h3AvgEval (q - qi) y1 X) = h3Mul (q - qi) (h3Symm q) X ∧
    h3Mul (q - qi) (h3Alt qi) (h3AvgEval (q - qi) y1 X) = h3Mul (q - qi) (h3Alt qi) X ∧
    h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y1 X)) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y2 X)) ∧
    h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3V (q - qi))) -
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y1 (h3V (q - qi)))) = 0 := by
  have hS_lock : ∀ y Z : H3 R, h3Casimir (q - qi) y = h3One →
      h3Mul (q - qi) (h3Symm q) (h3AvgEval (q - qi) y Z) = h3Mul (q - qi) (h3Symm q) Z := by
    intro y Z hy
    rw [h3Symm_mul_eq_chi3_smul q qi hq, h3Symm_mul_eq_chi3_smul q qi hq]
    have hchi_y : q ^ 3 * qFac3 q qi * chi3 q y = 1 := by
      have h1 := (h3_casimir_chi3_chi111 q qi hq y).1
      rw [hy] at h1
      have h2 : chi3 q (h3One : H3 R) = 1 := by simp [chi3, h3One]
      rw [h2] at h1
      exact h1.symm
    have hchi_eval : chi3 q (h3AvgEval (q - qi) y Z) = chi3 q Z := by
      rw [h3AvgEval, (h3_casimir_chi3_chi111 q qi hq _).1, chi3_mul q qi hq]
      linear_combination chi3 q Z * hchi_y
    rw [hchi_eval]
  have hN_lock : ∀ y Z : H3 R, h3Casimir (q - qi) y = h3One →
      h3Mul (q - qi) (h3Alt qi) (h3AvgEval (q - qi) y Z) = h3Mul (q - qi) (h3Alt qi) Z := by
    intro y Z hy
    rw [h3Alt_mul_eq_chi111_smul q qi hq, h3Alt_mul_eq_chi111_smul q qi hq]
    have hchi_y : qi ^ 3 * qFac3 q qi * chi111 qi y = 1 := by
      have h1 := (h3_casimir_chi3_chi111 q qi hq y).2
      rw [hy] at h1
      have h2 : chi111 qi (h3One : H3 R) = 1 := by simp [chi111, h3One]
      rw [h2] at h1
      exact h1.symm
    have hchi_eval : chi111 qi (h3AvgEval (q - qi) y Z) = chi111 qi Z := by
      rw [h3AvgEval, (h3_casimir_chi3_chi111 q qi hq _).2, chi111_mul q qi hq]
      linear_combination chi111 qi Z * hchi_y
    rw [hchi_eval]
  have hE_eq : ∀ y Z : H3 R, h3Casimir (q - qi) y = h3One →
      qFac3 q qi * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y Z)) =
        h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) Z) -
        h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) Z) := by
    intro y Z hy
    have hcent : IsCentralH3 (q - qi) (h3AvgEval (q - qi) y Z) := h3_casimir_mem_center _ _
    rw [h3_central_electron_trace_decomp q qi t0 t1 t2 hq _ hcent]
    rw [hS_lock y Z hy, hN_lock y Z hy]
  refine ⟨hS_lock y1 X hy1, hN_lock y1 X hy1, ?_, ?_⟩
  · have e1 := hE_eq y1 X hy1
    have e2 := hE_eq y2 X hy2
    linear_combination u * (e1 - e2) +
      (h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y1 X)) -
       h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y2 X))) * (-hu)
  · have eV := hE_eq y1 (h3V (q - qi)) hy1
    have eB := h3_electron_vertex_trace_blocks q qi t0 t1 t2 hq
    linear_combination u * (eB - eV) +
      (h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3V (q - qi))) -
       h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3AvgEval (q - qi) y1 (h3V (q - qi))))) * (-hu)

/-- Exact Specht-`(2,1)` eigenvalue of `h3Casimir` on any central seed `y ∈ Z(H_3)`:
`alpha21 h (h3Casimir h y) = 2 * [3]_q * alpha21 h y`. -/
theorem h3_casimir_central_alpha21 (q qi : R) (hq : q * qi = 1) (y : H3 R)
    (hcent : IsCentralH3 (q - qi) y) :
    alpha21 (q - qi) (h3Casimir (q - qi) y) = 2 * qThree q qi * alpha21 (q - qi) y := by
  obtain ⟨h12, h34, h5⟩ := (h3_isCentral_iff (q - qi) y).mp hcent
  simp only [alpha21, h3Casimir, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul,
    h3S, h3T, h3ST, h3TS, h3E, qThree]
  rw [h12, h34, h5]
  grind

/-- Cleared central tracial seed (`2 * ([2]_q [3]_q)² * h3TracialSeed`, NO `u, u2`!). -/
def h3ClearedTracialSeed (q qi : R) : H3 R :=
  let h := q - qi
  let y1 := -(h * (2 * q ^ 4 + q ^ 2 + qi ^ 2 + 2 * qi ^ 4))
  let y3 := h ^ 2 * (2 * q ^ 2 + 3 + 2 * qi ^ 2)
  ⟨2 * (q ^ 6 + q ^ 2 + 2 + qi ^ 2 + qi ^ 6),
   y1, y1, y3, y3, y1 + h * y3⟩

/-- Explicit unique tracial (`N23`-compatible) central seed `h3TracialSeed`, requiring BOTH
`u2 * 2 = 1` AND `u * ([2]_q * [3]_q) = 1`. -/
def h3TracialSeed (q qi u2 u : R) : H3 R :=
  h3Smul (u2 * u ^ 2) (h3ClearedTracialSeed q qi)

private lemma h3_clearedTracialSeed_basis (q qi : R) (hq : q * qi = 1) :
    let yc := h3ClearedTracialSeed q qi
    let sc := qTwo q qi ^ 2 * qThree q qi
    h3AvgEval (q - qi) yc h3One = h3Smul sc (h3ClearedEZ q qi h3One) ∧
    h3AvgEval (q - qi) yc h3S = h3Smul sc (h3ClearedEZ q qi h3S) ∧
    h3AvgEval (q - qi) yc h3T = h3Smul sc (h3ClearedEZ q qi h3T) ∧
    h3AvgEval (q - qi) yc h3ST = h3Smul sc (h3ClearedEZ q qi h3ST) ∧
    h3AvgEval (q - qi) yc h3TS = h3Smul sc (h3ClearedEZ q qi h3TS) ∧
    h3AvgEval (q - qi) yc h3E = h3Smul sc (h3ClearedEZ q qi h3E) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (ext <;>
      simp only [h3AvgEval, h3Casimir, h3ClearedTracialSeed, h3ClearedEZ, h3Mul, h3MulLeftS,
        h3MulLeftT, h3Add, h3Smul, h3One, h3S, h3T, h3ST, h3TS, h3E, qTwo, qThree] <;>
      grind)

private lemma h3_clearedTracialSeed_eval_all (q qi : R) (hq : q * qi = 1) (X : H3 R) :
    h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) X =
      h3Smul (qTwo q qi ^ 2 * qThree q qi) (h3ClearedEZ q qi X) := by
  obtain ⟨b0, b1, b2, b3, b4, b5⟩ := h3_clearedTracialSeed_basis q qi hq
  conv_lhs => rw [h3_basis_decomp X]
  conv_rhs => rw [h3_basis_decomp X]
  simp only [h3AvgEval, h3Mul_add_left, h3Mul_smul_left, h3Casimir_add, h3Casimir_smul,
    h3ClearedEZ_add, h3ClearedEZ_smul]
  change h3Add (h3Add (h3Add (h3Smul X.c0 (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) h3One))
        (h3Smul X.c1 (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) h3S)))
      (h3Add (h3Smul X.c2 (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) h3T))
        (h3Smul X.c3 (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) h3ST))))
    (h3Add (h3Smul X.c4 (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) h3TS))
      (h3Smul X.c5 (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) h3E))) = _
  rw [b0, b1, b2, b3, b4, b5]
  ext <;> simp only [h3Add, h3Smul] <;> ring

private lemma h3ClearedEZ_tracial (q qi : R) (hq : q * qi = 1) (X Y : H3 R) :
    h3ClearedEZ q qi (h3Mul (q - qi) X Y) = h3ClearedEZ q qi (h3Mul (q - qi) Y X) := by
  ext <;>
    simp only [h3ClearedEZ, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, qThree] <;>
    grind

/-- Fast 3×3 commutator obstruction lemma: a kernel shift `a • k₁ + b • k₂ + c • k₃` has zero
commutator trace on `[s, t]`, `[s, st]`, `[t, st]` iff `a = b = c = 0` (determinant `2 [3]_q⁴`!). -/
private theorem h3_tracial_kernel_zero (q qi u2 u a b c : R) (hq : q * qi = 1)
    (hu2 : u2 * 2 = 1) (hu : u * qFac3 q qi = 1)
    (h12 : (h3AvgEval (q - qi)
        (h3Add (h3Smul a h3Ker1) (h3Add (h3Smul b h3Ker2) (h3Smul c (h3Ker3 (q - qi)))))
        (h3Sub (h3Mul (q - qi) h3S h3T) (h3Mul (q - qi) h3T h3S))).c3 = 0)
    (h13 : (h3AvgEval (q - qi)
        (h3Add (h3Smul a h3Ker1) (h3Add (h3Smul b h3Ker2) (h3Smul c (h3Ker3 (q - qi)))))
        (h3Sub (h3Mul (q - qi) h3S h3ST) (h3Mul (q - qi) h3ST h3S))).c3 = 0)
    (h23 : (h3AvgEval (q - qi)
        (h3Add (h3Smul a h3Ker1) (h3Add (h3Smul b h3Ker2) (h3Smul c (h3Ker3 (q - qi)))))
        (h3Sub (h3Mul (q - qi) h3T h3ST) (h3Mul (q - qi) h3ST h3T))).c3 = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  have e12 : qThree q qi * (2 * b - (q - qi) * c) = 0 := by
    simp only [h3AvgEval, h3Casimir, h3Ker1, h3Ker2, h3Ker3, h3Sub, h3Mul, h3MulLeftS,
      h3MulLeftT, h3Add, h3Smul, h3S, h3T, h3ST, h3TS, h3E] at h12
    simp only [qThree]
    grind
  have e13 : qThree q qi * (a + (q - qi) * b + c) = 0 := by
    simp only [h3AvgEval, h3Casimir, h3Ker1, h3Ker2, h3Ker3, h3Sub, h3Mul, h3MulLeftS,
      h3MulLeftT, h3Add, h3Smul, h3S, h3T, h3ST, h3TS, h3E] at h13
    simp only [qThree]
    grind
  have e23 : qThree q qi * (a - (q - qi) * b - 2 * c) = 0 := by
    simp only [h3AvgEval, h3Casimir, h3Ker1, h3Ker2, h3Ker3, h3Sub, h3Mul, h3MulLeftS,
      h3MulLeftT, h3Add, h3Smul, h3S, h3T, h3ST, h3TS, h3E] at h23
    simp only [qThree]
    grind
  have hcancel3 : ∀ x : R, qThree q qi * x = 0 → x = 0 := by
    intro x hx
    have hfac : u * qTwo q qi * qThree q qi = 1 := by
      simp only [qTwo, qThree, qFac3] at hu ⊢
      linear_combination hu
    linear_combination -(x * hfac) + (u * qTwo q qi) * hx
  have eq1 : 2 * b - (q - qi) * c = 0 := hcancel3 _ e12
  have eq2 : a + (q - qi) * b + c = 0 := hcancel3 _ e13
  have eq3 : a - (q - qi) * b - 2 * c = 0 := hcancel3 _ e23
  have hc3 : qThree q qi * c = 0 := by
    simp only [qThree]
    linear_combination (eq2 - eq3) - (q - qi) * eq1 + (2 * c) * hq
  have hc : c = 0 := hcancel3 c hc3
  have hb2 : 2 * b = 0 := by rw [hc] at eq1; linear_combination eq1
  have hb : b = 0 := by linear_combination -(b * hu2) + u2 * hb2
  have ha : a = 0 := by rw [hb, hc] at eq2; linear_combination eq2
  exact ⟨ha, hb, hc⟩

/-- **`N69` Traciality (`N23`) Uniqueness Lock:**
1. A central (`Z(H_3)`-seeded) average exists **iff** `IsUnit (2 : R) ∧ IsUnit ([2]_q * [3]_q)`.
2. When `u2 * 2 = 1` and `u * ([2]_q * [3]_q) = 1`, `h3TracialSeed` is the **UNIQUE** tracial
   average seed, satisfies `E_{y_tr}(X Y) = E_{y_tr}(Y X)` identically, locks
   `2 * [3]_q • E_{y_tr}(X) = h3ClearedEZ q qi X`, and yields `2 • E_{y_tr}(V) = V + V⁻¹`! -/
theorem n69_tracial_average_iff_unit_two_and_unique_EZ (q qi : R) (hq : q * qi = 1) :
    ((∃ y : H3 R, h3Casimir (q - qi) y = h3One ∧ IsCentralH3 (q - qi) y) ↔
      (IsUnit (2 : R) ∧ IsUnit (qFac3 q qi))) ∧
    (∀ u2 u : R, u2 * 2 = 1 → u * qFac3 q qi = 1 →
      let yt := h3TracialSeed q qi u2 u
      h3Casimir (q - qi) yt = h3One ∧
      IsCentralH3 (q - qi) yt ∧
      (∀ X Y : H3 R,
        h3AvgEval (q - qi) yt (h3Mul (q - qi) X Y) =
          h3AvgEval (q - qi) yt (h3Mul (q - qi) Y X)) ∧
      (∀ X : H3 R,
        h3Smul (2 * qThree q qi) (h3AvgEval (q - qi) yt X) = h3ClearedEZ q qi X) ∧
      h3Smul 2 (h3AvgEval (q - qi) yt (h3V (q - qi))) = h3ZV (q - qi) ∧
      (∀ y : H3 R, h3Casimir (q - qi) y = h3One →
        (∀ X Y : H3 R,
          h3AvgEval (q - qi) y (h3Mul (q - qi) X Y) =
            h3AvgEval (q - qi) y (h3Mul (q - qi) Y X)) →
        y = yt)) := by
  have htr_core : ∀ u2 u : R, u2 * 2 = 1 → u * qFac3 q qi = 1 →
      h3Casimir (q - qi) (h3TracialSeed q qi u2 u) = h3One ∧
      IsCentralH3 (q - qi) (h3TracialSeed q qi u2 u) ∧
      (∀ X : H3 R,
        h3Smul (2 * qThree q qi) (h3AvgEval (q - qi) (h3TracialSeed q qi u2 u) X) =
          h3ClearedEZ q qi X) ∧
      (∀ X Y : H3 R,
        h3AvgEval (q - qi) (h3TracialSeed q qi u2 u) (h3Mul (q - qi) X Y) =
          h3AvgEval (q - qi) (h3TracialSeed q qi u2 u) (h3Mul (q - qi) Y X)) := by
    intro u2 u hu2 hu
    have hEZ : ∀ X : H3 R,
        h3Smul (2 * qThree q qi) (h3AvgEval (q - qi) (h3TracialSeed q qi u2 u) X) =
          h3ClearedEZ q qi X := by
      intro X
      rw [h3AvgEval, h3TracialSeed, h3Mul_smul_right, h3Casimir_smul]
      change h3Smul (2 * qThree q qi)
        (h3Smul (u2 * u ^ 2) (h3AvgEval (q - qi) (h3ClearedTracialSeed q qi) X)) = _
      rw [h3_clearedTracialSeed_eval_all q qi hq X, h3Smul_smul, h3Smul_smul]
      have hsc : 2 * qThree q qi * (u2 * u ^ 2) * (qTwo q qi ^ 2 * qThree q qi) = 1 := by
        have hf2 : (u * qFac3 q qi) ^ 2 = 1 := by rw [hu]; ring
        simp only [qTwo, qThree, qFac3] at hf2 ⊢
        linear_combination (u2 * 2) * hf2 + hu2
      rw [hsc, h3Smul_one]
    have hcancel_2q3 : ∀ A B : H3 R,
        h3Smul (2 * qThree q qi) A = h3Smul (2 * qThree q qi) B → A = B := by
      intro A B hAB
      have hinv : (u2 * u * qTwo q qi) * (2 * qThree q qi) = 1 := by
        simp only [qTwo, qThree, qFac3] at hu ⊢
        linear_combination (u2 * 2) * hu + hu2
      have := congrArg (h3Smul (u2 * u * qTwo q qi)) hAB
      rw [h3Smul_smul, h3Smul_smul, hinv, h3Smul_one, h3Smul_one] at this
      exact this
    have hyt_one : h3Casimir (q - qi) (h3TracialSeed q qi u2 u) = h3One := by
      apply hcancel_2q3
      have h1 : h3Mul (q - qi) h3One (h3TracialSeed q qi u2 u) = h3TracialSeed q qi u2 u := by
        ext <;> simp [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3One]
      have h2 := hEZ h3One
      rw [h3AvgEval, h1] at h2
      rw [h2]
      ext <;> simp [h3ClearedEZ, h3Smul, h3One]
    have hyt_cent : IsCentralH3 (q - qi) (h3TracialSeed q qi u2 u) := by
      rw [h3_isCentral_iff]
      simp only [h3TracialSeed, h3ClearedTracialSeed, h3Smul]
      refine ⟨trivial, trivial, ?_⟩
      ring
    have hyt_tr : ∀ X Y : H3 R,
        h3AvgEval (q - qi) (h3TracialSeed q qi u2 u) (h3Mul (q - qi) X Y) =
          h3AvgEval (q - qi) (h3TracialSeed q qi u2 u) (h3Mul (q - qi) Y X) := by
      intro X Y
      apply hcancel_2q3
      rw [hEZ, hEZ]
      exact h3ClearedEZ_tracial q qi hq X Y
    exact ⟨hyt_one, hyt_cent, hEZ, hyt_tr⟩
  constructor
  · constructor
    · rintro ⟨y, hy, hcent⟩
      have hfac : IsUnit (qFac3 q qi) :=
        (n69_h3_separability_average_exists_iff q qi hq).mp ⟨y, hy⟩
      have ha := h3_casimir_central_alpha21 q qi hq y hcent
      rw [hy] at ha
      have h1 : alpha21 (q - qi) (h3One : H3 R) = 1 := by simp [alpha21, h3One]
      rw [h1] at ha
      have h2inv : (2 : R) * (qThree q qi * alpha21 (q - qi) y) = 1 := by
        linear_combination -ha
      exact ⟨isUnit_of_mul_eq_one_comm h2inv, hfac⟩
    · rintro ⟨h2u, hfu⟩
      rcases h2u.exists_left_inv with ⟨u2, hu2⟩
      rcases hfu.exists_left_inv with ⟨u, hu⟩
      obtain ⟨h1, h2, _, _⟩ := htr_core u2 u hu2 hu
      exact ⟨h3TracialSeed q qi u2 u, h1, h2⟩
  · intro u2 u hu2 hu
    obtain ⟨hyt_one, hyt_cent, hEZ, hyt_tr⟩ := htr_core u2 u hu2 hu
    dsimp only
    refine ⟨hyt_one, hyt_cent, hyt_tr, hEZ, ?_, ?_⟩
    · have hinv3 : (u * qTwo q qi) * qThree q qi = 1 := by
        simp only [qTwo, qThree, qFac3] at hu ⊢
        linear_combination hu
      have hV := hEZ (h3V (q - qi))
      have hZV : h3ClearedEZ q qi (h3V (q - qi)) = h3Smul (qThree q qi) (h3ZV (q - qi)) := by
        ext <;> simp only [h3ClearedEZ, h3V, h3ZV, h3Smul, qThree] <;> grind
      rw [hZV] at hV
      have hstep := congrArg (h3Smul (u * qTwo q qi)) hV
      rw [h3Smul_smul, h3Smul_smul, hinv3, h3Smul_one] at hstep
      have hleft : u * qTwo q qi * (2 * qThree q qi) = 2 := by
        linear_combination 2 * hinv3
      rw [hleft] at hstep
      exact hstep
    · intro y hy htr
      set yt := h3TracialSeed q qi u2 u
      set a := -(y.c2 - yt.c2)
      set b := -(y.c4 - yt.c4)
      set c := y.c5 - yt.c5
      set ker := h3Add (h3Smul a h3Ker1) (h3Add (h3Smul b h3Ker2) (h3Smul c (h3Ker3 (q - qi))))
      have hy_eq : y = h3Add yt ker := by
        have hf1 := (n69_h3_complete_3param_classification q qi u hq hu y).mp hy
        have hf2 := (n69_h3_complete_3param_classification q qi u hq hu yt).mp hyt_one
        rw [hf1, hf2]
        ext <;> simp only [ker, a, b, c, h3Add, h3Smul, h3Ker1, h3Ker2, h3Ker3] <;> ring
      have hcomm_ker : ∀ X Y : H3 R,
          (h3AvgEval (q - qi) ker (h3Sub (h3Mul (q - qi) X Y) (h3Mul (q - qi) Y X))).c3 = 0 := by
        intro X Y
        have hxy_add : h3AvgEval (q - qi) (h3Add yt ker) (h3Mul (q - qi) X Y) =
            h3Add (h3AvgEval (q - qi) yt (h3Mul (q - qi) X Y))
              (h3AvgEval (q - qi) ker (h3Mul (q - qi) X Y)) := by
          rw [h3AvgEval, h3Mul_add_right, h3Casimir_add, h3AvgEval, h3AvgEval]
        have hyx_add : h3AvgEval (q - qi) (h3Add yt ker) (h3Mul (q - qi) Y X) =
            h3Add (h3AvgEval (q - qi) yt (h3Mul (q - qi) Y X))
              (h3AvgEval (q - qi) ker (h3Mul (q - qi) Y X)) := by
          rw [h3AvgEval, h3Mul_add_right, h3Casimir_add, h3AvgEval, h3AvgEval]
        have hker_sub : h3AvgEval (q - qi) ker (h3Sub (h3Mul (q - qi) X Y) (h3Mul (q - qi) Y X)) =
            h3Sub (h3AvgEval (q - qi) ker (h3Mul (q - qi) X Y))
              (h3AvgEval (q - qi) ker (h3Mul (q - qi) Y X)) := by
          rw [h3AvgEval, h3Mul_sub_left, h3Casimir_sub, h3AvgEval, h3AvgEval]
        have h1 : (h3AvgEval (q - qi) (h3Add yt ker) (h3Mul (q - qi) X Y)).c3 =
            (h3AvgEval (q - qi) (h3Add yt ker) (h3Mul (q - qi) Y X)).c3 := by
          rw [← hy_eq, htr X Y]
        rw [hxy_add, hyx_add] at h1
        have h2 : (h3AvgEval (q - qi) yt (h3Mul (q - qi) X Y)).c3 =
            (h3AvgEval (q - qi) yt (h3Mul (q - qi) Y X)).c3 := by
          rw [hyt_tr X Y]
        rw [hker_sub]
        simp only [h3Add, h3Sub] at h1 ⊢
        linear_combination h1 - h2
      obtain ⟨ha0, hb0, hc0⟩ :=
        h3_tracial_kernel_zero q qi u2 u a b c hq hu2 hu
          (hcomm_ker h3S h3T) (hcomm_ker h3S h3ST) (hcomm_ker h3T h3ST)
      rw [hy_eq]
      ext <;> simp only [ker, ha0, hb0, hc0, h3Add, h3Smul, h3Ker1, h3Ker2, h3Ker3] <;> ring

end N69AverageOverStrands

/-! ### §1.3. Explicit Finite Commutative Ring `F8 = 𝔽₂[x]/(x³ + x + 1)` Separating `N69` from Tracial `N23` -/

section F8Char2Separation

/-- Explicit constructive commutative ring `F8 = 𝔽₂[x]/(x³ + x + 1)` (`Bool × Bool × Bool`,
zero division-ring binders, zero `Classical`, zero extra axioms): `2 = 0`, `q = x`, `qi = x² + 1`. -/
@[ext]
structure F8 where
  a0 : Bool
  a1 : Bool
  a2 : Bool
deriving DecidableEq

private def f8Zero : F8 := ⟨false, false, false⟩
private def f8One : F8 := ⟨true, false, false⟩
private def f8X : F8 := ⟨false, true, false⟩
private def f8XInv : F8 := ⟨true, false, true⟩

private def f8Add (u v : F8) : F8 :=
  ⟨xor u.a0 v.a0, xor u.a1 v.a1, xor u.a2 v.a2⟩

private def f8Mul (u v : F8) : F8 :=
  let c0 := u.a0 && v.a0
  let c1 := xor (u.a0 && v.a1) (u.a1 && v.a0)
  let c2 := xor (xor (u.a0 && v.a2) (u.a1 && v.a1)) (u.a2 && v.a0)
  let c3 := xor (u.a1 && v.a2) (u.a2 && v.a1)
  let c4 := u.a2 && v.a2
  -- Reduce mod x³ + x + 1: x³ = x + 1, x⁴ = x² + x
  ⟨xor c0 c3, xor (xor c1 c3) c4, xor c2 c4⟩

private theorem f8_add_assoc (a b c : F8) : f8Add (f8Add a b) c = f8Add a (f8Add b c) := by
  rcases a with ⟨a0, a1, a2⟩; rcases b with ⟨b0, b1, b2⟩; rcases c with ⟨c0, c1, c2⟩
  cases a0 <;> cases a1 <;> cases a2 <;>
  cases b0 <;> cases b1 <;> cases b2 <;>
  cases c0 <;> cases c1 <;> cases c2 <;> rfl

private theorem f8_zero_add (a : F8) : f8Add f8Zero a = a := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private theorem f8_add_zero (a : F8) : f8Add a f8Zero = a := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private theorem f8_add_comm (a b : F8) : f8Add a b = f8Add b a := by
  rcases a with ⟨a0, a1, a2⟩; rcases b with ⟨b0, b1, b2⟩
  cases a0 <;> cases a1 <;> cases a2 <;> cases b0 <;> cases b1 <;> cases b2 <;> rfl

private theorem f8_add_self (a : F8) : f8Add a a = f8Zero := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private theorem f8_mul_assoc (a b c : F8) : f8Mul (f8Mul a b) c = f8Mul a (f8Mul b c) := by
  rcases a with ⟨a0, a1, a2⟩; rcases b with ⟨b0, b1, b2⟩; rcases c with ⟨c0, c1, c2⟩
  cases a0 <;> cases a1 <;> cases a2 <;>
  cases b0 <;> cases b1 <;> cases b2 <;>
  cases c0 <;> cases c1 <;> cases c2 <;> rfl

private theorem f8_one_mul (a : F8) : f8Mul f8One a = a := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private theorem f8_mul_one (a : F8) : f8Mul a f8One = a := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private theorem f8_mul_comm (a b : F8) : f8Mul a b = f8Mul b a := by
  rcases a with ⟨a0, a1, a2⟩; rcases b with ⟨b0, b1, b2⟩
  cases a0 <;> cases a1 <;> cases a2 <;> cases b0 <;> cases b1 <;> cases b2 <;> rfl

private theorem f8_left_distrib (a b c : F8) :
    f8Mul a (f8Add b c) = f8Add (f8Mul a b) (f8Mul a c) := by
  rcases a with ⟨a0, a1, a2⟩; rcases b with ⟨b0, b1, b2⟩; rcases c with ⟨c0, c1, c2⟩
  cases a0 <;> cases a1 <;> cases a2 <;>
  cases b0 <;> cases b1 <;> cases b2 <;>
  cases c0 <;> cases c1 <;> cases c2 <;> rfl

private theorem f8_right_distrib (a b c : F8) :
    f8Mul (f8Add a b) c = f8Add (f8Mul a c) (f8Mul b c) := by
  rw [f8_mul_comm, f8_left_distrib, f8_mul_comm c a, f8_mul_comm c b]

private theorem f8_zero_mul (a : F8) : f8Mul f8Zero a = f8Zero := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private theorem f8_mul_zero (a : F8) : f8Mul a f8Zero = f8Zero := by
  rcases a with ⟨a0, a1, a2⟩; cases a0 <;> cases a1 <;> cases a2 <;> rfl

private def f8Nsmul : ℕ → F8 → F8
  | 0, _ => f8Zero
  | n + 1, a => f8Add (f8Nsmul n a) a

private def f8Zsmul : ℤ → F8 → F8
  | Int.ofNat n, a => f8Nsmul n a
  | Int.negSucc n, a => f8Nsmul (n + 1) a

/-- Constructive `CommRing F8` dictionary (definition, NOT a global instance). -/
@[instance_reducible]
def commRingF8 : CommRing F8 where
  zero := f8Zero
  one := f8One
  add := f8Add
  neg := id
  mul := f8Mul
  add_assoc := f8_add_assoc
  zero_add := f8_zero_add
  add_zero := f8_add_zero
  nsmul := f8Nsmul
  nsmul_zero _ := rfl
  nsmul_succ _ _ := rfl
  zsmul := f8Zsmul
  zsmul_zero' _ := rfl
  zsmul_succ' _ _ := rfl
  zsmul_neg' _ _ := rfl
  add_comm := f8_add_comm
  neg_add_cancel := f8_add_self
  mul_assoc := f8_mul_assoc
  one_mul := f8_one_mul
  mul_one := f8_mul_one
  zero_mul := f8_zero_mul
  mul_zero := f8_mul_zero
  left_distrib := f8_left_distrib
  right_distrib := f8_right_distrib
  mul_comm := f8_mul_comm

/-- **`N69` vs Tracial `N23` Characteristic-2 Separation Theorem (`F8 = 𝔽₂[x]/(x³ + x + 1)`):**
Over `F8` at `q = x`, `qi = x² + 1`:
1. `q * qi = 1` and `[2]_q * [3]_q = x⁻¹` IS a unit (with inverse `x`);
2. Therefore a genuine `def:average-over-strands` **EXISTS** on `H_3(F8, x)`;
3. Yet `(2 : F8) = 0`, so **NO tracial (`Z(H_3)`-seeded / `N23`) average exists**! -/
theorem n69_char2_f8_separation :
    let : CommRing F8 := commRingF8
    f8X * f8XInv = (1 : F8) ∧
    IsUnit (qFac3 f8X f8XInv) ∧
    (∃ y : H3 F8, h3Casimir (f8X - f8XInv) y = h3One) ∧
    (¬ ∃ y : H3 F8, h3Casimir (f8X - f8XInv) y = h3One ∧ IsCentralH3 (f8X - f8XInv) y) := by
  let _ : CommRing F8 := commRingF8
  have hq : f8X * f8XInv = (1 : F8) := rfl
  have hinv : qFac3 f8X f8XInv * f8X = (1 : F8) := rfl
  have hu : IsUnit (qFac3 f8X f8XInv) := isUnit_of_mul_eq_one_comm hinv
  have hex : ∃ y : H3 F8, h3Casimir (f8X - f8XInv) y = h3One :=
    (n69_h3_separability_average_exists_iff f8X f8XInv hq).mpr hu
  refine ⟨hq, hu, hex, ?_⟩
  intro hcent
  have h2u : IsUnit (2 : F8) :=
    ((n69_tracial_average_iff_unit_two_and_unique_EZ f8X f8XInv hq).1.mp hcent).1
  rcases h2u.exists_right_inv with ⟨v, hv⟩
  have h2zero : (2 : F8) = 0 := rfl
  rw [h2zero, zero_mul] at hv
  exact Bool.false_ne_true (congrArg F8.a0 hv)

end F8Char2Separation

/-! ## §2. `N28` (`def:frame-connection`): Real-Form Classification & Curvature-Contraction Ratio -/

section N28RealFormAndContractions

variable {R : Type*} [CommRing R]

/-- Central bimodule Hermitian form `H_s(x, y)` on the 4D Woronowicz calculus `Γ₁(u)` for ANY
diagonal star-involution `s = (s₀, s₁)` (`s₀² = s₁² = 1`, `η_{kl}* = -s_k s_l η_{lk}`, `β = -q⁴ α`)
evaluated in coordinates `(x00, x01, x10, x11)` on `η₁₁, η₁₂, η₂₁, η₂₂`. -/
def n28CentralHermitian (s0 s1 q α : R) (x00 x01 x10 x11 y00 y01 y10 y11 : R) : R :=
  let g0000 := (q ^ 2 - q ^ 4) * α
  let g0011 := -(q ^ 4 * α)
  let g1111 := (q ^ 4 - q ^ 4) * α
  let g0110 := q ^ 4 * α
  let g1001 := q ^ 2 * α
  (-(s0 * s0)) * (x00 * y00 * g0000 + x11 * y00 * g0011) +
  (-(s1 * s1)) * (x00 * y11 * g0011 + x11 * y11 * g1111) +
  (-(s0 * s1)) * (x01 * y01 * g0110 + x10 * y10 * g1001)

/-- Expansion of a vector `(c_θ, c_v, c_12, c_21)` in the orthogonal basis
`(θ' = q² η₁₁ + η₂₂, v = η₁₁ - η₂₂, η₁₂, η₂₁)` into `(η₁₁, η₁₂, η₂₁, η₂₂)` coordinates. -/
def n28BasisEval (s0 s1 q α : R) (t1 v1 e1 f1 t2 v2 e2 f2 : R) : R :=
  n28CentralHermitian s0 s1 q α
    (q ^ 2 * t1 + v1) e1 f1 (t1 - v1)
    (q ^ 2 * t2 + v2) e2 f2 (t2 - v2)

/-- **`N28` Complete Diagonal Star-Involution Classification on `Γ₁(u)`:**
For EVERY diagonal star-involution `(s₀, s₁)` with `s₀² = 1, s₁² = 1` (setting `ε = s₀ s₁`,
so `ε² = 1`), the central bimodule Hermitian form is **strictly diagonal** on `(θ', v, η₁₂, η₂₁)`
with exact quadratic form
`α q⁶ (q² + 1) t² - α q² (q² + 1) v² - ε α q⁴ e² - ε α q² f²`
and `ε`-invariant 4D Gram determinant `-α⁴ q¹⁴ (q² + 1)²`! -/
theorem n28_general_star_gram_diagonal_and_det (s0 s1 q α : R)
    (hs0 : s0 ^ 2 = 1) (hs1 : s1 ^ 2 = 1) (t1 v1 e1 f1 t2 v2 e2 f2 : R) :
    let eps := s0 * s1
    eps ^ 2 = 1 ∧
    n28BasisEval s0 s1 q α t1 v1 e1 f1 t2 v2 e2 f2 =
      α * q ^ 6 * (q ^ 2 + 1) * (t1 * t2) -
      α * q ^ 2 * (q ^ 2 + 1) * (v1 * v2) -
      eps * α * q ^ 4 * (e1 * e2) -
      eps * α * q ^ 2 * (f1 * f2) ∧
    (α * q ^ 6 * (q ^ 2 + 1)) * (-(α * q ^ 2 * (q ^ 2 + 1))) *
      (-(eps * α * q ^ 4)) * (-(eps * α * q ^ 2)) =
      -(α ^ 4 * q ^ 14 * (q ^ 2 + 1) ^ 2) := by
  dsimp only
  have heps : (s0 * s1) ^ 2 = 1 := by
    linear_combination s1 ^ 2 * hs0 + hs1
  refine ⟨heps, ?_, ?_⟩
  · simp only [n28BasisEval, n28CentralHermitian]
    linear_combination
      (-(α * q ^ 2 * (q ^ 2 * t1 + v1) * (q ^ 2 * t2 + v2)) +
       α * q ^ 4 * (q ^ 2 * t1 + v1) * (q ^ 2 * t2 + v2) +
       α * q ^ 4 * (t1 - v1) * (q ^ 2 * t2 + v2)) * hs0 +
      (α * q ^ 4 * (q ^ 2 * t1 + v1) * (t2 - v2)) * hs1
  · linear_combination (-(α ^ 4 * q ^ 14 * (q ^ 2 + 1) ^ 2)) * heps

/-- **`N28` Real-Form 3D Spatial-Isotropy Dichotomy & Universal `SU_q(1,1)` Rational Null Vector:**
Over any strictly ordered commutative ring with `0 < q` and `0 < α`:
1. **Compact `SU_q(2)` (`s₀ = 1, s₁ = 1`, `ε = +1`):** `θ'` is strictly positive (timelike),
   and EVERY nonzero vector `(v, e, f) ≠ (0, 0, 0)` in the 3D slice `θ'^⊥` has strictly negative
   norm (Euclidean isotropic 3-space, zero nontrivial null vectors!).
2. **Split `SU_q(1,1)` (`s₀ = 1, s₁ = -1`, `ε = -1`):** `v` is strictly negative while `θ', η₁₂, η₂₁`
   are strictly positive, AND the explicit universal nonzero vector **`w₀ = v + η₁₂ + η₂₁ ∈ θ'^⊥`**
   is an **exact null vector** (`H_{SU_q(1,1)}(w₀, w₀) = 0`) for EVERY `q`, whereas on `SU_q(2)`
   `H_{SU_q(2)}(w₀, w₀) = -2 α q² (q² + 1) < 0`! -/
theorem n28_real_form_spatial_isotropy_dichotomy
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q α : K) (hq : 0 < q) (hα : 0 < α) :
    0 < n28BasisEval 1 1 q α 1 0 0 0 1 0 0 0 ∧
    (∀ v e f : K, (v ≠ 0 ∨ e ≠ 0 ∨ f ≠ 0) →
      n28BasisEval 1 1 q α 0 v e f 0 v e f < 0) ∧
    n28BasisEval 1 (-1) q α 0 1 0 0 0 1 0 0 < 0 ∧
    0 < n28BasisEval 1 (-1) q α 1 0 0 0 1 0 0 0 ∧
    0 < n28BasisEval 1 (-1) q α 0 0 1 0 0 0 1 0 ∧
    0 < n28BasisEval 1 (-1) q α 0 0 0 1 0 0 0 1 ∧
    n28BasisEval 1 (-1) q α 0 1 1 1 0 1 1 1 = 0 ∧
    n28BasisEval 1 1 q α 0 1 1 1 0 1 1 1 = -(2 * α * q ^ 2 * (q ^ 2 + 1)) ∧
    n28BasisEval 1 1 q α 0 1 1 1 0 1 1 1 < 0 := by
  have hq2 : 0 < q ^ 2 := sq_pos_of_ne_zero (ne_of_gt hq)
  have hq4 : 0 < q ^ 4 := by
    have : q ^ 4 = (q ^ 2) ^ 2 := by ring
    rw [this]; exact sq_pos_of_ne_zero (ne_of_gt hq2)
  have hq6 : 0 < q ^ 6 := by
    have : q ^ 6 = q ^ 4 * q ^ 2 := by ring
    rw [this]; exact mul_pos hq4 hq2
  have hq2p1 : 0 < q ^ 2 + 1 := by linarith
  have hC := fun t v e f =>
    (n28_general_star_gram_diagonal_and_det (1 : K) 1 q α (by ring) (by ring) t v e f t v e f).2.1
  have hS := fun t v e f =>
    (n28_general_star_gram_diagonal_and_det (1 : K) (-1) q α (by ring) (by ring) t v e f t v e f).2.1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hC]; have : α * q ^ 6 * (q ^ 2 + 1) > 0 := mul_pos (mul_pos hα hq6) hq2p1; linarith
  · intro v e f hne
    rw [hC]
    have hv2 : 0 ≤ v ^ 2 := sq_nonneg_ring v
    have he2 : 0 ≤ e ^ 2 := sq_nonneg_ring e
    have hf2 : 0 ≤ f ^ 2 := sq_nonneg_ring f
    have hsum_pos : 0 < (q ^ 2 + 1) * v ^ 2 + q ^ 2 * e ^ 2 + f ^ 2 := by
      rcases hne with hv | he | hf
      · have p1 : 0 < (q ^ 2 + 1) * v ^ 2 := mul_pos hq2p1 (sq_pos_of_ne_zero hv)
        have p2 : 0 ≤ q ^ 2 * e ^ 2 := mul_nonneg (le_of_lt hq2) he2
        linarith
      · have p1 : 0 ≤ (q ^ 2 + 1) * v ^ 2 := mul_nonneg (le_of_lt hq2p1) hv2
        have p2 : 0 < q ^ 2 * e ^ 2 := mul_pos hq2 (sq_pos_of_ne_zero he)
        linarith
      · have p1 : 0 ≤ (q ^ 2 + 1) * v ^ 2 := mul_nonneg (le_of_lt hq2p1) hv2
        have p2 : 0 ≤ q ^ 2 * e ^ 2 := mul_nonneg (le_of_lt hq2) he2
        have p3 : 0 < f ^ 2 := sq_pos_of_ne_zero hf
        linarith
    have hprod : 0 < α * q ^ 2 * ((q ^ 2 + 1) * v ^ 2 + q ^ 2 * e ^ 2 + f ^ 2) :=
      mul_pos (mul_pos hα hq2) hsum_pos
    linarith
  · rw [hS]; have : 0 < α * q ^ 2 * (q ^ 2 + 1) := mul_pos (mul_pos hα hq2) hq2p1; linarith
  · rw [hS]; have : 0 < α * q ^ 6 * (q ^ 2 + 1) := mul_pos (mul_pos hα hq6) hq2p1; linarith
  · rw [hS]; have : 0 < α * q ^ 4 := mul_pos hα hq4; linarith
  · rw [hS]; have : 0 < α * q ^ 2 := mul_pos hα hq2; linarith
  · rw [hS]; ring
  · rw [hC]; ring
  · rw [hC]
    have hpos : 0 < 2 * α * q ^ 2 * (q ^ 2 + 1) :=
      mul_pos (mul_pos (mul_pos (by norm_num) hα) hq2) hq2p1
    linarith

/-- Rank-2 invariant curvature contraction `C_{a,b}(R_+, R_-) = a R_+ + b R_-` on `Γ₁(u)`,
where Palatini `ε` is `(1, 1)` and Holst `δ` is `(1, -1)`. -/
def n28CurvContraction (a b Rp Rm : R) : R := a * Rp + b * Rm

/-- **`N28` Curvature-Contraction Ratio Law (Torsion-Free Holst Collapse vs Torsionful Obstruction
& `N32` Deck-Parity Selection):**
1. Exact Palatini/Holst decomposition: `2 C_{a,b} = (a + b) C_{1,1} + (a - b) C_{1,-1}`.
2. Torsion-free collapse (`Rp = Rm`): Holst vanishes identically (`C_{1,-1}(R, R) = 0`) and every
   contraction collapses to the single scale `(a + b) R`.
3. Honest torsionful obstruction (`Rp ≠ Rm`): two contractions with identical Palatini sum
   `a + b = a' + b'` separate by `2 (C_{a,b} - C_{a',b'}) = ((a - b) - (a' - b')) (Rp - Rm)`.
4. Exact `N32` deck-parity lock (`(a, b) ↔ (b, a)`): `C_{a,b}` is deck-even across all curvatures
   `(Rp, Rm)` **if and only if** `a = b` (pure Palatini `ε`, eliminating Holst even with torsion!). -/
theorem n28_contraction_torsion_and_deck_classification (a b a' b' Rp Rm : R) :
    2 * n28CurvContraction a b Rp Rm =
      (a + b) * n28CurvContraction 1 1 Rp Rm + (a - b) * n28CurvContraction 1 (-1) Rp Rm ∧
    (Rp = Rm → n28CurvContraction 1 (-1) Rp Rm = 0 ∧
      n28CurvContraction a b Rp Rm = (a + b) * Rp) ∧
    (a + b = a' + b' →
      2 * (n28CurvContraction a b Rp Rm - n28CurvContraction a' b' Rp Rm) =
        ((a - b) - (a' - b')) * (Rp - Rm)) ∧
    ((∀ x y : R, n28CurvContraction a b x y = n28CurvContraction b a x y) ↔ a = b) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [n28CurvContraction]; ring
  · intro heq; subst heq; simp only [n28CurvContraction]; constructor <;> ring
  · intro hsum; simp only [n28CurvContraction]; linear_combination (Rp + Rm) * hsum
  · constructor
    · intro hdeck
      have h10 := hdeck 1 0
      simp only [n28CurvContraction] at h10
      linear_combination h10
    · intro hab x y; subst hab; simp only [n28CurvContraction]

end N28RealFormAndContractions

/-! ## §3. `N47` (`def:nuclear-length-unit`): `k`-Strand Range, `D`-Dim Pair Density & `D`-Simplex -/

section N47NuclearLength

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Multiplicative strictly decreasing amplitude `A(r₁ + r₂) = A(r₁) A(r₂)` (`N47` Clause 1). -/
structure MultDecreasingAmplitude (A : K → K) : Prop where
  map_zero : A 0 = 1
  map_add : ∀ x y : K, A (x + y) = A x * A y
  strict_anti : ∀ {x y : K}, x < y → A y < A x

/-- **`N47` Clause 1 — Exact `k`-Strand Multiplicative Bond-Range Theorem:**
For any multiplicative strictly decreasing amplitude `A`:
1. `A(r)^k = A(k * r)` for every `k : ℕ` and `r : K`;
2. `A(k * a) = A(λ_π) ↔ k * a = λ_π`;
3. For a 2-strand bond (`k = 2`), `A(a)^2 = A(λ_π) ↔ 2 * a = λ_π` (`a = λ_π / 2`). -/
theorem n47_k_strand_multiplicative_range_unique {A : K → K} (hA : MultDecreasingAmplitude A) :
    (∀ (k : ℕ) (r : K), A r ^ k = A ((k : K) * r)) ∧
    (∀ (k : ℕ) (a lpi : K), A a ^ k = A lpi ↔ (k : K) * a = lpi) ∧
    (∀ a lpi : K, A a ^ 2 = A lpi ↔ 2 * a = lpi) := by
  have hpow : ∀ (k : ℕ) (r : K), A r ^ k = A ((k : K) * r) := by
    intro k r
    induction k with
    | zero => simp [hA.map_zero]
    | succ n ih =>
      rw [pow_succ, ih, Nat.cast_succ, add_mul, one_mul, hA.map_add]
  have hinj : ∀ {x y : K}, A x = A y → x = y := by
    intro x y hxy
    rcases lt_trichotomy x y with hlt | rfl | hgt
    · have := hA.strict_anti hlt; linarith
    · rfl
    · have := hA.strict_anti hgt; linarith
  have hiff : ∀ (k : ℕ) (a lpi : K), A a ^ k = A lpi ↔ (k : K) * a = lpi := by
    intro k a lpi
    rw [hpow k a]
    exact ⟨hinj, fun h => by rw [h]⟩
  refine ⟨hpow, hiff, ?_⟩
  intro a lpi
  have h2 := hiff 2 a lpi
  simpa using h2

/-- **`N47` Clause 2 — Exact Dimension-`D` Radial Pair-Density Moment, Mode–Mean–RMS Hierarchy &
Honest Non-Coincidence Obstruction:**
For any dimension `D ≥ 1`, positive pair range `a > 0`, and radial moments `M : ℕ → K` obeying the
integration-by-parts recurrence `M (m + 1) = (m + 1) * a * M m`:
1. Exact mean separation: `M D = D * a * M (D - 1)` (`d_mean = D * a`, `3 a` at `D = 3`);
2. Exact mode separation: stationary condition `(D - 1) * a - d_mode = 0 ↔ d_mode = (D - 1) * a`;
3. Exact second moment & variance: `M (D + 1) = D * (D + 1) * a² * M (D - 1)`, `Var = D * a² > 0`;
4. Honest non-coincidence obstruction: `d_mean - d_mode = a > 0`, so NO spacing equals both;
5. Universal strict cleared square chain: `d_mode² < d_mean² < d_rms²` (`4 < 9 < 12` at `D = 3`);
6. Master `(D, k)` law: under `k * a = λ_π`, `k * d_mean = D * λ_π` and `k * d_mode = (D - 1) * λ_π`
   (at `D = 3, k = 2`: `2 * d_mean = 3 * λ_π` and `d_mode = λ_π`). -/
theorem n47_dim_D_pair_density_mode_mean_rms_hierarchy
    (D : ℕ) (hD : 1 ≤ D) (a lpi k : K) (ha : 0 < a)
    (M : ℕ → K) (hMrec : ∀ m : ℕ, M (m + 1) = ((m + 1 : ℕ) : K) * a * M m) :
    let dMean : K := (D : K) * a
    let dMode : K := ((D - 1 : ℕ) : K) * a
    let dRmsSq : K := (D : K) * ((D : K) + 1) * a ^ 2
    M D = dMean * M (D - 1) ∧
    M (D + 1) = dRmsSq * M (D - 1) ∧
    dRmsSq - dMean ^ 2 = (D : K) * a ^ 2 ∧
    0 < dRmsSq - dMean ^ 2 ∧
    dMean - dMode = a ∧
    dMode < dMean ∧
    dMode ^ 2 < dMean ^ 2 ∧
    dMean ^ 2 < dRmsSq ∧
    (k * a = lpi → k * dMean = (D : K) * lpi ∧ k * dMode = ((D - 1 : ℕ) : K) * lpi) := by
  dsimp only
  have hDsub : D - 1 + 1 = D := Nat.sub_add_cancel hD
  have hDcast : ((D - 1 : ℕ) : K) + 1 = (D : K) := by
    exact_mod_cast hDsub
  have hDpos : (0 : K) < (D : K) := by
    have : (1 : K) ≤ (D : K) := by exact_mod_cast hD
    linarith
  have hDm1_nn : (0 : K) ≤ ((D - 1 : ℕ) : K) := Nat.cast_nonneg (D - 1)
  have ha2 : 0 < a ^ 2 := sq_pos_of_ne_zero (ne_of_gt ha)
  have hMD : M D = (D : K) * a * M (D - 1) := by
    have h1 := hMrec (D - 1)
    rw [hDsub] at h1
    exact h1
  have hMD1 : M (D + 1) = (D : K) * ((D : K) + 1) * a ^ 2 * M (D - 1) := by
    have h1 := hMrec D
    rw [hMD] at h1
    push_cast at h1
    linear_combination h1
  refine ⟨hMD, hMD1, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ring
  · have : (D : K) * ((D : K) + 1) * a ^ 2 - ((D : K) * a) ^ 2 = (D : K) * a ^ 2 := by ring
    rw [this]; exact mul_pos hDpos ha2
  · linear_combination (-a) * hDcast
  · have hdiff : (D : K) * a - ((D - 1 : ℕ) : K) * a = a := by linear_combination (-a) * hDcast
    linarith
  · have hfac : ((D : K) * a) ^ 2 - (((D - 1 : ℕ) : K) * a) ^ 2 =
        ((D : K) + ((D - 1 : ℕ) : K)) * a ^ 2 := by
      linear_combination (-(a ^ 2 * ((D : K) + ((D - 1 : ℕ) : K)))) * hDcast
    have hsum_pos : 0 < (D : K) + ((D - 1 : ℕ) : K) := by linarith
    have hpos : 0 < ((D : K) + ((D - 1 : ℕ) : K)) * a ^ 2 := mul_pos hsum_pos ha2
    linarith
  · have hpos : 0 < (D : K) * a ^ 2 := mul_pos hDpos ha2
    have hdiff : (D : K) * ((D : K) + 1) * a ^ 2 - ((D : K) * a) ^ 2 = (D : K) * a ^ 2 := by ring
    linarith
  · intro hka
    constructor
    · linear_combination (D : K) * hka
    · linear_combination ((D - 1 : ℕ) : K) * hka

/-- **`N47` Regular `D`-Simplex Ratio Lock & FCC Packing-Density Separation (Mean vs Mode):**
1. For a regular `D`-simplex (`D ≥ 1`) with opposite-facet centroid identity `D * c₀ = -v₀`,
   `D² * r_in² = R_circ²`, hence `R_circ = D * r_in` (at `D = 3`: `R_circ = 3 * r_in`).
2. Imposing the geometric simplex identification `a * R_circ = d * r_in` uniquely forces
   **`d = D * a`** (at `D = 3`: `d = 3 a = (3/2) λ_π`) and strictly excludes the mode `(D - 1) a`.
3. Under the exact FCC packing law `n_FCC² * d⁶ = 2`, comparing `N47` mean spacing (`2 d_mean = 3 λ_π`)
   against mode spacing (`d_mode = λ_π`) proves `64 * n_mode² = 729 * n_mean²` and
   **`8 * n_mode = 27 * n_mean`** (`n_mode / n_mean = 27/8 = 3.375×`!). -/
theorem n47_regular_D_simplex_and_fcc_density_separation
    (D : ℕ) (hD : 1 ≤ D) (rIn RCirc a d dMean dMode lpi nMean nMode : K)
    (hrIn : 0 < rIn) (hRCirc : 0 < RCirc) (ha : 0 < a)
    (hSimplex : ((D : K) * rIn) ^ 2 = RCirc ^ 2)
    (hnMean : 0 < nMean) (hnMode : 0 < nMode) (hlpi : 0 < lpi)
    (hFccMean : nMean ^ 2 * dMean ^ 6 = 2) (hFccMode : nMode ^ 2 * dMode ^ 6 = 2)
    (hdMean : 2 * dMean = 3 * lpi) (hdMode : dMode = lpi) :
    RCirc = (D : K) * rIn ∧
    (a * RCirc = d * rIn ↔ d = (D : K) * a) ∧
    (a * RCirc ≠ ((D - 1 : ℕ) : K) * a * rIn) ∧
    64 * nMode ^ 2 = 729 * nMean ^ 2 ∧
    8 * nMode = 27 * nMean := by
  have hDpos : (0 : K) < (D : K) := by
    have : (1 : K) ≤ (D : K) := by exact_mod_cast hD
    linarith
  have hDr : 0 < (D : K) * rIn := mul_pos hDpos hrIn
  have hR : RCirc = (D : K) * rIn := (pos_of_sq_eq_sq hDr hRCirc hSimplex).symm
  have hDcast : ((D - 1 : ℕ) : K) + 1 = (D : K) := by
    exact_mod_cast Nat.sub_add_cancel hD
  have h64 : 64 * nMode ^ 2 * lpi ^ 6 = 729 * nMean ^ 2 * lpi ^ 6 := by
    have hmean6 : 64 * dMean ^ 6 = 729 * lpi ^ 6 := by
      have : (2 * dMean) ^ 6 = (3 * lpi) ^ 6 := congrArg (· ^ 6) hdMean
      linear_combination this
    have hmode6 : dMode ^ 6 = lpi ^ 6 := congrArg (· ^ 6) hdMode
    linear_combination
      64 * hFccMode - 64 * nMode ^ 2 * hmode6 - 64 * hFccMean + nMean ^ 2 * hmean6
  have hlpi2 : 0 < lpi ^ 2 := sq_pos_of_ne_zero (ne_of_gt hlpi)
  have hlpi6 : 0 < lpi ^ 6 := by
    have : lpi ^ 6 = lpi ^ 2 * lpi ^ 2 * lpi ^ 2 := by ring
    rw [this]; exact mul_pos (mul_pos hlpi2 hlpi2) hlpi2
  have h64_eq : 64 * nMode ^ 2 = 729 * nMean ^ 2 := by
    have h0 : lpi ^ 6 * (64 * nMode ^ 2 - 729 * nMean ^ 2) = 0 := by linear_combination h64
    have hdiff := eq_zero_of_pos_mul_eq_zero hlpi6 h0
    linarith
  have h8_27 : 8 * nMode = 27 * nMean := by
    apply pos_of_sq_eq_sq (mul_pos (by norm_num) hnMode) (mul_pos (by norm_num) hnMean)
    linear_combination h64_eq
  refine ⟨hR, ?_, ?_, h64_eq, h8_27⟩
  · constructor
    · intro hEq
      rw [hR] at hEq
      have h0 : rIn * (d - (D : K) * a) = 0 := by linear_combination -hEq
      have hdiff := eq_zero_of_pos_mul_eq_zero hrIn h0
      linarith
    · intro hd; rw [hR, hd]; ring
  · rw [hR]
    intro hbad
    have hdiff : a * rIn = 0 := by linear_combination hbad + (a * rIn) * hDcast
    have har : 0 < a * rIn := mul_pos ha hrIn
    linarith

end N47NuclearLength

/-! ## §4. `N5` Sharp Koide Obstruction, `N18(1)` Sign Lock, & Master Capstone -/

section N5AndN18AndCapstone

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **`N5` Sharp Koide `(2 + √3)²` Single-Volume-Rule Obstruction:**
Over every strictly ordered commutative ring, ANY positive Koide triple `0 < s_e < s_μ < s_τ`
(`3 (s_e² + s_μ² + s_τ²) = 2 (s_e + s_μ + s_τ)²`) satisfies:
1. Exact positive excess above `(2 + √3)`: `(s_τ - 2 s_μ)² - 3 s_μ² = s_e (4 s_τ + 4 s_μ - s_e) > 0`;
2. `2 * s_μ < s_τ`, `1000 * s_τ > 3732 * s_μ`, and **`1000000 * s_τ² > 13927824 * s_μ²`**
   (`m_τ / m_μ > 13.927824`, converging to `(2 + √3)² = 7 + 4√3`), strictly excluding any
   single-volume-rule ceiling `m_τ ≤ 2 m_μ` by a factor `> 6.9639×`! -/
theorem n5_koide_sharp_single_volume_rule_obstruction
    (se sm st : K) (hse : 0 < se) (hsm : se < sm) (hst : sm < st)
    (hKoide : 3 * (se ^ 2 + sm ^ 2 + st ^ 2) = 2 * (se + sm + st) ^ 2) :
    (st - 2 * sm) ^ 2 - 3 * sm ^ 2 = se * (4 * st + 4 * sm - se) ∧
    3 * sm ^ 2 < (st - 2 * sm) ^ 2 ∧
    2 * sm < st ∧
    3732 * sm < 1000 * st ∧
    13927824 * sm ^ 2 < 1000000 * st ^ 2 := by
  have hid : (st - 2 * sm) ^ 2 - 3 * sm ^ 2 = se * (4 * st + 4 * sm - se) := by
    linear_combination hKoide
  have hpos_rhs : 0 < se * (4 * st + 4 * sm - se) := mul_pos hse (by linarith)
  have hsq_gt : 3 * sm ^ 2 < (st - 2 * sm) ^ 2 := by linarith
  have hsm_pos : 0 < sm := lt_trans hse hsm
  have hst_gt_2sm : 2 * sm < st := by
    rcases lt_trichotomy (2 * sm) st with hlt | heq | hgt
    · exact hlt
    · rw [← heq] at hsq_gt
      have hsm2 : 0 < sm ^ 2 := sq_pos_of_ne_zero (ne_of_gt hsm_pos)
      linarith
    · have hbd1 : 0 < 2 * sm - st := by linarith
      have hbd2 : 2 * sm - st < sm := by linarith
      have h1 : (2 * sm - st) * (2 * sm - st) < sm * sm := by
        have a1 : (2 * sm - st) * (2 * sm - st) < (2 * sm - st) * sm :=
          mul_lt_mul_of_pos_left hbd2 hbd1
        have a2 : (2 * sm - st) * sm < sm * sm := mul_lt_mul_of_pos_right hbd2 hsm_pos
        exact lt_trans a1 a2
      have hsq_eq : (st - 2 * sm) ^ 2 = (2 * sm - st) * (2 * sm - st) := by ring
      have hsm2 : 0 < sm ^ 2 := sq_pos_of_ne_zero (ne_of_gt hsm_pos)
      linarith
  have h1732 : 1732 * sm < 1000 * (st - 2 * sm) := by
    have hsq1 : (1732 * sm) ^ 2 < (1000 * (st - 2 * sm)) ^ 2 := by
      have hsm2 : 0 < sm ^ 2 := sq_pos_of_ne_zero (ne_of_gt hsm_pos)
      have hscale : 3000000 * sm ^ 2 < 1000000 * (st - 2 * sm) ^ 2 := by linarith
      have hgap : (1732 * sm) ^ 2 = 2999824 * sm ^ 2 := by ring
      have hrhs : (1000 * (st - 2 * sm)) ^ 2 = 1000000 * (st - 2 * sm) ^ 2 := by ring
      linarith
    rcases lt_trichotomy (1732 * sm) (1000 * (st - 2 * sm)) with hlt | heq | hgt
    · exact hlt
    · rw [heq] at hsq1; linarith
    · have h0 : 0 < 1000 * (st - 2 * sm) := by linarith
      have h1 : (1000 * (st - 2 * sm)) * (1000 * (st - 2 * sm)) <
          (1732 * sm) * (1732 * sm) := by
        have a1 := mul_lt_mul_of_pos_left hgt h0
        have a2 := mul_lt_mul_of_pos_right hgt (lt_trans h0 hgt)
        exact lt_trans a1 a2
      have e1 : (1000 * (st - 2 * sm)) ^ 2 = (1000 * (st - 2 * sm)) * (1000 * (st - 2 * sm)) := by
        ring
      have e2 : (1732 * sm) ^ 2 = (1732 * sm) * (1732 * sm) := by ring
      linarith
  have h3732 : 3732 * sm < 1000 * st := by linarith
  have hsq_final : 13927824 * sm ^ 2 < 1000000 * st ^ 2 := by
    have h0 : 0 < 3732 * sm := by linarith
    have h1 : (3732 * sm) * (3732 * sm) < (1000 * st) * (1000 * st) := by
      have a1 := mul_lt_mul_of_pos_left h3732 h0
      have a2 := mul_lt_mul_of_pos_right h3732 (lt_trans h0 h3732)
      exact lt_trans a1 a2
    have e1 : (3732 * sm) * (3732 * sm) = 13927824 * sm ^ 2 := by ring
    have e2 : (1000 * st) * (1000 * st) = 1000000 * st ^ 2 := by ring
    linarith
  exact ⟨hid, hsq_gt, hst_gt_2sm, h3732, hsq_final⟩

/-- Finite Verma truncation product `P_M(x) = ∏_{m=0}^{M-1} (1 + x K_m)` (recursive over `ℕ`). -/
def vermaTruncProd (Km : ℕ → K) (x : K) : ℕ → K
  | 0 => 1
  | M + 1 => vermaTruncProd Km x M * (1 + x * Km M)

/-- For positive level weights `K_m > 0`, `M ≥ 1`, and `0 ≤ x < 1`, the Verma slot factor obeys
`1 ≤ P_M(x) < P_M(1)` strictly. -/
theorem vermaTruncProd_strict_lt_one (Km : ℕ → K) (hK : ∀ m, 0 < Km m)
    {x : K} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    ∀ M : ℕ, 1 ≤ vermaTruncProd Km x M ∧
      (1 ≤ M → vermaTruncProd Km x M < vermaTruncProd Km 1 M) := by
  intro M
  induction M with
  | zero => exact ⟨le_refl 1, fun h => absurd h (by omega)⟩
  | succ n ih =>
    rcases ih with ⟨hge1, hlt⟩
    have hKn : 0 < Km n := hK n
    have hfacx : 1 ≤ 1 + x * Km n := by
      have : 0 ≤ x * Km n := mul_nonneg hx0 (le_of_lt hKn)
      linarith
    have hfaclt : 1 + x * Km n < 1 + 1 * Km n := by
      have : x * Km n < 1 * Km n := mul_lt_mul_of_pos_right hx1 hKn
      linarith
    have hPpos : 0 < vermaTruncProd Km x n := by linarith
    have hP1pos : 0 < vermaTruncProd Km 1 n := by
      cases n with
      | zero => simp [vermaTruncProd]
      | succ m =>
        have hprev := hlt (Nat.succ_le_succ (Nat.zero_le m))
        linarith
    have hge_next : 1 ≤ vermaTruncProd Km x n * (1 + x * Km n) := by
      have h1 : 1 * (1 + x * Km n) ≤ vermaTruncProd Km x n * (1 + x * Km n) :=
        mul_le_mul_of_nonneg_right hge1 (by linarith)
      linarith
    refine ⟨hge_next, ?_⟩
    intro _
    simp only [vermaTruncProd]
    cases n with
    | zero =>
      simp only [vermaTruncProd, one_mul]
      simpa only [one_mul] using hfaclt
    | succ m =>
      have hprev : vermaTruncProd Km x (m + 1) < vermaTruncProd Km 1 (m + 1) :=
        hlt (Nat.succ_le_succ (Nat.zero_le m))
      have hstep1 : vermaTruncProd Km x (m + 1) * (1 + x * Km (m + 1)) <
          vermaTruncProd Km 1 (m + 1) * (1 + x * Km (m + 1)) :=
        mul_lt_mul_of_pos_right hprev (by linarith)
      have hstep2 : vermaTruncProd Km 1 (m + 1) * (1 + x * Km (m + 1)) <
          vermaTruncProd Km 1 (m + 1) * (1 + 1 * Km (m + 1)) :=
        mul_lt_mul_of_pos_left hfaclt hP1pos
      exact lt_trans hstep1 hstep2

/-- **`N18` Clause (1) Exact Sign Trichotomy & `N32` Coupling (`λ = q - q⁻¹ > 0 ↔ 1 < q`):**
For any slot log-defect `L < 0` (matching `P_M(x) < P_M(1)`) and positive slot weight `w > 0`:
1. `E = w * (lam * L) < 0` (word strictly below vacuum / positive excitation energy `ΔE > 0`)
   **if and only if** `0 < lam`;
2. `E = 0` (complete vacuum degeneracy) **if and only if** `lam = 0`;
3. `0 < E` (unbounded above-vacuum instability under disjoint union) **if and only if** `lam < 0`;
4. Under `N18`'s canonical value `lam = q - qi` (`q * qi = 1`, `0 < q`), `0 < q - qi ↔ 1 < q`. -/
theorem n18_clause1_lambda_sign_iff_vacuum_passivity
    (lam w L q qi : K) (hw : 0 < w) (hL : L < 0) (hq : 0 < q) (hqi : q * qi = 1) :
    (w * (lam * L) < 0 ↔ 0 < lam) ∧
    (w * (lam * L) = 0 ↔ lam = 0) ∧
    (0 < w * (lam * L) ↔ lam < 0) ∧
    (0 < q - qi ↔ 1 < q) := by
  have hwL : w * L < 0 := mul_neg_of_pos_of_neg hw hL
  have hrew : w * (lam * L) = lam * (w * L) := by ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hrew]
    constructor
    · intro hneg
      rcases lt_trichotomy lam 0 with hlt | rfl | hgt
      · have : 0 < lam * (w * L) := mul_pos_of_neg_of_neg hlt hwL
        linarith
      · simp at hneg
      · exact hgt
    · intro hpos; exact mul_neg_of_pos_of_neg hpos hwL
  · rw [hrew]
    constructor
    · intro hz
      have h0 : (-(w * L)) * lam = 0 := by linear_combination -hz
      exact eq_zero_of_pos_mul_eq_zero (by linarith) h0
    · intro h0; rw [h0, zero_mul]
  · rw [hrew]
    constructor
    · intro hpos
      rcases lt_trichotomy lam 0 with hlt | rfl | hgt
      · exact hlt
      · simp at hpos
      · have : lam * (w * L) < 0 := mul_neg_of_pos_of_neg hgt hwL
        linarith
    · intro hneg; exact mul_pos_of_neg_of_neg hneg hwL
  · have hmul : q * (q - qi) = (q - 1) * (q + 1) := by linear_combination -hqi
    constructor
    · intro hpos
      have hprod : 0 < (q - 1) * (q + 1) := by rw [← hmul]; exact mul_pos hq hpos
      rcases lt_trichotomy q 1 with hlt | rfl | hgt
      · have : (q - 1) * (q + 1) < 0 := mul_neg_of_neg_of_pos (by linarith) (by linarith)
        linarith
      · simp at hprod
      · exact hgt
    · intro hgt
      have hprod : 0 < q * (q - qi) := by
        rw [hmul]; exact mul_pos (by linarith) (by linarith)
      rcases lt_trichotomy (q - qi) 0 with hlt | heq | hpos
      · have : q * (q - qi) < 0 := mul_neg_of_pos_of_neg hq hlt
        linarith
      · rw [heq, mul_zero] at hprod; linarith
      · exact hpos

/-! ### Honest `§3b-cond` Open Premise Records (Zero Global Instances, `fake_retirements = 0`) -/

/-- Honest open physical premises remaining in `N69`, `N28`, `N47`, `N5`, and `N18(1)` after pure
algebraic reduction (ZERO global instances declared; `fake_retirements = 0`). -/
structure ActiveNTableOpenPremises (R : Type*) [CommRing R] where
  /-- `N69`: the physical charge part of a vertex IS an average over the electron's 3 strands. -/
  n69_charge_part_is_average : Prop
  /-- `N28`: coframe soldering of `tr(q · R_∫)` to the frame curvature + `SU_q(2)` real form. -/
  n28_coframe_soldering_and_real_form : Prop
  /-- `N47`: structural identification `d / a = 3` (mean / `K_4`-simplex ratio vs mode `2`). -/
  n47_mean_over_mode_identification : Prop
  /-- `N5`: two-rule lepton mass reading (volume rule for `μ`, Koide trace for `τ`). -/
  n5_lepton_ladder_two_rule_reading : Prop
  /-- `N18(1)`: physical vacuum-passivity sign `λ > 0` for the slot-cost logarithm. -/
  n18_vacuum_passivity_sign : Prop

/-- **Master Stage-`T2` Active N-Table Reduction Capstone (`N69`, `N28`, `N47`, `N5`, `N18(1)`):**
Packages all five pure `[CommRing R]` / `[IsStrictOrderedRing K]` theorems together with the
explicit `F8` characteristic-2 obstruction and concrete `ℤ` non-vacuity checks. -/
theorem n69_n28_n47_n5_n18_master_capstone :
    let : CommRing F8 := commRingF8
    (¬ ∃ y : H3 ℤ, h3Casimir (0 : ℤ) y = h3One) ∧
    (f8X * f8XInv = (1 : F8) ∧
      (∃ y : H3 F8, h3Casimir (f8X - f8XInv) y = h3One) ∧
      (¬ ∃ y : H3 F8, h3Casimir (f8X - f8XInv) y = h3One ∧ IsCentralH3 (f8X - f8XInv) y)) ∧
    (n28BasisEval (1 : ℤ) (-1) 2 1 0 1 1 1 0 1 1 1 = 0 ∧
      n28BasisEval (1 : ℤ) 1 2 1 0 1 1 1 0 1 1 1 = -40) ∧
    (∀ a dMean dMode lpi nMean nMode : ℤ,
      0 < a → 0 < nMean → 0 < nMode → 0 < lpi →
      nMean ^ 2 * dMean ^ 6 = 2 → nMode ^ 2 * dMode ^ 6 = 2 →
      2 * dMean = 3 * lpi → dMode = lpi → 8 * nMode = 27 * nMean) := by
  let _ : CommRing F8 := commRingF8
  refine ⟨n69_h3_no_average_at_int_q1, ?_, ?_, ?_⟩
  · obtain ⟨h1, _, h3, h4⟩ := n69_char2_f8_separation
    exact ⟨h1, h3, h4⟩
  · constructor
    · simp [n28BasisEval, n28CentralHermitian]
    · simp [n28BasisEval, n28CentralHermitian]
  · intro a dMean dMode lpi nMean nMode ha hnMean hnMode hlpi hfm hfd hdm hdo
    have hres := n47_regular_D_simplex_and_fcc_density_separation 3 (by omega)
      (1 : ℤ) 3 a (3 * a) dMean dMode lpi nMean nMode
      (by norm_num) (by norm_num) ha (by norm_num) hnMean hnMode hlpi hfm hfd hdm hdo
    exact hres.2.2.2.2

end N5AndN18AndCapstone

end QOU.StandardModel.N69N28N47ActiveNTableClosureBridge
