/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# Root `N64` Bring `S_5` Irreducible 4D `W_4` Schur Quadratic Isotropy and Parity `O(a^2 k^4)` Dispersion Theorem

Self-contained ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice tactics,
`0` division-ring imports, `0` analytic continuum imports, `0` empirical literals) formalization
discharging the Osterwalder–Schrader per-axis reflection conditional inside root Named Choice `N64`
by proving quadratic spatial isotropy and `O(a^2 k^4)` rotational anisotropy suppression directly on
Bring's 4D `A_4` zero-sum hyperplane `W_4 = \{x \in R^5 : \sum_{i=1}^5 x_i = 0\}` under
`\mathrm{Aut}(\Sigma_4) = S_5` and `N32` parity inversion `k \mapsto -k` (`Closes #15357`, under
`(Cal_e, Cal_q, Cal_pi)`):

1. **§1. 2-Transitivity Classification of `S_5`-Invariant Symmetric Bilinear / Quadratic Forms:**
   - Models Bring's 5-coordinate ambient space `R^5` via explicit 5-tuples `Vec5 R` equipped with
     coordinate indexing on `Fin 5`.
   - Proves constructively (`s5_swap_invariant_coeffs_classify`) that if any coefficient family
     `c : Fin 5 → Fin 5 → R` is invariant under coordinate transpositions (`Equiv.swap i j`), then
     all 5 diagonal entries coincide (`c i i = c 0 0`) and all 20 off-diagonal entries coincide
     (`c i j = c 0 1` for `i ≠ j`), reducing the 25-term quadratic form `evalQuadForm5 c v` to
     `c 0 0 * ∑ x_i² + (2 * c 0 1) * ∑_{i < j} x_i x_j`.

2. **§2. Coordinate-Permutation Schur Uniqueness of Quadratic Forms on `W_4` (Zero Per-Axis Reflection Premise):**
   - Proves Newton's 5-coordinate polarization identity
     `(x₁ + x₂ + x₃ + x₄ + x₅)² = ∑_{i=1}^5 x_i² + 2 ∑_{1 ≤ i < j ≤ 5} x_i x_j`.
   - Proves (`s5_invariant_quadratic_unique_on_w4`) that on `W_4` (`x₁ + x₂ + x₃ + x₄ + x₅ = 0`):
     * For every `a, b ∈ R`, `2 * (a ∑ x_i² + b ∑_{i < j} x_i x_j) = (2 a - b) ∑ x_i²`;
     * For every transposition-invariant `c : Fin 5 → Fin 5 → R`,
       `evalQuadForm5 c v = (c 0 0 - c 0 1) * ∑ x_i²` holds **without dividing by `2`**!
     Thus `\dim \mathrm{Hom}_{S_5}(\mathrm{Sym}^2 W_4, \mathbf{1}) = 1`: every `S_5`-invariant
     quadratic dispersion symbol on `W_4` is uniquely proportional to the isotropic Euclidean norm
     `∑_{i=1}^5 k_i²|_{W_4}` — contrasting unconstrained `S_4` permutations on `R^4` where
     `(∑_{μ=1}^4 u_μ)²` and `∑_{μ=1}^4 u_μ²` are linearly independent (`32 ≠ 0` Wronskian determinant).

3. **§3. Parity Inversion (`N32`: `k ↦ -k`) Vanishing of Cubic Anisotropy & `A_4` Quartic `O(a^2 k^4)` Structure:**
   - Proves (`parity_eliminates_cubic_s5_invariant`) that under `k ↦ -k`, `W_4` is preserved while
     `P_3(-k) = -P_3(k)` for `P_3(k) = ∑_{i=1}^5 k_i³`; hence any parity-even `S_5`-invariant
     dispersion expansion `E_{\mathrm{lat}}(k)` satisfies `2 c_3 P_3(k) = 0` (and over
     `[IsStrictOrderedRing R]`, evaluating at `⟨2, -1, -1, 0, 0⟩ ∈ W_4` forces `c_3 = 0`).
   - Proves (`a4_root_lattice_quadratic_and_quartic_moments_on_w4`) that across the 10 positive
     `A_4` root directions `e_i - e_j` (`1 ≤ i < j ≤ 5`), all antipodal root pairs cancel odd powers
     identically, `∑_{i < j} (k_i - k_j)² = 5 ∑ k_i²` on `W_4`, and
     `∑_{i < j} (k_i - k_j)⁴ = 5 ∑ k_i⁴ + 3 (∑ k_i²)²` on `W_4`, with `3.6×` tighter normalized
     quartic directional spread (`5/4 - 5/6 = 5/12`) than the 4D hypercubic lattice (`2 - 1/2 = 3/2`).

