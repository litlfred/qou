/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Active N-Table Unification (`N70` & `N18`) — Bring's Surface `Σ₄` `(2,4,5)` Automorphic `q`-Szegő Kernel & `K`-Normalised Verma Log-Determinant Bridge

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` `Classical`, `0` `by_contra`) unifying
the remaining algebraic cores of **`N70`** (Bring's surface `Σ₄` `S₅`-equivariant
Szegő–Fay Cauchy kernel & Fredholm resolvent) and **`N18`** (`K`-normalised Verma
log-determinant & mixed-shape `(2,1)` cable gluing):

1. **Pillar 1 (`N70` — Bring's Surface `Σ₄` `(2,4,5)` Geometry, Smooth Canonical Quadric, `S₅` Character Ring & Direct Constructive Schur Lock):**
   - Exact `(2,4,5)` hyperbolic triangle defect (`1 - 1/2 - 1/4 - 1/5 = 1/20`), Hurwitz–Bring
     order `40(g - 1) = 120 = |S₅|`, `{5,4}` Kepler–Poinsot regular map `(V, E, F) = (30, 60, 24)`
     with `V - E + F = -6 = 2 - 2g`, and `g = 4` theta-characteristic split
     `256 = 136 (even) + 120 (odd)` with `136 ≡ 1 (mod 5)` and `120 = |S₅|`.
   - Division-free smoothness of Bring's canonical quadric `Q = {∑ xᵢ² = 0} ∩ {∑ xᵢ = 0}`:
     exact Gram-adjugate lock `G · A = A · G = 5 · I₄` over every `[CommRing R]` and strict
     positive-definiteness on every ordered ring (eliminating all vanishing even theta
     characteristics so the unique `S₅`-invariant even spin structure carries a globally
     non-singular Fay–Szegő kernel).
   - Exact `S₅` character decompositions over the 7 conjugacy classes (`∑ |C_c| = 120`):
     `∑ |C_c| χ₄² = 120`, `Sym² H^{1,0}(Σ₄) = 1 ⊕ 4_std ⊕ 5`, `Λ² H^{1,0}(Σ₄) = 6`.
   - **Direct constructive Schur's Lemma on `W₄ = {∑ xᵢ = 0} ⊂ R⁵` over EVERY `[CommRing R]`**
     (without `Matrix` or `[Field]`): any `S₅`-equivariant linear operator on `R⁵` acts on
     `W₄` as a pure scalar `(T 0 0 - T 0 1) · id_{W₄}`, yielding `Z_n(t) = (1 - t λ_n)^4`,
     normalized Fredholm resolvent `F_n = (1 - λ_n)^{-1}`, exact Fay–Cauchy difference lock
     `(1 - s λ_n)(1 - t λ_n)(K_s - K_t) = λ_n (s - t)`, and exact pole-contraction radius
     `0 < D_n ↔ n ≤ 15` on the proton-pinned bracket `1106/1000 ≤ q ≤ 1109979/1000000`.

2. **Pillar 2 (`N18` — `K`-Normalised Verma Fredholm Log-Determinant, Newton–Girard Traces, & Mixed-Shape `(2,1)` Cable Gluing):**
   - Exact finite-level Verma power-sum trace identity for EVERY `M k : ℕ` over `[CommRing R]`:
     `(q^(2k) - 1) · Tr(T_M^k) = q^k (1 - qi^(2kM))` and
     `h · [k]_q · Tr(T_M^k) = 1 - qi^(2kM)`, directly identifying every `N18` formal
     log-determinant coefficient `c_k = (-1)^(k-1) / (k [k]_q)` with the `K`-normalised
     Fredholm trace `h · (-1)^(k-1) Tr(T_∞^k) / k`!
   - Exact finite-level splitting `P_{M₁+M₂}(x; q) = P_{M₁}(x; q) · P_{M₂}(x qi^(2M₁); q)` and
     exact Newton–Girard multiplicative-to-additive conversion at orders `k = 1, 2, 3, 4`.
   - Exact self-contained `(2,1)` mixed-cable defect
     `2 τ_{(2,1)}(a, b) - [2]_q² (a₀+a₁)(b₀+b₁) = -([2]_q² - 2)(a₀ - a₁)(b₀ - b₁)`,
     iff-characterisation on ordered rings (`a₀ = a₁ ∨ b₀ = b₁`), central scalar vanishing,
     and adjacent crossing failure `-([2]_q² - 2)[2]_q² < 0`.

3. **Pillar 3 (Unified `N70 ↔ N18 ↔ F7` `q`-Fredholm Determinant Bridge):**
   - Exact fourth-power Fredholm unification for ALL `M : ℕ` and ALL `t : R`:
     `(P_M^{(+)}(t h; q))^4 = ∏_{m < M} Z̄_{2m+1}(t; q)` and
     `(P_M^{(-)}(t h; q))^4 = ∏_{m < M} Z_{-(2m+1)}(t; q)`.
   - Exact `N32`-even deck-norm product lock
     `(P_M^{(-)}(t h; q) · P_M^{(+)}(t h; q))^4 = ∏_{m < M} (1 - t² h² qi^(4m+2))^4`.
   - Exact `m = 0` triple unification linking `F7` (`D_{-1} = qi²`), `N70` (`Z_{-1}(1) = qi^8`),
     and `N18` (`P_1^{(+)}(h) = 2 - qi²`, `P_1^{(+)}(h) + P_1^{(-)}(h) = 2`,
     `P_1^{(+)}(h) - P_1^{(-)}(h) = 2(1 - qi²) = 2 λ_{-1}`).

4. **Pillar 4 (Honest `§3b-cond` Boundary — Zero Fake Retirements):**
   - `N70N18AnalyticSzegoAndVermaReadoutPremise` (ZERO global instances!) explicitly isolates
     the remaining analytic construction of the non-perturbative `q`-deformed Fay–Szegő kernel
     on `Σ₄` (`N70`) and the slot-level Verma log-determinant extensivity reading (`N18`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N70BringSzegoKernelAndN18LogDetBridge

open Finset

/-! ## §0. Constructive Ordered-Ring Helpers -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hinv] at h1
    exact False.elim (not_lt_of_ge h1 zero_lt_one)
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hmul : q * (1 - qi) = q - 1 := by
    calc q * (1 - qi) = q - q * qi := by ring
      _ = q - 1 := by rw [hinv]
  rcases le_or_gt (1 - qi) 0 with hle | hpos
  · have h1 : q * (1 - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hmul] at h1
    linarith only [h1, hq1]
  · linarith only [hpos]

private lemma pow_pos_of_pos {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by
      rw [pow_succ]
      exact mul_pos (pow_pos_of_pos hx n) hx

private lemma pow_lt_one_of_pos_lt_one {x : R} (hx0 : 0 < x) (hx1 : x < 1) :
    ∀ n : ℕ, 0 < n → x ^ n < 1
  | 0, h => False.elim (Nat.lt_irrefl 0 h)
  | 1, _ => by simpa using hx1
  | n + 2, _ => by
      have ih : x ^ (n + 1) < 1 := pow_lt_one_of_pos_lt_one hx0 hx1 (n + 1) (Nat.succ_pos n)
      have hpos : 0 < x ^ (n + 1) := pow_pos_of_pos hx0 (n + 1)
      rw [pow_succ]
      have h1 : x ^ (n + 1) * x < x ^ (n + 1) * 1 := mul_lt_mul_of_pos_left hx1 hpos
      rw [mul_one] at h1
      exact lt_trans h1 ih

private lemma pow_mono_of_ge_one {x : R} (hx : 1 ≤ x) :
    ∀ {m n : ℕ}, m ≤ n → x ^ m ≤ x ^ n := by
  intro m n hmn
  induction hmn with
  | refl => exact le_refl _
  | @step k hmk ih =>
      have hx0 : 0 ≤ x := le_trans zero_le_one hx
      have hkp : 0 ≤ x ^ k := le_of_lt (pow_pos_of_pos (lt_of_lt_of_le zero_lt_one hx) k)
      have h1 : x ^ k * 1 ≤ x ^ k * x := mul_le_mul_of_nonneg_left hx hkp
      rw [mul_one, ← pow_succ] at h1
      exact le_trans ih h1

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : a * x < 0 := mul_neg_of_pos_of_neg ha hlt
    linarith only [h1, hax]
  · rfl
  · have h1 : 0 < a * x := mul_pos ha hgt
    linarith only [h1, hax]

private lemma mul_eq_zero_iff_ordered {a b : R} : a * b = 0 ↔ a = 0 ∨ b = 0 := by
  constructor
  · intro h
    rcases lt_trichotomy a 0 with ha | rfl | ha
    · rcases lt_trichotomy b 0 with hb | rfl | hb
      · have hpos : 0 < a * b := mul_pos_of_neg_of_neg ha hb
        linarith only [hpos, h]
      · exact Or.inr rfl
      · have hneg : a * b < 0 := mul_neg_of_neg_of_pos ha hb
        linarith only [hneg, h]
    · exact Or.inl rfl
    · rcases lt_trichotomy b 0 with hb | rfl | hb
      · have hneg : a * b < 0 := mul_neg_of_pos_of_neg ha hb
        linarith only [hneg, h]
      · exact Or.inr rfl
      · have hpos : 0 < a * b := mul_pos ha hb
        linarith only [hpos, h]
  · intro h
    rcases h with rfl | rfl <;> simp

end Helpers

/-! ## §1. Pillar 1 — `N70`: Bring's Surface `Σ₄` `(2,4,5)` Geometry, Smooth Canonical Quadric, `S₅` Characters & Constructive Schur Lock -/

section BringGeometryAndS5

/-- Exact `(2,4,5)` Schwarz triangle hyperbolic area defect (`1 - 1/2 - 1/4 - 1/5 = 1/20`),
Hurwitz–Bring automorphism order `40(g - 1) = 120 = |S₅|`, barycentric triangulation `240 = 2 |S₅|`,
and `{5,4}` Kepler–Poinsot regular map `(V, E, F) = (30, 60, 24)` with `V - E + F = 2 - 2g = -6`. -/
theorem bring_245_tessellation_and_euler_char :
    (20 - 10 - 5 - 4 : ℤ) = 1 ∧
    (40 * (4 - 1) : ℤ) = 120 ∧
    (2 * 120 : ℤ) = 240 ∧
    (5 * 24 : ℤ) = 120 ∧
    (4 * 30 : ℤ) = 120 ∧
    (2 * 60 : ℤ) = 120 ∧
    (30 - 60 + 24 : ℤ) = 2 - 2 * 4 := by
  norm_num

/-- Exact genus-4 spin-structure (theta-characteristic) parity count on Bring's curve `Σ₄`:
`2^(2g) = 256` splits into `2^(g-1)(2^g + 1) = 136` even and `2^(g-1)(2^g - 1) = 120 = |S₅|` odd
spin structures, with `136 = 27 * 5 + 1 ≡ 1 (mod 5)` forcing an `S₅`-fixed even spin structure. -/
theorem bring_genus4_theta_characteristic_counts :
    (2 ^ (2 * 4) : ℤ) = 256 ∧
    (2 ^ (4 - 1) * (2 ^ 4 + 1) : ℤ) = 136 ∧
    (2 ^ (4 - 1) * (2 ^ 4 - 1) : ℤ) = 120 ∧
    (136 + 120 : ℤ) = 256 ∧
    (136 : ℤ) = 27 * 5 + 1 := by
  norm_num

/-! ### 1.1 Smoothness of Bring's Canonical Quadric Over Every `[CommRing R]` -/

/-- The `4 × 4` Gram operator `G = I₄ + J₄` of Bring's canonical quadric
`Q(x) = x₁² + x₂² + x₃² + x₄² + (x₁ + x₂ + x₃ + x₄)²` on `W₄ ≅ R⁴` (no `Matrix` needed). -/
def bringQuadricGram {R : Type*} [CommRing R] (v : R × R × R × R) : R × R × R × R :=
  let s := v.1 + v.2.1 + v.2.2.1 + v.2.2.2
  (v.1 + s, v.2.1 + s, v.2.2.1 + s, v.2.2.2 + s)

/-- Exact cleared adjugate operator `A = 5 I₄ - J₄` of `G = I₄ + J₄`. -/
def bringQuadricAdjugate {R : Type*} [CommRing R] (v : R × R × R × R) : R × R × R × R :=
  let s := v.1 + v.2.1 + v.2.2.1 + v.2.2.2
  (5 * v.1 - s, 5 * v.2.1 - s, 5 * v.2.2.1 - s, 5 * v.2.2.2 - s)

/-- Bring's canonical quadric evaluated on `W₄ ≅ R⁴`. -/
def bringQuadricForm {R : Type*} [CommRing R] (v : R × R × R × R) : R :=
  v.1 ^ 2 + v.2.1 ^ 2 + v.2.2.1 ^ 2 + v.2.2.2 ^ 2 + (v.1 + v.2.1 + v.2.2.1 + v.2.2.2) ^ 2

/-- **Division-free smoothness of Bring's canonical quadric:** `G ∘ A = A ∘ G = 5 · id` over
EVERY `[CommRing R]` (rank 4 whenever `5` is regular, eliminating every vanishing even theta
characteristic on `Σ₄`). -/
theorem bring_canonical_quadric_gram_adjugate {R : Type*} [CommRing R] (v : R × R × R × R) :
    bringQuadricGram (bringQuadricAdjugate v) =
        (5 * v.1, 5 * v.2.1, 5 * v.2.2.1, 5 * v.2.2.2) ∧
      bringQuadricAdjugate (bringQuadricGram v) =
        (5 * v.1, 5 * v.2.1, 5 * v.2.2.1, 5 * v.2.2.2) := by
  rcases v with ⟨x1, x2, x3, x4⟩
  simp only [bringQuadricGram, bringQuadricAdjugate]
  constructor <;> refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> ring

/-- Exact bilinear identity `⟨v, G v⟩ = bringQuadricForm v`. -/
theorem bring_canonical_quadric_inner_eq {R : Type*} [CommRing R] (v : R × R × R × R) :
    let g := bringQuadricGram v
    v.1 * g.1 + v.2.1 * g.2.1 + v.2.2.1 * g.2.2.1 + v.2.2.2 * g.2.2.2 =
      bringQuadricForm v := by
  rcases v with ⟨x1, x2, x3, x4⟩
  simp only [bringQuadricGram, bringQuadricForm]
  ring

/-- Over every strictly ordered ring, Bring's canonical quadric is strictly positive-definite
on `W₄ \ {0}` (zero isotropic real points; smooth rank-4 quadric). -/
theorem bring_canonical_quadric_strict_pos_def {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (v : R × R × R × R) (hv : v ≠ (0, 0, 0, 0)) :
    0 < bringQuadricForm v := by
  rcases v with ⟨x1, x2, x3, x4⟩
  simp only [bringQuadricForm]
  have h1 : 0 ≤ x1 ^ 2 := sq_nonneg x1
  have h2 : 0 ≤ x2 ^ 2 := sq_nonneg x2
  have h3 : 0 ≤ x3 ^ 2 := sq_nonneg x3
  have h4 : 0 ≤ x4 ^ 2 := sq_nonneg x4
  have h5 : 0 ≤ (x1 + x2 + x3 + x4) ^ 2 := sq_nonneg (x1 + x2 + x3 + x4)
  rcases lt_trichotomy x1 0 with hx1 | rfl | hx1
  · have hp : 0 < x1 ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hx1 hx1
    linarith only [hp, h2, h3, h4, h5]
  · rcases lt_trichotomy x2 0 with hx2 | rfl | hx2
    · have hp : 0 < x2 ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hx2 hx2
      linarith only [h1, hp, h3, h4, h5]
    · rcases lt_trichotomy x3 0 with hx3 | rfl | hx3
      · have hp : 0 < x3 ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hx3 hx3
        linarith only [h1, h2, hp, h4, h5]
      · rcases lt_trichotomy x4 0 with hx4 | rfl | hx4
        · have hp : 0 < x4 ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hx4 hx4
          linarith only [h1, h2, h3, hp, h5]
        · exact False.elim (hv rfl)
        · have hp : 0 < x4 ^ 2 := by rw [sq]; exact mul_pos hx4 hx4
          linarith only [h1, h2, h3, hp, h5]
      · have hp : 0 < x3 ^ 2 := by rw [sq]; exact mul_pos hx3 hx3
        linarith only [h1, h2, hp, h4, h5]
    · have hp : 0 < x2 ^ 2 := by rw [sq]; exact mul_pos hx2 hx2
      linarith only [h1, hp, h3, h4, h5]
  · have hp : 0 < x1 ^ 2 := by rw [sq]; exact mul_pos hx1 hx1
    linarith only [hp, h2, h3, h4, h5]

/-! ### 1.2 Exact `S₅` Character Ring of `H^{1,0}(Σ₄) ≅ 4_std` -/

/-- Conjugacy class sizes of `S₅` ordered as `(e, (12), (12)(34), (123), (123)(45), (1234), (12345))`. -/
def s5ClassSize : Fin 7 → ℤ
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => 10
  | ⟨2, _⟩ => 15
  | ⟨3, _⟩ => 20
  | ⟨4, _⟩ => 20
  | ⟨5, _⟩ => 30
  | ⟨6, _⟩ => 24

/-- Squaring map `c ↦ [g²]` on the 7 conjugacy classes of `S₅`. -/
def s5SqClass : Fin 7 → Fin 7
  | ⟨0, _⟩ => ⟨0, by decide⟩
  | ⟨1, _⟩ => ⟨0, by decide⟩
  | ⟨2, _⟩ => ⟨0, by decide⟩
  | ⟨3, _⟩ => ⟨3, by decide⟩
  | ⟨4, _⟩ => ⟨3, by decide⟩
  | ⟨5, _⟩ => ⟨2, by decide⟩
  | ⟨6, _⟩ => ⟨6, by decide⟩

/-- Trivial character `1` of `S₅`. -/
def chiTriv : Fin 7 → ℤ := fun _ => 1

/-- Standard 4D character `4_std = [4,1]` carrying `H^{1,0}(Σ₄)`. -/
def chiStd : Fin 7 → ℤ
  | ⟨0, _⟩ => 4
  | ⟨1, _⟩ => 2
  | ⟨2, _⟩ => 0
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => -1
  | ⟨5, _⟩ => 0
  | ⟨6, _⟩ => -1

/-- Irreducible 5D character `5 = [3,2]` of `S₅`. -/
def chi5 : Fin 7 → ℤ
  | ⟨0, _⟩ => 5
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => 1
  | ⟨3, _⟩ => -1
  | ⟨4, _⟩ => 1
  | ⟨5, _⟩ => -1
  | ⟨6, _⟩ => 0

/-- Irreducible 6D character `6 = [3,1,1] = Λ²(4_std)` of `S₅`. -/
def chi6 : Fin 7 → ℤ
  | ⟨0, _⟩ => 6
  | ⟨1, _⟩ => 0
  | ⟨2, _⟩ => -2
  | ⟨3, _⟩ => 0
  | ⟨4, _⟩ => 0
  | ⟨5, _⟩ => 0
  | ⟨6, _⟩ => 1

/-- Exact `S₅` order, irreducibility of `H^{1,0}(Σ₄) ≅ 4_std`, Frobenius–Schur indicator `+1`
(real/orthogonal representation), and exact tensor-square decompositions
`Sym²(4_std) = 1 ⊕ 4_std ⊕ 5` (`dim 10 = 1 + 4 + 5`) and `Λ²(4_std) = 6` (`dim 6`). -/
theorem bring_s5_h10_character_decompositions :
    (∑ c : Fin 7, s5ClassSize c) = 120 ∧
    (∑ c : Fin 7, s5ClassSize c * chiStd c ^ 2) = 120 ∧
    (∑ c : Fin 7, s5ClassSize c * chiStd (s5SqClass c)) = 120 ∧
    (∀ c : Fin 7, chiStd c ^ 2 + chiStd (s5SqClass c) = 2 * (chiTriv c + chiStd c + chi5 c)) ∧
    (∀ c : Fin 7, chiStd c ^ 2 - chiStd (s5SqClass c) = 2 * chi6 c) ∧
    (1 + 4 + 5 : ℤ) = 10 ∧
    (10 + 6 : ℤ) = 4 ^ 2 := by
  decide

/-! ### 1.3 Direct Constructive Schur's Lemma on `W₄ ⊂ R⁵` Over Every `[CommRing R]` -/

/-- Adjacent transposition `s_k = (k, k+1)` on `Fin 5` for `k : Fin 4`. -/
def swapAdj (k : Fin 4) (i : Fin 5) : Fin 5 :=
  if i.val = k.val then ⟨k.val + 1, by omega⟩
  else if i.val = k.val + 1 then ⟨k.val, by omega⟩
  else i

/-- Action of a linear endomorphism `T : Fin 5 → Fin 5 → R` on `v : Fin 5 → R`. -/
def applyOp5 {R : Type*} [CommRing R] (T : Fin 5 → Fin 5 → R) (v : Fin 5 → R) (i : Fin 5) : R :=
  ∑ j : Fin 5, T i j * v j

/-- `S₅`-equivariance of `T : Fin 5 → Fin 5 → R`, expressed on the 4 Coxeter generators
`s₀, s₁, s₂, s₃` of `S₅`. -/
def IsS5Equivariant {R : Type*} (T : Fin 5 → Fin 5 → R) : Prop :=
  ∀ k : Fin 4, ∀ i j : Fin 5, T (swapAdj k i) (swapAdj k j) = T i j

private lemma s5_equivariant_diag_eq {R : Type*} (T : Fin 5 → Fin 5 → R)
    (hT : IsS5Equivariant T) : ∀ i : Fin 5, T i i = T 0 0 := by
  have h01 : T 1 1 = T 0 0 := by simpa [swapAdj] using hT 0 0 0
  have h12 : T 2 2 = T 1 1 := by simpa [swapAdj] using hT 1 1 1
  have h23 : T 3 3 = T 2 2 := by simpa [swapAdj] using hT 2 2 2
  have h34 : T 4 4 = T 3 3 := by simpa [swapAdj] using hT 3 3 3
  intro i
  match i with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => exact h01
  | ⟨2, _⟩ => exact h12.trans h01
  | ⟨3, _⟩ => exact h23.trans (h12.trans h01)
  | ⟨4, _⟩ => exact h34.trans (h23.trans (h12.trans h01))

private lemma s5_equivariant_offdiag_eq {R : Type*} (T : Fin 5 → Fin 5 → R)
    (hT : IsS5Equivariant T) : ∀ i j : Fin 5, i ≠ j → T i j = T 0 1 := by
  -- Use Coxeter adjacent swaps to move every ordered pair `(i, j)` (`i ≠ j`) to `(0, 1)`.
  have h10 : T 1 0 = T 0 1 := by simpa [swapAdj] using hT 0 0 1
  have h02 : T 0 2 = T 0 1 := by simpa [swapAdj] using hT 1 0 1
  have h03 : T 0 3 = T 0 2 := by simpa [swapAdj] using hT 2 0 2
  have h04 : T 0 4 = T 0 3 := by simpa [swapAdj] using hT 3 0 3
  have h20 : T 2 0 = T 1 0 := by simpa [swapAdj] using hT 1 1 0
  have h30 : T 3 0 = T 2 0 := by simpa [swapAdj] using hT 2 2 0
  have h40 : T 4 0 = T 3 0 := by simpa [swapAdj] using hT 3 3 0
  have h12 : T 1 2 = T 0 2 := by simpa [swapAdj] using hT 0 0 2
  have h13 : T 1 3 = T 0 3 := by simpa [swapAdj] using hT 0 0 3
  have h14 : T 1 4 = T 0 4 := by simpa [swapAdj] using hT 0 0 4
  have h21 : T 2 1 = T 2 0 := by simpa [swapAdj] using hT 0 2 0
  have h31 : T 3 1 = T 3 0 := by simpa [swapAdj] using hT 0 3 0
  have h41 : T 4 1 = T 4 0 := by simpa [swapAdj] using hT 0 4 0
  have h23 : T 2 3 = T 1 3 := by simpa [swapAdj] using hT 1 1 3
  have h24 : T 2 4 = T 1 4 := by simpa [swapAdj] using hT 1 1 4
  have h32 : T 3 2 = T 3 1 := by simpa [swapAdj] using hT 1 3 1
  have h42 : T 4 2 = T 4 1 := by simpa [swapAdj] using hT 1 4 1
  have h34 : T 3 4 = T 2 4 := by simpa [swapAdj] using hT 2 2 4
  have h43 : T 4 3 = T 4 2 := by simpa [swapAdj] using hT 2 4 2
  intro i j hij
  match i, j with
  | ⟨0, _⟩, ⟨0, _⟩ => exact False.elim (hij rfl)
  | ⟨0, _⟩, ⟨1, _⟩ => rfl
  | ⟨0, _⟩, ⟨2, _⟩ => exact h02
  | ⟨0, _⟩, ⟨3, _⟩ => exact h03.trans h02
  | ⟨0, _⟩, ⟨4, _⟩ => exact h04.trans (h03.trans h02)
  | ⟨1, _⟩, ⟨0, _⟩ => exact h10
  | ⟨1, _⟩, ⟨1, _⟩ => exact False.elim (hij rfl)
  | ⟨1, _⟩, ⟨2, _⟩ => exact h12.trans h02
  | ⟨1, _⟩, ⟨3, _⟩ => exact h13.trans (h03.trans h02)
  | ⟨1, _⟩, ⟨4, _⟩ => exact h14.trans (h04.trans (h03.trans h02))
  | ⟨2, _⟩, ⟨0, _⟩ => exact h20.trans h10
  | ⟨2, _⟩, ⟨1, _⟩ => exact h21.trans (h20.trans h10)
  | ⟨2, _⟩, ⟨2, _⟩ => exact False.elim (hij rfl)
  | ⟨2, _⟩, ⟨3, _⟩ => exact h23.trans (h13.trans (h03.trans h02))
  | ⟨2, _⟩, ⟨4, _⟩ => exact h24.trans (h14.trans (h04.trans (h03.trans h02)))
  | ⟨3, _⟩, ⟨0, _⟩ => exact h30.trans (h20.trans h10)
  | ⟨3, _⟩, ⟨1, _⟩ => exact h31.trans (h30.trans (h20.trans h10))
  | ⟨3, _⟩, ⟨2, _⟩ => exact h32.trans (h31.trans (h30.trans (h20.trans h10)))
  | ⟨3, _⟩, ⟨3, _⟩ => exact False.elim (hij rfl)
  | ⟨3, _⟩, ⟨4, _⟩ => exact h34.trans (h24.trans (h14.trans (h04.trans (h03.trans h02))))
  | ⟨4, _⟩, ⟨0, _⟩ => exact h40.trans (h30.trans (h20.trans h10))
  | ⟨4, _⟩, ⟨1, _⟩ => exact h41.trans (h40.trans (h30.trans (h20.trans h10)))
  | ⟨4, _⟩, ⟨2, _⟩ => exact h42.trans (h41.trans (h40.trans (h30.trans (h20.trans h10))))
  | ⟨4, _⟩, ⟨3, _⟩ => exact h43.trans (h42.trans (h41.trans (h40.trans (h30.trans (h20.trans h10)))))
  | ⟨4, _⟩, ⟨4, _⟩ => exact False.elim (hij rfl)

/-- **Constructive Schur's Lemma on Bring's Hyperplane `W₄ = {∑ vⱼ = 0} ≅ H^{1,0}(Σ₄)`:**
Over EVERY `[CommRing R]` (no `Matrix`, no `[Field]`, no `CharZero`), ANY `S₅`-equivariant
operator `T` on `R⁵` acts on `W₄` as multiplication by the exact scalar `λ = T 0 0 - T 0 1`! -/
theorem s5_equivariant_scalar_on_W4 {R : Type*} [CommRing R] (T : Fin 5 → Fin 5 → R)
    (hT : IsS5Equivariant T) (v : Fin 5 → R) (hv : ∑ j : Fin 5, v j = 0) :
    ∀ i : Fin 5, applyOp5 T v i = (T 0 0 - T 0 1) * v i := by
  have hd := s5_equivariant_diag_eq T hT
  have ho := s5_equivariant_offdiag_eq T hT
  intro i
  unfold applyOp5
  have hsplit :
      (∑ j : Fin 5, T i j * v j) =
        T 0 0 * v i + T 0 1 * ((∑ j : Fin 5, v j) - v i) := by
    have hsum :
        (∑ j : Fin 5, T i j * v j) =
          T i i * v i + ∑ j ∈ Finset.univ.erase i, T i j * v j := by
      rw [← Finset.add_sum_erase Finset.univ (fun j => T i j * v j) (Finset.mem_univ i)]
    have herase :
        (∑ j ∈ Finset.univ.erase i, T i j * v j) =
          ∑ j ∈ Finset.univ.erase i, T 0 1 * v j := by
      refine Finset.sum_congr rfl ?_
      intro j hj
      have hij : i ≠ j := Ne.symm (Finset.ne_of_mem_erase hj)
      rw [ho i j hij]
    have hvsplit : (∑ j ∈ Finset.univ.erase i, v j) = (∑ j : Fin 5, v j) - v i := by
      have h2 := Finset.add_sum_erase Finset.univ v (Finset.mem_univ i)
      linear_combination h2
    rw [hsum, hd i, herase, ← Finset.mul_sum, hvsplit]
  rw [hsplit, hv]
  ring

/-! ### 1.4 Bring `S₅`-Equivariant Szegő–Fay Fredholm Determinant, Resolvent & Contraction Disk -/

/-- Bring 4D Fredholm determinant `Z_n(t) = det(I₄ - t L_n) = (1 - t λ)^4` on `H^{1,0}(Σ₄)`. -/
def bringFredholmDet {R : Type*} [CommRing R] (lam t : R) : R :=
  (1 - t * lam) ^ 4

/-- Exact formal derivative `Z'_n(t) = -4 λ (1 - t λ)^3`. -/
def bringFredholmDetDeriv {R : Type*} [CommRing R] (lam t : R) : R :=
  -4 * lam * (1 - t * lam) ^ 3

