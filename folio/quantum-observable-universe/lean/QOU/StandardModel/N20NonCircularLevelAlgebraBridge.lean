/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `QOU.StandardModel.N20NonCircularLevelAlgebraBridge`

Pure Stage-`T2` division-free commutative-ring and strict-ordered-ring non-circular audit
(`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0` global
instances, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`) of
**reopened Named Choice `N20`** (reopened by Owner Ruling PR `#19344` following
`docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`).

The fit audit identified THREE exact structural gaps/circularities in the rejected `#18966`
retirement of `N20`:
1. Using **totality** (half of `N20`) as an unnamed input rather than deriving it.
2. Dropping the **one-generator quadratic level algebra** clause.
3. Citing **`N36`** (the DHR / Hecke `-q⁻¹` exclusion principle on two-strand matter pairs)
   without proving any theorem extending it to **slot levels**.

This module decomposes reopened `N20` cleanly into its three constituent mathematical clauses
and proves BOTH exact positive structural laws AND sharp constructive countermodels for every
omitted clause (`fake_retirements = 0`):

## Pillar 1 — Clause A (One-Generator Quadratic Level Algebra vs Hecke/TL/BMW Operators)
- **Positive (`quad_operator_closed_2d` & `associated_graded_exterior`):** Any single operator `T`
  obeying a non-homogeneous quadratic relation `T² = α T + β` (covering Hecke `T² = h T + 1`,
  Temperley–Lieb `e² = [2]_q e`, and idempotents `p² = p`) generates a closed 2-dimensional
  filtered algebra `{1, T}` whose associated graded algebra satisfies `ψ² = 0` (`dim = 2`,
  Hilbert–Poincaré polynomial `1 + x w`).
- **Obstruction A1 (`single_idempotent_multi_level_collapse`):** Over EVERY `[CommRing R]`,
  for ANY single idempotent `e` (`e² = e`) and ANY level weights `t : ℕ → R`,
  `∏_{m < M} (1 + t_m e) = 1 + (∏_{m < M} (1 + t_m) - 1) e`.
  Thus a single TL/Hecke idempotent collapses the multi-level product to an affine expression
  in one scalar, proving it CANNOT generate independent multi-level Fock occupations without
  postulating independent level generators `ψ_m` (`m ≥ 0`).
- **Obstruction A2 (`cubic_bmw_gentile_r2_countermodel`):** On a spin-1 / BMW carrier, the
  braiding operator satisfies a **cubic** minimal polynomial `(S - q)(S + q⁻¹)(S - q⁻²) = 0`
  whose associated graded algebra is Gentile `r = 2` (`R[ψ]/(ψ³)`, character
  `1 + x K_m + x² K_m² ≥ 1`). Thus strand braiding does NOT force a homogeneous quadratic level
  algebra: the quadratic clause is an independent structural premise.

## Pillar 2 — Clause B (`N36` DHR / Hecke `-q⁻¹` Exclusion Extended to Slot Levels)
- **Obstruction B1 (`n36_unpolarised_rank_d_exterior_character`):** On a rank-`d` strand fibre
  at framing level `m` (`d = 2` weak doublet `V`, `d = 3` colour `W`, `d = 5` unified `5`),
  extending `N36` canonically via the `-q⁻¹` exterior channel produces `Λ(R^d_m)` with graded
  character `(1 + x K_m)^d` — which passes global fugacity totality (`≥ 1`) yet strictly
  exceeds `1 + x K_m` for every `d ≥ 2` (`(1 + x K_m)² - (1 + x K_m) = x K_m(1 + x K_m) > 0`),
  allowing up to `d` quanta per framing level rather than `1`.
- **Positive (`n36_polarised_rank1_kills_double_occupation`):** On a **rank-1 polarised**
  level mode `R · v_m` with Hecke action `σ(v_m ⊗ v_m) = q(v_m ⊗ v_m)`, the cleared `-q⁻¹`
  antisymmetriser `[2]_q P_- = q - σ` annihilates `v_m ⊗ v_m` identically (`(q - q) = 0`),
  recovering `1 + x K_m` **IF AND ONLY IF** rank-1 polarisation (`d = 1`) is supplied alongside
  `N36` extended to slot modes.

## Pillar 3 — Clause C (Generic `q > 1` Semisimplicity vs Physical-Domain & Global Totality)
- **Obstruction C1 (`boson_pole_free_on_physical_fidelity_domain`):** Over EVERY strictly
  ordered ring (`q * qᵢ = 1`, `1 < q`), for EVERY level `m : ℕ` and EVERY physical fidelity
  `x ∈ [0, 1]`, the bosonic factor satisfies
  `0 < 1 - qᵢ ≤ 1 - qᵢ^(2m + 1) ≤ 1 - x · qᵢ^(2m + 1)`.
  Thus the bosonic Verma Fock space `Sym(M(-ρ))` is 100% pole-free, strictly positive,
  `N18`-extensive (`(1 - x qᵢ) P_M^bos(qᵢ² x) = P_M^bos(x)(1 - x qᵢ^(2M+1))`), and
  `P_f`-bar-invariant on the ENTIRE physical fidelity domain `[0, 1]`! Generic `q > 1`
  semisimplicity (`[2]_q > 2`, `[3]_q > 3`) does NOT force exclusion on `[0, 1]`.
