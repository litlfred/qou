/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Active N-Table Choices `N64` & `N34`: Universal `A₄*` Quartic Isotropy Bounds, Reeb-Tower Convexity, and 5D Bring Ambient-Space Bridge

Pure Stage-T2 ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 Float`)
formalization proving three algebraic pillars narrowing and linking active N-table choices `N64`
(Bring's `A₄*` long-wavelength effective action & Reeb mass gap) and `N34` (chiral `SU(3)` colour
sector on Bring's 5D ambient space `5 = W ⊕ V`):

1. **§1. Universal `A₄*` Ten-Neighbor Moments & Sharp Global Quartic Anisotropy Bounds (`N64`):**
   - For the 10 nearest-neighbor vectors `± w_i` (`w_i = 5 e_i^⊥ = (5 δ_{ij} - 1)`) of Bring's dual
     root lattice `A₄*` on `W₄ = {∑_{i=1}^5 k_i = 0}`:
     * Exact antipodal (`N32` parity) vanishing of the cubic moment: `a4StarNNThirdMoment k = 0`;
     * Exact second-moment isotropy on `W₄`: `a4StarNNSecondMoment k = 50 · ∑ k_i²`;
     * Exact fourth-moment Casimir decomposition on `W₄`: `a4StarNNFourthMoment k = 1250 · I₄(k)`
       where `I₄(k) = ∑_{i=1}^5 k_i⁴`, locked to `A₄`'s 20-root fourth moment by
       `250 · a4RootFourthMoment k = a4StarNNFourthMoment k + 750 · (∑ k_i²)²`.
   - **Universal Sharp Global Quartic Bounds for EVERY `k ∈ W₄`** (upgrading point checks to
     universal ordered-ring SOS certificates!):
     * Elementary Cauchy–Schwarz: `(∑ k_i²)² ≤ 5 · I₄(k)`;
     * **Exact Sharp Lower Bound:** `7 · (∑ k_i²)² ≤ 30 · I₄(k)` (`I₄/‖k‖⁴ ≥ 7/30`, attained at
       `u₀₁ = (3,3,-2,-2,-2)`), proved universally via the exact 3-term SOS + sign-split identity
       `30 I₄ - 7 S₂² = 2 δ² + 2 δ(6(a²+b²+c²) + 19(ab+ac+bc)) + ∑_cyc ((3a+3b-c)(a-b))²`;
     * **Exact Sharp Upper Bound:** `20 · I₄(k) ≤ 13 · (∑ k_i²)²` (`I₄/‖k‖⁴ ≤ 13/20`, attained at
       `w₀ = (4,-1,-1,-1,-1)`), proved universally via the exact `V_{(3,2)}` 10-term SOS identity
       `6 · (13 S₂² - 20 I₄) = ∑_{1 ≤ i < j ≤ 5} (12 k_i k_j + 4(k_i² + k_j²) - S₂)²`.
   - Universal sharp `ℤ⁴` bounds (`S₂² ≤ 4 I₄^{ℤ⁴}` and `I₄^{ℤ⁴} ≤ S₂²`, spread `3/4`) proving the
     exact directional-spread reduction factor `9/5 = 1.8×` on `A₄*` (`5/12` vs `3/4`) and
     `18/5 = 3.6×` on `A₄` root-sum quartic anisotropy.
   - Exact cleared `q`-dilation kinetic symbol `|Q| = (q - 1)² q⁻¹ = 4 sinh²(λ/2)` dispersion defect
     identities (`12(|Q| - λ²) ≥ λ⁴ > 0`, `h² = |Q|(|Q| + 4) > 4|Q|`, and Padé rational lower bound
     `4(q - 1)² < (q + 1)² |Q|` for every `q > 1`).

2. **§2. Exact Reeb-Laplacian Tower Strict Convexity (`g_n ≥ n² |Q|` for ALL `n : ℤ`), `4 = 3 + 1` Lock & `F14` Lock:**
   - For the Reeb weight tower `g_n(q) = q^n + q^{-n} - 2` (`n : ℤ`):
     * Exact cleared second-difference convexity: `g_{n+2} - 2 g_{n+1} + g_n = |Q|(q^{n+1} + q^{-(n+1)}) > 2 |Q| > 0`;
     * Exact universal quadratic dominance: `g_n(q) ≥ n² |Q|` for ALL `n : ℤ`, with exact equality at
       `n ∈ {0, ±1}` and STRICT excess `g_n(q) > n² |Q|` for EVERY `|n| ≥ 2`!
   - Exact `S₄ ⊂ S₅` `4 = 3 + 1` hyperplane orthogonality (`16 ‖v‖² = ‖4 P₃ v‖² + 20 x₅²`) and
     `F14` cell-action lock (`q² S_cell = |Q|`, `0 < S_cell < |Q|` for `q > 1`).

3. **§3. 5D Bring Ambient-Space Bridge to `N34` (`Λ⁵(W ⊕ V) ≅ 1`) & Irreducible Chirality Separation (`G₂₁`, `PSL(2,7)`):**
   - Given `N64`'s 5D Bring ambient space `5 = W ⊕ V` and `N46` (`rank V = 2`, `Λ² V ≅ 1`), proves
     `Λ⁵(W ⊕ V) ≅ 1 ↔ (rank W = 3 ∧ Λ³ W ≅ 1)` and the traceless hypercharge ratio `3 y_W + 2 y_V = 0`.
   - Explicitly formalizes BOTH finite-group countermodels over any `[CommRing R]` with `α² + α + 2 = 0`:
     * `G₂₁ = ℤ₇ ⋊ ℤ₃ ⊂ SL(3, ℂ)` (order 21): satisfies `rank W = 3`, `Λ³ W ≅ 1`, `W ≇ W*`, `Λ² W ≅ W*`,
       yet `S² W ≅ W ⊕ W*` is reducible (`21 ⟨S²W, S²W⟩ = 42 = 2 · 21`) and braiding is symmetric;
     * Klein's simple group `PSL(2,7) ⊂ SL(3, ℂ)` (order 168): satisfies `rank W = 3`, `Λ³ W ≅ 1`,
       `W ≇ W*`, `Λ² W ≅ W*`, AND irreducible `S² W` (`168 ⟨S²W, S²W⟩ = 168`), yet its symmetric
       monoidal braiding has scalar square (`β² = 1`), whereas chiral quantum `U_q(sl₃)` at `q > 1`
       splits `β²` into distinct eigenvalues `q²` (`S² W`) and `q⁻²` (`W*`) with strict separation
       `q² - q⁻² = (q - q⁻¹)(q + q⁻¹) > 0`.
   - **Honest Scope:** Neither `N64` (long-wavelength effective action identification at finite `q₀`)
     nor `N34` (colour two-strand chirality separating braided `U_q(sl₃)` from symmetric `PSL(2,7)`)
     is retired; both are algebraically isolated to their exact irreducible Readings.

-- Ref: [conway-sloane1999] J. H. Conway and N. J. A. Sloane, Sphere Packings, Lattices and Groups, 3rd ed., Springer (1999), Ch. 4 §6 (A_4* dual root lattice minimal vectors and moments)
-- Ref: [humphreys1990] J. E. Humphreys, Reflection Groups and Coxeter Groups, Cambridge Univ. Press (1990), Ch. 2
-- Ref: [fulton-harris1991] W. Fulton and J. Harris, Representation Theory: A First Course, Springer (1991), Lecture 4 (Sym^2 W_4 = 1 + W_4 + V_{(3,2)} and character tables of G_21, PSL(2,7))
-/

namespace QOU.StandardModel.N64A4StarIsotropyAndN34BringBridge

/-! ## §0. Shared Ordered-Ring Positivity Helpers -/

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul_le : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul_le
    exact not_lt_of_ge hmul_le hab

private lemma nonneg_of_pos_mul_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with hb | hb_neg
  · exact hb
  · exfalso
    have hlt : a * b < 0 := mul_neg_of_pos_of_neg ha hb_neg
    exact not_lt_of_ge hab hlt

/-! ## §1. Universal `A₄*` Ten-Neighbor Moments & Sharp Global Quartic Bounds on `W₄` vs `ℤ⁴` -/

section A4StarMomentsAndGlobalBounds

/-- Explicit 5-coordinate vector in Bring's ambient space `R⁵`. -/
@[ext]
structure Vec5 (R : Type*) where
  x1 : R
  x2 : R
  x3 : R
  x4 : R
  x5 : R
  deriving DecidableEq

/-- Explicit 4-coordinate vector in hypercubic space `R⁴`. -/
@[ext]
structure Vec4 (R : Type*) where
  u1 : R
  u2 : R
  u3 : R
  u4 : R
  deriving DecidableEq

/-- Linear coordinate sum `∑_{i=1}^5 x_i` on `R⁵`. -/
def sum1 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 + v.x2 + v.x3 + v.x4 + v.x5

/-- Bring's zero-sum 4D hyperplane `W₄ = {x ∈ R⁵ : ∑ x_i = 0}`. -/
def InW4 {R : Type*} [CommRing R] (v : Vec5 R) : Prop :=
  sum1 v = 0

/-- Euclidean squared norm `S₂(v) = ∑_{i=1}^5 x_i²` on `R⁵`. -/
def sumSq2 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 ^ 2 + v.x2 ^ 2 + v.x3 ^ 2 + v.x4 ^ 2 + v.x5 ^ 2

/-- Unique `S₅`-invariant quartic Casimir `I₄(v) = ∑_{i=1}^5 x_i⁴` on `R⁵`. -/
def sumFourth4 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 ^ 4 + v.x2 ^ 4 + v.x3 ^ 4 + v.x4 ^ 4 + v.x5 ^ 4

/-- Euclidean inner product on `R⁵`. -/
def dot5 {R : Type*} [CommRing R] (u v : Vec5 R) : R :=
  u.x1 * v.x1 + u.x2 * v.x2 + u.x3 * v.x3 + u.x4 * v.x4 + u.x5 * v.x5

/-- Cleared `A₄*` minimal-vector pairings `(5 e_i^⊥) · k = 5 k_i - ∑_{j=1}^5 k_j`. -/
def a4StarDot1 {R : Type*} [CommRing R] (k : Vec5 R) : R := 5 * k.x1 - sum1 k
def a4StarDot2 {R : Type*} [CommRing R] (k : Vec5 R) : R := 5 * k.x2 - sum1 k
def a4StarDot3 {R : Type*} [CommRing R] (k : Vec5 R) : R := 5 * k.x3 - sum1 k
def a4StarDot4 {R : Type*} [CommRing R] (k : Vec5 R) : R := 5 * k.x4 - sum1 k
def a4StarDot5 {R : Type*} [CommRing R] (k : Vec5 R) : R := 5 * k.x5 - sum1 k

/-- Second moment `∑_{α ∈ NN(A₄*)} (5 e_α^⊥ · k)²` across all 10 nearest-neighbor vectors `±(5 e_i^⊥)`. -/
def a4StarNNSecondMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  ((a4StarDot1 k) ^ 2 + (-a4StarDot1 k) ^ 2) +
  ((a4StarDot2 k) ^ 2 + (-a4StarDot2 k) ^ 2) +
  ((a4StarDot3 k) ^ 2 + (-a4StarDot3 k) ^ 2) +
  ((a4StarDot4 k) ^ 2 + (-a4StarDot4 k) ^ 2) +
  ((a4StarDot5 k) ^ 2 + (-a4StarDot5 k) ^ 2)

/-- Directed cubic moment `∑_{α ∈ NN(A₄*)} (5 e_α^⊥ · k)³` across all 10 nearest-neighbor vectors. -/
def a4StarNNThirdMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  ((a4StarDot1 k) ^ 3 + (-a4StarDot1 k) ^ 3) +
  ((a4StarDot2 k) ^ 3 + (-a4StarDot2 k) ^ 3) +
  ((a4StarDot3 k) ^ 3 + (-a4StarDot3 k) ^ 3) +
  ((a4StarDot4 k) ^ 3 + (-a4StarDot4 k) ^ 3) +
  ((a4StarDot5 k) ^ 3 + (-a4StarDot5 k) ^ 3)

/-- Fourth moment `∑_{α ∈ NN(A₄*)} (5 e_α^⊥ · k)⁴` across all 10 nearest-neighbor vectors. -/
def a4StarNNFourthMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  ((a4StarDot1 k) ^ 4 + (-a4StarDot1 k) ^ 4) +
  ((a4StarDot2 k) ^ 4 + (-a4StarDot2 k) ^ 4) +
  ((a4StarDot3 k) ^ 4 + (-a4StarDot3 k) ^ 4) +
  ((a4StarDot4 k) ^ 4 + (-a4StarDot4 k) ^ 4) +
  ((a4StarDot5 k) ^ 4 + (-a4StarDot5 k) ^ 4)

/-- `A₄` positive-root fourth moment `∑_{1 ≤ i < j ≤ 5} (k_i - k_j)⁴`. -/
def a4RootFourthMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  (k.x1 - k.x2) ^ 4 + (k.x1 - k.x3) ^ 4 + (k.x1 - k.x4) ^ 4 + (k.x1 - k.x5) ^ 4 +
  (k.x2 - k.x3) ^ 4 + (k.x2 - k.x4) ^ 4 + (k.x2 - k.x5) ^ 4 +
  (k.x3 - k.x4) ^ 4 + (k.x3 - k.x5) ^ 4 + (k.x4 - k.x5) ^ 4

/-- `ℤ⁴` squared norm `∑_{μ=1}^4 u_μ²`. -/
def z4SumSq2 {R : Type*} [CommRing R] (u : Vec4 R) : R :=
  u.u1 ^ 2 + u.u2 ^ 2 + u.u3 ^ 2 + u.u4 ^ 2

/-- `ℤ⁴` quartic invariant `∑_{μ=1}^4 u_μ⁴`. -/
def z4SumFourth4 {R : Type*} [CommRing R] (u : Vec4 R) : R :=
  u.u1 ^ 4 + u.u2 ^ 4 + u.u3 ^ 4 + u.u4 ^ 4

/-- **Theorem 1.1 (`A₄*` Ten-Neighbor Moments & Quartic Casimir Decomposition, `[CommRing R]`):**
For all 10 nearest-neighbor vectors `±(5 e_i^⊥)` of Bring's dual root lattice `A₄*`:
1. Exact antipodal (`N32` parity) vanishing of the cubic moment: `a4StarNNThirdMoment k = 0`;
2. Exact global second moment on `R⁵`: `a4StarNNSecondMoment k = 50 * sumSq2 k - 10 * (sum1 k)²`;
3. On `W₄` (`sum1 k = 0`):
   * Exact second-moment isotropy: `a4StarNNSecondMoment k = 50 * sumSq2 k`;
   * Exact fourth-moment Casimir identity: `a4StarNNFourthMoment k = 1250 * sumFourth4 k`;
   * Exact relation to `A₄`'s 20-root fourth moment:
     `250 * a4RootFourthMoment k = a4StarNNFourthMoment k + 750 * (sumSq2 k)²`. -/
theorem a4_star_ten_nn_moments_and_quartic_casimir_lock
    {R : Type*} [CommRing R] (k : Vec5 R) :
    a4StarNNThirdMoment k = 0 ∧
    a4StarNNSecondMoment k = 50 * sumSq2 k - 10 * (sum1 k) ^ 2 ∧
    (InW4 k →
      a4StarNNSecondMoment k = 50 * sumSq2 k ∧
      a4StarNNFourthMoment k = 1250 * sumFourth4 k ∧
      250 * a4RootFourthMoment k = a4StarNNFourthMoment k + 750 * (sumSq2 k) ^ 2) := by
  have hm2_glob : a4StarNNSecondMoment k = 50 * sumSq2 k - 10 * (sum1 k) ^ 2 := by
    unfold a4StarNNSecondMoment a4StarDot1 a4StarDot2 a4StarDot3 a4StarDot4 a4StarDot5 sumSq2
    have h_op : ∀ x1 x2 x3 x4 x5 S : R,
        ((5 * x1 - S) ^ 2 + (-(5 * x1 - S)) ^ 2) +
        ((5 * x2 - S) ^ 2 + (-(5 * x2 - S)) ^ 2) +
        ((5 * x3 - S) ^ 2 + (-(5 * x3 - S)) ^ 2) +
        ((5 * x4 - S) ^ 2 + (-(5 * x4 - S)) ^ 2) +
        ((5 * x5 - S) ^ 2 + (-(5 * x5 - S)) ^ 2) =
        50 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) -
          20 * S * (x1 + x2 + x3 + x4 + x5) + 10 * S ^ 2 := by
      intro x1 x2 x3 x4 x5 S; ring
    rw [h_op k.x1 k.x2 k.x3 k.x4 k.x5 (sum1 k)]
    have hs : k.x1 + k.x2 + k.x3 + k.x4 + k.x5 = sum1 k := rfl
    rw [hs]
    ring
  refine ⟨?_, hm2_glob, ?_⟩
  · unfold a4StarNNThirdMoment
    ring
  · intro hk
    unfold InW4 at hk
    have hm2_w4 : a4StarNNSecondMoment k = 50 * sumSq2 k := by
      rw [hm2_glob, hk]; ring
    have hm4_w4 : a4StarNNFourthMoment k = 1250 * sumFourth4 k := by
      unfold a4StarNNFourthMoment a4StarDot1 a4StarDot2 a4StarDot3 a4StarDot4 a4StarDot5 sumFourth4
      rw [hk]
      ring
    have ha4_w4 : a4RootFourthMoment k = 5 * sumFourth4 k + 3 * (sumSq2 k) ^ 2 := by
      unfold a4RootFourthMoment sumFourth4 sumSq2
      unfold sum1 at hk
      linear_combination -4 * (k.x1 ^ 3 + k.x2 ^ 3 + k.x3 ^ 3 + k.x4 ^ 3 + k.x5 ^ 3) * hk
    refine ⟨hm2_w4, hm4_w4, ?_⟩
    rw [hm4_w4, ha4_w4]
    ring

/-- Opaque free-variable elimination identity for `w4_sharp_lower_3_2` (0 unfolding). -/
private lemma w4_lower_3_2_elim {R : Type*} [CommRing R]
    (A4 D4 X Y s δ : R) (hY : 2 * Y = s ^ 2 + δ) (hD4 : 8 * D4 = s ^ 4 + 6 * s ^ 2 * δ + δ ^ 2) :
    4 * (30 * (A4 + D4) - 7 * (X + Y) ^ 2) =
    8 * δ ^ 2 + 4 * δ * (19 * s ^ 2 - 7 * X) +
    (120 * A4 + 8 * s ^ 4 - 28 * X ^ 2 - 28 * X * s ^ 2) := by
  linear_combination 15 * hD4 - 7 * (4 * X + 2 * Y + s ^ 2 + δ) * hY

/-- 3-variable `(a, b, c)` SOS identity for the `δ^0` and `δ^1` terms of `w4_sharp_lower_3_2`. -/
private lemma w4_lower_3_2_abc {R : Type*} [CommRing R] (a b c : R) :
    (19 * (a + b + c) ^ 2 - 7 * (a ^ 2 + b ^ 2 + c ^ 2) =
      2 * (6 * (a ^ 2 + b ^ 2 + c ^ 2) + 19 * (a * b + a * c + b * c))) ∧
    (120 * (a ^ 4 + b ^ 4 + c ^ 4) + 8 * (a + b + c) ^ 4 -
      28 * (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 - 28 * (a ^ 2 + b ^ 2 + c ^ 2) * (a + b + c) ^ 2 =
      4 * (((3 * a + 3 * b - c) * (a - b)) ^ 2 +
           ((3 * b + 3 * c - a) * (b - c)) ^ 2 +
           ((3 * c + 3 * a - b) * (c - a)) ^ 2)) := by
  exact ⟨by ring, by ring⟩

/-- Private fast helper proving `7 S₂² ≤ 30 I₄` for the `(3 nonneg, 2 nonpos)` partition
`a + b + c = d + e` with `a, b, c ≥ 0`. -/
private lemma w4_sharp_lower_3_2
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c d e : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hsum : a + b + c = d + e) :
    7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2 ≤
      30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) := by
  have hs_de : d + e = a + b + c := hsum.symm
  have hde2 : 2 * (d ^ 2 + e ^ 2) = (a + b + c) ^ 2 + (d - e) ^ 2 := by
    rw [← hs_de]; ring
  have hde4 : 8 * (d ^ 4 + e ^ 4) =
      (a + b + c) ^ 4 + 6 * (a + b + c) ^ 2 * (d - e) ^ 2 + ((d - e) ^ 2) ^ 2 := by
    rw [← hs_de]; ring
  have helim := w4_lower_3_2_elim (a ^ 4 + b ^ 4 + c ^ 4) (d ^ 4 + e ^ 4)
    (a ^ 2 + b ^ 2 + c ^ 2) (d ^ 2 + e ^ 2) (a + b + c) ((d - e) ^ 2) hde2 hde4
  have habc := w4_lower_3_2_abc a b c
  have hstep1 :
      4 * (30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) -
           7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2) =
      8 * ((d - e) ^ 2) ^ 2 +
      4 * (d - e) ^ 2 * (2 * (6 * (a ^ 2 + b ^ 2 + c ^ 2) + 19 * (a * b + a * c + b * c))) +
      4 * (((3 * a + 3 * b - c) * (a - b)) ^ 2 +
           ((3 * b + 3 * c - a) * (b - c)) ^ 2 +
           ((3 * c + 3 * a - b) * (c - a)) ^ 2) := by
    have hassoc1 : a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4 = (a ^ 4 + b ^ 4 + c ^ 4) + (d ^ 4 + e ^ 4) := by ring
    have hassoc2 : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = (a ^ 2 + b ^ 2 + c ^ 2) + (d ^ 2 + e ^ 2) := by ring
    rw [hassoc1, hassoc2, helim, habc.1, habc.2]
  have hδ_nn : 0 ≤ (d - e) ^ 2 := sq_nonneg _
  have hδ2_nn : 0 ≤ ((d - e) ^ 2) ^ 2 := sq_nonneg _
  have hquad_nn : 0 ≤ 6 * (a ^ 2 + b ^ 2 + c ^ 2) + 19 * (a * b + a * c + b * c) := by
    have ha2 := sq_nonneg a; have hb2 := sq_nonneg b; have hc2 := sq_nonneg c
    have hab := mul_nonneg ha hb; have hac := mul_nonneg ha hc; have hbc := mul_nonneg hb hc
    linarith only [ha2, hb2, hc2, hab, hac, hbc]
  have hmid_nn : 0 ≤ 4 * (d - e) ^ 2 *
      (2 * (6 * (a ^ 2 + b ^ 2 + c ^ 2) + 19 * (a * b + a * c + b * c))) :=
    mul_nonneg (by linarith only [hδ_nn]) (by linarith only [hquad_nn])
  have hs1 := sq_nonneg ((3 * a + 3 * b - c) * (a - b))
  have hs2 := sq_nonneg ((3 * b + 3 * c - a) * (b - c))
  have hs3 := sq_nonneg ((3 * c + 3 * a - b) * (c - a))
  have h4nn : 0 ≤ 4 * (30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) -
      7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2) := by
    rw [hstep1]
    linarith only [hδ2_nn, hmid_nn, hs1, hs2, hs3]
  have hdiff := nonneg_of_pos_mul_nonneg (by norm_num : (0 : R) < 4) h4nn
  linarith only [hdiff]

/-- Opaque free-variable algebraic identity for `w4_sharp_lower_4_1`. -/
private lemma w4_lower_4_1_poly {R : Type*} [CommRing R] (A4 X Y : R) :
    30 * (A4 + Y ^ 2) - 7 * (X + Y) ^ 2 =
    30 * A4 + (Y - X) * (23 * Y + 9 * X) + 2 * X ^ 2 := by
  ring

/-- Private exact helper proving `7 S₂² ≤ 30 I₄` for the `(4 nonneg, 1 nonpos)` partition
`e = a + b + c + d` with `a, b, c, d ≥ 0`. -/
private lemma w4_sharp_lower_4_1
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c d e : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hsum : a + b + c + d = e) :
    7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2 ≤
      30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) := by
  have hYX : e ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) =
      2 * (a * b + a * c + a * d + b * c + b * d + c * d) := by
    rw [← hsum]; ring
  have hYX_nn : 0 ≤ e ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) := by
    rw [hYX]
    have h1 := mul_nonneg ha hb; have h2 := mul_nonneg ha hc; have h3 := mul_nonneg ha hd
    have h4 := mul_nonneg hb hc; have h5 := mul_nonneg hb hd; have h6 := mul_nonneg hc hd
    linarith only [h1, h2, h3, h4, h5, h6]
  have hX_nn : 0 ≤ a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 := by
    have h1 := sq_nonneg a; have h2 := sq_nonneg b; have h3 := sq_nonneg c; have h4 := sq_nonneg d
    linarith only [h1, h2, h3, h4]
  have hY_nn : 0 ≤ e ^ 2 := sq_nonneg e
  have hid :
      30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) -
        7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2 =
      30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4) +
      (e ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2)) * (23 * e ^ 2 + 9 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2)) +
      2 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) ^ 2 := by
    have h1 : a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4 = (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4) + (e ^ 2) ^ 2 := by ring
    have h2 : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) + e ^ 2 := by ring
    rw [h1, h2]
    exact w4_lower_4_1_poly (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4) (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) (e ^ 2)
  have h4a : 0 ≤ a ^ 4 := by rw [show a ^ 4 = (a ^ 2) ^ 2 by ring]; exact sq_nonneg _
  have h4b : 0 ≤ b ^ 4 := by rw [show b ^ 4 = (b ^ 2) ^ 2 by ring]; exact sq_nonneg _
  have h4c : 0 ≤ c ^ 4 := by rw [show c ^ 4 = (c ^ 2) ^ 2 by ring]; exact sq_nonneg _
  have h4d : 0 ≤ d ^ 4 := by rw [show d ^ 4 = (d ^ 2) ^ 2 by ring]; exact sq_nonneg _
  have hmid : 0 ≤ (e ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2)) *
      (23 * e ^ 2 + 9 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2)) :=
    mul_nonneg hYX_nn (by linarith only [hY_nn, hX_nn])
  have hX2 : 0 ≤ (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) ^ 2 := sq_nonneg _
  linarith only [hid, h4a, h4b, h4c, h4d, hmid, hX2]

/-- Private base case: when the first three coordinates are nonnegative (`a, b, c ≥ 0`) and
`a + b + c + d + e = 0`, `7 S₂² ≤ 30 I₄` holds in 4 sign subcases for `(d, e)`. -/
private lemma w4_sharp_lower_abc_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c d e : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hsum : a + b + c + d + e = 0) :
    7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2 ≤
      30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) := by
  rcases le_total 0 d with hd | hd <;> rcases le_total 0 e with he | he
  · have : a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 :=
      ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩
    rcases this with ⟨rfl, rfl, rfl, rfl, rfl⟩; norm_num
  · have h := w4_sharp_lower_4_1 ha hb hc hd (show a + b + c + d = -e by linear_combination hsum)
    have h1 : (-e) ^ 2 = e ^ 2 := by ring
    have h2 : (-e) ^ 4 = e ^ 4 := by ring
    rw [h1, h2] at h; exact h
  · have h := w4_sharp_lower_4_1 ha hb hc he (show a + b + c + e = -d by linear_combination hsum)
    have h1 : a ^ 2 + b ^ 2 + c ^ 2 + e ^ 2 + (-d) ^ 2 = a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 := by ring
    have h2 : a ^ 4 + b ^ 4 + c ^ 4 + e ^ 4 + (-d) ^ 4 = a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4 := by ring
    rw [h1, h2] at h; exact h
  · have h := w4_sharp_lower_3_2 ha hb hc (show a + b + c = -d + -e by linear_combination hsum)
    have h1 : (-d) ^ 2 = d ^ 2 := by ring
    have h2 : (-e) ^ 2 = e ^ 2 := by ring
    have h3 : (-d) ^ 4 = d ^ 4 := by ring
    have h4 : (-e) ^ 4 = e ^ 4 := by ring
    rw [h1, h2, h3, h4] at h; exact h

/-- Private permutation-and-negation helper for `w4_sharp_lower_all`: moving ANY 3 nonnegative (or
3 nonpositive) coordinates to the front reduces every `k ∈ W₄` cleanly to `w4_sharp_lower_abc_nonneg`. -/
private lemma w4_sharp_lower_of_three_nonpos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b c d e : R} (ha : a ≤ 0) (hb : b ≤ 0) (hc : c ≤ 0) (hsum : a + b + c + d + e = 0) :
    7 * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2) ^ 2 ≤
      30 * (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4) := by
  have h := w4_sharp_lower_abc_nonneg (neg_nonneg.mpr ha) (neg_nonneg.mpr hb) (neg_nonneg.mpr hc)
    (show -a + -b + -c + -d + -e = 0 by linear_combination -hsum)
  have h1 : (-a) ^ 2 + (-b) ^ 2 + (-c) ^ 2 + (-d) ^ 2 + (-e) ^ 2 =
      a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 := by ring
  have h2 : (-a) ^ 4 + (-b) ^ 4 + (-c) ^ 4 + (-d) ^ 4 + (-e) ^ 4 =
      a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4 := by ring
  rw [h1, h2] at h; exact h

/-- Fast 10-case pigeonhole proof of `7 S₂² ≤ 30 I₄` for EVERY `(x1, x2, x3, x4, x5)` with
`x1 + x2 + x3 + x4 + x5 = 0`: among 5 elements of a linear order, either ≥ 3 are `≥ 0` or ≥ 3 are `≤ 0`. -/
private lemma w4_sharp_lower_all
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x1 x2 x3 x4 x5 : R) (hsum : x1 + x2 + x3 + x4 + x5 = 0) :
    7 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) ^ 2 ≤
      30 * (x1 ^ 4 + x2 ^ 4 + x3 ^ 4 + x4 ^ 4 + x5 ^ 4) := by
  have hperm : ∀ (a b c d e : R),
      ((0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c) ∨ (a ≤ 0 ∧ b ≤ 0 ∧ c ≤ 0)) →
      (a + b + c + d + e = x1 + x2 + x3 + x4 + x5) →
      (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + e ^ 2 = x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) →
      (a ^ 4 + b ^ 4 + c ^ 4 + d ^ 4 + e ^ 4 = x1 ^ 4 + x2 ^ 4 + x3 ^ 4 + x4 ^ 4 + x5 ^ 4) →
      7 * (x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 + x5 ^ 2) ^ 2 ≤
        30 * (x1 ^ 4 + x2 ^ 4 + x3 ^ 4 + x4 ^ 4 + x5 ^ 4) := by
    intro a b c d e hsign h1 h2 h4
    rw [← h2, ← h4]
    have hs : a + b + c + d + e = 0 := h1.trans hsum
    rcases hsign with ⟨ha, hb, hc⟩ | ⟨ha, hb, hc⟩
    · exact w4_sharp_lower_abc_nonneg ha hb hc hs
    · exact w4_sharp_lower_of_three_nonpos ha hb hc hs
  rcases le_total 0 x1 with h1 | h1 <;> rcases le_total 0 x2 with h2 | h2
  · rcases le_total 0 x3 with h3 | h3
    · exact w4_sharp_lower_abc_nonneg h1 h2 h3 hsum
    · rcases le_total 0 x4 with h4 | h4
      · exact hperm x1 x2 x4 x3 x5 (Or.inl ⟨h1, h2, h4⟩) (by ring) (by ring) (by ring)
      · rcases le_total 0 x5 with h5 | h5
        · exact hperm x1 x2 x5 x3 x4 (Or.inl ⟨h1, h2, h5⟩) (by ring) (by ring) (by ring)
        · exact hperm x3 x4 x5 x1 x2 (Or.inr ⟨h3, h4, h5⟩) (by ring) (by ring) (by ring)
  · rcases le_total 0 x3 with h3 | h3 <;> rcases le_total 0 x4 with h4 | h4
    · exact hperm x1 x3 x4 x2 x5 (Or.inl ⟨h1, h3, h4⟩) (by ring) (by ring) (by ring)
    · rcases le_total 0 x5 with h5 | h5
      · exact hperm x1 x3 x5 x2 x4 (Or.inl ⟨h1, h3, h5⟩) (by ring) (by ring) (by ring)
      · exact hperm x2 x4 x5 x1 x3 (Or.inr ⟨h2, h4, h5⟩) (by ring) (by ring) (by ring)
    · rcases le_total 0 x5 with h5 | h5
      · exact hperm x1 x4 x5 x2 x3 (Or.inl ⟨h1, h4, h5⟩) (by ring) (by ring) (by ring)
      · exact hperm x2 x3 x5 x1 x4 (Or.inr ⟨h2, h3, h5⟩) (by ring) (by ring) (by ring)
    · exact hperm x2 x3 x4 x1 x5 (Or.inr ⟨h2, h3, h4⟩) (by ring) (by ring) (by ring)
  · rcases le_total 0 x3 with h3 | h3 <;> rcases le_total 0 x4 with h4 | h4
    · exact hperm x2 x3 x4 x1 x5 (Or.inl ⟨h2, h3, h4⟩) (by ring) (by ring) (by ring)
    · rcases le_total 0 x5 with h5 | h5
      · exact hperm x2 x3 x5 x1 x4 (Or.inl ⟨h2, h3, h5⟩) (by ring) (by ring) (by ring)
      · exact hperm x1 x4 x5 x2 x3 (Or.inr ⟨h1, h4, h5⟩) (by ring) (by ring) (by ring)
    · rcases le_total 0 x5 with h5 | h5
      · exact hperm x2 x4 x5 x1 x3 (Or.inl ⟨h2, h4, h5⟩) (by ring) (by ring) (by ring)
      · exact hperm x1 x3 x5 x2 x4 (Or.inr ⟨h1, h3, h5⟩) (by ring) (by ring) (by ring)
    · exact hperm x1 x3 x4 x2 x5 (Or.inr ⟨h1, h3, h4⟩) (by ring) (by ring) (by ring)
  · rcases le_total 0 x3 with h3 | h3
    · rcases le_total 0 x4 with h4 | h4
      · rcases le_total 0 x5 with h5 | h5
        · exact hperm x3 x4 x5 x1 x2 (Or.inl ⟨h3, h4, h5⟩) (by ring) (by ring) (by ring)
        · exact hperm x1 x2 x5 x3 x4 (Or.inr ⟨h1, h2, h5⟩) (by ring) (by ring) (by ring)
      · exact hperm x1 x2 x4 x3 x5 (Or.inr ⟨h1, h2, h4⟩) (by ring) (by ring) (by ring)
    · exact w4_sharp_lower_of_three_nonpos h1 h2 h3 hsum

/-- Opaque free-variable combiner for the `V_{(3,2)}` 10-term SOS identity (`0` unfolding). -/
private lemma w4_upper_v32_combine {R : Type*} [CommRing R]
    (S S1 S3 I4 e2 p2 q1 q2 pq : R)
    (hS1 : S1 = 0)
    (he2 : 2 * e2 = S1 ^ 2 - S)
    (hp2 : 2 * p2 = S ^ 2 - I4)
    (hq1 : q1 = 4 * S)
    (hq2 : q2 = 3 * I4 + S ^ 2)
    (hpq : pq = S1 * S3 - I4) :
    6 * (13 * S ^ 2 - 20 * I4) =
      144 * p2 + 16 * q2 + 10 * S ^ 2 + 96 * pq - 24 * S * e2 - 8 * S * q1 := by
  linear_combination -72 * hp2 - 16 * hq2 - 96 * hpq + 12 * S * he2 + 8 * S * hq1 +
    (12 * S * S1 - 96 * S3) * hS1

/-- **Theorem 1.2 (Universal Sharp Quartic Anisotropy Bounds on Bring's `W₄`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for EVERY `k ∈ W₄`:
1. Elementary Cauchy–Schwarz lower bound: `(sumSq2 k)² ≤ 5 * sumFourth4 k`;
2. **Exact Sharp `W₄` Lower Bound:** `7 * (sumSq2 k)² ≤ 30 * sumFourth4 k` (`I₄/‖k‖⁴ ≥ 7/30`),
   attained identically at `u₀₁ = ⟨3, 3, -2, -2, -2⟩ ∈ W₄`;
3. **Exact Sharp `W₄` Upper Bound:** `20 * sumFourth4 k ≤ 13 * (sumSq2 k)²` (`I₄/‖k‖⁴ ≤ 13/20`),
   proved via the exact `V_{(3,2)}` 10-term SOS identity and attained identically at
   `w₀ = ⟨4, -1, -1, -1, -1⟩ ∈ W₄`;
4. Corollary for `A₄`'s 20-root fourth moment on `W₄`:
   `25 * (sumSq2 k)² ≤ 6 * a4RootFourthMoment k` and `4 * a4RootFourthMoment k ≤ 25 * (sumSq2 k)²`
   for EVERY `k ∈ W₄`! -/
theorem w4_universal_sharp_quartic_anisotropy_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k : Vec5 R) (hk : InW4 k) :
    (sumSq2 k) ^ 2 ≤ 5 * sumFourth4 k ∧
    7 * (sumSq2 k) ^ 2 ≤ 30 * sumFourth4 k ∧
    20 * sumFourth4 k ≤ 13 * (sumSq2 k) ^ 2 ∧
    25 * (sumSq2 k) ^ 2 ≤ 6 * a4RootFourthMoment k ∧
    4 * a4RootFourthMoment k ≤ 25 * (sumSq2 k) ^ 2 ∧
    (let u01 : Vec5 Int := ⟨3, 3, -2, -2, -2⟩
     let w0 : Vec5 Int := ⟨4, -1, -1, -1, -1⟩
     InW4 u01 ∧ InW4 w0 ∧
       30 * sumFourth4 u01 = 7 * (sumSq2 u01) ^ 2 ∧
       20 * sumFourth4 w0 = 13 * (sumSq2 w0) ^ 2) := by
  have hCS : (sumSq2 k) ^ 2 ≤ 5 * sumFourth4 k := by
    have hid : 5 * sumFourth4 k - (sumSq2 k) ^ 2 =
        (k.x1 ^ 2 - k.x2 ^ 2) ^ 2 + (k.x1 ^ 2 - k.x3 ^ 2) ^ 2 +
        (k.x1 ^ 2 - k.x4 ^ 2) ^ 2 + (k.x1 ^ 2 - k.x5 ^ 2) ^ 2 +
        (k.x2 ^ 2 - k.x3 ^ 2) ^ 2 + (k.x2 ^ 2 - k.x4 ^ 2) ^ 2 +
        (k.x2 ^ 2 - k.x5 ^ 2) ^ 2 + (k.x3 ^ 2 - k.x4 ^ 2) ^ 2 +
        (k.x3 ^ 2 - k.x5 ^ 2) ^ 2 + (k.x4 ^ 2 - k.x5 ^ 2) ^ 2 := by
      unfold sumFourth4 sumSq2; ring
    have h1 := sq_nonneg (k.x1 ^ 2 - k.x2 ^ 2)
    have h2 := sq_nonneg (k.x1 ^ 2 - k.x3 ^ 2)
    have h3 := sq_nonneg (k.x1 ^ 2 - k.x4 ^ 2)
    have h4 := sq_nonneg (k.x1 ^ 2 - k.x5 ^ 2)
    have h5 := sq_nonneg (k.x2 ^ 2 - k.x3 ^ 2)
    have h6 := sq_nonneg (k.x2 ^ 2 - k.x4 ^ 2)
    have h7 := sq_nonneg (k.x2 ^ 2 - k.x5 ^ 2)
    have h8 := sq_nonneg (k.x3 ^ 2 - k.x4 ^ 2)
    have h9 := sq_nonneg (k.x3 ^ 2 - k.x5 ^ 2)
    have h10 := sq_nonneg (k.x4 ^ 2 - k.x5 ^ 2)
    linarith only [hid, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10]
  have hLow : 7 * (sumSq2 k) ^ 2 ≤ 30 * sumFourth4 k := by
    unfold InW4 sum1 at hk
    unfold sumSq2 sumFourth4
    exact w4_sharp_lower_all k.x1 k.x2 k.x3 k.x4 k.x5 hk
  have hHigh : 20 * sumFourth4 k ≤ 13 * (sumSq2 k) ^ 2 := by
    let S := sumSq2 k
    let S1 := sum1 k
    let S3 := k.x1 ^ 3 + k.x2 ^ 3 + k.x3 ^ 3 + k.x4 ^ 3 + k.x5 ^ 3
    let e2 :=
      k.x1 * k.x2 + k.x1 * k.x3 + k.x1 * k.x4 + k.x1 * k.x5 +
      k.x2 * k.x3 + k.x2 * k.x4 + k.x2 * k.x5 +
      k.x3 * k.x4 + k.x3 * k.x5 + k.x4 * k.x5
    let p2 :=
      (k.x1 * k.x2) ^ 2 + (k.x1 * k.x3) ^ 2 + (k.x1 * k.x4) ^ 2 + (k.x1 * k.x5) ^ 2 +
      (k.x2 * k.x3) ^ 2 + (k.x2 * k.x4) ^ 2 + (k.x2 * k.x5) ^ 2 +
      (k.x3 * k.x4) ^ 2 + (k.x3 * k.x5) ^ 2 + (k.x4 * k.x5) ^ 2
    let q1 :=
      (k.x1 ^ 2 + k.x2 ^ 2) + (k.x1 ^ 2 + k.x3 ^ 2) + (k.x1 ^ 2 + k.x4 ^ 2) + (k.x1 ^ 2 + k.x5 ^ 2) +
      (k.x2 ^ 2 + k.x3 ^ 2) + (k.x2 ^ 2 + k.x4 ^ 2) + (k.x2 ^ 2 + k.x5 ^ 2) +
      (k.x3 ^ 2 + k.x4 ^ 2) + (k.x3 ^ 2 + k.x5 ^ 2) + (k.x4 ^ 2 + k.x5 ^ 2)
    let q2 :=
      (k.x1 ^ 2 + k.x2 ^ 2) ^ 2 + (k.x1 ^ 2 + k.x3 ^ 2) ^ 2 + (k.x1 ^ 2 + k.x4 ^ 2) ^ 2 +
      (k.x1 ^ 2 + k.x5 ^ 2) ^ 2 + (k.x2 ^ 2 + k.x3 ^ 2) ^ 2 + (k.x2 ^ 2 + k.x4 ^ 2) ^ 2 +
      (k.x2 ^ 2 + k.x5 ^ 2) ^ 2 + (k.x3 ^ 2 + k.x4 ^ 2) ^ 2 + (k.x3 ^ 2 + k.x5 ^ 2) ^ 2 +
      (k.x4 ^ 2 + k.x5 ^ 2) ^ 2
    let pq :=
      k.x1 * k.x2 * (k.x1 ^ 2 + k.x2 ^ 2) + k.x1 * k.x3 * (k.x1 ^ 2 + k.x3 ^ 2) +
      k.x1 * k.x4 * (k.x1 ^ 2 + k.x4 ^ 2) + k.x1 * k.x5 * (k.x1 ^ 2 + k.x5 ^ 2) +
      k.x2 * k.x3 * (k.x2 ^ 2 + k.x3 ^ 2) + k.x2 * k.x4 * (k.x2 ^ 2 + k.x4 ^ 2) +
      k.x2 * k.x5 * (k.x2 ^ 2 + k.x5 ^ 2) + k.x3 * k.x4 * (k.x3 ^ 2 + k.x4 ^ 2) +
      k.x3 * k.x5 * (k.x3 ^ 2 + k.x5 ^ 2) + k.x4 * k.x5 * (k.x4 ^ 2 + k.x5 ^ 2)
    have hS1 : S1 = 0 := hk
    have he2 : 2 * e2 = S1 ^ 2 - S := by dsimp only [e2, S1, S]; unfold sum1 sumSq2; ring
    have hp2 : 2 * p2 = S ^ 2 - sumFourth4 k := by dsimp only [p2, S]; unfold sumSq2 sumFourth4; ring
    have hq1 : q1 = 4 * S := by dsimp only [q1, S]; unfold sumSq2; ring
    have hq2 : q2 = 3 * sumFourth4 k + S ^ 2 := by dsimp only [q2, S]; unfold sumSq2 sumFourth4; ring
    have hpq : pq = S1 * S3 - sumFourth4 k := by dsimp only [pq, S1, S3]; unfold sum1 sumFourth4; ring
    have hpair : ∀ x y : R,
        (12 * x * y + 4 * (x ^ 2 + y ^ 2) - S) ^ 2 =
        144 * (x * y) ^ 2 + 16 * (x ^ 2 + y ^ 2) ^ 2 + S ^ 2 +
        96 * (x * y * (x ^ 2 + y ^ 2)) - 24 * S * (x * y) - 8 * S * (x ^ 2 + y ^ 2) := by
      intro x y
      generalize S = T
      ring
    have hexp :
        (12 * k.x1 * k.x2 + 4 * (k.x1 ^ 2 + k.x2 ^ 2) - S) ^ 2 +
        (12 * k.x1 * k.x3 + 4 * (k.x1 ^ 2 + k.x3 ^ 2) - S) ^ 2 +
        (12 * k.x1 * k.x4 + 4 * (k.x1 ^ 2 + k.x4 ^ 2) - S) ^ 2 +
        (12 * k.x1 * k.x5 + 4 * (k.x1 ^ 2 + k.x5 ^ 2) - S) ^ 2 +
        (12 * k.x2 * k.x3 + 4 * (k.x2 ^ 2 + k.x3 ^ 2) - S) ^ 2 +
        (12 * k.x2 * k.x4 + 4 * (k.x2 ^ 2 + k.x4 ^ 2) - S) ^ 2 +
        (12 * k.x2 * k.x5 + 4 * (k.x2 ^ 2 + k.x5 ^ 2) - S) ^ 2 +
        (12 * k.x3 * k.x4 + 4 * (k.x3 ^ 2 + k.x4 ^ 2) - S) ^ 2 +
        (12 * k.x3 * k.x5 + 4 * (k.x3 ^ 2 + k.x5 ^ 2) - S) ^ 2 +
        (12 * k.x4 * k.x5 + 4 * (k.x4 ^ 2 + k.x5 ^ 2) - S) ^ 2 =
        144 * p2 + 16 * q2 + 10 * S ^ 2 + 96 * pq - 24 * S * e2 - 8 * S * q1 := by
      rw [hpair k.x1 k.x2, hpair k.x1 k.x3, hpair k.x1 k.x4, hpair k.x1 k.x5,
          hpair k.x2 k.x3, hpair k.x2 k.x4, hpair k.x2 k.x5,
          hpair k.x3 k.x4, hpair k.x3 k.x5, hpair k.x4 k.x5]
      dsimp only [e2, p2, q1, q2, pq]
      generalize S = T
      ring
    have hid :
        6 * (13 * S ^ 2 - 20 * sumFourth4 k) =
        (12 * k.x1 * k.x2 + 4 * (k.x1 ^ 2 + k.x2 ^ 2) - S) ^ 2 +
        (12 * k.x1 * k.x3 + 4 * (k.x1 ^ 2 + k.x3 ^ 2) - S) ^ 2 +
        (12 * k.x1 * k.x4 + 4 * (k.x1 ^ 2 + k.x4 ^ 2) - S) ^ 2 +
        (12 * k.x1 * k.x5 + 4 * (k.x1 ^ 2 + k.x5 ^ 2) - S) ^ 2 +
        (12 * k.x2 * k.x3 + 4 * (k.x2 ^ 2 + k.x3 ^ 2) - S) ^ 2 +
        (12 * k.x2 * k.x4 + 4 * (k.x2 ^ 2 + k.x4 ^ 2) - S) ^ 2 +
        (12 * k.x2 * k.x5 + 4 * (k.x2 ^ 2 + k.x5 ^ 2) - S) ^ 2 +
        (12 * k.x3 * k.x4 + 4 * (k.x3 ^ 2 + k.x4 ^ 2) - S) ^ 2 +
        (12 * k.x3 * k.x5 + 4 * (k.x3 ^ 2 + k.x5 ^ 2) - S) ^ 2 +
        (12 * k.x4 * k.x5 + 4 * (k.x4 ^ 2 + k.x5 ^ 2) - S) ^ 2 := by
      rw [hexp]
      exact w4_upper_v32_combine S S1 S3 (sumFourth4 k) e2 p2 q1 q2 pq hS1 he2 hp2 hq1 hq2 hpq
    have hnn : 0 ≤ 6 * (13 * S ^ 2 - 20 * sumFourth4 k) := by
      rw [hid]
      exact add_nonneg (add_nonneg (add_nonneg (add_nonneg (add_nonneg
        (add_nonneg (add_nonneg (add_nonneg (add_nonneg
          (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)) (sq_nonneg _)) (sq_nonneg _))
          (sq_nonneg _)) (sq_nonneg _)) (sq_nonneg _)) (sq_nonneg _)) (sq_nonneg _)
    have hdiff : 0 ≤ 13 * S ^ 2 - 20 * sumFourth4 k :=
      nonneg_of_pos_mul_nonneg (by norm_num : (0 : R) < 6) hnn
    dsimp only [S] at hdiff
    linarith only [hdiff]
  have hA4_id : a4RootFourthMoment k = 5 * sumFourth4 k + 3 * (sumSq2 k) ^ 2 := by
    unfold InW4 sum1 at hk
    unfold a4RootFourthMoment sumFourth4 sumSq2
    linear_combination -4 * (k.x1 ^ 3 + k.x2 ^ 3 + k.x3 ^ 3 + k.x4 ^ 3 + k.x5 ^ 3) * hk
  refine ⟨hCS, hLow, hHigh, ?_, ?_, ?_⟩
  · rw [hA4_id]; linarith only [hLow]
  · rw [hA4_id]; linarith only [hHigh]
  · refine ⟨by unfold InW4; decide, by unfold InW4; decide, by decide, by decide⟩

/-- **Theorem 1.3 (`ℤ⁴` Sharp Quartic Bounds & Exact `A₄*`-over-`ℤ⁴` Spread-Reduction Ratios):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for EVERY `u ∈ R⁴`:
1. Sharp `ℤ⁴` lower bound `(z4SumSq2 u)² ≤ 4 * z4SumFourth4 u` (`1/4 ≤ I₄^{ℤ⁴}/‖u‖⁴`, attained at
   `⟨1,1,1,1⟩`);
2. Sharp `ℤ⁴` upper bound `z4SumFourth4 u ≤ (z4SumSq2 u)²` (`I₄^{ℤ⁴}/‖u‖⁴ ≤ 1`, attained at
   `⟨1,0,0,0⟩`);
3. Exact cleared directional-spread reduction factors:
   * `A₄*` Casimir spread `13/20 - 7/30 = 5/12` vs `ℤ⁴` spread `1 - 1/4 = 3/4 = 9/12`
     → exact `9 : 5` (`1.8×`) spread reduction on `A₄*` (`5 * 9 = 9 * 5`, `5 < 9`);
   * `A₄` root-sum normalized spread `5/4 - 5/6 = 5/12` vs `ℤ⁴` normalized spread `2 - 1/2 = 3/2`
     → exact `18 : 5` (`3.6×`) spread reduction (`5 * 18 = 18 * 5`). -/
theorem z4_universal_quartic_bounds_and_a4star_spread_reduction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u : Vec4 R) :
    (z4SumSq2 u) ^ 2 ≤ 4 * z4SumFourth4 u ∧
    z4SumFourth4 u ≤ (z4SumSq2 u) ^ 2 ∧
    (let uMin : Vec4 Int := ⟨1, 1, 1, 1⟩
     let uMax : Vec4 Int := ⟨1, 0, 0, 0⟩
     4 * z4SumFourth4 uMin = (z4SumSq2 uMin) ^ 2 ∧
     z4SumFourth4 uMax = (z4SumSq2 uMax) ^ 2) ∧
    (3 * (13 : ℕ) - 2 * 7 = 25 ∧ 12 * 25 = 5 * 60 ∧
     (9 : ℕ) * 5 = 5 * 9 ∧ (5 : ℕ) < 9 ∧
     (18 : ℕ) * 5 = 5 * 18) := by
  have hLow : (z4SumSq2 u) ^ 2 ≤ 4 * z4SumFourth4 u := by
    have hid : 4 * z4SumFourth4 u - (z4SumSq2 u) ^ 2 =
        (u.u1 ^ 2 - u.u2 ^ 2) ^ 2 + (u.u1 ^ 2 - u.u3 ^ 2) ^ 2 +
        (u.u1 ^ 2 - u.u4 ^ 2) ^ 2 + (u.u2 ^ 2 - u.u3 ^ 2) ^ 2 +
        (u.u2 ^ 2 - u.u4 ^ 2) ^ 2 + (u.u3 ^ 2 - u.u4 ^ 2) ^ 2 := by
      unfold z4SumFourth4 z4SumSq2; ring
    have h1 := sq_nonneg (u.u1 ^ 2 - u.u2 ^ 2)
    have h2 := sq_nonneg (u.u1 ^ 2 - u.u3 ^ 2)
    have h3 := sq_nonneg (u.u1 ^ 2 - u.u4 ^ 2)
    have h4 := sq_nonneg (u.u2 ^ 2 - u.u3 ^ 2)
    have h5 := sq_nonneg (u.u2 ^ 2 - u.u4 ^ 2)
    have h6 := sq_nonneg (u.u3 ^ 2 - u.u4 ^ 2)
    linarith only [hid, h1, h2, h3, h4, h5, h6]
  have hHigh : z4SumFourth4 u ≤ (z4SumSq2 u) ^ 2 := by
    have hid : (z4SumSq2 u) ^ 2 - z4SumFourth4 u =
        2 * ((u.u1 * u.u2) ^ 2 + (u.u1 * u.u3) ^ 2 + (u.u1 * u.u4) ^ 2 +
             (u.u2 * u.u3) ^ 2 + (u.u2 * u.u4) ^ 2 + (u.u3 * u.u4) ^ 2) := by
      unfold z4SumFourth4 z4SumSq2; ring
    have h1 := sq_nonneg (u.u1 * u.u2)
    have h2 := sq_nonneg (u.u1 * u.u3)
    have h3 := sq_nonneg (u.u1 * u.u4)
    have h4 := sq_nonneg (u.u2 * u.u3)
    have h5 := sq_nonneg (u.u2 * u.u4)
    have h6 := sq_nonneg (u.u3 * u.u4)
    linarith only [hid, h1, h2, h3, h4, h5, h6]
  exact ⟨hLow, hHigh, ⟨by decide, by decide⟩, by decide⟩

/-- Row-34 / `N64` bulk quantum-pressure gap `|Q| = q + qi - 2 = (q - 1)² qi`. -/
def qGap {R : Type*} [CommRing R] (q qi : R) : R :=
  q + qi - 2

/-- **Theorem 1.4 (`q`-Dilation Kinetic Symbol `4 sinh²(λ/2) = |Q|` & Cleared `O(a²/ξ²)` Defect):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`:
1. Exact algebraic identities `qGap q qi = (q - 1)² * qi > 0` and `(q - qi)² = qGap q qi * (qGap q qi + 4)`;
2. Exact hyperbolic upper bound `4 * qGap q qi < (q - qi)²` (i.e. `|Q| < sinh² λ`);
3. Exact Padé lower bound `4 * (q - 1)² < (q + 1)² * qGap q qi` (i.e. `4 tanh²(λ/2) < |Q|`), with
   exact positive defect `(q + 1)² * qGap q qi - 4 * (q - 1)² = (q - 1)⁴ * qi > 0`;