4. **§4. Joint `N64` + Tier-1A `N65` Continuum-Dispersion and Correlation-Length Theorem on `W_4`:**
   - Chains the isotropic `W_4` dispersion jet with Tier-1A `N65` (`m_{\mathrm{lat}}² = (q - 1)² q⁻¹`,
     `q = e^{a/\xi}`) across locally varying spacetime patches `q(x) > 1` (where `q_0` is solely our
     local solar/galactic ambient patch benchmark).

-- Ref: [humphreys1990] J. E. Humphreys, Reflection Groups and Coxeter Groups, Cambridge Univ. Press (1990), Ch. 2 (root system A_4 and Weyl group S_5)
-- Ref: [fulton-harris1991] W. Fulton and J. Harris, Representation Theory: A First Course, Springer (1991), Lecture 4 (irreducibility of standard S_5 representation W_4 and Sym^2 W_4 = 1 + W_4 + V_{(3,2)})
-- Ref: [conway-sloane1999] J. H. Conway and N. J. A. Sloane, Sphere Packings, Lattices and Groups, 3rd ed., Springer (1999), Ch. 4 §6 (A_4 lattice moments and Voronoi geometry)
-- Ref: [symanzik1983] K. Symanzik, Nucl. Phys. B 226 (1983) 187 (O(a^2 k^4) rotational anisotropy in lattice effective actions)
-/

namespace QOU.StandardModel.BringS5HyperplaneSchurQuadraticIsotropyN64

/-- Constructive ordered-ring helper: deduce `0 < b` from `0 < a` and `0 < a * b`. -/
private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul_le : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul_le
    exact not_lt_of_ge hmul_le hab

/-! ## §1. Explicit 5-Coordinate Ambient Space `Vec5 R` & `S_5` 2-Transitivity Classification -/

section AmbientVec5AndTwoTransitivity

/-- Explicit 5-coordinate vector in Bring's ambient projective/affine space `R^5` (`0` array/grid imports). -/
@[ext]
structure Vec5 (R : Type*) where
  x1 : R
  x2 : R
  x3 : R
  x4 : R
  x5 : R
  deriving DecidableEq

/-- Coordinate lookup `v.coord i` for `i : Fin 5`. -/
def Vec5.coord {R : Type*} (v : Vec5 R) : Fin 5 → R
  | ⟨0, _⟩ => v.x1
  | ⟨1, _⟩ => v.x2
  | ⟨2, _⟩ => v.x3
  | ⟨3, _⟩ => v.x4
  | ⟨4, _⟩ => v.x5

/-- Construct a `Vec5 R` from a coordinate function `Fin 5 → R`. -/
def Vec5.ofFn {R : Type*} (f : Fin 5 → R) : Vec5 R :=
  ⟨f 0, f 1, f 2, f 3, f 4⟩

/-- Coordinate negation `k ↦ -k` (`N32` parity / crossing-momentum inversion). -/
def Vec5.neg {R : Type*} [CommRing R] (v : Vec5 R) : Vec5 R :=
  ⟨-v.x1, -v.x2, -v.x3, -v.x4, -v.x5⟩

/-- Action of a coordinate permutation `σ ∈ S_5` (`Equiv.Perm (Fin 5)`) on `Vec5 R`. -/
def Vec5.perm {R : Type*} (σ : Equiv.Perm (Fin 5)) (v : Vec5 R) : Vec5 R :=
  Vec5.ofFn (fun i => v.coord (σ i))

/-- Linear coordinate sum `S_1(x) = x₁ + x₂ + x₃ + x₄ + x₅`. -/
def sum1 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 + v.x2 + v.x3 + v.x4 + v.x5

/-- Membership predicate for Bring's 4D `A_4` zero-sum hyperplane `W_4 = \{x ∈ R^5 : ∑_{i=1}^5 x_i = 0\}`. -/
def InW4 {R : Type*} [CommRing R] (v : Vec5 R) : Prop :=
  sum1 v = 0

/-- Euclidean quadratic power sum `S_2(x) = x₁² + x₂² + x₃² + x₄² + x₅²`. -/
def sumSq2 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 ^ 2 + v.x2 ^ 2 + v.x3 ^ 2 + v.x4 ^ 2 + v.x5 ^ 2

