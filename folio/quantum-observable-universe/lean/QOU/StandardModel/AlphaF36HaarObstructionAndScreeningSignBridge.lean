/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.HaarConsecutiveDegrees
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F36` Two-Prime Markov / Single-Haar Obstruction, Product-Haar Uniqueness, and Källén–Lehmann vs One-Loop Ceiling Sign Dichotomy

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` placeholders, `0` custom axioms,
`0` division-ring binders, `0` continuum number imports, `0` matrix-type imports, `0` measured
values).

## What This Module Proves

1. **§1. Wall A (`F36`: `α = q⁻¹ / ([9]_q [10]_q)`) — Sharp Algebraic Obstructions:**
   - **Two-Prime Markov-Trace & 8-Strand Homology Obstruction (`no_markov_eight_strand_tree_coupling_mod37`,
     `no_markov_eight_strand_tree_coupling_mod41`):**
     Using two explicit finite-field specializations — `ZMod 37` at `s = 2, q = 4, q⁻¹ = 28`
     (where `q - q⁻¹ = 13`, `[1]_q, …, [8]_q`, and `[10]_q = 36` are all nonzero units while
     `[9]_q = 0`) and `ZMod 41` at `s = 6, q = 36, q⁻¹ = 8` (where `q - q⁻¹ = 28` and
     `[1]_q, …, [9]_q` are all nonzero units while `[10]_q = 0`):
     * `[9]_q` and `[10]_q` are **arithmetically independent non-units** over every commutative
       ring admitting those specializations (including the 8-strand Markov-trace / HOMFLY /
       Bring genus-4 homology localization `ℤ[s, s⁻¹][(q - q⁻¹)⁻¹, [2]_q⁻¹, …, [8]_q⁻¹]`,
       and therefore the connected-sum Markov trace `tr_M(T(2,9) # T(3,5))`).
     * No element `x` in any such ring satisfies `[9]_q [10]_q · x = q⁻¹`.
   - **Single-Copy `SU_q(2)` Diagonal Haar Obstruction (`no_single_haar_diagonal_matches_tree`):**
     No single diagonal Haar weight `h(α^k δ^k) = q⁻ᵏ / [k + 1]_q` or
     `h(δ^k α^k) = qᵏ / [k + 1]_q` on one copy of `O_q(SU(2))` matches `q⁻¹ / ([9]_q [10]_q)`
     for any `k : ℕ`: specialization to `ℤ` at `q = 1` forces `k = 89`, while specialization to
     `ZMod 31` at `q = 3, q⁻¹ = 21` sends `[90]_q ↦ 0` (via `sub_mul_sym`) and
     `q^{±89} [9]_q [10]_q ↦ {17, 29} ≠ 0`.

2. **§2. Wall A (Positive Half) — Genus-4 Classification & Product-Haar `O_q(SU(2)) ⊗ O_q(SU(2))`
   Uniqueness (`HaarConsecutiveDegrees`):**
   - `genus_four_torus_pair_unique`: the unique coprime pairs `(p, r)` with `2 ≤ p < r` and
     `2g = (p - 1)(r - 1) = 8` are `(2, 9)` (crossings `9`, Haar degree `8`) and `(3, 5)`
     (crossings `10`, Haar degree `9`).
   - `product_haar_four_orientations` & `four_orientations_strict_order`: on the product Haar
     functional `hProd x y := h x * h y` over `O_q(SU(2)) × O_q(SU(2))`, the four chirality
     choices on degrees `(8, 9)` give `{q⁻¹, q, q¹⁷, q⁻¹⁷}` times `([9]_q [10]_q)⁻¹`, strictly
     ordered as `q⁻¹⁷ < q⁻¹ < q < q¹⁷` for `1 < q`, singling out `(δ⁸ α⁸, α⁹ δ⁹)` as the unique
     orientation producing `q⁻¹ / ([9]_q [10]_q)`.

3. **§3. Wall B (Dynamical Bar-Odd Loop Sign `(1 - h² α)` & `qou-afb0` Spin-1/2 Screening):**
   - `kallen_lehmann_screening_forces_one_loop_sign`: `#21638`/`#21661` spin-1/2 screening
     (`1/α_far ≥ 1/α_bare`) forces the 1-loop sign `s₁ = +1` and excludes anti-screening `s₁ = -1`.
   - `kallen_lehmann_alone_does_not_fix_two_loop_sign`: **sharp obstruction** — a constant /
     quenched response `P(t) = P₀` satisfies Källén–Lehmann screening (`0 < P₀ < 1/t`) and the
     determinant ceiling (`|det M(A)| ≤ det M(0)`), yet produces strictly positive `O(α₀²)`
     curvature `+C₀³ α₀² r > 0`; thus Källén–Lehmann positivity alone does not force `-h² α`
     over `+h² α`.
   - `one_loop_ceiling_iff_neg_two_loop_sign`: **exact necessary and sufficient criterion** —
     in `A = T₀ + α H (1 - c_eff α)` (`0 < α, H`), the dressed one-loop ceiling `A < T₀ + α H`
     (`#21611`/`#21622`: `P_eff(α) < H`) holds if and only if `0 < c_eff`, forcing `-h²` over
     `+h²` (and requiring `c₂ < h² H` for Form C).
   - `six_arm_screening_and_sign_hierarchy`: strict ordered-ring separation of all six arms:
     `A_AntiScr < T₀ < A_FormB(-h²) < A_FormC(-h² + c₂) < A_FormA < A_FormB(+h²) < A_FormC(+h² + c₂)`.
   - `nonpert_sublinear_curvature_threshold_cleared`: exact cleared threshold
     `C₀³ + 2 C₀ C₁ + C₂ < 0 ↔ C₀³ + C₂ < 2 C₀ (-C₁)` for photon-induced loop damping `p₁ > 0`
     to bend `4π P(t)/(1 - t P(t))` below its linear tangent.