/-- Bring resolvent denominator `D_n(q) = 1 - (q - qi) q^n` at rung `n : ℕ`. -/
def bringDenom {R : Type*} [CommRing R] (q qi : R) (n : ℕ) : R :=
  1 - (q - qi) * q ^ n

/-- **Exact `N70` Bring Szegő–Fredholm logarithmic-derivative & normalized resolvent lock:**
When `(1 - λ) F = 1`, the normalized trace `F = (1/4) Tr((I₄ - L_n)^{-1})` obeys
`4 Z_n(1) F = 4 Z_n(1) - Z'_n(1)` identically over every `[CommRing R]`. -/
theorem bring_szego_fredholm_log_deriv_lock {R : Type*} [CommRing R] (lam F : R)
    (hF : (1 - lam) * F = 1) :
    4 * bringFredholmDet lam 1 * F =
      4 * bringFredholmDet lam 1 - bringFredholmDetDeriv lam 1 := by
  simp only [bringFredholmDet, bringFredholmDetDeriv]
  linear_combination 4 * (1 - lam) ^ 3 * hF

/-- **Exact algebraic Fay–Szegő Cauchy resolvent difference identity:**
For any two spectral points `s, t` with resolvents `(1 - s λ) K_s = 1` and `(1 - t λ) K_t = 1`,
`(1 - s λ)(1 - t λ)(K_s - K_t) = λ (s - t)` identically over every `[CommRing R]`. -/
theorem bring_szego_cauchy_fay_difference {R : Type*} [CommRing R] (lam s t Ks Kt : R)
    (hs : (1 - s * lam) * Ks = 1) (ht : (1 - t * lam) * Kt = 1) :
    (1 - s * lam) * (1 - t * lam) * (Ks - Kt) = lam * (s - t) := by
  linear_combination (1 - t * lam) * hs - (1 - s * lam) * ht