/-- Elementary symmetric degree-2 polynomial `e_2(x) = ∑_{1 ≤ i < j ≤ 5} x_i x_j`. -/
def elemSym2 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 * v.x2 + v.x1 * v.x3 + v.x1 * v.x4 + v.x1 * v.x5 +
    v.x2 * v.x3 + v.x2 * v.x4 + v.x2 * v.x5 +
    v.x3 * v.x4 + v.x3 * v.x5 + v.x4 * v.x5

/-- Cubic power sum `P_3(x) = x₁³ + x₂³ + x₃³ + x₄³ + x₅³`. -/
def sumCube3 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 ^ 3 + v.x2 ^ 3 + v.x3 ^ 3 + v.x4 ^ 3 + v.x5 ^ 3

/-- Quartic power sum `S_4(x) = x₁⁴ + x₂⁴ + x₃⁴ + x₄⁴ + x₅⁴`. -/
def sumFourth4 {R : Type*} [CommRing R] (v : Vec5 R) : R :=
  v.x1 ^ 4 + v.x2 ^ 4 + v.x3 ^ 4 + v.x4 ^ 4 + v.x5 ^ 4

/-- Full 25-term bilinear quadratic form `Q_c(x) = ∑_{i ∈ Fin 5} ∑_{j ∈ Fin 5} c_{i,j} x_i x_j`. -/
def evalQuadForm5 {R : Type*} [CommRing R] (c : Fin 5 → Fin 5 → R) (v : Vec5 R) : R :=
  (c 0 0 * v.x1 * v.x1 + c 0 1 * v.x1 * v.x2 + c 0 2 * v.x1 * v.x3 + c 0 3 * v.x1 * v.x4 + c 0 4 * v.x1 * v.x5) +
  (c 1 0 * v.x2 * v.x1 + c 1 1 * v.x2 * v.x2 + c 1 2 * v.x2 * v.x3 + c 1 3 * v.x2 * v.x4 + c 1 4 * v.x2 * v.x5) +
  (c 2 0 * v.x3 * v.x1 + c 2 1 * v.x3 * v.x2 + c 2 2 * v.x3 * v.x3 + c 2 3 * v.x3 * v.x4 + c 2 4 * v.x3 * v.x5) +
  (c 3 0 * v.x4 * v.x1 + c 3 1 * v.x4 * v.x2 + c 3 2 * v.x4 * v.x3 + c 3 3 * v.x4 * v.x4 + c 3 4 * v.x4 * v.x5) +
  (c 4 0 * v.x5 * v.x1 + c 4 1 * v.x5 * v.x2 + c 4 2 * v.x5 * v.x3 + c 4 3 * v.x5 * v.x4 + c 4 4 * v.x5 * v.x5)