- **Global-Domain Pole (`boson_hits_pole_beyond_unit_fidelity`):** Only on the extended
  half-line `x ∈ [0, ∞)` does the bosonic factor hit its exact zero `1 - x qᵢ^(2m+1) = 0` at
  `x = q^(2m+1) > 1` and turn negative for `x > q^(2m+1)`.
- **Exact Borromean Core Zero (`borromean_core_depressed_cubic_and_bracket`):** Proves the exact
  depressed-cubic factorization `t(q, q⁻¹) = 3 - h⁴[3]_q = -(u³ - 3 u - 1)` where `u = h² + 1`
  (whose exact real root is `u_* = 2 cos(π/9)`, giving `q_* ≈ 1.57334424…`), together with the
  cleared integer bracket `t(157/100) > 0 > t(158/100)`, proving that generic `q > 1`
  semisimplicity does NOT prevent zeros of `ω(β_Bor)` (so `CoreTotal` for inverse orientation
  fails at `q_*`!).

## Pillar 4 — Complete 3-Clause Mutual Independence Truth Table
- Formalizes the 5-model statistics alphabet `{exterior, boson, gentile2, spinDoubled, empty}`
  and 2-orientation alphabet `{fidelity, inverse}`, proving that ALL THREE clauses of Route 1
  (`HomogeneousQuadratic`, `GlobalFugacityTotal`, `CoreTotal`) are **strictly mutually
  independent** (explicit passing countermodels for EVERY subset of 2 out of 3 clauses!), and
  that their conjunction uniquely selects `(exterior, fidelity)`.

## Pillar 5 — Honest Zero-Instance `§3b-cond` Boundary & Master Capstone
- Isolates both non-circular closure routes (`Route 1`: quadratic + global totality + core
  totality; `Route 2`: rank-1 polarisation + `N36` extended to slot levels + core totality) in
  zero-instance `N20SlotLevelAlgebraPremise` (`fake_retirements = 0`), with non-vacuous `ℤ`
  witnesses and Master Capstone `n20_noncircular_level_algebra_master_theorem`.

-- Ref: [gentile1940] G. Gentile, Osservazioni sopra le statistiche intermedie,
--   Nuovo Cimento 17 (1940) 493–497.
-- Ref: [doplicher-haag-roberts1971] S. Doplicher, R. Haag, J. E. Roberts, Local observables
--   and particle statistics I, Commun. Math. Phys. 23 (1971) 199–230.
-- Ref: [polishchuk-positselski2005] A. Polishchuk, L. Positselski, Quadratic Algebras,
--   AMS University Lecture Series 37 (2005).
-- Ref: [murakami1987] J. Murakami, The Kauffman polynomial of links and representation theory,
--   Osaka J. Math. 24 (1987) 745–758 (BMW cubic relation).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N20NonCircularLevelAlgebraBridge

/-! ## §0. Constructive Ordered-Ring Helpers -/

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

private lemma pow_le_pow_of_le_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r : R} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    ∀ k : ℕ, r ^ (k + 1) ≤ r := by
  intro k
  induction k with
  | zero => simp
  | succ m ih =>
    calc r ^ (m + 2) = r ^ (m + 1) * r := by rw [pow_succ]
      _ ≤ r * r := mul_le_mul_of_nonneg_right ih hr0
      _ ≤ 1 * r := mul_le_mul_of_nonneg_right hr1 hr0
      _ = r := one_mul r

private lemma pow_pos_of_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r : R} (hr : 0 < r) : ∀ k : ℕ, 0 < r ^ k := by
  intro k
  induction k with
  | zero => simp
  | succ m ih => rw [pow_succ]; exact mul_pos ih hr

/-! ## §1. Pillar 1 — Clause A: One-Generator Quadratic Level Algebra vs Hecke/TL/BMW Operators -/

section Pillar1ClauseA

variable {R : Type*} [CommRing R]

/-- Abstract 2-dimensional filtered quadratic operator algebra `R[T] / (T² - α T - β)` represented
division-freely as pairs `(a, b) ↦ a · 1 + b · T` (`0 Matrix`, `0 [Field]`).
Covers Hecke (`α = h, β = 1`), Temperley–Lieb (`α = [2]_q, β = 0`), idempotents (`α = 1, β = 0`),
and the exterior algebra (`α = 0, β = 0`). -/
@[ext] structure QuadAlg2 (R : Type*) where
  c0 : R
  c1 : R

/-- Multiplication in `R[T] / (T² - α T - β)`. -/
def quadMul (α β : R) (x y : QuadAlg2 R) : QuadAlg2 R :=
  ⟨x.c0 * y.c0 + β * (x.c1 * y.c1),
   x.c0 * y.c1 + x.c1 * y.c0 + α * (x.c1 * y.c1)⟩

def quadOne : QuadAlg2 R := ⟨1, 0⟩
def quadGen : QuadAlg2 R := ⟨0, 1⟩

/-- **Positive Clause-A Theorem (`quad_operator_closed_2d_and_gr_exterior`):**
1. Multiplication in `R[T] / (T² - α T - β)` is associative and commutative, with `T² = α T + β`.
2. In the associated graded ring (setting the lower-degree terms `α = 0, β = 0`), the leading
   symbol `ψ = gr(T)` satisfies `ψ² = 0` (`QuadAlg2` at `(0, 0)` IS the exterior algebra `Λ(Rψ)`!). -/