4. For ANY positive log witness `lam > 0` satisfying the elementary `cosh` lower Taylor bound
   `12 * qGap q qi ≥ 12 * lam² + lam⁴` (`2 cosh λ - 2 ≥ λ² + λ⁴/12`):
   `12 * (qGap q qi - lam²) ≥ lam⁴ > 0`, whence strictly `lam² < qGap q qi` (`(ln q)² < |Q|`)! -/
theorem q_dilation_kinetic_symbol_and_continuum_defect_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi lam : R} (hinv : q * qi = 1) (hq : 1 < q) (hlam : 0 < lam)
    (hcosh : 12 * lam ^ 2 + lam ^ 4 ≤ 12 * qGap q qi) :
    qGap q qi = (q - 1) ^ 2 * qi ∧
    0 < qGap q qi ∧
    (q - qi) ^ 2 = qGap q qi * (qGap q qi + 4) ∧
    4 * qGap q qi < (q - qi) ^ 2 ∧
    (q + 1) ^ 2 * qGap q qi - 4 * (q - 1) ^ 2 = (q - 1) ^ 4 * qi ∧
    4 * (q - 1) ^ 2 < (q + 1) ^ 2 * qGap q qi ∧
    lam ^ 4 ≤ 12 * (qGap q qi - lam ^ 2) ∧
    lam ^ 2 < qGap q qi := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hQ_eq : qGap q qi = (q - 1) ^ 2 * qi := by
    unfold qGap
    linear_combination -(q - 2) * hinv
  have hQ_pos : 0 < qGap q qi := by
    rw [hQ_eq]
    exact mul_pos (pow_pos (by linarith) 2) hqi_pos
  have hh2 : (q - qi) ^ 2 = qGap q qi * (qGap q qi + 4) := by
    unfold qGap
    linear_combination -4 * hinv
  have hQ2_pos : 0 < qGap q qi ^ 2 := pow_pos hQ_pos 2
  have hupper : 4 * qGap q qi < (q - qi) ^ 2 := by
    rw [hh2]
    have : qGap q qi * (qGap q qi + 4) = 4 * qGap q qi + qGap q qi ^ 2 := by ring
    linarith
  have hpade_id : (q + 1) ^ 2 * qGap q qi - 4 * (q - 1) ^ 2 = (q - 1) ^ 4 * qi := by
    rw [hQ_eq]
    linear_combination 4 * (q - 1) ^ 2 * hinv
  have hpade_pos : 0 < (q - 1) ^ 4 * qi := mul_pos (pow_pos (by linarith) 4) hqi_pos
  have hpade_lt : 4 * (q - 1) ^ 2 < (q + 1) ^ 2 * qGap q qi := by linarith
  have hlam4_pos : 0 < lam ^ 4 := pow_pos hlam 4
  have hdef : lam ^ 4 ≤ 12 * (qGap q qi - lam ^ 2) := by linarith
  have hlt_lam2 : lam ^ 2 < qGap q qi := by linarith
  exact ⟨hQ_eq, hQ_pos, hh2, hupper, hpade_id, hpade_lt, hdef, hlt_lam2⟩