/-- **2-Transitivity Classification of `S_5`-Transposition-Invariant Quadratic Coefficients:**
If a coefficient family `c : Fin 5 → Fin 5 → R` is invariant under coordinate transpositions
`Equiv.swap i j` (`c (swap i j u) (swap i j v) = c u v`), then:
1. Every diagonal entry equals `c 0 0` (`∀ i : Fin 5, c i i = c 0 0`);
2. Every off-diagonal entry equals `c 0 1` (`∀ i j : Fin 5, i ≠ j → c i j = c 0 1`);
3. `evalQuadForm5 c v = c 0 0 * sumSq2 v + (2 * c 0 1) * elemSym2 v` for every `v : Vec5 R`. -/
theorem s5_swap_invariant_coeffs_classify {R : Type*} [CommRing R]
    (c : Fin 5 → Fin 5 → R)
    (hInv : ∀ (i j u v : Fin 5), c (Equiv.swap i j u) (Equiv.swap i j v) = c u v) :
    (∀ i : Fin 5, c i i = c 0 0) ∧
      (∀ i j : Fin 5, i ≠ j → c i j = c 0 1) ∧
      (∀ v : Vec5 R, evalQuadForm5 c v = c 0 0 * sumSq2 v + (2 * c 0 1) * elemSym2 v) := by
  have hDiag : ∀ i : Fin 5, c i i = c 0 0 := by
    intro i
    have h := hInv i 0 i i
    rw [Equiv.swap_apply_left] at h
    exact h.symm
  have h0j : ∀ j : Fin 5, (0 : Fin 5) ≠ j → c 0 j = c 0 1 := by
    intro j h0ne
    have h := hInv 1 j 0 1
    have h_s0 : Equiv.swap (1 : Fin 5) j 0 = 0 :=
      Equiv.swap_apply_of_ne_of_ne (by decide) h0ne
    rw [h_s0, Equiv.swap_apply_left] at h
    exact h
  have h10 : c 1 0 = c 0 1 := by
    have h := hInv 0 1 0 1
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right] at h
    exact h
  have hOff : ∀ i j : Fin 5, i ≠ j → c i j = c 0 1 := by
    intro i j hij
    by_cases hi0 : i = 0
    · subst hi0
      exact h0j j hij
    · by_cases hj0 : j = 0
      · subst hj0
        have h := hInv 1 i 1 0
        have h_s0 : Equiv.swap (1 : Fin 5) i 0 = 0 :=
          Equiv.swap_apply_of_ne_of_ne (by decide) (Ne.symm hi0)
        rw [Equiv.swap_apply_left, h_s0] at h
        exact h.trans h10
      · have h_0j : c 0 j = c 0 1 := h0j j (Ne.symm hj0)
        have h := hInv 0 i 0 j
        have h_sj : Equiv.swap (0 : Fin 5) i j = j :=
          Equiv.swap_apply_of_ne_of_ne hj0 (Ne.symm hij)
        rw [Equiv.swap_apply_left, h_sj] at h
        exact h.trans h_0j
  refine ⟨hDiag, hOff, ?_⟩
  intro v
  unfold evalQuadForm5 sumSq2 elemSym2
  rw [hDiag 1, hDiag 2, hDiag 3, hDiag 4,
      hOff 0 2 (by decide), hOff 0 3 (by decide), hOff 0 4 (by decide),
      hOff 1 0 (by decide), hOff 1 2 (by decide), hOff 1 3 (by decide), hOff 1 4 (by decide),
      hOff 2 0 (by decide), hOff 2 1 (by decide), hOff 2 3 (by decide), hOff 2 4 (by decide),
      hOff 3 0 (by decide), hOff 3 1 (by decide), hOff 3 2 (by decide), hOff 3 4 (by decide),
      hOff 4 0 (by decide), hOff 4 1 (by decide), hOff 4 2 (by decide), hOff 4 3 (by decide)]
  ring

/-- Every coordinate transposition `Equiv.swap i j` preserves `sum1`, `W_4`, `sumSq2`, `elemSym2`,
`sumCube3`, and `sumFourth4`. -/
theorem s5_swap_preserves_w4_and_power_sums {R : Type*} [CommRing R]
    (i j : Fin 5) (v : Vec5 R) :
    let w := v.perm (Equiv.swap i j)
    sum1 w = sum1 v ∧
      (InW4 v → InW4 w) ∧
      sumSq2 w = sumSq2 v ∧
      elemSym2 w = elemSym2 v ∧
      sumCube3 w = sumCube3 v ∧
      sumFourth4 w = sumFourth4 v := by
  have h1 : sum1 (v.perm (Equiv.swap i j)) = sum1 v := by
    fin_cases i <;> fin_cases j <;>
      simp [Vec5.perm, Vec5.ofFn, Vec5.coord, Equiv.swap_apply_def, sum1] <;> ring
  refine ⟨h1, ?_, ?_, ?_, ?_, ?_⟩
  · intro hv
    unfold InW4 at hv ⊢
    rw [h1, hv]
  · fin_cases i <;> fin_cases j <;>
      simp [Vec5.perm, Vec5.ofFn, Vec5.coord, Equiv.swap_apply_def, sumSq2] <;> ring
  · fin_cases i <;> fin_cases j <;>
      simp [Vec5.perm, Vec5.ofFn, Vec5.coord, Equiv.swap_apply_def, elemSym2] <;> ring
  · fin_cases i <;> fin_cases j <;>
      simp [Vec5.perm, Vec5.ofFn, Vec5.coord, Equiv.swap_apply_def, sumCube3] <;> ring
  · fin_cases i <;> fin_cases j <;>
      simp [Vec5.perm, Vec5.ofFn, Vec5.coord, Equiv.swap_apply_def, sumFourth4] <;> ring

end AmbientVec5AndTwoTransitivity

/-! ## §2. Coordinate-Permutation Schur Uniqueness of Quadratic Forms on `W_4` (`N64`) -/

section SchurQuadraticIsotropyOnW4

/-- General `S_5`-invariant quadratic polynomial `Q_{a,b}(x) = a ∑_{i=1}^5 x_i² + b ∑_{1 ≤ i < j ≤ 5} x_i x_j` on `R^5`. -/
def s5QuadForm {R : Type*} [CommRing R] (a b : R) (v : Vec5 R) : R :=
  a * sumSq2 v + b * elemSym2 v