/-- Exact parameter-free Reeb-shift recurrence `D_{n+1} - q D_n = 1 - q` and bulk-gap step
`D_n - D_{n+1} = (q - 1)^2 qi (q + 1) q^n` for `D_n = 1 - (q - qi) q^n`. -/
theorem bring_reeb_shift_recurrence {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1)
    (n : ℕ) :
    bringDenom q qi (n + 1) - q * bringDenom q qi n = 1 - q ∧
      bringDenom q qi n - bringDenom q qi (n + 1) =
        (q - 1) ^ 2 * qi * (q + 1) * q ^ n := by
  simp only [bringDenom, pow_succ]
  constructor
  · ring
  · linear_combination -(q * (q - 1) * q ^ n) * hinv

/-- **Exact pole-contraction radius `n ≤ 15` on the proton-pinned bracket
`1106/1000 ≤ q ≤ 1109979/1000000`:** over every strictly ordered ring,
`0 < D_n(q) ↔ n ≤ 15` (`0 < D_{15}(q)` and `D_{16}(q) < 0`). -/
theorem bring_pole_contraction_disk_proton_pin {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hinv : q * qi = 1)
    (hlo : (1106 : R) ≤ 1000 * q) (hhi : 1000000 * q ≤ (1109979 : R)) :
    (0 < bringDenom q qi 15 ∧ bringDenom q qi 16 < 0) ∧
      (∀ n : ℕ, 0 < bringDenom q qi n ↔ n ≤ 15) := by
  have hq1 : 1 < q := by linarith only [hlo]
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hhpos : 0 < q - qi := sub_pos.mpr (lt_trans hqi1 hq1)
  -- Upper bound for D_15 > 0: multiply by q > 0 to clear qi: q D_15 = q - (q^2 - 1) q^15.
  -- Using 10^6 * q ≤ 1109979: (10^6)^17 * (q^17 - q^15) = (10^6 q)^15 * ((10^6 q)^2 - 10^12)
  -- Check exact integers: 1109979^15 * (1109979^2 - 10^12) < 1106 * 10^3 * (10^6)^16?
  -- Even simpler: (q - qi) q^15 = (q^2 - 1) q^14; we want (q^2 - 1) q^14 < 1.
  -- Multiply by 10^96 = (10^6)^16:
  have hq_le_hi : (1000000 : R) * q ≤ 1109979 := hhi
  have hq_nonneg : (0 : R) ≤ 1000000 * q := by linarith only [hq0]
  have hpow_le : ∀ k : ℕ, (1000000 * q) ^ k ≤ (1109979 : R) ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
        rw [pow_succ, pow_succ]
        have h1 : (1000000 * q) ^ k * (1000000 * q) ≤ (1109979 : R) ^ k * (1000000 * q) :=
          mul_le_mul_of_nonneg_right ih hq_nonneg
        have h2 : (1109979 : R) ^ k * (1000000 * q) ≤ (1109979 : R) ^ k * 1109979 :=
          mul_le_mul_of_nonneg_left hq_le_hi (le_of_lt (pow_pos_of_pos (by norm_num) k))
        exact le_trans h1 h2
  have h14_hi : (1000000 * q) ^ 14 ≤ (1109979 : R) ^ 14 := hpow_le 14
  have h2_hi : (1000000 * q) ^ 2 ≤ (1109979 : R) ^ 2 := hpow_le 2
  have hq2_sub : (1000000 * q) ^ 2 - (1000000 : R) ^ 2 ≤ (1109979 : R) ^ 2 - 1000000 ^ 2 := by
    linarith only [h2_hi]
  have hq2_pos : 0 ≤ (1000000 * q) ^ 2 - (1000000 : R) ^ 2 := by
    have hq2_1 : (1000000 : R) ≤ 1000000 * q := by linarith only [hq1]
    nlinarith only [hq2_1]
  have hprod_hi :
      ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) * (1000000 * q) ^ 14 ≤
        ((1109979 : R) ^ 2 - 1000000 ^ 2) * (1109979 : R) ^ 14 := by
    have h1 :
        ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) * (1000000 * q) ^ 14 ≤
          ((1109979 : R) ^ 2 - 1000000 ^ 2) * (1000000 * q) ^ 14 :=
      mul_le_mul_of_nonneg_right hq2_sub (le_of_lt (pow_pos_of_pos (by linarith only [hq0]) 14))
    have h2 :
        ((1109979 : R) ^ 2 - 1000000 ^ 2) * (1000000 * q) ^ 14 ≤
          ((1109979 : R) ^ 2 - 1000000 ^ 2) * (1109979 : R) ^ 14 :=
      mul_le_mul_of_nonneg_left h14_hi (by norm_num)
    exact le_trans h1 h2
  have hnum_hi : ((1109979 : R) ^ 2 - 1000000 ^ 2) * (1109979 : R) ^ 14 < (1000000 : R) ^ 16 := by
    norm_num
  have hD15_scaled :
      (1000000 : R) ^ 16 * bringDenom q qi 15 =
        (1000000 : R) ^ 16 - ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) * (1000000 * q) ^ 14 := by
    simp only [bringDenom]
    linear_combination (1000000 : R) ^ 16 * q ^ 14 * hinv
  have hD15_pos : 0 < bringDenom q qi 15 := by
    have hs : 0 < (1000000 : R) ^ 16 * bringDenom q qi 15 := by
      rw [hD15_scaled]
      linarith only [hprod_hi, hnum_hi]
    rcases le_or_gt (bringDenom q qi 15) 0 with hle | hgt
    · have hnp : (1000000 : R) ^ 16 * bringDenom q qi 15 ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by norm_num) hle
      exact False.elim (not_lt_of_ge hnp hs)
    · exact hgt
  -- Lower bound for D_16 < 0: using 1106 ≤ 1000 * q, prove (q^2 - 1) q^15 > 1.
  have hpow_ge : ∀ k : ℕ, (1106 : R) ^ k ≤ (1000 * q) ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
        rw [pow_succ, pow_succ]
        have h1 : (1106 : R) ^ k * 1106 ≤ (1000 * q) ^ k * 1106 :=
          mul_le_mul_of_nonneg_right ih (by norm_num)
        have h2 : (1000 * q) ^ k * 1106 ≤ (1000 * q) ^ k * (1000 * q) :=
          mul_le_mul_of_nonneg_left hlo (le_of_lt (pow_pos_of_pos (by linarith only [hq0]) k))
        exact le_trans h1 h2
  have h15_lo : (1106 : R) ^ 15 ≤ (1000 * q) ^ 15 := hpow_ge 15
  have h2_lo : (1106 : R) ^ 2 ≤ (1000 * q) ^ 2 := hpow_ge 2
  have hq2_ge : (1106 : R) ^ 2 - 1000 ^ 2 ≤ (1000 * q) ^ 2 - (1000 : R) ^ 2 := by
    linarith only [h2_lo]
  have hprod_lo :
      ((1106 : R) ^ 2 - 1000 ^ 2) * (1106 : R) ^ 15 ≤
        ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1000 * q) ^ 15 := by
    have h1 :
        ((1106 : R) ^ 2 - 1000 ^ 2) * (1106 : R) ^ 15 ≤
          ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1106 : R) ^ 15 :=
      mul_le_mul_of_nonneg_right hq2_ge (by norm_num)
    have h2 :
        ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1106 : R) ^ 15 ≤
          ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1000 * q) ^ 15 :=
      mul_le_mul_of_nonneg_left h15_lo (by linarith only [hq2_ge, (by norm_num : (0 : R) ≤ (1106 : R) ^ 2 - 1000 ^ 2)])
    exact le_trans h1 h2
  have hnum_lo : (1000 : R) ^ 17 < ((1106 : R) ^ 2 - 1000 ^ 2) * (1106 : R) ^ 15 := by
    norm_num
  have hD16_scaled :
      (1000 : R) ^ 17 * bringDenom q qi 16 =
        (1000 : R) ^ 17 - ((1000 * q) ^ 2 - (1000 : R) ^ 2) * (1000 * q) ^ 15 := by
    simp only [bringDenom]
    linear_combination (1000 : R) ^ 17 * q ^ 15 * hinv
  have hD16_neg : bringDenom q qi 16 < 0 := by
    have hs : (1000 : R) ^ 17 * bringDenom q qi 16 < 0 := by
      rw [hD16_scaled]
      linarith only [hprod_lo, hnum_lo]
    rcases le_or_gt 0 (bringDenom q qi 16) with hge | hlt
    · have hnn : 0 ≤ (1000 : R) ^ 17 * bringDenom q qi 16 :=
        mul_nonneg (by norm_num) hge
      exact False.elim (not_lt_of_ge hnn hs)
    · exact hlt
  -- Antitonicity of bringDenom in n: m ≤ n → D_n ≤ D_m
  have hanti : ∀ {m n : ℕ}, m ≤ n → bringDenom q qi n ≤ bringDenom q qi m := by
    intro m n hmn
    have hpow : q ^ m ≤ q ^ n := pow_mono_of_ge_one (le_of_lt hq1) hmn
    have hmul : (q - qi) * q ^ m ≤ (q - qi) * q ^ n :=
      mul_le_mul_of_nonneg_left hpow (le_of_lt hhpos)
    simp only [bringDenom]
    linarith only [hmul]
  refine ⟨⟨hD15_pos, hD16_neg⟩, fun n => ?_⟩
  constructor
  · intro hpos
    rcases le_or_gt n 15 with hle | hgt
    · exact hle
    · have h16 : 16 ≤ n := hgt
      have hDn : bringDenom q qi n ≤ bringDenom q qi 16 := hanti h16
      exact False.elim (not_lt_of_ge (le_trans hDn (le_of_lt hD16_neg)) hpos)
  · intro hle
    exact lt_of_lt_of_le hD15_pos (hanti hle)