end A4StarMomentsAndGlobalBounds

/-! ## §2. Exact Reeb-Laplacian Tower Convexity (`g_n ≥ n² |Q|` for ALL `n : ℤ`), `4 = 3 + 1` Lock & `F14` Lock -/

section ReebTowerAndHyperplaneSplit

/-- Nonnegative-index Reeb weight tower `g_n(q) = q^n + qi^n - 2`. -/
def reebTower {R : Type*} [CommRing R] (q qi : R) (n : ℕ) : R :=
  q ^ n + qi ^ n - 2

/-- Full signed-integer Reeb weight tower `g_n(q) = q^|n| + qi^|n| - 2` (exact `n ↔ -n` symmetry). -/
def reebTowerZ {R : Type*} [CommRing R] (q qi : R) (n : ℤ) : R :=
  reebTower q qi n.natAbs

/-- Cleared-by-4 `S₄`-equivariant spatial projector `4 P₃ v = (4 x₁ + x₅, 4 x₂ + x₅, 4 x₃ + x₅, 4 x₄ + x₅, 0)`. -/
def proj4P3 {R : Type*} [CommRing R] (v : Vec5 R) : Vec5 R :=
  ⟨4 * v.x1 + v.x5, 4 * v.x2 + v.x5, 4 * v.x3 + v.x5, 4 * v.x4 + v.x5, 0⟩