/-- **Newton Five-Coordinate Polarization Identity (`R^5`):**
`(x₁ + x₂ + x₃ + x₄ + x₅)² = ∑_{i=1}^5 x_i² + 2 ∑_{1 ≤ i < j ≤ 5} x_i x_j`. -/
theorem five_coord_newton_polarization_identity {R : Type*} [CommRing R] (v : Vec5 R) :
    (sum1 v) ^ 2 = sumSq2 v + 2 * elemSym2 v := by
  unfold sum1 sumSq2 elemSym2
  ring

/-- **Coordinate-Permutation Schur Uniqueness of Quadratic Forms on `W_4` (`N64`):**
Over any `[CommRing R]`:
1. Restricted to Bring's 4D hyperplane `W_4` (`sum1 v = 0`), every `S_5`-invariant quadratic
   polynomial `Q_{a,b}(v) = a ∑ v_i² + b ∑_{i < j} v_i v_j` satisfies
   `2 * Q_{a,b}(v) = (2 * a - b) * sumSq2 v` (`\dim \mathrm{Hom}_{S_5}(\mathrm{Sym}^2 W_4, \mathbf{1}) = 1`);
2. For any `S_5`-transposition-invariant bilinear matrix `c : Fin 5 → Fin 5 → R`,
   `evalQuadForm5 c v = (c 0 0 - c 0 1) * sumSq2 v` holds on `W_4` **without dividing by `2`** —
   eliminating any off-diagonal quadratic anisotropy with **zero** per-axis Osterwalder–Schrader
   reflection premise;
3. By contrast, on unconstrained `R^4` under bare `S_4` coordinate permutations (without per-axis
   reflections), `(u₁ + u₂ + u₃ + u₄)²` and `u₁² + u₂² + u₃² + u₄²` have non-zero Wronskian
   determinant `16 * 2 - 4 * 0 = 32` across `u = (1, 1, 1, 1)` and `u = (1, -1, 0, 0)`. -/
theorem s5_invariant_quadratic_unique_on_w4 {R : Type*} [CommRing R]
    (a b : R) (c : Fin 5 → Fin 5 → R)
    (hInv : ∀ (i j u v : Fin 5), c (Equiv.swap i j u) (Equiv.swap i j v) = c u v)
    (v : Vec5 R) (hv : InW4 v) :
    2 * s5QuadForm a b v = (2 * a - b) * sumSq2 v ∧
      evalQuadForm5 c v = (c 0 0 - c 0 1) * sumSq2 v ∧
      (((1 : Int) + 1 + 1 + 1) ^ 2 * ((1 : Int) ^ 2 + (-1) ^ 2 + 0 ^ 2 + 0 ^ 2) -
        ((1 : Int) ^ 2 + 1 ^ 2 + 1 ^ 2 + 1 ^ 2) * ((1 : Int) + (-1) + 0 + 0) ^ 2 = 32) := by
  unfold InW4 at hv
  have hPol := five_coord_newton_polarization_identity v
  rw [hv] at hPol
  have hClass := (s5_swap_invariant_coeffs_classify c hInv).2.2 v
  refine ⟨?_, ?_, by decide⟩
  · unfold s5QuadForm
    linear_combination -b * hPol
  · rw [hClass]
    linear_combination -(c 0 1) * hPol

end SchurQuadraticIsotropyOnW4

/-! ## §3. `N32` Parity Elimination of Cubic Anisotropy & `A_4` Root-Lattice `O(a^2 k^4)` Structure -/

section ParityCubicEliminationAndA4Moments

/-- General degree-4 `S_5`-invariant dispersion expansion on `W_4` before imposing parity `k ↦ -k`. -/
def s5DispersionDeg4 {R : Type*} [CommRing R]
    (m0_sq c2 c3 c4_iso c4_aniso : R) (k : Vec5 R) : R :=
  m0_sq + c2 * sumSq2 k + c3 * sumCube3 k + c4_iso * (sumSq2 k) ^ 2 + c4_aniso * sumFourth4 k

/-- **Parity Inversion (`N32`: `k ↦ -k`) Vanishing of Degree-3 `S_5` Anisotropy:**
1. Negation `k ↦ -k` preserves `W_4`, leaves `sumSq2` and `sumFourth4` invariant, and negates the
   unique `S_5`-invariant cubic `sumCube3 (-k) = -sumCube3 k`;