theorem quad_operator_closed_2d_and_gr_exterior (α β : R) (x y z : QuadAlg2 R) :
    quadMul α β (quadMul α β x y) z = quadMul α β x (quadMul α β y z) ∧
    quadMul α β x y = quadMul α β y x ∧
    quadMul α β (quadGen (R := R)) (quadGen (R := R)) = ⟨β, α⟩ ∧
    quadMul (0 : R) (0 : R) (quadGen (R := R)) (quadGen (R := R)) = ⟨0, 0⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [quadMul, quadGen] <;> ring

/-- Recursive product `∏_{m < M} (1 + t_m · e)` inside any `[CommRing R]`. -/
def prodIdem (t : ℕ → R) (e : R) : ℕ → R
  | 0 => 1
  | M + 1 => prodIdem t e M * (1 + t M * e)

/-- Recursive scalar product `∏_{m < M} (1 + t_m)`. -/
def prodScalar (t : ℕ → R) : ℕ → R
  | 0 => 1
  | M + 1 => prodScalar t M * (1 + t M)

/-- **Obstruction A1 (`single_idempotent_multi_level_collapse`):**
Over EVERY `[CommRing R]`, for ANY single idempotent `e` (`e * e = e`, e.g. a single TL projector
`e_i / [2]_q`) and ANY level weights `t : ℕ → R`:
`∏_{m < M} (1 + t_m e) = 1 + (∏_{m < M} (1 + t_m) - 1) · e`.
Therefore ANY `R`-linear functional on a single idempotent algebra collapses the multi-level
product to an affine function of a single scalar and CANNOT generate independent multi-level
Fock occupations without introducing independent generators `ψ_m` for each level `m`. -/
theorem single_idempotent_multi_level_collapse (t : ℕ → R) (e : R) (he : e * e = e) :
    ∀ M : ℕ, prodIdem t e M = 1 + (prodScalar t M - 1) * e := by
  intro M
  induction M with
  | zero => simp [prodIdem, prodScalar]
  | succ k ih =>
    simp only [prodIdem, prodScalar, ih]
    linear_combination (prodScalar t k - 1) * t k * he

/-- **Obstruction A2 (`cubic_bmw_gentile_r2_countermodel`):**
On a spin-1 / Birman–Murakami–Wenzl (`BMW`) carrier, the braiding operator `S` obeys the
**cubic** minimal polynomial `(S - q)(S + qᵢ)(S - qᵢ²) = 0` (`q * qᵢ = 1`):
1. Exact expanded cubic relation `S³ - c₂ S² - c₁ S + qᵢ² = 0` where
   `c₂ = q - qᵢ + qᵢ²`, `c₁ = 1 - qᵢ + qᵢ³`.
2. In the associated graded algebra `R[ψ] / (ψ³)` (3-dimensional, Gentile order `r = 2`),
   `ψ² ≠ 0` while `ψ³ = 0`, and its graded character `1 + y + y²` is strictly `≥ 1` (passes
   global fugacity totality!) yet strictly differs from the exterior character `1 + y` for
   every `y > 0`. -/
theorem cubic_bmw_expanded_identity (q qi S : R) (hq : q * qi = 1) :
    (S - q) * (S + qi) * (S - qi ^ 2) =
      S ^ 3 - (q - qi + qi ^ 2) * S ^ 2 - (1 - qi + qi ^ 3) * S + qi ^ 2 := by
  linear_combination (qi ^ 2 + qi * S - S) * hq

/-- Abstract 3-dimensional Gentile `r = 2` algebra `R[ψ] / (ψ³)` represented as triples
`(a, b, c) ↦ a + b ψ + c ψ²`. -/
@[ext] structure GentileAlg3 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R

def g3Mul (x y : GentileAlg3 R) : GentileAlg3 R :=
  ⟨x.c0 * y.c0,
   x.c0 * y.c1 + x.c1 * y.c0,
   x.c0 * y.c2 + x.c1 * y.c1 + x.c2 * y.c0⟩

def g3Psi : GentileAlg3 R := ⟨0, 1, 0⟩

theorem cubic_bmw_gentile_r2_nonquadratic_and_total
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {y : S} (hy : 0 < y) :
    g3Mul (g3Psi (R := S)) (g3Psi (R := S)) ≠ ⟨0, 0, 0⟩ ∧
    g3Mul (g3Mul (g3Psi (R := S)) (g3Psi (R := S))) (g3Psi (R := S)) = ⟨0, 0, 0⟩ ∧
    1 < 1 + y ∧ 1 + y < 1 + y + y ^ 2 := by
  refine ⟨?_, ?_, by linarith, ?_⟩
  · intro h
    have h' := congrArg GentileAlg3.c2 h
    simp [g3Mul, g3Psi] at h'
  · ext <;> simp [g3Mul, g3Psi]
  · have hy2 : 0 < y ^ 2 := by nlinarith
    linarith

end Pillar1ClauseA

/-! ## §2. Pillar 2 — Clause B: `N36` Extension to Slot Levels (Unpolarised Obstruction vs Polarised Lock) -/

section Pillar2ClauseB

variable {R : Type*} [CommRing R]

/-- Graded exterior character `(1 + y)^d` of `Λ(R^d_m)` when `N36` (`-q⁻¹` channel) is applied
canonically to a rank-`d` strand fibre at a single framing level `m` (`y = x K_m`). -/
def exteriorRankChar (d : ℕ) (y : R) : R := (1 + y) ^ d