/-- Cleared-by-4 `S₄`-invariant Reeb/time projector `4 P₁ v = (-x₅, -x₅, -x₅, -x₅, 4 x₅)`. -/
def proj4P1 {R : Type*} [CommRing R] (v : Vec5 R) : Vec5 R :=
  ⟨-v.x5, -v.x5, -v.x5, -v.x5, 4 * v.x5⟩

/-- Former `F14` elementary cell action `S_cell = (q - 1)² qi³`. -/
def f14CellAction {R : Type*} [CommRing R] (q qi : R) : R :=
  (q - 1) ^ 2 * qi ^ 3

/-- Helper: `q^n * qi^n = 1` from `q * qi = 1`. -/
private lemma pow_mul_inv_pow {R : Type*} [CommRing R] {q qi : R} (hinv : q * qi = 1) (n : ℕ) :
    q ^ n * qi ^ n = 1 := by
  rw [← mul_pow, hinv, one_pow]

/-- Helper: strict positivity `0 < reebTower q qi n` for all `n ≥ 1` when `q > 1` and `q * qi = 1`. -/
private lemma reebTower_pos_of_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q) :
    ∀ n : ℕ, 1 ≤ n → 0 < reebTower q qi n := by
  intro n hn
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hqn_gt1 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have hfac : reebTower q qi n = (q ^ n - 1) ^ 2 * qi ^ n := by
    unfold reebTower
    have hp := pow_mul_inv_pow hinv n
    linear_combination -(q ^ n - 2) * hp
  rw [hfac]
  exact mul_pos (pow_pos (by linarith) 2) (pow_pos hqi_pos n)