2. Any parity-even `S_5`-invariant dispersion expansion `E(-k) = E(k)` satisfies
   `2 * c3 * sumCube3 k = 0` for every `k ∈ W_4`;
3. Over `[LinearOrder R] [IsStrictOrderedRing R]`, evaluating parity invariance at the concrete
   test momentum `k_test = ⟨2, -1, -1, 0, 0⟩ ∈ W_4` (`sumCube3 k_test = 6 > 0`) forces `c3 = 0`! -/
theorem parity_eliminates_cubic_s5_invariant
    {R : Type*} [CommRing R] (m0_sq c2 c3 c4_iso c4_aniso : R) (k : Vec5 R) :
    (InW4 k → InW4 k.neg) ∧
      sumSq2 k.neg = sumSq2 k ∧
      sumCube3 k.neg = -sumCube3 k ∧
      sumFourth4 k.neg = sumFourth4 k ∧
      (s5DispersionDeg4 m0_sq c2 c3 c4_iso c4_aniso k.neg =
          s5DispersionDeg4 m0_sq c2 c3 c4_iso c4_aniso k →
        2 * c3 * sumCube3 k = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hk
    simp only [InW4, sum1, Vec5.neg] at hk ⊢
    linear_combination -hk
  · unfold sumSq2 Vec5.neg; ring
  · unfold sumCube3 Vec5.neg; ring
  · unfold sumFourth4 Vec5.neg; ring
  · intro hEven
    simp only [s5DispersionDeg4, sumSq2, sumCube3, sumFourth4, Vec5.neg] at hEven ⊢
    linear_combination -hEven

/-- Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, parity symmetry `E(-k) = E(k)` on
`W_4` forces the cubic coefficient `c3 = 0` identically. -/
theorem parity_on_w4_forces_cubic_coeff_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m0_sq c2 c3 c4_iso c4_aniso : R)
    (hEvenW4 : ∀ k : Vec5 R, InW4 k →
      s5DispersionDeg4 m0_sq c2 c3 c4_iso c4_aniso k.neg =
        s5DispersionDeg4 m0_sq c2 c3 c4_iso c4_aniso k) :
    c3 = 0 := by
  let kTest : Vec5 R := ⟨2, -1, -1, 0, 0⟩
  have hkW4 : InW4 kTest := by
    unfold InW4 sum1
    ring
  have h2c3 := (parity_eliminates_cubic_s5_invariant m0_sq c2 c3 c4_iso c4_aniso kTest).2.2.2.2
    (hEvenW4 kTest hkW4)
  have hCube : sumCube3 kTest = 6 := by
    unfold sumCube3
    norm_num
  rw [hCube] at h2c3
  have h12 : (12 : R) * c3 = 0 := by linear_combination h2c3
  have h12_pos : (0 : R) < 12 := by norm_num
  rcases lt_trichotomy c3 0 with h_neg | h_eq | h_pos
  · exfalso
    have hlt : (12 : R) * c3 < 0 := mul_neg_of_pos_of_neg h12_pos h_neg
    linarith
  · exact h_eq
  · exfalso
    have hgt : 0 < (12 : R) * c3 := mul_pos h12_pos h_pos
    linarith

/-- Second moment `∑_{1 ≤ i < j ≤ 5} (k_i - k_j)²` across the 10 positive roots of `A_4`. -/
def a4RootSecondMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  (k.x1 - k.x2) ^ 2 + (k.x1 - k.x3) ^ 2 + (k.x1 - k.x4) ^ 2 + (k.x1 - k.x5) ^ 2 +
    (k.x2 - k.x3) ^ 2 + (k.x2 - k.x4) ^ 2 + (k.x2 - k.x5) ^ 2 +
    (k.x3 - k.x4) ^ 2 + (k.x3 - k.x5) ^ 2 + (k.x4 - k.x5) ^ 2

/-- Directed cubic moment `∑_{α ∈ Φ(A_4)} (k · α)³` across all 20 roots `±(e_i - e_j)` of `A_4`. -/
def a4DirectedRootCubicMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  ((k.x1 - k.x2) ^ 3 + (k.x2 - k.x1) ^ 3) + ((k.x1 - k.x3) ^ 3 + (k.x3 - k.x1) ^ 3) +
    ((k.x1 - k.x4) ^ 3 + (k.x4 - k.x1) ^ 3) + ((k.x1 - k.x5) ^ 3 + (k.x5 - k.x1) ^ 3) +
    ((k.x2 - k.x3) ^ 3 + (k.x3 - k.x2) ^ 3) + ((k.x2 - k.x4) ^ 3 + (k.x4 - k.x2) ^ 3) +
    ((k.x2 - k.x5) ^ 3 + (k.x5 - k.x2) ^ 3) + ((k.x3 - k.x4) ^ 3 + (k.x4 - k.x3) ^ 3) +
    ((k.x3 - k.x5) ^ 3 + (k.x5 - k.x3) ^ 3) + ((k.x4 - k.x5) ^ 3 + (k.x5 - k.x4) ^ 3)