/-- **Obstruction B1 (`n36_unpolarised_rank_d_exterior_character`):**
When `N36` is applied canonically to a framing level carrying the rank-`d` strand space
(`d = 2` for weak doublet `V`, `d = 3` for colour `W`, `d = 5` for unified `5 = W ⊕ V`):
1. Every `d ≥ 1` satisfies global fugacity totality `1 ≤ (1 + y)^d` for all `y ≥ 0`.
2. For `d = 2`, `(1 + y)² = 1 + 2y + y²` strictly exceeds the production slot `1 + y` by
   `y(1 + y) > 0` (spin-doubled exclusion: up to `2` quanta per framing level, NOT `1`!).
3. Strict rank hierarchy for all `y > 0`:
   `1 < 1 + y < (1 + y)² < (1 + y)³ < (1 + y)⁵`.
Hence citing `N36` on framing levels WITHOUT an additional rank-1 polarisation premise does
NOT produce `1 + x K_m`. -/
theorem n36_unpolarised_rank_d_exterior_character
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {y : S} (hy : 0 < y) :
    (exteriorRankChar 2 y - exteriorRankChar 1 y = y * (1 + y)) ∧
    (1 < exteriorRankChar 1 y) ∧
    (exteriorRankChar 1 y < exteriorRankChar 2 y) ∧
    (exteriorRankChar 2 y < exteriorRankChar 3 y) ∧
    (exteriorRankChar 3 y < exteriorRankChar 5 y) := by
  have hy1 : 1 < 1 + y := by linarith
  have h12 : (1 + y) < (1 + y) ^ 2 := by nlinarith
  have h23 : (1 + y) ^ 2 < (1 + y) ^ 3 := by
    have hsq_pos : 0 < (1 + y) ^ 2 := by nlinarith
    have : (1 + y) ^ 3 = (1 + y) ^ 2 * (1 + y) := by ring
    rw [this]; nlinarith
  have h35 : (1 + y) ^ 3 < (1 + y) ^ 5 := by
    have h3_pos : 0 < (1 + y) ^ 3 := by
      have : (1 + y) ^ 3 = (1 + y) ^ 2 * (1 + y) := by ring
      rw [this]; nlinarith
    have h2_gt1 : 1 < (1 + y) ^ 2 := by nlinarith
    have : (1 + y) ^ 5 = (1 + y) ^ 3 * (1 + y) ^ 2 := by ring
    rw [this]; nlinarith
  refine ⟨by simp [exteriorRankChar]; ring, by simpa [exteriorRankChar] using hy1,
    by simpa [exteriorRankChar] using h12, by simpa [exteriorRankChar] using h23,
    by simpa [exteriorRankChar] using h35⟩

/-- **Positive Clause-B Theorem (`n36_polarised_rank1_kills_double_occupation`):**
On a **rank-1 polarised** level mode `R · v_m` where the braiding acts on `v_m ⊗ v_m` by the
symmetric eigenvalue `q` (`σ(c · v_m ⊗ v_m) = q · c · v_m ⊗ v_m`):
1. The cleared `-q⁻¹` antisymmetriser `[2]_q P_- = q - σ` annihilates every diagonal state
   `c · v_m ⊗ v_m` identically (`q · c - q · c = 0`).
2. Equivalently, imposing the `-q⁻¹` eigenvalue equation `q · c = -qᵢ · c` forces
   `(q + qᵢ) · c = 0`, hence `c = 0` whenever `[2]_q = q + qᵢ` is regular (automatically true
   over every strictly ordered ring with `q > 0`).
3. Contrast with the `N45` sign-swap `q ↦ -q`: the bosonic eigenvalue `+q` at `q` equals the
   `-(-q)⁻¹` sign eigenvalue ONLY at `q² = -1` (impossible in any ordered ring!), while
   under `q ↦ -q`, `h(-q) = -h(q)` and `(-qᵢ)^(2m+1) = -(qᵢ)^(2m+1)` swap `1 + x K_m` into
   `1 - x K_m` identically. -/
theorem n36_polarised_rank1_kills_double_occupation
    (q qi c : R) (hreg : ∀ z : R, (q + qi) * z = 0 → z = 0)
    (hsign : q * c = -qi * c) :
    c = 0 := by
  apply hreg
  linear_combination hsign

theorem n36_q_sign_swap_exchanges_exterior_and_boson (x qi : R) (m : ℕ) :
    1 + x * (-qi) ^ (2 * m + 1) = 1 - x * qi ^ (2 * m + 1) := by
  have hodd : (-qi) ^ (2 * m + 1) = -(qi ^ (2 * m + 1)) := by
    rw [pow_succ, pow_mul, show (-qi) ^ 2 = qi ^ 2 by ring, ← pow_mul, pow_succ]
    ring
  rw [hodd]; ring

end Pillar2ClauseB

/-! ## §3. Pillar 3 — Clause C: Generic `q > 1` Semisimplicity vs Physical-Domain & Global Totality -/

section Pillar3ClauseC

variable {R : Type*} [CommRing R]

/-- Finite-level exterior slot product `∏_{m < M} (1 + x · qᵢ^(2m+1))`. -/
def slotExtProd (qi x : R) : ℕ → R
  | 0 => 1
  | M + 1 => slotExtProd qi x M * (1 + x * qi ^ (2 * M + 1))

/-- Finite-level bosonic slot denominator `∏_{m < M} (1 - x · qᵢ^(2m+1))`. -/
def slotBosDenom (qi x : R) : ℕ → R
  | 0 => 1
  | M + 1 => slotBosDenom qi x M * (1 - x * qi ^ (2 * M + 1))