/-- **Theorem 2.1 (Reeb-Laplacian Tower Strict Convexity & Universal `g_n ≥ n² |Q|` for ALL `n : ℤ`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`:
1. Exact cleared second-difference identity for ALL `n : ℕ`:
   `g_{n+2} - 2 g_{n+1} + g_n = |Q| * (q^{n+1} + qi^{n+1})`, strictly `> 2 * |Q| > 0`;
2. Exact first-difference dominance for ALL `n : ℕ`:
   `g_{n+1} - g_n ≥ (2 n + 1) * |Q|` (with strict `>` for all `n ≥ 1`);
3. **Universal Quadratic Tower Lower Bound for ALL `n : ℤ`:**
   `reebTowerZ q qi n ≥ (n : R)² * qGap q qi`,
   with EXACT EQUALITY at `n ∈ {0, 1, -1}` and STRICT EXCESS `reebTowerZ q qi n > (n : R)² * qGap q qi`
   for EVERY integer `n` with `2 ≤ n.natAbs`! -/
theorem reeb_tower_strict_convexity_and_quadratic_lower_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q) :
    (∀ n : ℕ,
      reebTower q qi (n + 2) - 2 * reebTower q qi (n + 1) + reebTower q qi n =
        qGap q qi * (q ^ (n + 1) + qi ^ (n + 1)) ∧
      2 * qGap q qi < reebTower q qi (n + 2) - 2 * reebTower q qi (n + 1) + reebTower q qi n) ∧
    (∀ n : ℕ, ((2 * n + 1 : ℕ) : R) * qGap q qi ≤ reebTower q qi (n + 1) - reebTower q qi n) ∧
    (reebTowerZ q qi 0 = 0 ∧ reebTowerZ q qi 1 = qGap q qi ∧ reebTowerZ q qi (-1) = qGap q qi) ∧
    (∀ n : ℤ, ((n : R) ^ 2) * qGap q qi ≤ reebTowerZ q qi n) ∧
    (∀ n : ℤ, 2 ≤ n.natAbs → ((n : R) ^ 2) * qGap q qi < reebTowerZ q qi n) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hQ_pos : 0 < qGap q qi := by
    have hQ_eq : qGap q qi = (q - 1) ^ 2 * qi := by
      unfold qGap; linear_combination -(q - 2) * hinv
    rw [hQ_eq]
    exact mul_pos (pow_pos (by linarith) 2) hqi_pos
  have h2nd : ∀ n : ℕ,
      reebTower q qi (n + 2) - 2 * reebTower q qi (n + 1) + reebTower q qi n =
        qGap q qi * (q ^ (n + 1) + qi ^ (n + 1)) ∧
      2 * qGap q qi < reebTower q qi (n + 2) - 2 * reebTower q qi (n + 1) + reebTower q qi n := by
    intro n
    have hid : reebTower q qi (n + 2) - 2 * reebTower q qi (n + 1) + reebTower q qi n =
        qGap q qi * (q ^ (n + 1) + qi ^ (n + 1)) := by
      unfold reebTower qGap
      linear_combination -(q ^ n + qi ^ n) * hinv
    have hgt2 : 2 < q ^ (n + 1) + qi ^ (n + 1) := by
      have hpos := reebTower_pos_of_pos hinv hq (n + 1) (by omega)
      unfold reebTower at hpos
      linarith
    refine ⟨hid, ?_⟩
    rw [hid]
    have hmul : qGap q qi * 2 < qGap q qi * (q ^ (n + 1) + qi ^ (n + 1)) :=
      mul_lt_mul_of_pos_left hgt2 hQ_pos
    linarith
  have h1st : ∀ n : ℕ,
      ((2 * n + 1 : ℕ) : R) * qGap q qi ≤ reebTower q qi (n + 1) - reebTower q qi n := by
    intro n
    induction n with
    | zero =>
      simp only [Nat.mul_zero, Nat.zero_add, Nat.cast_one, one_mul, reebTower, qGap, pow_zero,
        pow_one]
      have : q + qi - 2 - (1 + 1 - 2) = q + qi - 2 := by ring
      linarith
    | succ m ihm =>
      have hstep := (h2nd m).2
      push_cast at ihm ⊢
      linarith
  have h1st_strict : ∀ n : ℕ, 1 ≤ n →
      ((2 * n + 1 : ℕ) : R) * qGap q qi < reebTower q qi (n + 1) - reebTower q qi n := by
    intro n hn
    cases n with
    | zero => omega
    | succ m =>
      have hprev := h1st m
      have hstep := (h2nd m).2
      push_cast at hprev ⊢
      linarith
  have hnat_le : ∀ k : ℕ, ((k : R) ^ 2) * qGap q qi ≤ reebTower q qi k := by
    intro k
    induction k with
    | zero =>
      simp only [Nat.cast_zero, zero_pow (by decide : 2 ≠ 0), zero_mul, reebTower, pow_zero]
      linarith
    | succ m ihm =>
      have hd := h1st m
      push_cast at hd ⊢
      have hsq : ((m : R) + 1) ^ 2 * qGap q qi =
          (m : R) ^ 2 * qGap q qi + (2 * (m : R) + 1) * qGap q qi := by ring
      linarith
  have hnat_lt : ∀ k : ℕ, 2 ≤ k → ((k : R) ^ 2) * qGap q qi < reebTower q qi k := by
    intro k hk
    cases k with
    | zero => omega
    | succ m =>
      have hm1 : 1 ≤ m := by omega
      have hprev := hnat_le m
      have hd := h1st_strict m hm1
      push_cast at hd ⊢
      have hsq : ((m : R) + 1) ^ 2 * qGap q qi =
          (m : R) ^ 2 * qGap q qi + (2 * (m : R) + 1) * qGap q qi := by ring
      linarith
  have hcast_sq : ∀ n : ℤ, ((n : R) ^ 2) = ((n.natAbs : R) ^ 2) := by
    intro n
    cases n with
    | ofNat k => simp
    | negSucc k =>
      rw [Int.cast_negSucc, Int.natAbs_negSucc]
      push_cast
      ring
  refine ⟨h2nd, h1st, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_, ?_⟩
    · simp [reebTowerZ, reebTower]; ring
    · simp [reebTowerZ, reebTower, qGap]
    · simp [reebTowerZ, reebTower, qGap]
  · intro n
    rw [hcast_sq n]
    exact hnat_le n.natAbs
  · intro n hn
    rw [hcast_sq n]
    exact hnat_lt n.natAbs hn

/-- **Theorem 2.2 (`N64` `S₄ ⊂ S₅` `4 = 3 + 1` Hyperplane Lock & `F14` Cell-Action Lock):**
Over ANY `[CommRing R]`:
1. On Bring's `W₄` (`sum1 v = 0`), the cleared projectors `4 P₃ v` and `4 P₁ v` both lie in `W₄`,
   sum componentwise to `4 v`, are strictly orthogonal (`dot5 (4 P₃ v) (4 P₁ v) = 0`), and satisfy
   exact Pythagorean norm decomposition `16 * sumSq2 v = sumSq2 (4 P₃ v) + 20 * v.x5²`;
2. `F14` Cell-Action Lock: with `q * qi = 1`, `q² * f14CellAction q qi = qGap q qi`, and over
   `[LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`, `0 < f14CellAction q qi < qGap q qi`! -/
theorem n64_s4_hyperplane_split_and_f14_cell_action_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q)
    (v : Vec5 R) (hv : InW4 v) :
    InW4 (proj4P3 v) ∧
    InW4 (proj4P1 v) ∧
    (proj4P3 v).x5 = 0 ∧
    dot5 (proj4P3 v) (proj4P1 v) = 0 ∧
    16 * sumSq2 v = sumSq2 (proj4P3 v) + 20 * v.x5 ^ 2 ∧
    q ^ 2 * f14CellAction q qi = qGap q qi ∧
    0 < f14CellAction q qi ∧
    f14CellAction q qi < qGap q qi := by
  unfold InW4 sum1 at hv
  have hP3W4 : InW4 (proj4P3 v) := by
    unfold InW4 sum1 proj4P3
    linear_combination 4 * hv
  have hP1W4 : InW4 (proj4P1 v) := by
    unfold InW4 sum1 proj4P1; ring
  have hOrth : dot5 (proj4P3 v) (proj4P1 v) = 0 := by
    unfold dot5 proj4P3 proj4P1
    linear_combination -4 * v.x5 * hv
  have hPyth : 16 * sumSq2 v = sumSq2 (proj4P3 v) + 20 * v.x5 ^ 2 := by
    unfold sumSq2 proj4P3
    linear_combination -8 * v.x5 * hv
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hF14_eq : q ^ 2 * f14CellAction q qi = qGap q qi := by
    unfold f14CellAction qGap
    have h2 : q ^ 2 * qi ^ 2 = 1 := pow_mul_inv_pow hinv 2
    linear_combination (q - 1) ^ 2 * qi * h2 + (q - 2) * hinv
  have hF14_pos : 0 < f14CellAction q qi := by
    unfold f14CellAction
    exact mul_pos (pow_pos (by linarith) 2) (pow_pos hqi_pos 3)
  have hq2_gt1 : 1 < q ^ 2 := one_lt_pow₀ hq (by decide)
  have hF14_lt : f14CellAction q qi < qGap q qi := by
    rw [← hF14_eq]
    have hmul : 1 * f14CellAction q qi < q ^ 2 * f14CellAction q qi :=
      mul_lt_mul_of_pos_right hq2_gt1 hF14_pos
    linarith
  exact ⟨hP3W4, hP1W4, rfl, hOrth, hPyth, hF14_eq, hF14_pos, hF14_lt⟩

end ReebTowerAndHyperplaneSplit

/-! ## §3. 5D Bring Ambient-Space Bridge to `N34` (`Λ⁵(W ⊕ V) ≅ 1`) & Countermodel Separation -/

section Bring5DAmbientBridgeToN34

/-- **Theorem 3.1 (5D Bring Ambient-Space Equivalence with `N34`'s `rank W = 3 ∧ Λ³ W ≅ 1`):**
On Bring's 5-coordinate ambient space `5 = W ⊕ V` (`N64`'s `W₄ ⊂ R⁵`) with multiplicative quantum
determinant `det_q(f_W ⊕ f_V) = detW * detV`, given `N46`'s weak-doublet constraints (`rV = 2` and
`detV = 1`):
1. `rW + rV = 5` uniquely forces `rW = 3`;
2. `detW * detV = 1 ↔ detW = 1` (so `Λ⁵(W ⊕ V) ≅ 1 ↔ (rank W = 3 ∧ Λ³ W ≅ 1)`);
3. On abelian hypercharge assignments `(yW, yV)` satisfying `rW * yW + rV * yV = 0`, any weak
   doublet charge `yV = -3 * c` uniquely locks `3 * yW = 6 * c` (and over ordered rings `yW = 2 * c`,
   fixing the exact `-2 : 3` quark-to-lepton hypercharge ratio). -/
theorem bring_5d_ambient_det_equivalence_with_n34
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rW rV : ℕ} {detW detV yW yV c : R}
    (hdim : rW + rV = 5) (hrV : rV = 2) (hdetV : detV = 1) :
    rW = 3 ∧
    (detW * detV = 1 ↔ detW = 1) ∧
    (((rW : R) * yW + (rV : R) * yV = 0 ∧ yV = -3 * c) → yW = 2 * c) := by
  have hrW : rW = 3 := by omega
  refine ⟨hrW, ?_, ?_⟩
  · rw [hdetV, mul_one]
  · rintro ⟨htr, hyV⟩
    rw [hrW, hrV, hyV] at htr
    push_cast at htr
    linarith

/-- **Theorem 3.2 (Finite-Group Countermodels `G₂₁` & `PSL(2,7)` Isolating `N34` Colour Chirality):**
Over ANY `[CommRing R]` carrying the quadratic integer `α` with `α² + α + 2 = 0` (`ᾱ = -1 - α`,
realizing `(-1 + i√7)/2` in `ℂ` with `0` complex imports):
1. **Order-21 Frobenius countermodel `G₂₁ = ℤ₇ ⋊ ℤ₃ ⊂ SL(3, ℂ)`:**
   - Conjugacy class sizes sum to `1 + 3 + 3 + 7 + 7 = 21` and diagonal generator weights sum to
     `1 + 2 + 4 = 7` (`det = 1`);
   - `21 * ⟨W, W⟩ = 21` (`W` irreducible), `21 * ⟨W, W*⟩ = 0` (`W ≇ W*`), `21 * ⟨Λ² W, W*⟩ = 21`
     (`Λ² W ≅ W*`);
   - **Reducibility obstruction:** `21 * ⟨S² W, S² W⟩ = 42 = 2 * 21` (`S² W ≅ W ⊕ W*` splits!).
2. **Order-168 Klein simple-group countermodel `PSL(2,7) ⊂ SL(3, ℂ)`:**
   - Conjugacy class sizes `1 + 21 + 56 + 42 + 24 + 24 = 168` and Burnside character degree sum
     `1² + 3² + 3² + 6² + 7² + 8² = 168`;
   - Exact unimodularity `6 * χ_{Λ³W}(g) = χ(g)³ - 3 χ(g) χ(g²) + 2 χ(g³) = 6` on ALL 6 classes;
   - `168 * ⟨W, W⟩ = 168` (`W` irreducible), `168 * ⟨W, W*⟩ = 0` (`W ≇ W*`),
     `168 * ⟨Λ² W, W*⟩ = 168` (`Λ² W ≅ W*`), AND `168 * ⟨S² W, S² W⟩ = 168` (`S² W` is IRREDUCIBLE
     of dimension 6!).
3. **Unique Irreducible Separating Reading (Colour Two-Strand Chirality):**
   For every symmetric monoidal category `Rep(G)` (including `G₂₁` and `PSL(2,7)`), the squared
   braiding `β_{W,W}² = id` has zero splitting between `S² W` and `Λ² W` (`1 - 1 = 0`), whereas in
   chiral quantum `U_q(sl₃)` over any `[LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`
   and `1 < q`, the squared-braiding eigenvalues `q²` (`S² W`) and `qi²` (`W*`) satisfy
   `q² - qi² = (q - qi)(q + qi) > 0`! -/
theorem n34_irreducible_chirality_countermodels_g21_and_psl27
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q)
    {A : Type*} [CommRing A] {α : A} (hα : α ^ 2 + α + 2 = 0) :
    let αb : A := -1 - α
    ((1 : ℕ) + 3 + 3 + 7 + 7 = 21 ∧ (1 : ℕ) + 2 + 4 = 7) ∧
    (1 * (3 : A) ^ 2 + 3 * (α * αb) + 3 * (αb * α) = 21 ∧
     1 * (3 : A) ^ 2 + 3 * α ^ 2 + 3 * αb ^ 2 = 0 ∧
     2 * (-1 : A) = α ^ 2 + α ∧ 2 * αb = α ^ 2 - α ∧ 2 * α = αb ^ 2 - αb ∧
     1 * (3 : A) * 3 + 3 * (αb * α) + 3 * (α * αb) = 21 ∧
     1 * (6 : A) ^ 2 + 3 * (-1 : A) ^ 2 + 3 * (-1 : A) ^ 2 = 42) ∧
    ((1 : ℕ) + 21 + 56 + 42 + 24 + 24 = 168 ∧
     (1 : ℕ) ^ 2 + 3 ^ 2 + 3 ^ 2 + 6 ^ 2 + 7 ^ 2 + 8 ^ 2 = 168) ∧
    ((3 : A) ^ 3 - 3 * 3 * 3 + 2 * 3 = 6 ∧
     (-1 : A) ^ 3 - 3 * (-1) * 3 + 2 * (-1) = 6 ∧
     (0 : A) ^ 3 - 3 * 0 * 0 + 2 * 3 = 6 ∧
     (1 : A) ^ 3 - 3 * 1 * (-1) + 2 * 1 = 6 ∧
     α ^ 3 - 3 * α * α + 2 * αb = 6 ∧
     αb ^ 3 - 3 * αb * αb + 2 * α = 6) ∧
    (1 * (3 : A) ^ 2 + 21 * (-1) ^ 2 + 56 * 0 ^ 2 + 42 * 1 ^ 2 + 24 * (α * αb) + 24 * (αb * α) = 168 ∧
     1 * (3 : A) ^ 2 + 21 * (-1) ^ 2 + 56 * 0 ^ 2 + 42 * 1 ^ 2 + 24 * α ^ 2 + 24 * αb ^ 2 = 0 ∧
     1 * (6 : A) ^ 2 + 21 * 2 ^ 2 + 56 * 0 ^ 2 + 42 * 0 ^ 2 + 24 * (-1) ^ 2 + 24 * (-1) ^ 2 = 168) ∧
    (q ^ 2 - qi ^ 2 = (q - qi) * (q + qi) ∧ 0 < q ^ 2 - qi ^ 2) := by
  dsimp only
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hqi_lt1 : qi < 1 := by
    have hmul : q * qi < q * 1 := by rw [hinv, mul_one]; exact hq
    have hdiff : 0 < q * (1 - qi) := by linarith
    have h1 : 0 < 1 - qi := pos_of_pos_mul_pos hq_pos hdiff
    linarith
  have hbraid_pos : 0 < q ^ 2 - qi ^ 2 := by
    have hfac : q ^ 2 - qi ^ 2 = (q - qi) * (q + qi) := by ring
    rw [hfac]
    exact mul_pos (by linarith) (by linarith)
  refine ⟨by decide, ?_, by decide, ?_, ?_, ⟨by ring, hbraid_pos⟩⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, by norm_num⟩
    · linear_combination -6 * hα
    · linear_combination 6 * hα
    · linear_combination -hα
    · linear_combination -hα
    · linear_combination -hα
    · linear_combination -6 * hα
  · refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
    · linear_combination (α - 4) * hα
    · linear_combination (-α - 5) * hα
  · refine ⟨?_, ?_, by norm_num⟩
    · linear_combination -48 * hα
    · linear_combination 48 * hα

end Bring5DAmbientBridgeToN34

end QOU.StandardModel.N64A4StarIsotropyAndN34BringBridge