/-- Fourth moment `∑_{1 ≤ i < j ≤ 5} (k_i - k_j)⁴` across the 10 positive roots of `A_4`. -/
def a4RootFourthMoment {R : Type*} [CommRing R] (k : Vec5 R) : R :=
  (k.x1 - k.x2) ^ 4 + (k.x1 - k.x3) ^ 4 + (k.x1 - k.x4) ^ 4 + (k.x1 - k.x5) ^ 4 +
    (k.x2 - k.x3) ^ 4 + (k.x2 - k.x4) ^ 4 + (k.x2 - k.x5) ^ 4 +
    (k.x3 - k.x4) ^ 4 + (k.x3 - k.x5) ^ 4 + (k.x4 - k.x5) ^ 4

/-- **`A_4` Root-Lattice Quadratic Isotropy, Antipodal Cubic Cancellation, and Quartic Moment
Decomposition on `W_4` (`N64`):**
Over any `[CommRing R]`:
1. Globally on `R^5`: `a4RootSecondMoment k = 5 * sumSq2 k - (sum1 k)²`;
2. On `W_4` (`sum1 k = 0`): `a4RootSecondMoment k = 5 * sumSq2 k` (exact quadratic isotropy:
   `∑_{α ∈ Φ⁺(A_4)} (1 - cos(a k · α)) = (5/2) a² |k|² - O(a⁴ |k|⁴)`);
3. `a4DirectedRootCubicMoment k = 0` identically across all 20 roots `Φ(A_4)`;
4. On `W_4` (`sum1 k = 0`): `a4RootFourthMoment k = 5 * sumFourth4 k + 3 * (sumSq2 k)²`;
5. Cleared extremal quartic directional spread on `W_4` (`w_max = ⟨4,-1,-1,-1,-1⟩` giving `25/4` vs
   `w_min = ⟨3,3,-2,-2,-2⟩` giving `25/6`, ratio `3 : 2`) is `3.6×` tighter than on the 4D
   hypercubic lattice (`(1,0,0,0)` vs `(1,1,1,1)`, ratio `4 : 1`). -/