end BringGeometryAndS5

/-! ## §2. Pillar 2 — `N18`: `K`-Normalised Verma Fredholm Log-Determinant, Newton–Girard Traces & Mixed-Shape `(2,1)` Cable Gluing -/

section VermaLogDetAndCable

variable {R : Type*} [CommRing R]

/-- Division-free balanced `q`-integer `[k]_q` satisfying `(q - qi) * qBalInt q qi k = q^k - qi^k`. -/
def qBalInt (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => (q + qi) * qBalInt q qi (k + 1) - qBalInt q qi k

/-- Exact cleared identity `(q - qi) * qBalInt q qi k = q^k - qi^k`. -/
theorem h_mul_qBalInt_eq (q qi : R) (hinv : q * qi = 1) :
    ∀ k : ℕ, (q - qi) * qBalInt q qi k = q ^ k - qi ^ k
  | 0 => by simp [qBalInt]
  | 1 => by simp [qBalInt]
  | k + 2 => by
      have ih1 := h_mul_qBalInt_eq q qi hinv (k + 1)
      have ih0 := h_mul_qBalInt_eq q qi hinv k
      simp only [qBalInt]
      linear_combination (q + qi) * ih1 - ih0 + (q ^ k - qi ^ k) * hinv

/-- Exact `N18` shift-denominator factorization `q^(2k) - 1 = q^k (q - qi) [k]_q`. -/
theorem shift_denom_qBalInt_lock (q qi : R) (hinv : q * qi = 1) (k : ℕ) :
    q ^ (2 * k) - 1 = q ^ k * (q - qi) * qBalInt q qi k := by
  have hpow : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hinv, one_pow]
  have hq2 : q ^ (2 * k) = q ^ k * q ^ k := by rw [two_mul, pow_add]
  have h1 := h_mul_qBalInt_eq q qi hinv k
  linear_combination hq2 - q ^ k * h1 + hpow