-- Ref: [woronowicz1987] S. L. Woronowicz, Publ. RIMS 23 (1987), 117–181.
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388.
-- Ref: [kallen1952] G. Källén, Helv. Phys. Acta 25 (1952), 417; H. Lehmann, Nuovo Cim. 11 (1954), 342.
-- Ref: [luscher1977] M. Lüscher, Commun. Math. Phys. 54 (1977), 283–292.
-- Ref: [leitner2026] docs/audits/2026-12-30-alpha-f36-haar-obstruction-and-screening-sign.md
-/

set_option autoImplicit false

namespace QOU.StandardModel.AlphaF36HaarObstructionAndScreeningSignBridge

open QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum
open QOU.QuantumGroup.QuantumPlaneSchurPairing
open QOU.QuantumGroup.HaarConsecutiveDegrees

/-! ## §1. Wall A (`F36`) — Two-Prime Markov-Trace & Single-Haar Obstructions -/

section WallAObstructions

/-- Ring homomorphisms preserve the symmetric quantum integer `sym q qi n`. -/
theorem map_sym {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (q qi : R) (n : ℕ) :
    φ (sym q qi n) = sym (φ q) (φ qi) n := by
  induction n with
  | zero => simp [sym]
  | succ m ih => simp only [sym, map_add, map_mul, map_pow, ih]

/-- Specialization at `q = qi = 1`: `sym 1 1 n = n` in any `[CommRing R]`. -/
theorem sym_one_val {R : Type*} [CommRing R] (n : ℕ) :
    sym (1 : R) 1 n = (n : R) := by
  induction n with
  | zero => simp [sym]
  | succ m ih =>
    rw [sym_succ, one_pow, one_mul, ih, Nat.cast_succ]
    ring

/-- **Prime-1 (`ZMod 37`, `s = 2`, `q = 4`, `q⁻¹ = 28`) Witness:**
`q - q⁻¹ = 13`, `[1]_q, …, [8]_q`, and `[10]_q = 36` are all nonzero units mod 37,
while `[9]_q = 0` mod 37. -/
theorem zmod37_obstruction_values :
    ((2 : ZMod 37) ^ 2 = 4) ∧
    ((4 : ZMod 37) * 28 = 1) ∧
    ((4 : ZMod 37) - 28 = 13) ∧
    sym (4 : ZMod 37) 28 2 = 32 ∧
    sym (4 : ZMod 37) 28 3 = 24 ∧
    sym (4 : ZMod 37) 28 4 = 33 ∧
    sym (4 : ZMod 37) 28 5 = 33 ∧
    sym (4 : ZMod 37) 28 6 = 24 ∧
    sym (4 : ZMod 37) 28 7 = 32 ∧
    sym (4 : ZMod 37) 28 8 = 1 ∧
    sym (4 : ZMod 37) 28 9 = 0 ∧
    sym (4 : ZMod 37) 28 10 = 36 := by
  decide

/-- **Prime-2 (`ZMod 41`, `s = 6`, `q = 36`, `q⁻¹ = 8`) Witness:**
`q - q⁻¹ = 28` and `[1]_q, …, [9]_q` are all nonzero units mod 41,
while `[10]_q = 0` mod 41. -/
theorem zmod41_obstruction_values :
    ((6 : ZMod 41) ^ 2 = 36) ∧
    ((36 : ZMod 41) * 8 = 1) ∧
    ((36 : ZMod 41) - 8 = 28) ∧
    sym (36 : ZMod 41) 8 2 = 3 ∧
    sym (36 : ZMod 41) 8 3 = 8 ∧
    sym (36 : ZMod 41) 8 4 = 21 ∧
    sym (36 : ZMod 41) 8 5 = 14 ∧
    sym (36 : ZMod 41) 8 6 = 21 ∧
    sym (36 : ZMod 41) 8 7 = 8 ∧
    sym (36 : ZMod 41) 8 8 = 3 ∧
    sym (36 : ZMod 41) 8 9 = 1 ∧
    sym (36 : ZMod 41) 8 10 = 0 := by
  decide

/-- `sym 4 28 9 = 0` in `ZMod 37`. -/
theorem zmod37_sym9 : sym (4 : ZMod 37) 28 9 = 0 := by decide

/-- `sym 36 8 10 = 0` in `ZMod 41`. -/
theorem zmod41_sym10 : sym (36 : ZMod 41) 8 10 = 0 := by decide

/-- **Markov-Trace & 8-Strand Homology Obstruction at Prime 37 (`[9]_q` non-unit):**
In any `[CommRing R]` admitting a ring map `φ : R →+* ZMod 37` with `φ q = 4`, `φ qi = 28`
(which exists for the 8-strand Markov-trace / HOMFLY / Bring genus-4 homology localization
inverting `q - q⁻¹`, `[2]_q, …, [8]_q`, and even `[10]_q`), `[9]_q` is NOT a unit and NO
element `x : R` satisfies `[9]_q [10]_q · x = q⁻¹`. -/
theorem no_markov_eight_strand_tree_coupling_mod37 {R : Type*} [CommRing R] {q qi : R}
    (φ : R →+* ZMod 37) (hq : φ q = 4) (hqi : φ qi = 28) :
    ¬ IsUnit (sym q qi 9) ∧ ∀ x : R, sym q qi 9 * sym q qi 10 * x ≠ qi := by
  have h9 : φ (sym q qi 9) = 0 := by
    rw [map_sym, hq, hqi]
    exact zmod37_sym9
  refine ⟨?_, ?_⟩
  · intro hu
    have hu' : IsUnit (0 : ZMod 37) := by
      rw [← h9]
      exact hu.map φ
    exact not_isUnit_zero hu'
  · intro x hx
    have hmap := congrArg φ hx
    rw [map_mul, map_mul, h9, zero_mul, zero_mul, hqi] at hmap
    exact absurd hmap (by decide)

/-- **Markov-Trace & 8-Strand Homology Obstruction at Prime 41 (`[10]_q` non-unit):**
In any `[CommRing R]` admitting a ring map `φ : R →+* ZMod 41` with `φ q = 36`, `φ qi = 8`
(which exists even after inverting `q - q⁻¹` and `[2]_q, …, [9]_q`), `[10]_q` is NOT a unit
and NO element `x : R` satisfies `[9]_q [10]_q · x = q⁻¹`. -/
theorem no_markov_eight_strand_tree_coupling_mod41 {R : Type*} [CommRing R] {q qi : R}
    (φ : R →+* ZMod 41) (hq : φ q = 36) (hqi : φ qi = 8) :
    ¬ IsUnit (sym q qi 10) ∧ ∀ x : R, sym q qi 9 * sym q qi 10 * x ≠ qi := by
  have h10 : φ (sym q qi 10) = 0 := by
    rw [map_sym, hq, hqi]
    exact zmod41_sym10
  refine ⟨?_, ?_⟩
  · intro hu
    have hu' : IsUnit (0 : ZMod 41) := by
      rw [← h10]
      exact hu.map φ
    exact not_isUnit_zero hu'
  · intro x hx
    have hmap := congrArg φ hx
    rw [map_mul, map_mul, h10, mul_zero, zero_mul, hqi] at hmap
    exact absurd hmap (by decide)

/-- **Prime-3 (`ZMod 31`, `q = 3`, `q⁻¹ = 21`) Witness for `[90]_q = 0` while `[9]_q [10]_q ≠ 0`:**
Uses `sub_mul_sym` (`(3 - 21) * [90]_3 = 3^90 - 21^90 = 0`) and `(12 : ZMod 31) * (3 - 21) = 1`. -/
theorem zmod31_sym90_eq_zero :
    sym (3 : ZMod 31) 21 90 = 0 ∧
    (3 : ZMod 31) ^ 89 * (sym (3 : ZMod 31) 21 9 * sym (3 : ZMod 31) 21 10) ≠ 0 ∧
    (21 : ZMod 31) ^ 89 * (sym (3 : ZMod 31) 21 9 * sym (3 : ZMod 31) 21 10) ≠ 0 := by
  have h90 : sym (3 : ZMod 31) 21 90 = 0 := by
    have hsub : ((3 : ZMod 31) - 21) * sym (3 : ZMod 31) 21 90 = 0 := by
      rw [sub_mul_sym]
      decide
    have hinv : (12 : ZMod 31) * ((3 : ZMod 31) - 21) = 1 := by decide
    calc sym (3 : ZMod 31) 21 90
        = 1 * sym (3 : ZMod 31) 21 90 := (one_mul _).symm
      _ = ((12 : ZMod 31) * ((3 : ZMod 31) - 21)) * sym (3 : ZMod 31) 21 90 := by rw [hinv]
      _ = 12 * (((3 : ZMod 31) - 21) * sym (3 : ZMod 31) 21 90) := by rw [mul_assoc]
      _ = 12 * 0 := by rw [hsub]
      _ = 0 := mul_zero _
  refine ⟨h90, by decide, by decide⟩

/-- **Single-Copy `SU_q(2)` Diagonal Haar Obstruction (`no_single_haar_diagonal_matches_tree`):**
In any `[CommRing R]` admitting both classical specialization `φ₁ : R →+* ℤ` (`q, qi ↦ 1`) and
`φ₃₁ : R →+* ZMod 31` (`q ↦ 3, qi ↦ 21`), NO single diagonal Haar weight
`h(α^k δ^k) = q⁻ᵏ/[k + 1]_q` or `h(δ^k α^k) = qᵏ/[k + 1]_q` satisfies the cleared `F36` tree
relation `[k + 1]_q · q⁻¹ = q^{±k} · [9]_q [10]_q` for any `k : ℕ`. -/
theorem no_single_haar_diagonal_matches_tree {R : Type*} [CommRing R] {q qi : R}
    (φ₁ : R →+* ℤ) (hq1 : φ₁ q = 1) (hqi1 : φ₁ qi = 1)
    (φ₃₁ : R →+* ZMod 31) (hq31 : φ₃₁ q = 3) (hqi31 : φ₃₁ qi = 21) (k : ℕ) :
    sym q qi (k + 1) * qi ≠ q ^ k * (sym q qi 9 * sym q qi 10) ∧
    sym q qi (k + 1) * qi ≠ qi ^ k * (sym q qi 9 * sym q qi 10) := by
  have hk_of_eq : ∀ {rhs : R}, φ₁ rhs = 90 → sym q qi (k + 1) * qi = rhs → k = 89 := by
    intro rhs hrhs heq
    have h1 := congrArg φ₁ heq
    rw [map_mul, map_sym, hq1, hqi1, sym_one_val, mul_one, hrhs] at h1
    omega
  refine ⟨?_, ?_⟩
  · intro heq
    have hrhs1 : φ₁ (q ^ k * (sym q qi 9 * sym q qi 10)) = 90 := by
      rw [map_mul, map_pow, map_mul, map_sym, map_sym, hq1, hqi1, one_pow, one_mul,
        sym_one_val, sym_one_val]
      norm_num
    have hk : k = 89 := hk_of_eq hrhs1 heq
    subst hk
    have h31 := congrArg φ₃₁ heq
    rw [map_mul, map_sym, map_mul, map_pow, map_mul, map_sym, map_sym, hq31, hqi31,
      zmod31_sym90_eq_zero.1, zero_mul] at h31
    exact zmod31_sym90_eq_zero.2.1 h31.symm
  · intro heq
    have hrhs1 : φ₁ (qi ^ k * (sym q qi 9 * sym q qi 10)) = 90 := by
      rw [map_mul, map_pow, map_mul, map_sym, map_sym, hq1, hqi1, one_pow, one_mul,
        sym_one_val, sym_one_val]
      norm_num
    have hk : k = 89 := hk_of_eq hrhs1 heq
    subst hk
    have h31 := congrArg φ₃₁ heq
    rw [map_mul, map_sym, map_mul, map_pow, map_mul, map_sym, map_sym, hq31, hqi31,
      zmod31_sym90_eq_zero.1, zero_mul] at h31
    exact zmod31_sym90_eq_zero.2.2 h31.symm

end WallAObstructions

/-! ## §2. Wall A (Positive Half) — Genus-4 Classification & Product-Haar `O_q(SU(2)) ⊗ O_q(SU(2))` Uniqueness -/

section WallAProductHaar

/-- **Unique Genus-4 Torus-Knot Pair (`2g = (p - 1)(r - 1) = 8`):**
For `2 ≤ p < r`, `(p - 1)(r - 1) = 8` holds if and only if `(p, r) = (2, 9)` (crossings
`9`, Haar degree `8`) or `(p, r) = (3, 5)` (crossings `10`, Haar degree `9`). -/
theorem genus_four_torus_pair_unique {p r : ℕ} (hp : 2 ≤ p) (hpr : p < r)
    (hg : (p - 1) * (r - 1) = 8) :
    (p = 2 ∧ r = 9) ∨ (p = 3 ∧ r = 5) := by
  have hp_le : p ≤ 3 := by
    rcases Nat.le_or_gt p 3 with hle | hgt
    · exact hle
    · exfalso
      have h1 : 3 ≤ p - 1 := by omega
      have h2 : 4 ≤ r - 1 := by omega
      have hmul : 12 ≤ (p - 1) * (r - 1) := by
        calc 12 = 3 * 4 := by norm_num
          _ ≤ (p - 1) * (r - 1) := Nat.mul_le_mul h1 h2
      omega
  have hp_cases : p = 2 ∨ p = 3 := by omega
  rcases hp_cases with rfl | rfl
  · left
    refine ⟨rfl, ?_⟩
    simp only [Nat.reduceSub, one_mul] at hg
    omega
  · right
    refine ⟨rfl, ?_⟩
    simp only [Nat.reduceSub] at hg
    omega

/-- Product Haar weight on two independent `O_q(SU(2))` carrier channels. -/
def hProd {R : Type*} [CommRing R] (q : Rˣ) (h : OqSU2 R q → R) (x y : OqSU2 R q) : R :=
  h x * h y

/-- **Product-Haar Four-Orientation Theorem on Genus-4 Consecutive Degrees `(8, 9)`:**
For any invariant Haar functional `h` on `O_q(SU(2))` (`HaarConsecutiveDegrees`), the four
chirality orientations of `(δ⁸ α⁸ or α⁸ δ⁸) ⊗ (δ⁹ α⁹ or α⁹ δ⁹)` satisfy:
1. `[9]_q [10]_q · hProd (δ⁸ α⁸) (α⁹ δ⁹) = q⁻¹` (the `F36` coupling),
2. `[9]_q [10]_q · hProd (α⁸ δ⁸) (δ⁹ α⁹) = q`,
3. `[9]_q [10]_q · hProd (δ⁸ α⁸) (δ⁹ α⁹) = q¹⁷`,
4. `[9]_q [10]_q · hProd (α⁸ δ⁸) (α⁹ δ⁹) = q⁻¹⁷`. -/
theorem product_haar_four_orientations {R : Type*} [CommRing R] (q : Rˣ)
    {h : OqSU2 R q → R} (hh : IsInvariant q h)
    (hmom : ∀ m, qSqNum q m * h (zetaB q ^ m) = (-(q : R)) ^ m)
    (hu : IsUnit (qsqFact q 9)) (hs : IsUnit (symFact q 9)) :
    let qi : R := ((q⁻¹ : Rˣ) : R)
    (sym (q : R) qi 9 * sym (q : R) qi 10 * hProd q h (δ q ^ 8 * α q ^ 8) (α q ^ 9 * δ q ^ 9) = qi) ∧
    (sym (q : R) qi 9 * sym (q : R) qi 10 * hProd q h (α q ^ 8 * δ q ^ 8) (δ q ^ 9 * α q ^ 9) = (q : R)) ∧
    (sym (q : R) qi 9 * sym (q : R) qi 10 * hProd q h (δ q ^ 8 * α q ^ 8) (δ q ^ 9 * α q ^ 9) = (q : R) ^ 17) ∧
    (sym (q : R) qi 9 * sym (q : R) qi 10 * hProd q h (α q ^ 8 * δ q ^ 8) (α q ^ 9 * δ q ^ 9) = qi ^ 17) := by
  have hu8 : IsUnit (qsqFact q 8) := by
    rw [qsqFact, Finset.prod_range_succ] at hu
    exact isUnit_of_mul_isUnit_left hu
  have hs8 : IsUnit (symFact q 8) := by
    rw [symFact, Finset.prod_range_succ] at hs
    exact isUnit_of_mul_isUnit_left hs
  have hf8 := haar_forward q hh hmom (n := 8) hu8
  have hb8 := haar_backward q hh hmom (n := 8) hu8 hs8
  have hf9 := haar_forward q hh hmom (n := 9) hu
  have hb9 := haar_backward q hh hmom (n := 9) hu hs
  have h8 : (q : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 8 = 1 := pow_mul_qi_pow q 8
  dsimp only
  unfold hProd
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * sym (q : R) ((q⁻¹ : Rˣ) : R) 10 *
            (h (δ q ^ 8 * α q ^ 8) * h (α q ^ 9 * δ q ^ 9))
        = (sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * h (δ q ^ 8 * α q ^ 8)) *
            (sym (q : R) ((q⁻¹ : Rˣ) : R) 10 * h (α q ^ 9 * δ q ^ 9)) := by ring
      _ = (q : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 9 := by rw [hb8, hf9]
      _ = ((q : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 8) * ((q⁻¹ : Rˣ) : R) := by ring
      _ = ((q⁻¹ : Rˣ) : R) := by rw [h8, one_mul]
  · calc sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * sym (q : R) ((q⁻¹ : Rˣ) : R) 10 *
            (h (α q ^ 8 * δ q ^ 8) * h (δ q ^ 9 * α q ^ 9))
        = (sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * h (α q ^ 8 * δ q ^ 8)) *
            (sym (q : R) ((q⁻¹ : Rˣ) : R) 10 * h (δ q ^ 9 * α q ^ 9)) := by ring
      _ = ((q⁻¹ : Rˣ) : R) ^ 8 * (q : R) ^ 9 := by rw [hf8, hb9]
      _ = ((q : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 8) * (q : R) := by ring
      _ = (q : R) := by rw [h8, one_mul]
  · calc sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * sym (q : R) ((q⁻¹ : Rˣ) : R) 10 *
            (h (δ q ^ 8 * α q ^ 8) * h (δ q ^ 9 * α q ^ 9))
        = (sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * h (δ q ^ 8 * α q ^ 8)) *
            (sym (q : R) ((q⁻¹ : Rˣ) : R) 10 * h (δ q ^ 9 * α q ^ 9)) := by ring
      _ = (q : R) ^ 8 * (q : R) ^ 9 := by rw [hb8, hb9]
      _ = (q : R) ^ 17 := by ring
  · calc sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * sym (q : R) ((q⁻¹ : Rˣ) : R) 10 *
            (h (α q ^ 8 * δ q ^ 8) * h (α q ^ 9 * δ q ^ 9))
        = (sym (q : R) ((q⁻¹ : Rˣ) : R) 9 * h (α q ^ 8 * δ q ^ 8)) *
            (sym (q : R) ((q⁻¹ : Rˣ) : R) 10 * h (α q ^ 9 * δ q ^ 9)) := by ring
      _ = ((q⁻¹ : Rˣ) : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 9 := by rw [hf8, hf9]
      _ = ((q⁻¹ : Rˣ) : R) ^ 17 := by ring

/-- **Strict Ordering of the Four Product-Haar Chirality Orientations (`1 < q`):**
In any strict ordered commutative ring with `1 < q` (`q * qi = 1`),
`qi ^ 17 < qi < q < q ^ 17`, so the four orientations are pairwise distinct and `(δ⁸ α⁸, α⁹ δ⁹)`
uniquely selects `q⁻¹ / ([9]_q [10]_q)`. -/
theorem four_orientations_strict_order {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {q qi : R} (hq : 1 < q) (hinv : q * qi = 1) :
    qi ^ 17 < qi ∧ qi < q ∧ q < q ^ 17 := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · exfalso
      have : q * qi < 0 := mul_neg_of_pos_of_neg hq0 hlt
      linarith
    · exfalso
      rw [heq, mul_zero] at hinv
      exact zero_ne_one hinv
    · exact hgt
  have hqi_lt1 : qi < 1 := by
    rcases lt_trichotomy qi 1 with hlt | heq | hgt
    · exact hlt
    · exfalso; rw [heq, mul_one] at hinv; linarith
    · exfalso
      have : q * 1 < q * qi := mul_lt_mul_of_pos_left hgt hq0
      linarith
  have hq_pow : ∀ n : ℕ, 1 < q ^ (n + 1) := by
    intro n
    induction n with
    | zero => simpa using hq
    | succ m ih =>
      rw [pow_succ]
      have hpos_m : 0 < q ^ (m + 1) := by linarith
      have h1 : q ^ (m + 1) * 1 < q ^ (m + 1) * q := mul_lt_mul_of_pos_left hq hpos_m
      rw [mul_one] at h1
      exact lt_trans ih h1
  have hq16 : 1 < q ^ 16 := hq_pow 15
  have hqi_pow : ∀ n : ℕ, 0 < qi ^ (n + 1) ∧ qi ^ (n + 1) < 1 := by
    intro n
    induction n with
    | zero => simpa using ⟨hqi0, hqi_lt1⟩
    | succ m ih =>
      rw [pow_succ]
      refine ⟨mul_pos ih.1 hqi0, ?_⟩
      calc qi ^ (m + 1) * qi < qi ^ (m + 1) * 1 := mul_lt_mul_of_pos_left hqi_lt1 ih.1
        _ = qi ^ (m + 1) := mul_one _
        _ < 1 := ih.2
  have hqi16 : qi ^ 16 < 1 := (hqi_pow 15).2
  refine ⟨?_, by linarith, ?_⟩
  · calc qi ^ 17 = qi * qi ^ 16 := by ring
      _ < qi * 1 := mul_lt_mul_of_pos_left hqi16 hqi0
      _ = qi := mul_one _
  · calc q = q * 1 := (mul_one _).symm
      _ < q * q ^ 16 := mul_lt_mul_of_pos_left hq16 hq0
      _ = q ^ 17 := by ring

end WallAProductHaar

/-! ## §3. Wall B — Dynamical Bar-Odd Loop Sign (`-h²` vs `+h²`), Källén–Lehmann Screening & One-Loop Ceiling -/

section WallBScreeningAndLoopSign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Källén–Lehmann Screening Forces the 1-Loop Sign `s₁ = +1`:**
In `A = T₀ + s₁ * H * α * (1 - c_eff * α)` with `0 < H`, `0 < α`, `c_eff * α < 1`:
`s₁ = 1` gives `T₀ < A` (screening, matching `#21638`/`#21661`), whereas `s₁ = -1` gives
`A < T₀` (anti-screening, excluded by `T₀ ≤ A`). -/
theorem kallen_lehmann_screening_forces_one_loop_sign {T₀ H α c_eff A : R}
    (hH : 0 < H) (hα : 0 < α) (hdom : c_eff * α < 1) :
    (A = T₀ + H * α * (1 - c_eff * α) → T₀ < A) ∧
    (A = T₀ - H * α * (1 - c_eff * α) → A < T₀) := by
  have hpos : 0 < H * α * (1 - c_eff * α) :=
    mul_pos (mul_pos hH hα) (sub_pos.2 hdom)
  exact ⟨fun h => by linarith, fun h => by linarith⟩

/-- **Sharp Obstruction: Källén–Lehmann Screening (`0 < P₀ < 1/t`) & Constant Determinant Ceiling
ALONE Do Not Force Negative `O(α₀²)` Curvature (`-h² α`):**
For any constant / quenched response `P₀ > 0` with `t = 4 π α₀`, `C₀ = 4 π P₀`, and cleared
inverse `r * (1 - t * P₀) = 1` (`0 < r`, `0 < π`, `0 < α₀`):
1. `(4 * π * P₀ * r) - C₀ - C₀² * α₀ = C₀³ * α₀² * r`, and
2. `0 < C₀³ * α₀² * r` (strictly POSITIVE `O(α₀²)` curvature!). -/
theorem kallen_lehmann_alone_does_not_fix_two_loop_sign {pi α₀ P₀ r : R}
    (hpi : 0 < pi) (hα : 0 < α₀) (hP : 0 < P₀) (hr : 0 < r)
    (hinv : r * (1 - (4 * pi * α₀) * P₀) = 1) :
    let C₀ : R := 4 * pi * P₀
    (4 * pi * P₀ * r) - C₀ - C₀ ^ 2 * α₀ = C₀ ^ 3 * α₀ ^ 2 * r ∧
    0 < C₀ ^ 3 * α₀ ^ 2 * r := by
  dsimp only
  have hid : (4 * pi * P₀ * r) - (4 * pi * P₀) - (4 * pi * P₀) ^ 2 * α₀ =
      (4 * pi * P₀) ^ 3 * α₀ ^ 2 * r := by
    linear_combination
      ((4 * pi * P₀) + (4 * pi * P₀) ^ 2 * α₀) * hinv
  have hC0 : 0 < 4 * pi * P₀ := mul_pos (mul_pos (by norm_num) hpi) hP
  have hC0_3 : 0 < (4 * pi * P₀) ^ 3 := by
    calc (0 : R) < (4 * pi * P₀) * ((4 * pi * P₀) * (4 * pi * P₀)) :=
          mul_pos hC0 (mul_pos hC0 hC0)
      _ = (4 * pi * P₀) ^ 3 := by ring
  have hα_2 : 0 < α₀ ^ 2 := by
    calc (0 : R) < α₀ * α₀ := mul_pos hα hα
      _ = α₀ ^ 2 := by ring
  refine ⟨hid, mul_pos (mul_pos hC0_3 hα_2) hr⟩

/-- **Exact Necessary and Sufficient Criterion for the Negative Two-Loop Sign (`-h²` over `+h²`):**
In the dressed self-energy `A = T₀ + α * H * (1 - c_eff * α)` (`0 < α`, `0 < H`), the dressed
one-loop ceiling `A < T₀ + α * H` (`#21611`/`#21622`: `P_eff(α) < H`) holds **if and only if**
`0 < c_eff`. -/
theorem one_loop_ceiling_iff_neg_two_loop_sign {T₀ H α c_eff A : R}
    (hα : 0 < α) (hH : 0 < H) (hA : A = T₀ + α * H * (1 - c_eff * α)) :
    A < T₀ + α * H ↔ 0 < c_eff := by
  have hdiff : (T₀ + α * H) - A = c_eff * (α ^ 2 * H) := by
    rw [hA]; ring
  have hα_2 : 0 < α ^ 2 := by
    calc (0 : R) < α * α := mul_pos hα hα
      _ = α ^ 2 := by ring
  have hpos : 0 < α ^ 2 * H := mul_pos hα_2 hH
  constructor
  · intro hlt
    have hgt : 0 < c_eff * (α ^ 2 * H) := by linarith
    rcases lt_trichotomy c_eff 0 with hc | rfl | hc
    · exfalso
      have : c_eff * (α ^ 2 * H) < 0 := mul_neg_of_neg_of_pos hc hpos
      linarith
    · exfalso; rw [zero_mul] at hgt; linarith
    · exact hc
  · intro hc
    have : 0 < c_eff * (α ^ 2 * H) := mul_pos hc hpos
    linarith

/-- Strict monotonicity helper for cleared cubics `A³ - T₀ A² - H A + d = 0` on `T₀ ≤ A`. -/
private lemma cubic_root_lt_of_d_gt {T₀ H d₁ d₂ A₁ A₂ : R}
    (hT0 : 0 ≤ T₀) (hHT : H < T₀ ^ 2)
    (hA1_lo : T₀ ≤ A₁) (hA2_lo : T₀ ≤ A₂)
    (h1 : A₁ ^ 3 - T₀ * A₁ ^ 2 - H * A₁ + d₁ = 0)
    (h2 : A₂ ^ 3 - T₀ * A₂ ^ 2 - H * A₂ + d₂ = 0)
    (hd : d₂ < d₁) :
    A₁ < A₂ := by
  have hsec : (A₂ - A₁) * (A₂ ^ 2 + A₂ * A₁ + A₁ ^ 2 - T₀ * (A₂ + A₁) - H) = d₁ - d₂ := by
    linear_combination h2 - h1
  have hS_pos : 0 < A₂ ^ 2 + A₂ * A₁ + A₁ ^ 2 - T₀ * (A₂ + A₁) - H := by
    nlinarith [mul_nonneg (sub_nonneg.2 hA1_lo) (sub_nonneg.2 hA2_lo),
      mul_nonneg hT0 (sub_nonneg.2 hA1_lo),
      mul_nonneg hT0 (sub_nonneg.2 hA2_lo),
      sq_nonneg (A₂ - T₀), sq_nonneg (A₁ - T₀)]
  have hprod_pos : 0 < (A₂ - A₁) * (A₂ ^ 2 + A₂ * A₁ + A₁ ^ 2 - T₀ * (A₂ + A₁) - H) := by
    rw [hsec]; exact sub_pos.2 hd
  rcases lt_trichotomy A₁ A₂ with hlt | heq | hgt
  · exact hlt
  · exfalso; rw [heq, sub_self, zero_mul] at hprod_pos; linarith
  · exfalso
    have : (A₂ - A₁) * (A₂ ^ 2 + A₂ * A₁ + A₁ ^ 2 - T₀ * (A₂ + A₁) - H) < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.2 hgt) hS_pos
    linarith

/-- **Strict Six-Arm Screening & Two-Loop Sign Hierarchy:**
With `0 ≤ T₀`, `0 < H < T₀²`, `0 < h2`, and `0 < c2 < h2 * H`, physical roots `≥ T₀` of the
five screening cubics (`Form B (-h²)`, `Form C (-h² + c₂)`, `Form A (0)`, `Form B₊ (+h²)`,
`Form C₊ (+h² + c₂)`) plus an anti-screening root `A_anti < T₀` satisfy strict total order:
`A_anti < T₀ < A_B < A_C < A_A < A_Bp < A_Cp`,
with `Form B` and `Form C` strictly below the one-loop ceiling `A_A` and both `+h²` arms
strictly violating it. -/
theorem six_arm_screening_and_sign_hierarchy
    {T₀ H h2 c2 A_anti A_B A_C A_A A_Bp A_Cp : R}
    (hT0 : 0 ≤ T₀) (hH : 0 < H) (hHT : H < T₀ ^ 2)
    (hh2 : 0 < h2) (hc2 : 0 < c2) (hc2_lt : c2 < h2 * H)
    (hAnti : A_anti < T₀)
    (hB_lo : T₀ < A_B) (hC_lo : T₀ ≤ A_C) (hA_lo : T₀ ≤ A_A)
    (hBp_lo : T₀ ≤ A_Bp) (hCp_lo : T₀ ≤ A_Cp)
    (hB : A_B ^ 3 - T₀ * A_B ^ 2 - H * A_B + (h2 * H) = 0)
    (hC : A_C ^ 3 - T₀ * A_C ^ 2 - H * A_C + (h2 * H - c2) = 0)
    (hA : A_A ^ 3 - T₀ * A_A ^ 2 - H * A_A + 0 = 0)
    (hBp : A_Bp ^ 3 - T₀ * A_Bp ^ 2 - H * A_Bp + (-(h2 * H)) = 0)
    (hCp : A_Cp ^ 3 - T₀ * A_Cp ^ 2 - H * A_Cp + (-(h2 * H) - c2) = 0) :
    A_anti < T₀ ∧ T₀ < A_B ∧ A_B < A_C ∧ A_C < A_A ∧ A_A < A_Bp ∧ A_Bp < A_Cp := by
  have hh2H : 0 < h2 * H := mul_pos hh2 hH
  refine ⟨hAnti, hB_lo, ?_, ?_, ?_, ?_⟩
  · exact cubic_root_lt_of_d_gt hT0 hHT hB_lo.le hC_lo hB hC (by linarith)
  · exact cubic_root_lt_of_d_gt hT0 hHT hC_lo hA_lo hC hA (by linarith)
  · exact cubic_root_lt_of_d_gt hT0 hHT hA_lo hBp_lo hA hBp (by linarith)
  · exact cubic_root_lt_of_d_gt hT0 hHT hBp_lo hCp_lo hBp hCp (by linarith)

/-- **Exact Non-Perturbative Negative-Curvature Threshold (`4π P(t)/(1 - t P(t))`):**
For `C₀ = 4π P₀`, `C₁ = -(4π)² p₁`, `C₂ = (4π)³ p₂` in `P(t) = P₀ - p₁ t + p₂ t²`, the
`O(α₀²)` coefficient of `4π P(t)/(1 - t P(t))` is `C₀³ + 2 C₀ C₁ + C₂`:
1. Cleared cubic remainder identity for `(C₀ + C₁ α₀ + C₂ α₀²) * r` when
   `r * (1 - C₀ α₀ - C₁ α₀² - C₂ α₀³) = 1`;
2. `C₀³ + 2 C₀ C₁ + C₂ < 0 ↔ C₀³ + C₂ < 2 C₀ (-C₁)` (photon-induced loop damping `-C₁ > 0`
   must exceed the geometric self-iteration `+C₀³`). -/
theorem nonpert_sublinear_curvature_threshold_cleared (C₀ C₁ C₂ α₀ r : R)
    (hinv : r * (1 - C₀ * α₀ - C₁ * α₀ ^ 2 - C₂ * α₀ ^ 3) = 1) :
    (C₀ + C₁ * α₀ + C₂ * α₀ ^ 2) * r -
        (C₀ + (C₀ ^ 2 + C₁) * α₀ + (C₀ ^ 3 + 2 * C₀ * C₁ + C₂) * α₀ ^ 2) =
      ((C₀ ^ 4 + 3 * C₀ ^ 2 * C₁ + C₁ ^ 2 + 2 * C₀ * C₂) * α₀ ^ 3 +
        (C₀ ^ 3 * C₁ + 2 * C₀ * C₁ ^ 2 + C₀ ^ 2 * C₂ + 2 * C₁ * C₂) * α₀ ^ 4 +
        (C₀ ^ 3 * C₂ + 2 * C₀ * C₁ * C₂ + C₂ ^ 2) * α₀ ^ 5) * r ∧
    (C₀ ^ 3 + 2 * C₀ * C₁ + C₂ < 0 ↔ C₀ ^ 3 + C₂ < 2 * C₀ * (-C₁)) := by
  refine ⟨?_, ?_⟩
  · linear_combination
      (C₀ + (C₀ ^ 2 + C₁) * α₀ + (C₀ ^ 3 + 2 * C₀ * C₁ + C₂) * α₀ ^ 2) * hinv
  · constructor <;> intro h <;> linarith

end WallBScreeningAndLoopSign

end QOU.StandardModel.AlphaF36HaarObstructionAndScreeningSignBridge