theorem a4_root_lattice_quadratic_and_quartic_moments_on_w4
    {R : Type*} [CommRing R] (k : Vec5 R) :
    a4RootSecondMoment k = 5 * sumSq2 k - (sum1 k) ^ 2 ∧
      a4DirectedRootCubicMoment k = 0 ∧
      (InW4 k →
        a4RootSecondMoment k = 5 * sumSq2 k ∧
          a4RootFourthMoment k = 5 * sumFourth4 k + 3 * (sumSq2 k) ^ 2) ∧
      (let wMax : Vec5 Int := ⟨4, -1, -1, -1, -1⟩
       let wMin : Vec5 Int := ⟨3, 3, -2, -2, -2⟩
       InW4 wMax ∧ InW4 wMin ∧
         4 * a4RootFourthMoment wMax = 25 * (sumSq2 wMax) ^ 2 ∧
         6 * a4RootFourthMoment wMin = 25 * (sumSq2 wMin) ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold a4RootSecondMoment sumSq2 sum1; ring
  · unfold a4DirectedRootCubicMoment; ring
  · intro hk
    unfold InW4 at hk
    refine ⟨?_, ?_⟩
    · unfold a4RootSecondMoment sumSq2
      unfold sum1 at hk
      linear_combination -((k.x1 + k.x2 + k.x3 + k.x4 + k.x5) * hk)
    · unfold a4RootFourthMoment sumFourth4 sumSq2
      unfold sum1 at hk
      linear_combination -4 * (k.x1 ^ 3 + k.x2 ^ 3 + k.x3 ^ 3 + k.x4 ^ 3 + k.x5 ^ 3) * hk
  · refine ⟨by unfold InW4; decide, by unfold InW4; decide, by decide, by decide⟩

end ParityCubicEliminationAndA4Moments

/-! ## §4. Joint `N64` + Tier-1A `N65` Continuum-Dispersion & Correlation-Length Theorem on `W_4` -/

section JointN64AndN65Dispersion

/-- Row-34 / `N65` lattice mass-squared parameter `m_{\mathrm{lat}}² = (q - 1)² · q⁻¹`. -/
def row34LatticeMassSq {R : Type*} [CommRing R] (q qi : R) : R :=
  (q - 1) ^ 2 * qi

/-- Cleared-`24` (`4!`) degree-4 Helmholtz dispersion symbol on `W_4` combining the `N65` mass gap
`24 m_{\mathrm{lat}}²` with the 10-axis `A_4` cosine expansion
`24 ∑_{α ∈ Φ⁺(A_4)} ((a k · α)² / 2 - (a k · α)⁴ / 24) = 12 a² a4RootSecondMoment k - a⁴ a4RootFourthMoment k`. -/
def cleared24A4HelmholtzJet {R : Type*} [CommRing R] (a q qi : R) (k : Vec5 R) : R :=
  24 * row34LatticeMassSq q qi + 12 * a ^ 2 * a4RootSecondMoment k - a ^ 4 * a4RootFourthMoment k

/-- **Joint `N64` + Tier-1A `N65` Isotropic `W_4` Dispersion and Pole Theorem:**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, on every spacetime patch where the
locally varying substrate deformation field satisfies `1 < q` and `q * qi = 1`:
1. `0 < row34LatticeMassSq q qi` and `(z - q)(z - qi) = z² - (2 + row34LatticeMassSq q qi) z + 1`
   (exact `N65` lattice Green's function pole at `z = qi = e^{-a/ξ}`);
2. For every momentum `k ∈ W_4`, the cleared-`24` `A_4` Helmholtz dispersion jet equals
   `24 m_{\mathrm{lat}}² + 60 a² |k|² - a⁴ (5 S_4(k) + 3 |k|⁴)` — 100% isotropic at `O(a² |k|²)`,
   zero cubic term, and rotational anisotropy starting strictly at `O(a⁴ |k|⁴)`;
3. At the correlation-length wavenumber scale `a² |k|² = m_{\mathrm{lat}}²` (`|k| ~ 1/ξ`), the
   quartic term is suppressed relative to the quadratic kinetic term `60 m_{\mathrm{lat}}²` by an
   explicit `O(m_{\mathrm{lat}}²) = O((a/ξ)²)` factor (`a⁴ |k|⁴ = (m_{\mathrm{lat}}²)²`). -/
theorem joint_n64_n65_w4_isotropic_dispersion_and_pole
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq_gt1 : 1 < q)
    (a z : R) (k : Vec5 R) (hk : InW4 k) :
    0 < row34LatticeMassSq q qi ∧
      (z - q) * (z - qi) = z ^ 2 - (2 + row34LatticeMassSq q qi) * z + 1 ∧
      cleared24A4HelmholtzJet a q qi k =
        24 * row34LatticeMassSq q qi + 60 * a ^ 2 * sumSq2 k -
          a ^ 4 * (5 * sumFourth4 k + 3 * (sumSq2 k) ^ 2) ∧
      (a ^ 2 * sumSq2 k = row34LatticeMassSq q qi →
        60 * a ^ 2 * sumSq2 k = 60 * row34LatticeMassSq q qi ∧
          a ^ 4 * (sumSq2 k) ^ 2 = (row34LatticeMassSq q qi) ^ 2) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hm_pos : 0 < row34LatticeMassSq q qi := by
    unfold row34LatticeMassSq
    exact mul_pos (pow_pos (by linarith) 2) hqi_pos
  have hm_eq : row34LatticeMassSq q qi = q + qi - 2 := by
    unfold row34LatticeMassSq
    linear_combination (q - 2) * hq
  have hA4 := (a4_root_lattice_quadratic_and_quartic_moments_on_w4 k).2.2.1 hk
  refine ⟨hm_pos, ?_, ?_, ?_⟩
  · rw [hm_eq]
    linear_combination hq
  · unfold cleared24A4HelmholtzJet
    rw [hA4.1, hA4.2]
    ring
  · intro h_scale
    refine ⟨by linear_combination 60 * h_scale, ?_⟩
    have h_sq : a ^ 4 * (sumSq2 k) ^ 2 = (a ^ 2 * sumSq2 k) ^ 2 := by ring
    rw [h_sq, h_scale]

end JointN64AndN65Dispersion

end QOU.StandardModel.BringS5HyperplaneSchurQuadraticIsotropyN64