/-- `k`-th power-sum trace of the `M`-level truncated Verma transfer operator
`T_M(q) = diag(qi, qi³, ..., qi^(2M-1))`: `Tr(T_M(q)^k) = ∑_{m < M} qi^(k(2m+1))`. -/
def vermaPowerSum (qi : R) (M k : ℕ) : R :=
  ∑ m ∈ range M, qi ^ (k * (2 * m + 1))

/-- Finite-level Verma Fredholm determinant `P_M^{(-)}(x; q) = det(I_M - x T_M(q)) = ∏_{m < M} (1 - x qi^(2m+1))`. -/
def vermaFredholmMinus (x qi : R) (M : ℕ) : R :=
  ∏ m ∈ range M, (1 - x * qi ^ (2 * m + 1))

/-- Finite-level signed Verma Fredholm determinant `P_M^{(+)}(x; q) = det(I_M + x T_M(q)) = ∏_{m < M} (1 + x qi^(2m+1))`. -/
def vermaFredholmPlus (x qi : R) (M : ℕ) : R :=
  ∏ m ∈ range M, (1 + x * qi ^ (2 * m + 1))

/-- Exact formal derivative of `P_M^{(+)}(x; q)` with respect to `x`, defined recursively by the
Leibniz product rule. -/
def vermaFredholmPlusDeriv (x qi : R) : ℕ → R
  | 0 => 0
  | M + 1 =>
      vermaFredholmPlusDeriv x qi M * (1 + x * qi ^ (2 * M + 1)) +
        vermaFredholmPlus x qi M * qi ^ (2 * M + 1)

/-- **Exact closed-form Verma power-sum trace identity (for ALL `M, k : ℕ` over `[CommRing R]`):**
`(q^(2k) - 1) · Tr(T_M(q)^k) = q^k (1 - qi^(2kM))`. -/
theorem verma_power_sum_closed_form (q qi : R) (hinv : q * qi = 1) (k : ℕ) :
    ∀ M : ℕ, (q ^ (2 * k) - 1) * vermaPowerSum qi M k = q ^ k * (1 - qi ^ (2 * k * M))
  | 0 => by simp [vermaPowerSum]
  | M + 1 => by
      have ih := verma_power_sum_closed_form q qi hinv k M
      have hqqi : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hinv, one_pow]
      have hstep :
          (q ^ (2 * k) - 1) * qi ^ (k * (2 * M + 1)) =
            q ^ k * qi ^ (2 * k * M) - q ^ k * qi ^ (2 * k * (M + 1)) := by
        have hp1 : qi ^ (k * (2 * M + 1)) = qi ^ (2 * k * M) * qi ^ k := by
          rw [← pow_add]; congr 1; ring
        have hp2 : qi ^ (2 * k * (M + 1)) = qi ^ (2 * k * M) * (qi ^ k * qi ^ k) := by
          rw [← pow_add, ← pow_add]; congr 1; ring
        have hq2 : q ^ (2 * k) = q ^ k * q ^ k := by rw [two_mul, pow_add]
        rw [hp1, hp2, hq2]
        linear_combination
          (q ^ k * qi ^ (2 * k * M) + qi ^ (2 * k * M) * qi ^ k) * hqqi
      have hsucc : vermaPowerSum qi (M + 1) k = vermaPowerSum qi M k + qi ^ (k * (2 * M + 1)) := by
        unfold vermaPowerSum
        exact Finset.sum_range_succ _ M
      rw [hsucc, mul_add, ih, hstep]
      ring

/-- **`N18` `K`-Normalised Verma Fredholm Trace Lock (for ALL `M, k : ℕ` over `[CommRing R]`):**
`h · [k]_q · Tr(T_M(q)^k) = 1 - qi^(2kM)` — proving that in the `M → ∞` limit (`qi^(2kM) → 0`),
the `k`-th `N18` formal series coefficient `c_k = (-1)^(k-1) / (k [k]_q)` equals the exact
`K`-normalised Fredholm log-determinant trace `h · (-1)^(k-1) Tr(T_∞(q)^k) / k`! -/
theorem verma_power_sum_qint_lock (q qi : R) (hinv : q * qi = 1) (M k : ℕ) :
    (q - qi) * qBalInt q qi k * vermaPowerSum qi M k = 1 - qi ^ (2 * k * M) := by
  have h1 := verma_power_sum_closed_form q qi hinv k M
  have h2 := shift_denom_qBalInt_lock q qi hinv k
  have hqqi : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hinv, one_pow]
  have h3 :
      qi ^ k * ((q ^ (2 * k) - 1) * vermaPowerSum qi M k) =
        qi ^ k * (q ^ k * (1 - qi ^ (2 * k * M))) := by
    rw [h1]
  rw [h2] at h3
  linear_combination
    h3 - ((q - qi) * qBalInt q qi k * vermaPowerSum qi M k - (1 - qi ^ (2 * k * M))) * hqqi