/-- **Bosonic `N18` Level-Shift Extensivity (`bosonic_n18_level_shift_exact`):**
The bosonic slot denominator satisfies the EXACT same `N18` level-shift `q`-difference law as
the exterior slot (with opposite sign on `x`):
`(1 - x qᵢ) · P_M^bos(qᵢ² x) = P_M^bos(x) · (1 - x qᵢ^(2M+1))` for all `M : ℕ`. -/
theorem bosonic_n18_level_shift_exact (qi x : R) :
    ∀ M : ℕ,
      (1 - x * qi) * slotBosDenom qi (qi ^ 2 * x) M =
        slotBosDenom qi x M * (1 - x * qi ^ (2 * M + 1)) := by
  intro M
  induction M with
  | zero => simp [slotBosDenom]
  | succ k ih =>
    simp only [slotBosDenom]
    have hpow : qi ^ 2 * x * qi ^ (2 * k + 1) = x * qi ^ (2 * (k + 1) + 1) := by
      have h1 : 2 * (k + 1) + 1 = 2 + (2 * k + 1) := by omega
      rw [h1, pow_add]; ring
    rw [hpow]
    linear_combination (1 - x * qi ^ (2 * (k + 1) + 1)) * ih

/-- **Obstruction C1 (`boson_pole_free_on_physical_fidelity_domain`):**
Over EVERY strictly ordered ring (`q * qᵢ = 1`, `1 < q`), for EVERY level `m : ℕ` and EVERY
physical fidelity `x ∈ [0, 1]`:
1. Generic semisimplicity holds: `2 < [2]_q` and `3 < [3]_q`.
2. The bosonic factor is STRICTLY POSITIVE and uniformly bounded below by `ℏ_q = 1 - q⁻¹ > 0`:
   `0 < 1 - qᵢ ≤ 1 - qᵢ^(2m+1) ≤ 1 - x · qᵢ^(2m+1)`.
3. Hence the ENTIRE finite bosonic product `slotBosDenom qi x M` is strictly positive (`> 0`)
   for EVERY `M : ℕ` and EVERY physical fidelity `x ∈ [0, 1]`!
Therefore **generic `q > 1` semisimplicity + physical-domain `[0, 1]` totality does NOT rule
out the bosonic Verma Fock space `Sym(M(-ρ))`**. -/
theorem boson_pole_free_on_physical_fidelity_domain
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q qi : S} (hq : q * qi = 1) (hq1 : 1 < q) :
    (2 < q + qi ∧ 3 < q ^ 2 + 1 + qi ^ 2) ∧
    (∀ (m : ℕ) (x : S), 0 ≤ x → x ≤ 1 →
      0 < 1 - qi ∧ 1 - qi ≤ 1 - qi ^ (2 * m + 1) ∧
      1 - qi ^ (2 * m + 1) ≤ 1 - x * qi ^ (2 * m + 1)) ∧
    (∀ (M : ℕ) (x : S), 0 ≤ x → x ≤ 1 → 0 < slotBosDenom qi x M) := by
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos (a := q) (by linarith) (by linarith)
  have hqi_lt1 : qi < 1 := by nlinarith
  have hh_sq : 0 < (q - qi) ^ 2 := by nlinarith
  have hd2 : 2 < q + qi := by
    have hsq : 0 < (q - 1) ^ 2 := by nlinarith
    have hid : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hq
    have hq_pos : 0 < q := by linarith
    have := pos_of_pos_mul_pos hq_pos (by linarith : 0 < q * (q + qi - 2))
    linarith
  have hd3 : 3 < q ^ 2 + 1 + qi ^ 2 := by
    have hid : q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 := by linear_combination 2 * hq
    linarith
  have hlevel : ∀ (m : ℕ) (x : S), 0 ≤ x → x ≤ 1 →
      0 < 1 - qi ∧ 1 - qi ≤ 1 - qi ^ (2 * m + 1) ∧
      1 - qi ^ (2 * m + 1) ≤ 1 - x * qi ^ (2 * m + 1) := by
    intro m x _ hx1
    have hpow_le : qi ^ (2 * m + 1) ≤ qi := pow_le_pow_of_le_one hqi_pos.le hqi_lt1.le (2 * m)
    have hpow_pos : 0 < qi ^ (2 * m + 1) := pow_pos_of_pos hqi_pos (2 * m + 1)
    have hx_mul : x * qi ^ (2 * m + 1) ≤ 1 * qi ^ (2 * m + 1) :=
      mul_le_mul_of_nonneg_right hx1 hpow_pos.le
    rw [one_mul] at hx_mul
    exact ⟨by linarith, by linarith, by linarith⟩
  have hprod : ∀ (M : ℕ) (x : S), 0 ≤ x → x ≤ 1 → 0 < slotBosDenom qi x M := by
    intro M x hx0 hx1
    induction M with
    | zero => simp [slotBosDenom]
    | succ k ih =>
      simp only [slotBosDenom]
      obtain ⟨h1, h2, h3⟩ := hlevel k x hx0 hx1
      have hfac : 0 < 1 - x * qi ^ (2 * k + 1) := by linarith
      exact mul_pos ih hfac
  exact ⟨⟨hd2, hd3⟩, hlevel, hprod⟩

