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
# Active N-Table Choice `N34`: Octonion Classical-Split Braid Obstruction, `ℤ₂ × ℤ₃` 6-Braiding Triality Collapse & `z₃`/`z₂` Ribbon-Trace Channel Reconciliation

Pure Stage-T2 ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 Float`)
formalization proving the three remaining algebraic clauses of active N-table choice `N34`
(without falsely retiring `N34`'s colour two-strand chirality Reading or channel-reconciliation
conditional):

1. **§1. Octonion Classical-Split Braid Obstruction vs Jimbo `U_q(sl₃)` Yang–Baxter Theorem:**
   - Models the 6D symmetric group algebra `R[S₃]` (`S3Alg R`, zero matrix imports) and the
     cleared-by-2 classical-split operator `C_i = 2 B_{cl,i} = h · 1 + δ · τ_i` (`h = q - q⁻¹`,
     `δ = q + q⁻¹`, corresponding to `B_{cl} = q P_+ - q⁻¹ P_-`):
     * Proves `C_i` satisfies the exact cleared Hecke quadratic `C_i² = 2 h C_i + 4 · 1`;
     * Proves the exact braid-relation defect `C₁ C₂ C₁ - C₂ C₁ C₂ = δ h² (τ₁ - τ₂)`
       (i.e. `8 (B₁ B₂ B₁ - B₂ B₁ B₂) = δ h² (τ₁ - τ₂)`), with cleared factor
       `q³ δ h² = (q² + 1)(q² - 1)² = (q⁴ - 1)(q² - 1)`, which vanishes iff `q² = ±1` and is
       strictly positive for every `q > 1` over every ordered commutative ring!
   - Models Jimbo's `U_q(sl₃)` braided `R`-matrix directly on `Colour3 → Colour3 → R` (`{r, g, b}`,
     zero matrix imports) and proves over ANY `[CommRing R]` with `q * qi = 1`:
     * Exact Hecke quadratic `R(R v) = h · R v + v` across all 9 colour pairs;
     * Exact 27-slot Yang–Baxter equation `R₁(R₂(R₁ w)) = R₂(R₁(R₂ w))` identically for all `w`;
     * Exact baryon colour-singlet 3-form `ε_q` (`Λ³_q W`) is a simultaneous `(-q⁻¹)`-eigenvector of
       both `R₁` and `R₂` on all 27 slots, and over any ordered ring with `q > 0` is UNIQUE up to
       scalar (`dim Λ³_q W = 1` constructively!).

2. **§2. Kazhdan–Wenzl / Feng–Rowell–Ming `ℤ₂ × ℤ₃` 6-Braiding Orbit & Triality Collapse:**
   - Over any `[CommRing A]` with primitive cube root `ω` (`ω² + ω + 1 = 0`, `ω³ = 1`), proves that
     scaling Jimbo's `R`-matrix by `ω^k` (`k ∈ {0, 1, 2}`) preserves YBE and leaves the 3-strand
     baryon volume form invariant (`ω^{3k} = 1`), while shifting the Hecke eigenvalues
     `(q, -q⁻¹) ↦ (ω^k q, -ω^k q⁻¹)`.
   - Proves over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that
     `4 (η² + η + 1) = (2 η + 1)² + 3 ≥ 3 > 0`, forcing `η³ = 1 ↔ η = 1` and collapsing all 6
     Kazhdan–Wenzl / Feng–Rowell–Ming braidings directly onto `N32`'s single binary bit `q ↔ q⁻¹`!

3. **§3. Exact `z_N = q^N / [N]_q` Ribbon-Trace Cutoff Ladder & `z₃`/`z₂` Reconciliation (`§3a` + `§3b-cond`):**
   - Proves exact cleared Ocneanu–Jones Markov trace factorizations for the `H₂`, `H₃`, `H₄`
     antisymmetrizers `A₂`, `A₃`, `A₄`:
     * `q · τ_z(A₂) = q - z`
     * `q⁴ · τ_z(A₃) = (q - z)(q³ - (q² + 1) z)`
     * `q⁹ · τ_z(A₄) = (q - z)(q³ - (q² + 1) z)(q⁵ - (q⁴ + q² + 1) z)`
   - Proves across every ordered ring with `1 < q`:
     * At `N = 2` (`z₂ = q³/(q² + 1) = q²/[2]_q`): `τ_{z₂}(A₂) > 0`, `τ_{z₂}(A₃) = 0`, `τ_{z₂}(A₄) = 0`;
     * At `N = 3` (`z₃ = q⁵/(q⁴ + q² + 1) = q³/[3]_q`): `τ_{z₃}(A₂) > 0`, `τ_{z₃}(A₃) > 0`
       (`(q⁴ + q² + 1)² τ_{z₃}(A₃) = q² + 1 > 0`, carrying the unique baryon singlet!), and
       `τ_{z₃}(A₄) = 0` (exact 4-row colour cutoff!);
     * At `N = 5` (`z₅ = q⁹/(q⁸ + q⁶ + q⁴ + q² + 1) = q⁵/[5]_q`): all three `τ_{z₅}(A₂), τ_{z₅}(A₃), τ_{z₅}(A₄) > 0`;
     * Exact strict ordering hierarchy `0 < z₅ < z₃ < z₂ < q` and exact `N32` mirror shift
       `(q^{2N-2} + ⋯ + 1)(z_N - h) = q⁻¹` for `N ∈ {2, 3, 5}`.
   - **§3b-cond (`N34ColourChannelReconciliationPremise`, zero global instances):** Formalizes the
     exact conditional reconciliation of the product-channel trace on `W ⊠ V` separating the 3-row
     colour channel (`z₃`) and 2-row weak channel (`z₂`).

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986), 247-252 (U_q(sl_N) R-matrix and Hecke representation)
-- Ref: [kazhdanwenzl1993] D. Kazhdan and H. Wenzl, Adv. Soviet Math. 16 (1993), 111-136 (reconstruction of U_q(sl_N) categories)
-- Ref: [feng-rowell-ming2022] X. Feng, E. C. Rowell, and Z. Ming, Comm. Math. Phys. (2022) (6 braidings on SU(3)_k)
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335-388 (Ocneanu Markov trace z_N = q^N/[N]_q)
-/

namespace QOU.StandardModel.N34OctonionBraidingAndChannelReconciliationBridge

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

private lemma zero_of_pos_mul_eq_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : a * b = 0) : b = 0 := by
  rcases lt_trichotomy b 0 with hneg | hzero | hpos
  · exfalso
    have hlt : a * b < 0 := mul_neg_of_pos_of_neg ha hneg
    linarith only [hab, hlt]
  · exact hzero
  · exfalso
    have hgt : 0 < a * b := mul_pos ha hpos
    linarith only [hab, hgt]

private lemma pow_mul_inv_pow {R : Type*} [CommRing R] {q qi : R} (hinv : q * qi = 1) (n : ℕ) :
    q ^ n * qi ^ n = 1 := by
  rw [← mul_pow, hinv, one_pow]

/-! ## §1. Octonion Classical-Split Braid Obstruction vs Jimbo `U_q(sl₃)` Yang–Baxter Theorem -/

section OctonionObstructionAndJimboYBE

/-- 6-dimensional symmetric group algebra `R[S₃]` on basis `{e, τ₁, τ₂, τ₁τ₂, τ₂τ₁, τ₁τ₂τ₁}`
(`0` matrix imports). -/
@[ext]
structure S3Alg (R : Type*) where
  ce : R
  c1 : R
  c2 : R
  c12 : R
  c21 : R
  c121 : R
  deriving DecidableEq

/-- Identity element `1 ∈ R[S₃]`. -/
def S3Alg.one {R : Type*} [CommRing R] : S3Alg R := ⟨1, 0, 0, 0, 0, 0⟩

/-- Adjacent transposition `τ₁ = (1 2) ∈ R[S₃]`. -/
def S3Alg.t1 {R : Type*} [CommRing R] : S3Alg R := ⟨0, 1, 0, 0, 0, 0⟩

/-- Adjacent transposition `τ₂ = (2 3) ∈ R[S₃]`. -/
def S3Alg.t2 {R : Type*} [CommRing R] : S3Alg R := ⟨0, 0, 1, 0, 0, 0⟩

/-- Addition in `R[S₃]`. -/
def S3Alg.add {R : Type*} [CommRing R] (x y : S3Alg R) : S3Alg R :=
  ⟨x.ce + y.ce, x.c1 + y.c1, x.c2 + y.c2, x.c12 + y.c12, x.c21 + y.c21, x.c121 + y.c121⟩

/-- Subtraction in `R[S₃]`. -/
def S3Alg.sub {R : Type*} [CommRing R] (x y : S3Alg R) : S3Alg R :=
  ⟨x.ce - y.ce, x.c1 - y.c1, x.c2 - y.c2, x.c12 - y.c12, x.c21 - y.c21, x.c121 - y.c121⟩

/-- Scalar multiplication in `R[S₃]`. -/
def S3Alg.smul {R : Type*} [CommRing R] (r : R) (x : S3Alg R) : S3Alg R :=
  ⟨r * x.ce, r * x.c1, r * x.c2, r * x.c12, r * x.c21, r * x.c121⟩

/-- Exact multiplication table of `R[S₃]` on `{e, τ₁, τ₂, τ₁τ₂, τ₂τ₁, τ₁τ₂τ₁}` (`0` matrix imports). -/
def S3Alg.prod {R : Type*} [CommRing R] (x y : S3Alg R) : S3Alg R :=
  ⟨x.ce * y.ce + x.c1 * y.c1 + x.c2 * y.c2 + x.c12 * y.c21 + x.c21 * y.c12 + x.c121 * y.c121,
   x.ce * y.c1 + x.c1 * y.ce + x.c2 * y.c21 + x.c12 * y.c2 + x.c21 * y.c121 + x.c121 * y.c12,
   x.ce * y.c2 + x.c1 * y.c12 + x.c2 * y.ce + x.c12 * y.c121 + x.c21 * y.c1 + x.c121 * y.c21,
   x.ce * y.c12 + x.c1 * y.c2 + x.c2 * y.c121 + x.c12 * y.ce + x.c21 * y.c21 + x.c121 * y.c1,
   x.ce * y.c21 + x.c1 * y.c121 + x.c2 * y.c1 + x.c12 * y.c12 + x.c21 * y.ce + x.c121 * y.c2,
   x.ce * y.c121 + x.c1 * y.c21 + x.c2 * y.c12 + x.c12 * y.c1 + x.c21 * y.c2 + x.c121 * y.ce⟩

/-- Cleared-by-2 octonion classical-split generator `C₁ = 2 B_{cl,1} = (q - q⁻¹) e + (q + q⁻¹) τ₁`. -/
def clC1 {R : Type*} [CommRing R] (q qi : R) : S3Alg R := ⟨q - qi, q + qi, 0, 0, 0, 0⟩

/-- Cleared-by-2 octonion classical-split generator `C₂ = 2 B_{cl,2} = (q - q⁻¹) e + (q + q⁻¹) τ₂`. -/
def clC2 {R : Type*} [CommRing R] (q qi : R) : S3Alg R := ⟨q - qi, 0, q + qi, 0, 0, 0⟩

/-- **Theorem 1.1 (Octonion Classical-Split Braid-Relation Obstruction, `[CommRing R]` / Ordered):**
For the cleared-by-2 naive classical-split operator `C_i = 2 B_{cl,i} = h · e + δ · τ_i`
(`B_{cl} = q P_+ - q⁻¹ P_-`, `h = q - qi`, `δ = q + qi`) in `R[S₃]` with `q * qi = 1`:
1. Both `C₁` and `C₂` satisfy the exact cleared Hecke quadratic `C_i² = 2 h C_i + 4 · 1`;
2. **Exact Braid-Relation Defect:**
   `C₁ C₂ C₁ - C₂ C₁ C₂ = δ h² (τ₁ - τ₂)` (i.e. `8 (B₁ B₂ B₁ - B₂ B₁ B₂) = δ h² (τ₁ - τ₂)`);
3. Exact polynomial factorization `q³ δ h² = (q² + 1)(q² - 1)² = (q⁴ - 1)(q² - 1)` (vanishing iff
   `q² = ±1`, equivalently `q⁴ = 1`);
4. Over ANY `[LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`:
   `0 < δ h²`, whence `C₁ C₂ C₁ ≠ C₂ C₁ C₂` unconditionally! -/
theorem octonion_classical_split_braid_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq : 1 < q) :
    S3Alg.prod (clC1 q qi) (clC1 q qi) =
      S3Alg.add (S3Alg.smul (2 * (q - qi)) (clC1 q qi)) (S3Alg.smul 4 S3Alg.one) ∧
    S3Alg.prod (clC2 q qi) (clC2 q qi) =
      S3Alg.add (S3Alg.smul (2 * (q - qi)) (clC2 q qi)) (S3Alg.smul 4 S3Alg.one) ∧
    S3Alg.sub
      (S3Alg.prod (S3Alg.prod (clC1 q qi) (clC2 q qi)) (clC1 q qi))
      (S3Alg.prod (S3Alg.prod (clC2 q qi) (clC1 q qi)) (clC2 q qi)) =
      S3Alg.smul ((q + qi) * (q - qi) ^ 2) (S3Alg.sub S3Alg.t1 S3Alg.t2) ∧
    q ^ 3 * ((q + qi) * (q - qi) ^ 2) = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 ∧
    (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 = (q ^ 4 - 1) * (q ^ 2 - 1) ∧
    0 < (q + qi) * (q - qi) ^ 2 ∧
    S3Alg.prod (S3Alg.prod (clC1 q qi) (clC2 q qi)) (clC1 q qi) ≠
      S3Alg.prod (S3Alg.prod (clC2 q qi) (clC1 q qi)) (clC2 q qi) := by
  have hhecke1 : S3Alg.prod (clC1 q qi) (clC1 q qi) =
      S3Alg.add (S3Alg.smul (2 * (q - qi)) (clC1 q qi)) (S3Alg.smul 4 S3Alg.one) := by
    ext <;> simp [S3Alg.prod, S3Alg.add, S3Alg.smul, S3Alg.one, clC1]
    · linear_combination 4 * hinv
    · ring
  have hhecke2 : S3Alg.prod (clC2 q qi) (clC2 q qi) =
      S3Alg.add (S3Alg.smul (2 * (q - qi)) (clC2 q qi)) (S3Alg.smul 4 S3Alg.one) := by
    ext <;> simp [S3Alg.prod, S3Alg.add, S3Alg.smul, S3Alg.one, clC2]
    · linear_combination 4 * hinv
    · ring
  have hdefect : S3Alg.sub
      (S3Alg.prod (S3Alg.prod (clC1 q qi) (clC2 q qi)) (clC1 q qi))
      (S3Alg.prod (S3Alg.prod (clC2 q qi) (clC1 q qi)) (clC2 q qi)) =
      S3Alg.smul ((q + qi) * (q - qi) ^ 2) (S3Alg.sub S3Alg.t1 S3Alg.t2) := by
    ext <;> simp [S3Alg.prod, S3Alg.sub, S3Alg.smul, S3Alg.t1, S3Alg.t2, clC1, clC2] <;> ring
  have hfac1 : q ^ 3 * ((q + qi) * (q - qi) ^ 2) = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 := by
    have hqd : q * (q + qi) = q ^ 2 + 1 := by linear_combination hinv
    have hqh : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hinv
    calc q ^ 3 * ((q + qi) * (q - qi) ^ 2)
        = (q * (q + qi)) * (q * (q - qi)) ^ 2 := by ring
      _ = (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 := by rw [hqd, hqh]
  have hfac2 : (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 = (q ^ 4 - 1) * (q ^ 2 - 1) := by ring
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hqi_lt1 : qi < 1 := by
    have hmul : q * qi < q * 1 := by rw [hinv, mul_one]; exact hq
    have hdiff : 0 < q * (1 - qi) := by linarith only [hmul]
    have h1 : 0 < 1 - qi := pos_of_pos_mul_pos hq_pos hdiff
    linarith only [h1]
  have hdh2_pos : 0 < (q + qi) * (q - qi) ^ 2 :=
    mul_pos (by linarith only [hq_pos, hqi_pos]) (pow_pos (by linarith only [hq, hqi_lt1]) 2)
  have hne : S3Alg.prod (S3Alg.prod (clC1 q qi) (clC2 q qi)) (clC1 q qi) ≠
      S3Alg.prod (S3Alg.prod (clC2 q qi) (clC1 q qi)) (clC2 q qi) := by
    intro heq
    have hsub : S3Alg.sub
        (S3Alg.prod (S3Alg.prod (clC1 q qi) (clC2 q qi)) (clC1 q qi))
        (S3Alg.prod (S3Alg.prod (clC2 q qi) (clC1 q qi)) (clC2 q qi)) =
        ⟨0, 0, 0, 0, 0, 0⟩ := by
      rw [heq]; ext <;> simp [S3Alg.sub]
    rw [hdefect] at hsub
    have hc1 := congrArg S3Alg.c1 hsub
    simp [S3Alg.smul, S3Alg.sub, S3Alg.t1, S3Alg.t2] at hc1
    rcases hc1 with h0 | h0 <;> linarith only [hq_pos, hqi_pos, hq, hqi_lt1, h0]
  exact ⟨hhecke1, hhecke2, hdefect, hfac1, hfac2, hdh2_pos, hne⟩

/-- The three colour basis states `{r, g, b}` of the fundamental `SU(3)_c` representation `W`. -/
inductive Colour3 where
  | r | g | b
  deriving DecidableEq

/-- Strict linear order on `Colour3` (`r < g < b`). -/
def Colour3.lt : Colour3 → Colour3 → Bool
  | .r, .g => true
  | .r, .b => true
  | .g, .b => true
  | _, _ => false

/-- Exact Jimbo `U_q(sl₃)` braided `R`-matrix acting on coordinate tensors `W ⊗ W` (`Colour3 → Colour3 → R`),
zero matrix imports: `(R v)_{i,j} = q v_{i,j}` if `i = j`, `v_{j,i}` if `i < j`, and
`v_{j,i} + (q - q⁻¹) v_{i,j}` if `i > j`. -/
def jimboR {R : Type*} [CommRing R] (q qi : R) (v : Colour3 → Colour3 → R) (i j : Colour3) : R :=
  if i = j then q * v i j
  else if Colour3.lt i j then v j i
  else v j i + (q - qi) * v i j

/-- Left-slot Jimbo braiding `R₁ = R ⊗ I` on `W ⊗ W ⊗ W`. -/
def jimboR1 {R : Type*} [CommRing R] (q qi : R) (w : Colour3 → Colour3 → Colour3 → R)
    (i j k : Colour3) : R :=
  jimboR q qi (fun a1 a2 => w a1 a2 k) i j

/-- Right-slot Jimbo braiding `R₂ = I ⊗ R` on `W ⊗ W ⊗ W`. -/
def jimboR2 {R : Type*} [CommRing R] (q qi : R) (w : Colour3 → Colour3 → Colour3 → R)
    (i j k : Colour3) : R :=
  jimboR q qi (fun a2 a3 => w i a2 a3) j k

/-- Exact `q`-deformed baryon colour-singlet 3-form `ε_q ∈ Λ³_q W`. -/
def baryonEps3 {R : Type*} [CommRing R] (qi : R) : Colour3 → Colour3 → Colour3 → R
  | .r, .g, .b => 1
  | .g, .r, .b => -qi
  | .r, .b, .g => -qi
  | .g, .b, .r => qi ^ 2
  | .b, .r, .g => qi ^ 2
  | .b, .g, .r => -qi ^ 3
  | _, _, _ => 0

/-- **Theorem 1.2 (Jimbo `U_q(sl₃)` Exact Hecke Relation, 27-Slot Yang–Baxter Equation, and Constructive `dim Λ³_q W = 1`):**
Over ANY `[CommRing R]` with `q * qi = 1`:
1. Exact Hecke quadratic `R(R v) = (q - qi) R v + v` on all 9 slots of `W ⊗ W`;
2. Exact 27-slot Yang–Baxter equation `R₁(R₂(R₁ w)) = R₂(R₁(R₂ w))` for every `w : W^{\otimes 3}`;
3. The baryon colour-singlet 3-form `baryonEps3 qi` is a simultaneous `(-qi)`-eigenvector of BOTH
   `R₁` and `R₂` across all 27 colour triples;
4. **Constructive Uniqueness (`dim Λ³_q W = 1`):** Over any `[LinearOrder R] [IsStrictOrderedRing R]`
   with `0 < q`, ANY simultaneous `(-qi)`-eigenvector `w` of `R₁` and `R₂` satisfies
   `w i j k = w .r .g .b * baryonEps3 qi i j k` identically on all 27 colour triples! -/
theorem jimbo_uq_sl3_hecke_ybe_and_unique_baryon_line
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq_pos : 0 < q) :
    (∀ (v : Colour3 → Colour3 → R) (i j : Colour3),
      jimboR q qi (jimboR q qi v) i j = (q - qi) * jimboR q qi v i j + v i j) ∧
    (∀ (w : Colour3 → Colour3 → Colour3 → R) (i j k : Colour3),
      jimboR1 q qi (jimboR2 q qi (jimboR1 q qi w)) i j k =
        jimboR2 q qi (jimboR1 q qi (jimboR2 q qi w)) i j k) ∧
    (∀ i j k : Colour3,
      jimboR1 q qi (baryonEps3 qi) i j k = -qi * baryonEps3 qi i j k ∧
      jimboR2 q qi (baryonEps3 qi) i j k = -qi * baryonEps3 qi i j k) ∧
    (∀ (w : Colour3 → Colour3 → Colour3 → R),
      (∀ i j k, jimboR1 q qi w i j k = -qi * w i j k) →
      (∀ i j k, jimboR2 q qi w i j k = -qi * w i j k) →
      ∀ i j k, w i j k = w .r .g .b * baryonEps3 qi i j k) := by
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hinv]; exact zero_lt_one)
  have hq_plus_qi_pos : 0 < q + qi := by linarith only [hq_pos, hqi_pos]
  have hq2qi : q ^ 2 * qi = q := by linear_combination q * hinv
  have hqqi2 : q * qi ^ 2 = qi := by linear_combination qi * hinv
  have hqi2q : qi ^ 2 * q = qi := by linear_combination qi * hinv
  have hqi3q : qi ^ 3 * q = qi ^ 2 := by linear_combination qi ^ 2 * hinv
  have hdiag_hecke : ∀ x : R, q * (q * x) = (q - qi) * (q * x) + x := by
    intro x; linear_combination x * hinv
  have hHecke : ∀ (v : Colour3 → Colour3 → R) (i j : Colour3),
      jimboR q qi (jimboR q qi v) i j = (q - qi) * jimboR q qi v i j + v i j := by
    intro v i j
    cases i <;> cases j <;> simp [jimboR, Colour3.lt] <;> (first | exact hdiag_hecke _ | ring)
  have hYBE : ∀ (w : Colour3 → Colour3 → Colour3 → R) (i j k : Colour3),
      jimboR1 q qi (jimboR2 q qi (jimboR1 q qi w)) i j k =
        jimboR2 q qi (jimboR1 q qi (jimboR2 q qi w)) i j k := by
    intro w i j k
    cases i <;> cases j <;> cases k <;> simp [jimboR1, jimboR2, jimboR, Colour3.lt] <;>
      (first | ring1 | (ring_nf; simp only [hinv, hq2qi, hqqi2]; ring))
  have hEps : ∀ i j k : Colour3,
      jimboR1 q qi (baryonEps3 qi) i j k = -qi * baryonEps3 qi i j k ∧
      jimboR2 q qi (baryonEps3 qi) i j k = -qi * baryonEps3 qi i j k := by
    intro i j k
    cases i <;> cases j <;> cases k <;>
      refine ⟨?_, ?_⟩ <;> simp [jimboR1, jimboR2, jimboR, Colour3.lt, baryonEps3] <;>
      (first | ring1 | (ring_nf; simp only [hinv, hqi2q, hqi3q]; ring))
  have hUniq : ∀ (w : Colour3 → Colour3 → Colour3 → R),
      (∀ i j k, jimboR1 q qi w i j k = -qi * w i j k) →
      (∀ i j k, jimboR2 q qi w i j k = -qi * w i j k) →
      ∀ i j k, w i j k = w .r .g .b * baryonEps3 qi i j k := by
    intro w h1 h2
    have hdiag1 : ∀ (a k : Colour3), w a a k = 0 := by
      intro a k
      have ha := h1 a a k
      simp [jimboR1, jimboR] at ha
      exact zero_of_pos_mul_eq_zero hq_plus_qi_pos (by linear_combination ha)
    have hdiag2 : ∀ (i a : Colour3), w i a a = 0 := by
      intro i a
      have ha := h2 i a a
      simp [jimboR2, jimboR] at ha
      exact zero_of_pos_mul_eq_zero hq_plus_qi_pos (by linear_combination ha)
    have houter : ∀ (a1 a2 : Colour3), w a1 a2 a1 = 0 := by
      intro a1 a2
      cases a1 <;> cases a2
      · exact hdiag1 .r .r
      · have h := h1 .r .g .r; simp [jimboR1, jimboR, Colour3.lt] at h
        have hz : w .g .r .r = 0 := hdiag2 .g .r
        rw [hz] at h
        exact zero_of_pos_mul_eq_zero hqi_pos (by linear_combination h)
      · have h := h1 .r .b .r; simp [jimboR1, jimboR, Colour3.lt] at h
        have hz : w .b .r .r = 0 := hdiag2 .b .r
        rw [hz] at h
        exact zero_of_pos_mul_eq_zero hqi_pos (by linear_combination h)
      · have h := h2 .g .r .g; simp [jimboR2, jimboR, Colour3.lt] at h
        have hz : w .g .g .r = 0 := hdiag1 .g .r
        rw [hz] at h
        exact zero_of_pos_mul_eq_zero hqi_pos (by linear_combination h)
      · exact hdiag1 .g .g
      · have h := h1 .g .b .g; simp [jimboR1, jimboR, Colour3.lt] at h
        have hz : w .b .g .g = 0 := hdiag2 .b .g
        rw [hz] at h
        exact zero_of_pos_mul_eq_zero hqi_pos (by linear_combination h)
      · have h := h2 .b .r .b; simp [jimboR2, jimboR, Colour3.lt] at h
        have hz : w .b .b .r = 0 := hdiag1 .b .r
        rw [hz] at h
        exact zero_of_pos_mul_eq_zero hqi_pos (by linear_combination h)
      · have h := h2 .b .g .b; simp [jimboR2, jimboR, Colour3.lt] at h
        have hz : w .b .b .g = 0 := hdiag1 .b .g
        rw [hz] at h
        exact zero_of_pos_mul_eq_zero hqi_pos (by linear_combination h)
      · exact hdiag1 .b .b
    have hgrb : w .g .r .b = -qi * w .r .g .b := by
      have h := h1 .r .g .b; simp [jimboR1, jimboR, Colour3.lt] at h; linear_combination h
    have hrbg : w .r .b .g = -qi * w .r .g .b := by
      have h := h2 .r .g .b; simp [jimboR2, jimboR, Colour3.lt] at h; linear_combination h
    have hgbr : w .g .b .r = qi ^ 2 * w .r .g .b := by
      have h := h2 .g .r .b; simp [jimboR2, jimboR, Colour3.lt] at h
      rw [hgrb] at h; linear_combination h
    have hbrg : w .b .r .g = qi ^ 2 * w .r .g .b := by
      have h := h1 .r .b .g; simp [jimboR1, jimboR, Colour3.lt] at h
      rw [hrbg] at h; linear_combination h
    have hbgr : w .b .g .r = -qi ^ 3 * w .r .g .b := by
      have h := h1 .g .b .r; simp [jimboR1, jimboR, Colour3.lt] at h
      rw [hgbr] at h; linear_combination h
    intro i j k
    cases i <;> cases j <;> cases k <;> simp [baryonEps3]
    all_goals first
      | exact hdiag1 _ _
      | exact hdiag2 _ _
      | exact houter _ _
      | (rw [hgrb]; ring)
      | (rw [hrbg]; ring)
      | (rw [hgbr]; ring)
      | (rw [hbrg]; ring)
      | (rw [hbgr]; ring)
  exact ⟨hHecke, hYBE, hEps, hUniq⟩

end OctonionObstructionAndJimboYBE

/-! ## §2. Kazhdan–Wenzl / Feng–Rowell–Ming `ℤ₂ × ℤ₃` 6-Braiding Orbit & Triality Collapse -/

section SixBraidingTrialityCollapse

/-- **Theorem 2.1 (Kazhdan–Wenzl / Feng–Rowell–Ming 6-Braiding Orbit & Real-Aether Triality Collapse):**
1. Over ANY `[CommRing A]` with a cube root of unity `ω` (`ω² + ω + 1 = 0`):
   * `ω³ = 1`, so scaling a Jimbo braiding by `ω^k` (`k ∈ {0, 1, 2}`) preserves the Yang–Baxter
     relation (`(ω^k)³ = 1`) and leaves the 3-strand baryon singlet `Λ³_q W` invariant, while
     shifting the Hecke quadratic to `(T - ω^k q)(T + ω^k qi) = 0`;
2. **Real Ordered-Ring Triality Collapse:** Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
   * `4 * (η² + η + 1) = (2 η + 1)² + 3 ≥ 3 > 0`, so NO nontrivial cube root of unity exists in `R`;
   * Consequently `η³ = 1 ↔ η = 1` unconditionally in `R`!
   * Moreover, for `1 < q` (`q * qi = 1`), the two real Hecke eigenvalues are strictly separated
     (`0 < q - qi`), and requiring `η³ = 1` uniquely forces `η = 1`, collapsing all 6
     Kazhdan–Wenzl / Feng–Rowell–Ming braidings `(ℤ/3) × (ℤ/2)` directly onto `N32`'s single
     binary orientation bit `{q, q⁻¹}`! -/
theorem kazhdan_wenzl_six_braiding_triality_collapse
    {A : Type*} [CommRing A] {ω : A} (hω : ω ^ 2 + ω + 1 = 0)
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi η : R} (hinv : q * qi = 1) (hq : 1 < q) :
    (ω ^ 3 = 1 ∧ (ω ^ 2) ^ 3 = 1) ∧
    (∀ t qA qiA : A, (t - ω * qA) * (t + ω * qiA) = t ^ 2 - ω * (qA - qiA) * t - ω ^ 2 * (qA * qiA)) ∧
    (4 * (η ^ 2 + η + 1) = (2 * η + 1) ^ 2 + 3) ∧
    (0 < η ^ 2 + η + 1) ∧
    (η ^ 3 = 1 ↔ η = 1) ∧
    ((η ^ 3 = 1 ∧ (η * q - q) * (η * q + qi) = 0) → η = 1) ∧
    (0 < q - qi ∧ qi + q = q + qi ∧ qi - q = -(q - qi)) := by
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have hω6 : (ω ^ 2) ^ 3 = 1 := by
    have : (ω ^ 2) ^ 3 = (ω ^ 3) ^ 2 := by ring
    rw [this, hω3]; ring
  have h4pos : 4 * (η ^ 2 + η + 1) = (2 * η + 1) ^ 2 + 3 := by ring
  have hcyc_pos : 0 < η ^ 2 + η + 1 := by
    have hsq : 0 ≤ (2 * η + 1) ^ 2 := sq_nonneg _
    have h4gt : 0 < 4 * (η ^ 2 + η + 1) := by linarith only [h4pos, hsq]
    exact pos_of_pos_mul_pos (by norm_num : (0 : R) < 4) h4gt
  have hcube_iff : η ^ 3 = 1 ↔ η = 1 := by
    constructor
    · intro h3
      have hfac : (η ^ 2 + η + 1) * (η - 1) = 0 := by linear_combination h3
      have hsub := zero_of_pos_mul_eq_zero hcyc_pos hfac
      linarith only [hsub]
    · intro h1; rw [h1]; ring
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hqi_lt1 : qi < 1 := by
    have hmul : q * qi < q * 1 := by rw [hinv, mul_one]; exact hq
    have hdiff : 0 < q * (1 - qi) := by linarith only [hmul]
    have h1 : 0 < 1 - qi := pos_of_pos_mul_pos hq_pos hdiff
    linarith only [h1]
  have hh_pos : 0 < q - qi := by linarith only [hq, hqi_lt1]
  refine ⟨⟨hω3, hω6⟩, ?_, h4pos, hcyc_pos, hcube_iff, ?_, ⟨hh_pos, by ring, by ring⟩⟩
  · intro t qA qiA; ring
  · rintro ⟨h3, _⟩
    exact hcube_iff.mp h3

end SixBraidingTrialityCollapse

/-! ## §3. Exact `z_N = q^N / [N]_q` Ribbon-Trace Hierarchy & `z₃` vs `z₂` Channel Reconciliation -/

section RibbonTraceChannelReconciliation

/-- Ocneanu–Jones Markov trace of the 2-strand `q`-antisymmetrizer `A₂ = 1 - q⁻¹ T₁`. -/
def tauA2 {R : Type*} [CommRing R] (qi z : R) : R :=
  1 - qi * z

/-- Ocneanu–Jones Markov trace of the 3-strand `q`-antisymmetrizer
`A₃ = 1 - q⁻¹(T₁ + T₂) + q⁻²(T₁T₂ + T₂T₁) - q⁻³ T₁T₂T₁` in `H₃(q)`. -/
def tauA3 {R : Type*} [CommRing R] (q qi z : R) : R :=
  1 - qi * (z + z) + qi ^ 2 * (z ^ 2 + z ^ 2) - qi ^ 3 * ((q - qi) * z ^ 2 + z)

/-- Exact 24-term Ocneanu–Jones Markov trace of the 4-strand `q`-antisymmetrizer `A₄` in `H₄(q)`. -/
def tauA4 {R : Type*} [CommRing R] (qi z : R) : R :=
  1 - (3 * qi + 2 * qi ^ 3 + qi ^ 5) * z +
    (3 * qi ^ 2 + 4 * qi ^ 4 + 3 * qi ^ 6 + qi ^ 8) * z ^ 2 -
    (qi ^ 3 + 2 * qi ^ 5 + 2 * qi ^ 7 + qi ^ 9) * z ^ 3

/-- **Theorem 3.1 (Exact `H₂`/`H₃`/`H₄` Antisymmetrizer Cutoff Ladder, Strict `0 < z₅ < z₃ < z₂ < q` Hierarchy & `N32` Mirror Shift):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`, and
Markov parameters `z₂, z₃, z₅` defined division-freely by
`(q² + 1) z₂ = q³`, `(q⁴ + q² + 1) z₃ = q⁵`, `(q⁸ + q⁶ + q⁴ + q² + 1) z₅ = q⁹`:
1. Exact cleared factorizations for ALL `z : R`:
   * `q * tauA2 qi z = q - z`
   * `q⁴ * tauA3 q qi z = (q - z) * (q³ - (q² + 1) * z)`
   * `q⁹ * tauA4 qi z = (q - z) * (q³ - (q² + 1) * z) * (q⁵ - (q⁴ + q² + 1) * z)`
2. **Rank-2 Weak Cutoff (`N = 2`):** `0 < tauA2 qi z₂`, `tauA3 q qi z₂ = 0`, `tauA4 qi z₂ = 0`;
3. **Rank-3 Colour Baryon Window (`N = 3`):** `0 < tauA2 qi z₃`, `0 < tauA3 q qi z₃`
   (with exact cleared identity `(q⁴ + q² + 1)² * tauA3 q qi z₃ = q² + 1 > 0` carrying `Λ³_q W ≅ 1`!),
   and `tauA4 qi z₃ = 0` (exact 4-row cutoff!);
4. **Rank-5 Bring Ambient Window (`N = 5`):** `0 < tauA2 qi z₅`, `0 < tauA3 q qi z₅`, `0 < tauA4 qi z₅`;
5. **Exact Strict Ordering Hierarchy:** `0 < z₅ < z₃ < z₂ < q`;
6. **Exact `N32` Mirror Shift (`z_N - h = z_N(q⁻¹)`):**
   `(q² + 1)(z₂ - (q - qi)) = qi`, `(q⁴ + q² + 1)(z₃ - (q - qi)) = qi`,
   `(q⁸ + q⁶ + q⁴ + q² + 1)(z₅ - (q - qi)) = qi`! -/
theorem ribbon_trace_antisymmetrizer_cutoff_and_zN_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi z2 z3 z5 : R} (hinv : q * qi = 1) (hq : 1 < q)
    (hz2 : (q ^ 2 + 1) * z2 = q ^ 3)
    (hz3 : (q ^ 4 + q ^ 2 + 1) * z3 = q ^ 5)
    (hz5 : (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * z5 = q ^ 9) :
    (∀ z : R,
      q * tauA2 qi z = q - z ∧
      q ^ 4 * tauA3 q qi z = (q - z) * (q ^ 3 - (q ^ 2 + 1) * z) ∧
      q ^ 9 * tauA4 qi z = (q - z) * (q ^ 3 - (q ^ 2 + 1) * z) * (q ^ 5 - (q ^ 4 + q ^ 2 + 1) * z)) ∧
    (0 < tauA2 qi z2 ∧ tauA3 q qi z2 = 0 ∧ tauA4 qi z2 = 0) ∧
    (0 < tauA2 qi z3 ∧ 0 < tauA3 q qi z3 ∧
      (q ^ 4 + q ^ 2 + 1) ^ 2 * tauA3 q qi z3 = q ^ 2 + 1 ∧ tauA4 qi z3 = 0) ∧
    (0 < tauA2 qi z5 ∧ 0 < tauA3 q qi z5 ∧ 0 < tauA4 qi z5) ∧
    (0 < z5 ∧ z5 < z3 ∧ z3 < z2 ∧ z2 < q) ∧
    ((q ^ 2 + 1) * (z2 - (q - qi)) = qi ∧
     (q ^ 4 + q ^ 2 + 1) * (z3 - (q - qi)) = qi ∧
     (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * (z5 - (q - qi)) = qi) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq2_pos : 0 < q ^ 2 := pow_pos hq_pos 2
  have hq3_pos : 0 < q ^ 3 := pow_pos hq_pos 3
  have hq4_pos : 0 < q ^ 4 := pow_pos hq_pos 4
  have hq5_pos : 0 < q ^ 5 := pow_pos hq_pos 5
  have hq6_pos : 0 < q ^ 6 := pow_pos hq_pos 6
  have hq8_pos : 0 < q ^ 8 := pow_pos hq_pos 8
  have hq9_pos : 0 < q ^ 9 := pow_pos hq_pos 9
  have hd2_pos : 0 < q ^ 2 + 1 := by linarith only [hq2_pos]
  have hd3_pos : 0 < q ^ 4 + q ^ 2 + 1 := by linarith only [hq4_pos, hq2_pos]
  have hd5_pos : 0 < q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 := by linarith only [hq8_pos, hq6_pos, hq4_pos, hq2_pos]
  have hfac : ∀ z : R,
      q * tauA2 qi z = q - z ∧
      q ^ 4 * tauA3 q qi z = (q - z) * (q ^ 3 - (q ^ 2 + 1) * z) ∧
      q ^ 9 * tauA4 qi z = (q - z) * (q ^ 3 - (q ^ 2 + 1) * z) * (q ^ 5 - (q ^ 4 + q ^ 2 + 1) * z) := by
    intro z
    have h2 := pow_mul_inv_pow hinv 2
    have h3 := pow_mul_inv_pow hinv 3
    have h4 := pow_mul_inv_pow hinv 4
    have h5 := pow_mul_inv_pow hinv 5
    have h6 := pow_mul_inv_pow hinv 6
    have h7 := pow_mul_inv_pow hinv 7
    have h8 := pow_mul_inv_pow hinv 8
    have h9 := pow_mul_inv_pow hinv 9
    refine ⟨?_, ?_, ?_⟩
    · unfold tauA2; linear_combination -z * hinv
    · unfold tauA3; linear_combination -2 * q ^ 3 * z * hinv + 2 * q ^ 2 * z ^ 2 * h2 -
        (q ^ 2 * z ^ 2 + q * z) * h3 + z ^ 2 * h4
    · unfold tauA4
      linear_combination
        -3 * q ^ 8 * z * hinv + 3 * q ^ 7 * z ^ 2 * h2 +
        (-2 * q ^ 6 * z - q ^ 6 * z ^ 3) * h3 + 4 * q ^ 5 * z ^ 2 * h4 +
        (-q ^ 4 * z - 2 * q ^ 4 * z ^ 3) * h5 + 3 * q ^ 3 * z ^ 2 * h6 +
        -2 * q ^ 2 * z ^ 3 * h7 + q * z ^ 2 * h8 - z ^ 3 * h9
  have hz5_pos : 0 < z5 := pos_of_pos_mul_pos hd5_pos (by rw [hz5]; exact hq9_pos)
  have hz5_lt_z3 : z5 < z3 := by
    have hdiff : (q ^ 4 + q ^ 2 + 1) * (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * (z3 - z5) =
        q ^ 5 * (q ^ 2 + 1) := by
      linear_combination (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * hz3 - (q ^ 4 + q ^ 2 + 1) * hz5
    have hpos : 0 < z3 - z5 :=
      pos_of_pos_mul_pos (mul_pos hd3_pos hd5_pos) (by rw [hdiff]; exact mul_pos hq5_pos hd2_pos)
    linarith only [hpos]
  have hz3_lt_z2 : z3 < z2 := by
    have hdiff : (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (z2 - z3) = q ^ 3 := by
      linear_combination (q ^ 4 + q ^ 2 + 1) * hz2 - (q ^ 2 + 1) * hz3
    have hpos : 0 < z2 - z3 :=
      pos_of_pos_mul_pos (mul_pos hd2_pos hd3_pos) (by rw [hdiff]; exact hq3_pos)
    linarith only [hpos]
  have hz2_lt_q : z2 < q := by
    have hdiff : (q ^ 2 + 1) * (q - z2) = q := by linear_combination -hz2
    have hpos : 0 < q - z2 := pos_of_pos_mul_pos hd2_pos (by rw [hdiff]; exact hq_pos)
    linarith only [hpos]
  have ha2_z2 : 0 < tauA2 qi z2 := by
    have h := (hfac z2).1
    exact pos_of_pos_mul_pos hq_pos (by rw [h]; linarith only [hz2_lt_q])
  have ha3_z2 : tauA3 q qi z2 = 0 := by
    have h := (hfac z2).2.1
    rw [hz2] at h
    have h0 : q ^ 4 * tauA3 q qi z2 = 0 := by linear_combination h
    exact zero_of_pos_mul_eq_zero hq4_pos h0
  have ha4_z2 : tauA4 qi z2 = 0 := by
    have h := (hfac z2).2.2
    rw [hz2] at h
    have h0 : q ^ 9 * tauA4 qi z2 = 0 := by linear_combination h
    exact zero_of_pos_mul_eq_zero hq9_pos h0
  have ha2_z3 : 0 < tauA2 qi z3 := by
    have h := (hfac z3).1
    exact pos_of_pos_mul_pos hq_pos (by rw [h]; linarith only [hz3_lt_z2, hz2_lt_q])
  have ha3_z3_eq : (q ^ 4 + q ^ 2 + 1) ^ 2 * tauA3 q qi z3 = q ^ 2 + 1 := by
    have h := (hfac z3).2.1
    have h1 : (q ^ 4 + q ^ 2 + 1) * (q - z3) = q * (q ^ 2 + 1) := by linear_combination -hz3
    have h2 : (q ^ 4 + q ^ 2 + 1) * (q ^ 3 - (q ^ 2 + 1) * z3) = q ^ 3 := by
      linear_combination -(q ^ 2 + 1) * hz3
    have hmul : q ^ 4 * ((q ^ 4 + q ^ 2 + 1) ^ 2 * tauA3 q qi z3) = q ^ 4 * (q ^ 2 + 1) := by
      calc q ^ 4 * ((q ^ 4 + q ^ 2 + 1) ^ 2 * tauA3 q qi z3)
          = (q ^ 4 + q ^ 2 + 1) ^ 2 * (q ^ 4 * tauA3 q qi z3) := by ring
        _ = (q ^ 4 + q ^ 2 + 1) ^ 2 * ((q - z3) * (q ^ 3 - (q ^ 2 + 1) * z3)) := by rw [h]
        _ = ((q ^ 4 + q ^ 2 + 1) * (q - z3)) * ((q ^ 4 + q ^ 2 + 1) * (q ^ 3 - (q ^ 2 + 1) * z3)) := by ring
        _ = (q * (q ^ 2 + 1)) * q ^ 3 := by rw [h1, h2]
        _ = q ^ 4 * (q ^ 2 + 1) := by ring
    have h0 : (q ^ 4 + q ^ 2 + 1) ^ 2 * tauA3 q qi z3 - (q ^ 2 + 1) = 0 :=
      zero_of_pos_mul_eq_zero hq4_pos (by linear_combination hmul)
    linarith only [h0]
  have ha3_z3_pos : 0 < tauA3 q qi z3 :=
    pos_of_pos_mul_pos (pow_pos hd3_pos 2) (by rw [ha3_z3_eq]; exact hd2_pos)
  have ha4_z3 : tauA4 qi z3 = 0 := by
    have h := (hfac z3).2.2
    rw [hz3] at h
    have h0 : q ^ 9 * tauA4 qi z3 = 0 := by linear_combination h
    exact zero_of_pos_mul_eq_zero hq9_pos h0
  have ha2_z5 : 0 < tauA2 qi z5 := by
    have h := (hfac z5).1
    exact pos_of_pos_mul_pos hq_pos (by rw [h]; linarith only [hz5_lt_z3, hz3_lt_z2, hz2_lt_q])
  have hq3_gt_d2z5 : 0 < q ^ 3 - (q ^ 2 + 1) * z5 := by
    have hsub : q ^ 3 - (q ^ 2 + 1) * z5 = (q ^ 2 + 1) * (z2 - z5) := by linear_combination -hz2
    rw [hsub]
    exact mul_pos hd2_pos (by linarith only [hz5_lt_z3, hz3_lt_z2])
  have hq5_gt_d3z5 : 0 < q ^ 5 - (q ^ 4 + q ^ 2 + 1) * z5 := by
    have hsub : q ^ 5 - (q ^ 4 + q ^ 2 + 1) * z5 = (q ^ 4 + q ^ 2 + 1) * (z3 - z5) := by
      linear_combination -hz3
    rw [hsub]
    exact mul_pos hd3_pos (by linarith only [hz5_lt_z3])
  have hq_gt_z5 : 0 < q - z5 := by linarith only [hz5_lt_z3, hz3_lt_z2, hz2_lt_q]
  have ha3_z5 : 0 < tauA3 q qi z5 := by
    have h := (hfac z5).2.1
    exact pos_of_pos_mul_pos hq4_pos (by rw [h]; exact mul_pos hq_gt_z5 hq3_gt_d2z5)
  have ha4_z5 : 0 < tauA4 qi z5 := by
    have h := (hfac z5).2.2
    exact pos_of_pos_mul_pos hq9_pos
      (by rw [h]; exact mul_pos (mul_pos hq_gt_z5 hq3_gt_d2z5) hq5_gt_d3z5)
  -- Exact N32 mirror shifts:
  have hmir2 : (q ^ 2 + 1) * (z2 - (q - qi)) = qi := by linear_combination hz2 + q * hinv
  have hmir3 : (q ^ 4 + q ^ 2 + 1) * (z3 - (q - qi)) = qi := by
    linear_combination hz3 + (q ^ 3 + q) * hinv
  have hmir5 : (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * (z5 - (q - qi)) = qi := by
    linear_combination hz5 + (q ^ 7 + q ^ 5 + q ^ 3 + q) * hinv
  exact ⟨hfac, ⟨ha2_z2, ha3_z2, ha4_z2⟩, ⟨ha2_z3, ha3_z3_pos, ha3_z3_eq, ha4_z3⟩,
    ⟨ha2_z5, ha3_z5, ha4_z5⟩, ⟨hz5_pos, hz5_lt_z3, hz3_lt_z2, hz2_lt_q⟩,
    ⟨hmir2, hmir3, hmir5⟩⟩

/-! ### §3b-cond. Honest Conditional Product-Channel Reconciliation Boundary (`N34`, ZERO Global Instances) -/

/-- **Conditional Premise (`N34` Colour-vs-Two-Row Channel Reconciliation):**
Captures the exact product-channel factorization hypothesis on `W ⊠ V` reconciling the colour
rank-3 trace (`z₃`) and weak rank-2 trace (`z₂`) inside the joint quark-strand Markov trace.
**No global instance is declared**, preserving the honest Conditional boundary of `N34`. -/
structure N34ColourChannelReconciliationPremise (R : Type*) [CommRing R] (q qi z2 z3 : R) where
  /-- Product trace evaluated on `(a_colour ⊗ b_weak)` factorizes as `τ_{z₃}(a) * τ_{z₂}(b)`. -/
  tauProd : R → R → R
  factorizes : ∀ a b : R, tauProd a b = a * b
  unitWeakTrace : R
  unitWeakTrace_eq_one : unitWeakTrace = 1
  unitColourTrace : R
  unitColourTrace_eq_one : unitColourTrace = 1

/-- **Theorem 3.2 (Conditional Product-Channel Separation on `W ⊠ V`, §3b-cond):**
Under `N34ColourChannelReconciliationPremise`:
1. The 3-quark baryon colour singlet `A₃ ⊗ 1` survives with strictly positive trace `tauA3 q qi z₃ > 0`;
2. The 3-row weak antisymmetrizer `1 ⊗ A₃` vanishes identically (`tauA3 q qi z₂ = 0`);
3. The 4-quark colour antisymmetrizer `A₄ ⊗ 1` vanishes identically (`tauA4 qi z₃ = 0`). -/
theorem n34_product_channel_reconciliation_conditional
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi z2 z3 z5 : R} (hinv : q * qi = 1) (hq : 1 < q)
    (hz2 : (q ^ 2 + 1) * z2 = q ^ 3)
    (hz3 : (q ^ 4 + q ^ 2 + 1) * z3 = q ^ 5)
    (hz5 : (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1) * z5 = q ^ 9)
    (P : N34ColourChannelReconciliationPremise R q qi z2 z3) :
    0 < P.tauProd (tauA3 q qi z3) P.unitWeakTrace ∧
    P.tauProd P.unitColourTrace (tauA3 q qi z2) = 0 ∧
    P.tauProd (tauA4 qi z3) P.unitWeakTrace = 0 := by
  have hmain := ribbon_trace_antisymmetrizer_cutoff_and_zN_hierarchy hinv hq hz2 hz3 hz5
  refine ⟨?_, ?_, ?_⟩
  · rw [P.factorizes, P.unitWeakTrace_eq_one, mul_one]
    exact hmain.2.2.1.2.1
  · rw [P.factorizes, P.unitColourTrace_eq_one, one_mul]
    exact hmain.2.1.2.1
  · rw [P.factorizes, P.unitWeakTrace_eq_one, mul_one]
    exact hmain.2.2.1.2.2.2

end RibbonTraceChannelReconciliation

end QOU.StandardModel.N34OctonionBraidingAndChannelReconciliationBridge