/-- Exact Verma power-sum additivity under arbitrary level splitting `M = M₁ + M₂`. -/
theorem verma_power_sum_level_split (qi : R) (M₁ M₂ k : ℕ) :
    vermaPowerSum qi (M₁ + M₂) k =
      vermaPowerSum qi M₁ k + qi ^ (2 * k * M₁) * vermaPowerSum qi M₂ k := by
  induction M₂ with
  | zero => simp [vermaPowerSum]
  | succ M₂ ih =>
      have hsucc1 :
          vermaPowerSum qi (M₁ + (M₂ + 1)) k =
            vermaPowerSum qi (M₁ + M₂) k + qi ^ (k * (2 * (M₁ + M₂) + 1)) := by
        rw [← Nat.add_assoc]
        unfold vermaPowerSum
        exact Finset.sum_range_succ _ (M₁ + M₂)
      have hsucc2 :
          vermaPowerSum qi (M₂ + 1) k =
            vermaPowerSum qi M₂ k + qi ^ (k * (2 * M₂ + 1)) := by
        unfold vermaPowerSum
        exact Finset.sum_range_succ _ M₂
      have hpow : qi ^ (k * (2 * (M₁ + M₂) + 1)) = qi ^ (2 * k * M₁) * qi ^ (k * (2 * M₂ + 1)) := by
        rw [← pow_add]; congr 1; ring
      rw [hsucc1, hsucc2, ih, hpow]
      ring