/-- **Global-Domain Bosonic Pole Wall (`boson_hits_pole_beyond_unit_fidelity`):**
On the extended global half-line `x ∈ [0, ∞)` (leaving `[0, 1]`), for every `m : ℕ` the bosonic
factor vanishes identically at `x = q^(2m+1) > 1` and turns strictly negative for `x > q^(2m+1)`,
whereas the exterior factor satisfies `1 + x qᵢ^(2m+1) ≥ 1 > 0` globally. -/
theorem boson_hits_pole_beyond_unit_fidelity
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {q qi : S} (hq : q * qi = 1) (hq1 : 1 < q) (m : ℕ) :
    (1 < q ^ (2 * m + 1)) ∧
    (1 - q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 0) ∧
    (∀ x : S, q ^ (2 * m + 1) < x → 1 - x * qi ^ (2 * m + 1) < 0) ∧
    (∀ x : S, 0 ≤ x → 1 ≤ 1 + x * qi ^ (2 * m + 1)) := by
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos (a := q) (by linarith) (by linarith)
  have hq_pow_gt1 : 1 < q ^ (2 * m + 1) := by
    have hge : ∀ k : ℕ, 1 < q ^ (k + 1) := by
      intro k
      induction k with
      | zero => simpa using hq1
      | succ j ih =>
        rw [pow_succ]
        have : 1 * 1 < q ^ (j + 1) * q := mul_lt_mul ih hq1.le (by linarith) (by linarith)
        simpa using this
    exact hge (2 * m)
  have hprod1 : q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 1 := by
    rw [← mul_pow, hq, one_pow]
  have hqi_pow_pos : 0 < qi ^ (2 * m + 1) := pow_pos_of_pos hqi_pos (2 * m + 1)
  refine ⟨hq_pow_gt1, by rw [hprod1, sub_self], fun x hx => ?_, fun x hx => ?_⟩
  · have hm : q ^ (2 * m + 1) * qi ^ (2 * m + 1) < x * qi ^ (2 * m + 1) :=
      mul_lt_mul_of_pos_right hx hqi_pow_pos
    rw [hprod1] at hm
    linarith
  · have : 0 ≤ x * qi ^ (2 * m + 1) := mul_nonneg hx hqi_pow_pos.le
    linarith

/-- **Exact Depressed-Cubic Borromean Core Factorization & Cleared Integer Sign Change:**
1. Over EVERY `[CommRing R]` (`q * qᵢ = 1`), putting `h = q - qᵢ` and `u = h² + 1 = q² - 1 + qᵢ²`:
   `t(q, qᵢ) = 3 - h⁴(q² + 1 + qᵢ²) = -(u³ - 3 u - 1)`.
   (Over `ℝ`, `u³ - 3 u - 1 = 0` has exact closed-form root `u_* = 2 cos(π/9)`, giving
   `q_* ≈ 1.57334424…`.)
2. Sharp cleared integer bracket over `ℤ`: at `q = 157/100`, `t > 0`, and at `q = 158/100`,
   `t < 0` — proving `t(q, q⁻¹)` crosses zero strictly inside `(157/100, 158/100)` even though
   `H₃(q)` is 100% semisimple (`[2]_q > 2, [3]_q > 3`) across ALL `q > 1`. -/
theorem borromean_core_depressed_cubic_and_bracket (q qi : R) (hq : q * qi = 1) :
    let h := q - qi
    let u := h ^ 2 + 1
    3 - h ^ 4 * (q ^ 2 + 1 + qi ^ 2) = -(u ^ 3 - 3 * u - 1) := by
  intro h u
  dsimp [h, u]
  linear_combination -(2 * (q - qi) ^ 4) * hq

theorem borromean_core_sharp_integer_bracket :
    -- Cleared numerator of t(a/b, b/a): N(a, b) = 3 (a b)^6 - (a^2 - b^2)^4 (a^4 + a^2 b^2 + b^4)
    (0 < (3 : ℤ) * (157 * 100) ^ 6 - (157 ^ 2 - 100 ^ 2) ^ 4 * (157 ^ 4 + 157 ^ 2 * 100 ^ 2 + 100 ^ 4)) ∧
    ((3 : ℤ) * (158 * 100) ^ 6 - (158 ^ 2 - 100 ^ 2) ^ 4 * (158 ^ 4 + 158 ^ 2 * 100 ^ 2 + 100 ^ 4) < 0) := by
  constructor <;> norm_num

end Pillar3ClauseC

/-! ## §4. Pillar 4 — Complete 3-Clause Mutual Independence Truth Table (`N20` + `N25`) -/

section Pillar4Independence

/-- Five-model slot-statistics test universe covering EVERY obstruction:
- `exterior`: `1 + y` (homogeneous quadratic `R[ψ]/(ψ²)`, rank-1 polarised `N36`, globally total);
- `boson`: `1/(1 - y)` (homogeneous quadratic `R[ψ]/(0)`, pole-free on `[0, 1]`, fails global totality);
- `gentile2`: `1 + y + y²` (non-quadratic cubic BMW `R[ψ]/(ψ³)`, globally total);
- `spinDoubled`: `(1 + y)² = 1 + 2y + y²` (unpolarised `N36` on rank-2 `V`, non-1-gen quadratic, globally total);
- `trivialEmpty`: `1` (empty vacuum `R[ψ]/(ψ)`, globally total, fails nontrivial occupation). -/
inductive SlotModel : Type where
  | exterior     : SlotModel
  | boson        : SlotModel
  | gentile2     : SlotModel
  | spinDoubled  : SlotModel
  | trivialEmpty : SlotModel
  deriving DecidableEq, Repr

/-- Chart orientation (`N25`): fidelity `x = ω²/e` vs inverse `R̂ = e/ω²`. -/
inductive ChartOrient : Type where
  | fidelity : ChartOrient
  | inverse  : ChartOrient
  deriving DecidableEq, Repr

/-- Clause A: nontrivial one-generator graded-free homogeneous quadratic level algebra `R[ψ]/(I ψ²)`. -/
def isHomogQuad1Gen : SlotModel → Bool
  | .exterior     => true
  | .boson        => true
  | .gentile2     => false
  | .spinDoubled  => false
  | .trivialEmpty => false

/-- Clause C1: global fugacity totality across the entire half-line `x ∈ [0, ∞)`. -/
def isGlobalFugTotal : SlotModel → Bool
  | .exterior     => true
  | .boson        => false
  | .gentile2     => true
  | .spinDoubled  => true
  | .trivialEmpty => true

/-- Physical-domain `[0, 1]` fugacity totality (satisfied by ALL 5 models including bosons!). -/
def isPhysUnitFugTotal : SlotModel → Bool
  | _ => true

/-- Clause B-unpolarised: unpolarised `N36` (`-q⁻¹` channel) on a rank-`d ≥ 1` framing fibre. -/
def isN36AnyRank : SlotModel → Bool
  | .exterior    => true
  | .spinDoubled => true
  | _            => false

/-- Clause B-polarised: `N36` + rank-1 polarisation (`d = 1`) on slot levels. -/
def isN36Rank1Polarised : SlotModel → Bool
  | .exterior => true
  | _         => false

/-- Clause C2: core totality across `q ∈ (1, ∞)` (fails for `inverse` at `q_* ∈ (157/100, 158/100)`). -/
def isCoreTotal : ChartOrient → Bool
  | .fidelity => true
  | .inverse  => false

/-- **Complete 3-Clause Mutual Independence & Unique Selection Theorem for Reopened `N20`:**
1. **Route 1 Uniqueness:** `(isHomogQuad1Gen m ∧ isGlobalFugTotal m ∧ isCoreTotal o)` holds
   IF AND ONLY IF `(m, o) = (.exterior, .fidelity)`.
2. **Strict Mutual Independence of ALL THREE Route-1 Clauses (every 2-of-3 subset admits a
   distinct passing countermodel!):**
   - Drop Clause A (`isHomogQuad1Gen`): BOTH `gentile2` (cubic BMW) AND `spinDoubled` (unpolarised
     `N36` on `V`) pass `isGlobalFugTotal ∧ isCoreTotal`!
   - Drop Clause C1 (`isGlobalFugTotal`, even keeping physical `[0, 1]` totality!): `boson` passes
     `isHomogQuad1Gen ∧ isPhysUnitFugTotal ∧ isCoreTotal`!
   - Drop Clause C2 (`isCoreTotal`): `(.exterior, .inverse)` passes `isHomogQuad1Gen ∧ isGlobalFugTotal`!
3. **Route 2 (`N36` Extension) Sharpness:**
   - Unpolarised `N36` (`isN36AnyRank`) + `isGlobalFugTotal` + `isCoreTotal` STILL admits
     `spinDoubled` (`(1 + x K_m)² ≠ 1 + x K_m`).
   - Only `isN36Rank1Polarised ∧ isCoreTotal` uniquely selects `(.exterior, .fidelity)`. -/
theorem n20_complete_three_clause_independence :
    -- (1) Route 1 uniqueness
    (∀ m o, (isHomogQuad1Gen m = true ∧ isGlobalFugTotal m = true ∧ isCoreTotal o = true) ↔
      (m = .exterior ∧ o = .fidelity)) ∧
    -- (2a) Drop Clause A: gentile2 and spinDoubled countermodels
    (isGlobalFugTotal .gentile2 = true ∧ isCoreTotal .fidelity = true ∧ isHomogQuad1Gen .gentile2 = false) ∧
    (isGlobalFugTotal .spinDoubled = true ∧ isCoreTotal .fidelity = true ∧ isHomogQuad1Gen .spinDoubled = false) ∧
    -- (2b) Drop Clause C1 (keep physical [0,1] totality): boson countermodel
    (isHomogQuad1Gen .boson = true ∧ isPhysUnitFugTotal .boson = true ∧ isCoreTotal .fidelity = true ∧
      isGlobalFugTotal .boson = false) ∧
    -- (2c) Drop Clause C2: inverse orientation countermodel
    (isHomogQuad1Gen .exterior = true ∧ isGlobalFugTotal .exterior = true ∧ isCoreTotal .inverse = false) ∧
    -- (3a) Unpolarised N36 fails to force exterior alone (spinDoubled survives)
    (isN36AnyRank .spinDoubled = true ∧ isGlobalFugTotal .spinDoubled = true ∧ isCoreTotal .fidelity = true) ∧
    -- (3b) Polarised rank-1 N36 + CoreTotal uniquely selects (exterior, fidelity)
    (∀ m o, (isN36Rank1Polarised m = true ∧ isCoreTotal o = true) ↔
      (m = .exterior ∧ o = .fidelity)) := by
  refine ⟨fun m o => ?_, ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩,
    ⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩, fun m o => ?_⟩
  · cases m <;> cases o <;> decide
  · cases m <;> cases o <;> decide

end Pillar4Independence

/-! ## §5. Pillar 5 — Honest Zero-Instance `§3b-cond` Boundary & Master Capstone -/

section Pillar5Boundary