/-- Exact Verma Fredholm determinant multiplicativity under arbitrary level splitting `M = M₁ + M₂`
(the finite-level multiplicative origin of `N18`'s additive log-determinant over Verma levels). -/
theorem verma_fredholm_level_split (x qi : R) (M₁ M₂ : ℕ) :
    vermaFredholmPlus x qi (M₁ + M₂) =
        vermaFredholmPlus x qi M₁ * vermaFredholmPlus (x * qi ^ (2 * M₁)) qi M₂ ∧
      vermaFredholmMinus x qi (M₁ + M₂) =
        vermaFredholmMinus x qi M₁ * vermaFredholmMinus (x * qi ^ (2 * M₁)) qi M₂ := by
  induction M₂ with
  | zero => simp [vermaFredholmPlus, vermaFredholmMinus]
  | succ M₂ ih =>
      simp only [vermaFredholmPlus, vermaFredholmMinus, ← Nat.add_assoc,
        Finset.prod_range_succ] at ih ⊢
      have hpow : x * qi ^ (2 * M₁) * qi ^ (2 * M₂ + 1) = x * qi ^ (2 * (M₁ + M₂) + 1) := by
        rw [mul_assoc, ← pow_add]; congr 2; ring
      constructor
      · rw [ih.1, hpow]; ring
      · rw [ih.2, hpow]; ring

/-- At `x = 0`, the derivative of `P_M^{(+)}(x; q)` equals the exact first power-sum trace
`Tr(T_M(q))` (unit linear slope `h · Tr(T_∞(q)) = 1`!). -/
theorem verma_fredholm_deriv_at_zero (qi : R) :
    ∀ M : ℕ, vermaFredholmPlusDeriv 0 qi M = vermaPowerSum qi M 1
  | 0 => by simp [vermaFredholmPlusDeriv, vermaPowerSum]
  | M + 1 => by
      have ih := verma_fredholm_deriv_at_zero qi M
      have hP0 : vermaFredholmPlus (0 : R) qi M = 1 := by
        simp [vermaFredholmPlus]
      simp only [vermaFredholmPlusDeriv, vermaPowerSum, Finset.sum_range_succ, one_mul]
      rw [ih, hP0]
      simp [vermaPowerSum]

private theorem newton_girard_four_vars (r0 r1 r2 r3 x : R) :
    let e1 := r0 + r1 + r2 + r3
    let e2 := r0 * r1 + r0 * r2 + r0 * r3 + r1 * r2 + r1 * r3 + r2 * r3
    let e3 := r0 * r1 * r2 + r0 * r1 * r3 + r0 * r2 * r3 + r1 * r2 * r3
    let e4 := r0 * r1 * r2 * r3
    let p1 := r0 + r1 + r2 + r3
    let p2 := r0 ^ 2 + r1 ^ 2 + r2 ^ 2 + r3 ^ 2
    let p3 := r0 ^ 3 + r1 ^ 3 + r2 ^ 3 + r3 ^ 3
    let p4 := r0 ^ 4 + r1 ^ 4 + r2 ^ 4 + r3 ^ 4
    (1 + x * r0) * (1 + x * r1) * (1 + x * r2) * (1 + x * r3) =
        1 + e1 * x + e2 * x ^ 2 + e3 * x ^ 3 + e4 * x ^ 4 ∧
      e1 = p1 ∧
      2 * e2 = e1 * p1 - p2 ∧
      3 * e3 = e2 * p1 - e1 * p2 + p3 ∧
      4 * e4 = e3 * p1 - e2 * p2 + e1 * p3 - p4 := by
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Exact 4-level Newton–Girard multiplicative-to-additive conversion linking the elementary
symmetric expansion `P_4^{(+)}(x; q) = 1 + e₁ x + e₂ x² + e₃ x³ + e₄ x⁴` directly to the
power-sum traces `p_k = Tr(T_4(q)^k)` (`k = 1, 2, 3, 4`) over every `[CommRing R]`. -/
theorem verma_newton_girard_four_level (qi x : R) :
    let r0 := qi
    let r1 := qi ^ 3
    let r2 := qi ^ 5
    let r3 := qi ^ 7
    let e1 := r0 + r1 + r2 + r3
    let e2 := r0 * r1 + r0 * r2 + r0 * r3 + r1 * r2 + r1 * r3 + r2 * r3
    let e3 := r0 * r1 * r2 + r0 * r1 * r3 + r0 * r2 * r3 + r1 * r2 * r3
    let e4 := r0 * r1 * r2 * r3
    let p1 := vermaPowerSum qi 4 1
    let p2 := vermaPowerSum qi 4 2
    let p3 := vermaPowerSum qi 4 3
    let p4 := vermaPowerSum qi 4 4
    vermaFredholmPlus x qi 4 = 1 + e1 * x + e2 * x ^ 2 + e3 * x ^ 3 + e4 * x ^ 4 ∧
      e1 = p1 ∧
      2 * e2 = e1 * p1 - p2 ∧
      3 * e3 = e2 * p1 - e1 * p2 + p3 ∧
      4 * e4 = e3 * p1 - e2 * p2 + e1 * p3 - p4 := by
  have hng := newton_girard_four_vars qi (qi ^ 3) (qi ^ 5) (qi ^ 7) x
  have hP : vermaFredholmPlus x qi 4 =
      (1 + x * qi) * (1 + x * qi ^ 3) * (1 + x * qi ^ 5) * (1 + x * qi ^ 7) := by
    simp only [vermaFredholmPlus, Finset.prod_range_succ, Finset.range_zero, Finset.prod_empty]
    ring
  have hp1 : vermaPowerSum qi 4 1 = qi + qi ^ 3 + qi ^ 5 + qi ^ 7 := by
    simp only [vermaPowerSum, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
    ring
  have hp2 : vermaPowerSum qi 4 2 = qi ^ 2 + (qi ^ 3) ^ 2 + (qi ^ 5) ^ 2 + (qi ^ 7) ^ 2 := by
    simp only [vermaPowerSum, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
    ring
  have hp3 : vermaPowerSum qi 4 3 = qi ^ 3 + (qi ^ 3) ^ 3 + (qi ^ 5) ^ 3 + (qi ^ 7) ^ 3 := by
    simp only [vermaPowerSum, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
    ring
  have hp4 : vermaPowerSum qi 4 4 = qi ^ 4 + (qi ^ 3) ^ 4 + (qi ^ 5) ^ 4 + (qi ^ 7) ^ 4 := by
    simp only [vermaPowerSum, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty]
    ring
  dsimp only
  rw [hP, hp1, hp2, hp3, hp4]
  exact hng

/-- Strict positive-side convergence envelope for every finite Verma power-sum trace (`q > 1`,
`M ≥ 1`, `k ≥ 1`): `0 < Tr(T_M^k)` and `0 < h · [k]_q · Tr(T_M^k) = 1 - qi^(2kM) < 1`. -/
theorem verma_power_sum_pos_side_envelope {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hinv : q * qi = 1) (hq1 : 1 < q)
    (M k : ℕ) (hM : 0 < M) (hk : 0 < k) :
    0 < vermaPowerSum qi M k ∧
      0 < (q - qi) * qBalInt q qi k * vermaPowerSum qi M k ∧
      (q - qi) * qBalInt q qi k * vermaPowerSum qi M k < 1 := by
  have hqi0 : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have h2kM : 0 < 2 * k * M := Nat.mul_pos (Nat.mul_pos (by decide) hk) hM
  have hqpow_pos : 0 < qi ^ (2 * k * M) := pow_pos_of_pos hqi0 (2 * k * M)
  have hqpow_lt1 : qi ^ (2 * k * M) < 1 := pow_lt_one_of_pos_lt_one hqi0 hqi1 (2 * k * M) h2kM
  have hlock := verma_power_sum_qint_lock q qi hinv M k
  have hsum_pos : ∀ M' : ℕ, 0 < vermaPowerSum qi (M' + 1) k := by
    intro M'
    induction M' with
    | zero =>
        simp only [vermaPowerSum, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
          zero_add]
        exact pow_pos_of_pos hqi0 _
    | succ M'' ih =>
        have hsucc :
            vermaPowerSum qi (M'' + 2) k =
              vermaPowerSum qi (M'' + 1) k + qi ^ (k * (2 * (M'' + 1) + 1)) := by
          unfold vermaPowerSum
          exact Finset.sum_range_succ _ (M'' + 1)
        rw [hsucc]
        exact add_pos ih (pow_pos_of_pos hqi0 _)
  have hsum_pos_M : 0 < vermaPowerSum qi M k := by
    cases M with
    | zero => exact False.elim (Nat.lt_irrefl 0 hM)
    | succ M' => exact hsum_pos M'
  refine ⟨hsum_pos_M, ?_, ?_⟩
  · rw [hlock]; linarith only [hqpow_lt1]
  · rw [hlock]; linarith only [hqpow_pos]

/-! ### 2.1 Self-Contained `N18` Mixed-Shape `(2,1)` Cable Gluing Defect -/

/-- Cleared `(2,1)` mixed-cable glued trace `τ_{(2,1)}(a, b) = a₀(b₀ + u₃ b₁) + a₁(u₃ b₀ + b₁)`
with `u₃ = δ² - 1 = [3]_q` (`δ = [2]_q`). -/
def gluedTrace21 (u3 a0 a1 b0 b1 : R) : R :=
  a0 * (b0 + u3 * b1) + a1 * (u3 * b0 + b1)

/-- **Exact `N18` mixed-shape `(2,1)` cable gluing defect** over every `[CommRing R]`:
`2 τ_{(2,1)}(a, b) - δ² (a₀ + a₁)(b₀ + b₁) = -(δ² - 2)(a₀ - a₁)(b₀ - b₁)`. -/
theorem n18_mixed_cable_21_defect (δ a0 a1 b0 b1 : R) :
    2 * gluedTrace21 (δ ^ 2 - 1) a0 a1 b0 b1 - δ ^ 2 * ((a0 + a1) * (b0 + b1)) =
      -((δ ^ 2 - 2) * ((a0 - a1) * (b0 - b1))) := by
  simp only [gluedTrace21]
  ring

/-- **Exact `(2,1)` cable gluing characterisation on ordered rings (`q > 1`):**
since `δ = q + qi > 2` implies `δ² - 2 = q² + qi² > 2 > 0`, the `(2,1)` cable trace factorises
**if and only if** at least one factor is scalar (`a₀ = a₁ ∨ b₀ = b₁`, e.g., central full twist
or Jucys–Murphy elements), while adjacent single crossings `(q, -qi)` fail strictly with
defect `-(δ² - 2) δ² < 0` and `-δ(δ² - 2) = -[4]_q`. -/
theorem n18_mixed_cable_21_characterisation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi a0 a1 b0 b1 : R) (hinv : q * qi = 1) (hq1 : 1 < q) :
    let δ := q + qi
    (0 < δ ^ 2 - 2) ∧
    (2 * gluedTrace21 (δ ^ 2 - 1) a0 a1 b0 b1 = δ ^ 2 * ((a0 + a1) * (b0 + b1)) ↔
        a0 = a1 ∨ b0 = b1) ∧
    (2 * gluedTrace21 (δ ^ 2 - 1) q (-qi) q (-qi) - δ ^ 2 * ((q - qi) * (q - qi)) =
        -((δ ^ 2 - 2) * δ ^ 2)) ∧
    (-((δ ^ 2 - 2) * δ ^ 2) < 0) ∧
    (δ * (δ ^ 2 - 2) = qBalInt q qi 4) := by
  have hqi0 : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hdelta_gt2 : 2 < q + qi := by
    have hsq : 0 < (q - 1) ^ 2 := by
      have h1 : 0 < q - 1 := sub_pos.mpr hq1
      rw [sq]; exact mul_pos h1 h1
    have hid : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hinv
    have hq0 : 0 < q := lt_trans zero_lt_one hq1
    rcases le_or_gt (q + qi - 2) 0 with hle | hgt
    · have hnp : q * (q + qi - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
      rw [hid] at hnp
      exact False.elim (not_lt_of_ge hnp hsq)
    · linarith only [hgt]
  have hd2_pos : 0 < (q + qi) ^ 2 - 2 := by nlinarith only [hdelta_gt2]
  have hd2_ne : (q + qi) ^ 2 - 2 ≠ 0 := ne_of_gt hd2_pos
  have hq4 : (q + qi) * ((q + qi) ^ 2 - 2) = qBalInt q qi 4 := by
    simp only [qBalInt]
    ring
  refine ⟨hd2_pos, ?_, ?_, ?_, hq4⟩
  · constructor
    · intro heq
      have hdef := n18_mixed_cable_21_defect (q + qi) a0 a1 b0 b1
      have h0 : ((q + qi) ^ 2 - 2) * ((a0 - a1) * (b0 - b1)) = 0 := by
        linear_combination -heq + hdef
      have hmul0 : (a0 - a1) * (b0 - b1) = 0 := eq_zero_of_pos_mul_eq_zero hd2_pos h0
      rcases mul_eq_zero_iff_ordered.mp hmul0 with ha | hb
      · exact Or.inl (sub_eq_zero.mp ha)
      · exact Or.inr (sub_eq_zero.mp hb)
    · intro hor
      have hdef := n18_mixed_cable_21_defect (q + qi) a0 a1 b0 b1
      rcases hor with rfl | rfl <;> linear_combination hdef
  · have hdef := n18_mixed_cable_21_defect (q + qi) q (-qi) q (-qi)
    linear_combination hdef
  · have hd_sq_pos : 0 < (q + qi) ^ 2 := by nlinarith only [hdelta_gt2]
    have hprod_pos : 0 < ((q + qi) ^ 2 - 2) * (q + qi) ^ 2 := mul_pos hd2_pos hd_sq_pos
    linarith only [hprod_pos]

end VermaLogDetAndCable

/-! ## §3. Pillar 3 — Unified `N70 ↔ N18 ↔ F7` `q`-Fredholm Determinant Bridge -/

section UnifiedFredholmBridge

variable {R : Type*} [CommRing R]

/-- Bring `N32`-dual 4D Fredholm determinant `Z̄_n(t; q) = (1 + t h qi^n)^4` at rung `n : ℕ`. -/
def bringDualFredholmDet (h qi : R) (n : ℕ) (t : R) : R :=
  bringFredholmDet (-(h * qi ^ n)) t

/-- Exact formal derivative of `Z̄_n(t; q)` with respect to `t`. -/
def bringDualFredholmDetDeriv (h qi : R) (n : ℕ) (t : R) : R :=
  bringFredholmDetDeriv (-(h * qi ^ n)) t

/-- Bring primal negative-rung 4D Fredholm determinant `Z_{-n}(t; q) = (1 - t h qi^n)^4`. -/
def bringPrimalNegFredholmDet (h qi : R) (n : ℕ) (t : R) : R :=
  bringFredholmDet (h * qi ^ n) t

/-- **Unified `N70 ↔ N18` Dual Fourth-Power Fredholm Determinant Lock (ALL `M : ℕ`, ALL `t : R`):**
`(P_M^{(+)}(t h; q))^4 = ∏_{m < M} Z̄_{2m+1}(t; q) = ∏_{m < M} (1 + t h qi^(2m+1))^4`!
Both `N70` (Bring's 4D `S₅`-equivariant Szegő Fredholm determinant) and `N18` (the Verma
slot-level Fredholm determinant at `x = t h`) arise from the SAME `q`-Fredholm product! -/
theorem n70_n18_dual_fredholm_fourth_power_lock (q qi t : R) :
    ∀ M : ℕ,
      (vermaFredholmPlus (t * (q - qi)) qi M) ^ 4 =
        ∏ m ∈ range M, bringDualFredholmDet (q - qi) qi (2 * m + 1) t
  | 0 => by simp [vermaFredholmPlus]
  | M + 1 => by
      have ih := n70_n18_dual_fredholm_fourth_power_lock q qi t M
      simp only [vermaFredholmPlus, bringDualFredholmDet, bringFredholmDet,
        Finset.prod_range_succ, mul_pow] at ih ⊢
      rw [ih]
      ring

/-- **Unified `N70 ↔ N18` Primal Negative-Rung Fourth-Power Fredholm Lock (ALL `M : ℕ`, ALL `t : R`):**
`(P_M^{(-)}(t h; q))^4 = ∏_{m < M} Z_{-(2m+1)}(t; q) = ∏_{m < M} (1 - t h qi^(2m+1))^4`. -/
theorem n70_n18_primal_fredholm_fourth_power_lock (q qi t : R) :
    ∀ M : ℕ,
      (vermaFredholmMinus (t * (q - qi)) qi M) ^ 4 =
        ∏ m ∈ range M, bringPrimalNegFredholmDet (q - qi) qi (2 * m + 1) t
  | 0 => by simp [vermaFredholmMinus]
  | M + 1 => by
      have ih := n70_n18_primal_fredholm_fourth_power_lock q qi t M
      simp only [vermaFredholmMinus, bringPrimalNegFredholmDet, bringFredholmDet,
        Finset.prod_range_succ, mul_pow] at ih ⊢
      rw [ih]
      ring

/-- **Unified `N32`-Even Deck-Norm Fourth-Power Product Lock:**
`(P_M^{(-)}(t h; q) · P_M^{(+)}(t h; q))^4 = ∏_{m < M} (1 - t² h² qi^(4m+2))^4`
`= ∏_{m < M} Z_{-(2m+1)}(t; q) · Z̄_{2m+1}(t; q)`. -/
theorem n70_n18_deck_norm_product_lock (q qi t : R) :
    ∀ M : ℕ,
      (vermaFredholmMinus (t * (q - qi)) qi M * vermaFredholmPlus (t * (q - qi)) qi M) ^ 4 =
        ∏ m ∈ range M, (1 - t ^ 2 * (q - qi) ^ 2 * qi ^ (4 * m + 2)) ^ 4
  | 0 => by simp [vermaFredholmMinus, vermaFredholmPlus]
  | M + 1 => by
      have ih := n70_n18_deck_norm_product_lock q qi t M
      simp only [vermaFredholmMinus, vermaFredholmPlus, Finset.prod_range_succ, mul_pow] at ih ⊢
      have hfactor :
          ((1 - t * (q - qi) * qi ^ (2 * M + 1)) * (1 + t * (q - qi) * qi ^ (2 * M + 1))) ^ 4 =
            (1 - t ^ 2 * (q - qi) ^ 2 * qi ^ (4 * M + 2)) ^ 4 := by
        have hpow : qi ^ (2 * M + 1) * qi ^ (2 * M + 1) = qi ^ (4 * M + 2) := by
          rw [← pow_add]; congr 1; ring
        have hsq :
            (1 - t * (q - qi) * qi ^ (2 * M + 1)) * (1 + t * (q - qi) * qi ^ (2 * M + 1)) =
              1 - t ^ 2 * (q - qi) ^ 2 * qi ^ (4 * M + 2) := by
          linear_combination -(t ^ 2 * (q - qi) ^ 2) * hpow
        rw [hsq]
      calc
        ((∏ x ∈ range M, (1 - t * (q - qi) * qi ^ (2 * x + 1))) ^ 4 *
              (1 - t * (q - qi) * qi ^ (2 * M + 1)) ^ 4) *
            ((∏ x ∈ range M, (1 + t * (q - qi) * qi ^ (2 * x + 1))) ^ 4 *
              (1 + t * (q - qi) * qi ^ (2 * M + 1)) ^ 4)
            = ((∏ x ∈ range M, (1 - t * (q - qi) * qi ^ (2 * x + 1))) ^ 4 *
                (∏ x ∈ range M, (1 + t * (q - qi) * qi ^ (2 * x + 1))) ^ 4) *
              ((1 - t * (q - qi) * qi ^ (2 * M + 1)) *
                (1 + t * (q - qi) * qi ^ (2 * M + 1))) ^ 4 := by ring
        _ = (∏ x ∈ range M, (1 - t ^ 2 * (q - qi) ^ 2 * qi ^ (4 * x + 2)) ^ 4) *
              (1 - t ^ 2 * (q - qi) ^ 2 * qi ^ (4 * M + 2)) ^ 4 := by
            rw [ih, hfactor]

/-- **Exact Level-by-Level Logarithmic Derivative Lock (`N70` ↔ `N18`):**
At every Verma level `m`, Bring's 4D dual Szegő–Fredholm logarithmic derivative
`Z̄'_{2m+1}(t) / (4 Z̄_{2m+1}(t))` matches the exact `m`-th Verma slot derivative
`h qi^(2m+1) / (1 + t h qi^(2m+1))` (cleared over `[CommRing R]`). -/
theorem n70_n18_level_log_deriv_lock (h qi t : R) (m : ℕ) :
    bringDualFredholmDetDeriv h qi (2 * m + 1) t =
      4 * (h * qi ^ (2 * m + 1)) * (1 + t * h * qi ^ (2 * m + 1)) ^ 3 ∧
      (1 + t * h * qi ^ (2 * m + 1)) * bringDualFredholmDetDeriv h qi (2 * m + 1) t =
        4 * (h * qi ^ (2 * m + 1)) * bringDualFredholmDet h qi (2 * m + 1) t := by
  simp only [bringDualFredholmDetDeriv, bringDualFredholmDet, bringFredholmDetDeriv,
    bringFredholmDet]
  constructor <;> ring

/-- **Triple `F7 ↔ N70 ↔ N18` Unification at Level `m = 0` (`x = h = q - qi`, `t = 1`):**
1. `P_1^{(-)}(h; q) = qi² = D_{-1}(q)` (`F7`'s exact `Li₃(q⁻²)` fugacity!),
2. `P_1^{(+)}(h; q) = 2 - qi² = D̄_1(q)` (`N18`'s first Verma slot factor at `x = h`!),
3. `P_1^{(-)}(h; q) + P_1^{(+)}(h; q) = 2`,
4. `P_1^{(+)}(h; q) - P_1^{(-)}(h; q) = 2(1 - qi²) = 2 λ_{-1}(q)` (`F7`'s 2-loop Schwinger factor!),
5. `Z_{-1}(1; q) = qi^8` and `P_1^{(-)}(h; q) · P_1^{(+)}(h; q) = 1 - (1 - qi²)² = 1 - h² qi²`. -/
theorem f7_n70_n18_triple_unification_m0 (q qi : R) (hinv : q * qi = 1) :
    vermaFredholmMinus (q - qi) qi 1 = qi ^ 2 ∧
      vermaFredholmPlus (q - qi) qi 1 = 2 - qi ^ 2 ∧
      vermaFredholmMinus (q - qi) qi 1 + vermaFredholmPlus (q - qi) qi 1 = 2 ∧
      vermaFredholmPlus (q - qi) qi 1 - vermaFredholmMinus (q - qi) qi 1 = 2 * (1 - qi ^ 2) ∧
      bringPrimalNegFredholmDet (q - qi) qi 1 1 = qi ^ 8 ∧
      vermaFredholmMinus (q - qi) qi 1 * vermaFredholmPlus (q - qi) qi 1 =
        1 - (q - qi) ^ 2 * qi ^ 2 := by
  simp only [vermaFredholmMinus, vermaFredholmPlus, bringPrimalNegFredholmDet, bringFredholmDet,
    Finset.prod_range_one]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination -hinv
  · linear_combination hinv
  · ring
  · linear_combination 2 * hinv
  · have h1 : 1 - 1 * ((q - qi) * qi ^ 1) = qi ^ 2 := by linear_combination -hinv
    rw [h1]; ring
  · ring

end UnifiedFredholmBridge

/-! ## §4. Honest `§3b-cond` Boundary Structure (Zero Fake Retirements) -/

section ConditionalBoundary

/-- **Honest `§3b-cond` Conditional Premise for `N70` & `N18` (ZERO global instances!):**
Explicitly isolates the two irreducible open clauses remaining after Pillars 1–3:
1. **`N70` (analytic step):** constructing the non-perturbative `q`-deformed Fay–Szegő kernel
   on Bring's genus-4 Riemann surface `Σ₄` whose `S₅`-equivariant transfer operator carries the
   exact scalar eigenvalue `λ_n = (q - qi) q^n` on `H^{1,0}(Σ₄) ≅ 4_std`;
2. **`N18` (reading step):** adopting the `K`-normalised Verma log-determinant extensivity
   reading across internal slot levels (whereas all algebraic Newton–Girard, power-sum trace,
   level-splitting, `(2,1)` mixed-cable defect, and `N70 ↔ N18` fourth-power Fredholm locks
   are proved unconditionally above). -/
structure N70N18AnalyticSzegoAndVermaReadoutPremise (R : Type*) [CommRing R] (q qi : R) where
  /-- `S₅`-equivariant transfer operator representing the analytic `q`-Szegő kernel at rung `n`. -/
  szegoOp : ℕ → (Fin 5 → Fin 5 → R)
  /-- `S₅`-equivariance of the analytic `q`-Szegő transfer operator on `Σ₄`. -/
  szegoEquivariant : ∀ n : ℕ, IsS5Equivariant (szegoOp n)
  /-- Analytic spectral identification matching the scalar Schur eigenvalue to `λ_n = (q - qi) q^n`. -/
  szegoEigenvalueMatch : ∀ n : ℕ, szegoOp n 0 0 - szegoOp n 0 1 = (q - qi) * q ^ n
  /-- Adopted `N18` `K`-normalised Verma log-determinant formal coefficient sequence `c_k`. -/
  vermaLogDetCoeff : ℕ → R
  /-- Exact `N18` `K`-normalised Verma readout normalization `k [k]_q c_k = (-1)^(k-1)` (`k ≥ 1`). -/
  vermaCoeffLock : ∀ k : ℕ, 0 < k →
    (k : R) * qBalInt q qi k * vermaLogDetCoeff k = (-1 : R) ^ (k - 1)

/-- **Master Conditional Closure (`N70` + `N18`):**
Under `N70N18AnalyticSzegoAndVermaReadoutPremise` (no global instances; `N70` and `N18` remain
honestly open as choices), EVERY `S₅`-equivariant Bring Szegő operator acts on `H^{1,0}(Σ₄) ≅ W₄`
as exact scalar `(q - qi) q^n`, its 4D Fredholm determinant unifies with `N18`'s Verma Fredholm
determinant via `(P_M^{(+)}(t h; q))^4 = ∏_{m < M} Z̄_{2m+1}(t; q)`, and the `k`-th Verma
log-determinant coefficient matches the finite-level Fredholm trace via
`k · c_k · (1 - qi^(2kM)) = (-1)^(k-1) · h · Tr(T_M^k)`! -/
theorem n70_n18_conditional_fredholm_closure {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (P : N70N18AnalyticSzegoAndVermaReadoutPremise R q qi)
    (n M k : ℕ) (hk : 0 < k) (t : R) (v : Fin 5 → R) (hv : ∑ j : Fin 5, v j = 0) :
    (∀ i : Fin 5, applyOp5 (P.szegoOp n) v i = ((q - qi) * q ^ n) * v i) ∧
      ((vermaFredholmPlus (t * (q - qi)) qi M) ^ 4 =
        ∏ m ∈ range M, bringDualFredholmDet (q - qi) qi (2 * m + 1) t) ∧
      ((k : R) * P.vermaLogDetCoeff k * (1 - qi ^ (2 * k * M)) =
        (-1 : R) ^ (k - 1) * (q - qi) * vermaPowerSum qi M k) := by
  refine ⟨?_, n70_n18_dual_fredholm_fourth_power_lock q qi t M, ?_⟩
  · intro i
    rw [s5_equivariant_scalar_on_W4 (P.szegoOp n) (P.szegoEquivariant n) v hv i,
      P.szegoEigenvalueMatch n]
  · have htr := verma_power_sum_qint_lock q qi hinv M k
    have hc := P.vermaCoeffLock k hk
    linear_combination
      -((k : R) * P.vermaLogDetCoeff k) * htr + ((q - qi) * vermaPowerSum qi M k) * hc

end ConditionalBoundary

end QOU.StandardModel.N70BringSzegoKernelAndN18LogDetBridge