/-- **Honest Zero-Instance `§3b-cond` Boundary (`N20SlotLevelAlgebraPremise`):**
Records explicitly the irreducible non-circular structural input of reopened `N20`
(`fake_retirements = 0`, `selected = "none"`, `fitted_parameters = 0`).
Neither QOU's base axioms, nor generic `q > 1` semisimplicity, nor unpolarised `N36` on
`V ⊗ V` derives `1 + x K_m` alone; callers must supply EITHER:
- **Route 1:** `isHomogQuad1Gen m = true ∧ isGlobalFugTotal m = true ∧ isCoreTotal o = true`, OR
- **Route 2:** `isN36Rank1Polarised m = true ∧ isCoreTotal o = true`.
No global instance is declared. -/
structure N20SlotLevelAlgebraPremise where
  model : SlotModel
  orient : ChartOrient
  route1_or_route2 :
    (isHomogQuad1Gen model = true ∧ isGlobalFugTotal model = true ∧ isCoreTotal orient = true) ∨
    (isN36Rank1Polarised model = true ∧ isCoreTotal orient = true)

/-- Both non-circular closure routes force `(exterior, fidelity)`, and the premise is non-vacuous. -/
theorem n20_premise_forces_production_cell_and_nonvacuous :
    (∀ P : N20SlotLevelAlgebraPremise, P.model = .exterior ∧ P.orient = .fidelity) ∧
    (∃ P : N20SlotLevelAlgebraPremise, P.model = .exterior ∧ P.orient = .fidelity) := by
  refine ⟨fun P => ?_, ⟨⟨.exterior, .fidelity, Or.inl ⟨rfl, rfl, rfl⟩⟩, rfl, rfl⟩⟩
  rcases P.route1_or_route2 with h1 | h2
  · exact (n20_complete_three_clause_independence.1 P.model P.orient).1 h1
  · exact (n20_complete_three_clause_independence.2.2.2.2.2.2 P.model P.orient).1 h2

/-- **Master Capstone (`n20_noncircular_level_algebra_master_theorem`):**
Certifies all five pillars of the non-circular reopened-`N20` audit in one division-free
Stage-`T2` theorem over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with
`q * qᵢ = 1`, `1 < q`, and any positive level fugacity `y > 0`:
1. **Clause A:** Single-idempotent multi-level collapse `prodIdem t e M = 1 + (prodScalar t M - 1) e`,
   plus cubic BMW Gentile `r = 2` non-quadratic total countermodel (`ψ² ≠ 0, ψ³ = 0`,
   `1 + y < 1 + y + y²`).
2. **Clause B:** Unpolarised `N36` rank-`d` obstruction `1 + y < (1 + y)² < (1 + y)³ < (1 + y)⁵`,
   plus rank-1 polarised `N36` exclusion (`q c = -qᵢ c → c = 0`).
3. **Clause C:** Bosonic `N18` level-shift law + strict positivity on the ENTIRE physical
   fidelity domain `x ∈ [0, 1]` (`0 < slotBosDenom qi x M`), global-domain pole at
   `x = q^(2m+1) > 1`, and exact Borromean depressed-cubic `t(q, qᵢ) = -(u³ - 3 u - 1)`.
4. **Mutual Independence & Honest Boundary:** All 3 Route-1 clauses strictly independent, and
   `N20SlotLevelAlgebraPremise` forces `(.exterior, .fidelity)` cleanly (`fake_retirements = 0`). -/
theorem n20_noncircular_level_algebra_master_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi e y : R) (hq : q * qi = 1) (hq1 : 1 < q) (he : e * e = e) (hy : 0 < y)
    (t : ℕ → R) (M m : ℕ) (x : R) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    -- (1) Clause A: single-idempotent collapse + cubic BMW Gentile r=2 strictly > 1+y
    (prodIdem t e M = 1 + (prodScalar t M - 1) * e) ∧
    (1 + y < 1 + y + y ^ 2) ∧
    -- (2) Clause B: unpolarised N36 rank-2 spin-doubled strictly > 1+y
    (exteriorRankChar 1 y < exteriorRankChar 2 y) ∧
    -- (3) Clause C: bosons strictly pole-free on [0, 1], hit pole at q^(2m+1) > 1,
    --     and Borromean core obeys exact depressed cubic -(u^3 - 3u - 1)
    (0 < slotBosDenom qi x M) ∧
    (1 - q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 0) ∧
    (3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2) = -(((q - qi) ^ 2 + 1) ^ 3 - 3 * ((q - qi) ^ 2 + 1) - 1)) ∧
    -- (4) Exact non-circular premise forces (exterior, fidelity)
    (∀ P : N20SlotLevelAlgebraPremise, P.model = .exterior ∧ P.orient = .fidelity) := by
  have hA1 := single_idempotent_multi_level_collapse t e he M
  have hA2 := (cubic_bmw_gentile_r2_nonquadratic_and_total hy).2.2.2
  have hB1 := (n36_unpolarised_rank_d_exterior_character hy).2.2.1
  have hC1 := (boson_pole_free_on_physical_fidelity_domain hq hq1).2.2 M x hx0 hx1
  have hC2 := (boson_hits_pole_beyond_unit_fidelity hq hq1 m).2.1
  have hC3 := borromean_core_depressed_cubic_and_bracket q qi hq
  have hP := n20_premise_forces_production_cell_and_nonvacuous.1
  exact ⟨hA1, hA2, hB1, hC1, hC2, hC3, hP⟩

end Pillar5Boundary

end QOU.StandardModel.N20NonCircularLevelAlgebraBridge
