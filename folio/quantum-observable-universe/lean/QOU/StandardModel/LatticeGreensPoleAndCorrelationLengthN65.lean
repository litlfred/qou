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
# Exact Lattice Green's Function Pole Theorem Retiring `N65` (`q = exp(a / ξ)`) from `N64` and Row-34 Quantum Pressure

Self-contained ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice tactics,
`0` division-ring imports, `0` analytic continuum imports, `0` empirical literals) formalization
proving that Named Choice `N65` (`q = e^{a/\xi}`, `\xi / a = 1 / \ln q`) is neither an extra
modelling reading nor an `O(\lambda^2)` continuum approximation, but an **exact theorem** of the
`N64` long-wavelength lattice action combined with the Row-34 bulk quantum pressure
`|Q_{\mathrm{Row\,34}}| = (q - 1)^2 / q` (`Closes #15350`, under the three-anchor discipline
`(Cal_e, Cal_q, Cal_pi)`):

1. **§1. Exact Lattice Helmholtz Characteristic Factorization:**
   - Proves over any `[CommRing R]` (without requiring `q` invertible):
     `q * (z^2 - 2 * z + 1) - (q - 1)^2 * z = q * z^2 - (q^2 + 1) * z + q = (z - q) * (q * z - 1)`.
   - Proves over `[CommRing R]` with `q * qi = 1` and `m_{\mathrm{lat}}^2 := (q - 1)^2 * qi`:
     `m_{\mathrm{lat}}^2 = q + qi - 2` (so the `2` of the lattice Laplacian symbol `2 - z - z^{-1}`
     and the `-2` of `q + q^{-1} - 2` cancel identically to all orders in `q`!), yielding the monic
     pole factorization `(z - q) * (z - qi) = z^2 - (2 + m_{\mathrm{lat}}^2) * z + 1`.

2. **§2. Exact 1D & Axis-Projected 4D Lattice Green's Function Recurrence & Wronskian Point-Source:**
   - Proves that on the 4D `N64` hypercubic lattice `\mathbb{Z}^4`, the 8-neighbour lattice
     Laplacian evaluated on any zero-transverse-momentum wall correlator `\mathcal{G}(n_1, n_\perp) = G(n_1)`
     reduces identically to the 1D second-difference operator `(-\Delta_{\mathrm{lat}} G)_n = 2 G_n - G_{n+1} - G_{n-1}`.
   - Proves for `G_n := G_0 * qi^{|n|}` (`n \in \mathbb{Z}`, `q * qi = 1`):
     * **Homogeneous exactness (`n \neq 0`):** `(-\Delta_{\mathrm{lat}} G + m_{\mathrm{lat}}^2 G)_n = 0`
       identically for **every** `n \neq 0` (to all orders in `q`, zero continuum truncation error);
     * **Origin Wronskian jump (`n = 0`):** `(-\Delta_{\mathrm{lat}} G + m_{\mathrm{lat}}^2 G)_0 = (q - qi) * G_0`
       (so clearing `(q - qi)` makes `G_n = G_0 q^{-|n|}` the exact fundamental lattice Green's function).

3. **§3. Exact Per-Step Decay Ratio `G_n / G_{n+1} = q` and Uniqueness of the Bounded Mode:**
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, on every spacetime patch where the
     locally varying substrate deformation field satisfies `1 < q` (`q * qi = 1`, with `q_0` serving
     solely as our local solar/galactic ambient patch benchmark) and `0 < G_0`:
     * `0 < qi \land qi < 1`, `0 < G_{n+1} < G_n`, and `G_n = q * G_{n+1}` for all `n \in \mathbb{N}`
       (certifying exact per-step spatial decay `G_n / G_{n+1} = q = \exp(a / \xi) \iff \xi / a = 1 / \ln q`
       at every lattice step `n \ge 0`);
     * Proves the inductive Bernoulli linear lower bound `1 + n * (q - 1) \le q^n`, certifying that
       any growing-mode admixture `A * q^n + B * qi^n` with `0 < A` and `0 \le B` satisfies
       `A + n * (A * (q - 1)) \le A * q^n + B * qi^n` (unbounded linear growth), and proves two-point
       Cauchy/Wronskian uniqueness of `G_0 * qi^n` among all solutions of the homogeneous recurrence.

4. **§4. Continuum-vs-Lattice Dispersion Reconciliation:**
   - Proves over `[CommRing R]` with half-step `u * ui = 1`, `q = u^2`, `qi = ui^2` that
     `m_{\mathrm{lat}}^2 = (u - ui)^2` (`= 4 \sinh^2(\lambda / 2)` analytically) while keeping the
     exact transfer pole at `z = ui^2 = q^{-1}`.
   - Proves at cleared divided-power jet level (`24 = 4!` and `720 = 6!`) that
     `e_4(\lambda) * e_4(-\lambda) - 576 = \lambda^6 * (8 + \lambda^2)` (`O(\lambda^6)` unit inverse),
     `e_4(\lambda) + e_4(-\lambda) - 48 = 2 * \lambda^2 * (12 + \lambda^2)` (`24 \lambda^2 (1 + \lambda^2 / 12)`),
     and `e_6(\lambda) + e_6(-\lambda) - 1440 = 2 * \lambda^2 * (360 + 30 * \lambda^2 + \lambda^4)`
     (`720 \lambda^2 (1 + \lambda^2 / 12 + \lambda^4 / 360)`), reconciling the `1 + \lambda^2 / 12`
     continuum-vs-lattice dispersion factor with the exactness of the lattice pole `z = q^{-1}`.

-- Ref: [montvay-munster1994] I. Montvay and G. Munster, Quantum Fields on a Lattice, Cambridge Univ. Press (1994), Ch. 1-2
-- Ref: [rothe2012] H. J. Rothe, Lattice Gauge Theories: An Introduction, 4th ed., World Scientific (2012), Ch. 3
-- Ref: [katsura1971] S. Katsura, T. Morita, S. Inawashiro, T. Horiguchi, and Y. Abe, J. Math. Phys. 12 (1971) 892
-/

namespace QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65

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

/-! ## §1. Exact Lattice Helmholtz Characteristic Factorization -/

section CharacteristicFactorization

/-- Cleared Row-34 quantum-pressure numerator `q · |Q_{\mathrm{Row\,34}}| = (q - 1)²`. -/
def row34PressureCleared {R : Type*} [CommRing R] (q : R) : R :=
  (q - 1) ^ 2

/-- Dimensionless lattice mass-squared parameter `m_{\mathrm{lat}}² = |Q_{\mathrm{Row\,34}}| = (q - 1)² · q⁻¹`. -/
def row34LatticeMassSq {R : Type*} [CommRing R] (q qi : R) : R :=
  (q - 1) ^ 2 * qi

/-- **Exact Cleared Lattice Helmholtz Characteristic Factorization (`N65`):**
Over any `[CommRing R]` (without assuming `q` invertible), multiplying the lattice Helmholtz symbol
`(2 - z - z⁻¹) + (q - 1)² / q` by `-q z` gives
`q (z² - 2 z + 1) - (q - 1)² z = q z² - (q² + 1) z + q = (z - q)(q z - 1)`. -/
theorem lattice_helmholtz_cleared_characteristic_factorization
    {R : Type*} [CommRing R] (q z : R) :
    q * (z ^ 2 - 2 * z + 1) - row34PressureCleared q * z =
        q * z ^ 2 - (q ^ 2 + 1) * z + q ∧
      q * z ^ 2 - (q ^ 2 + 1) * z + q = (z - q) * (q * z - 1) := by
  unfold row34PressureCleared
  exact ⟨by ring, by ring⟩

/-- **Monic Lattice Helmholtz Pole Factorization Under `q · q⁻¹ = 1` (`N65`):**
Over any `[CommRing R]` with `q * qi = 1`:
1. `row34LatticeMassSq q qi = q + qi - 2` (cancelling the `+2` of the lattice Laplacian identically);
2. `(z - q)(z - qi) = z² - (2 + m_{\mathrm{lat}}²) z + 1`;
3. Both `z = qi` (spatial decaying pole) and `z = q` (spatial growing pole) annihilate
   `z² - (2 + m_{\mathrm{lat}}²) z + 1 = 0` identically to all orders in `q`. -/
theorem lattice_helmholtz_unit_inverse_pole_factorization
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (z : R) :
    row34LatticeMassSq q qi = q + qi - 2 ∧
      (z - q) * (z - qi) = z ^ 2 - (2 + row34LatticeMassSq q qi) * z + 1 ∧
      qi ^ 2 - (2 + row34LatticeMassSq q qi) * qi + 1 = 0 ∧
      q ^ 2 - (2 + row34LatticeMassSq q qi) * q + 1 = 0 := by
  have hm : row34LatticeMassSq q qi = q + qi - 2 := by
    unfold row34LatticeMassSq
    linear_combination (q - 2) * hq
  refine ⟨hm, ?_, ?_, ?_⟩
  · rw [hm]
    linear_combination hq
  · rw [hm]
    linear_combination -hq
  · rw [hm]
    linear_combination -hq

end CharacteristicFactorization

/-! ## §2. Exact 1D & Axis-Projected 4D Lattice Green's Function Recurrence & Origin Wronskian -/

section LatticeGreensFunction

/-- 1D nearest-neighbour negative lattice Laplacian `(-Δ_{\mathrm{lat}} G)_n = 2 G_n - G_{n+1} - G_{n-1}`. -/
def negLatticeLap1D {R : Type*} [CommRing R] (G : Int → R) (n : Int) : R :=
  2 * G n - G (n + 1) - G (n - 1)

/-- 4D hypercubic 8-neighbour negative lattice Laplacian on `\mathbb{Z}^4` (`N64`). -/
def negLatticeLap4D {R : Type*} [CommRing R]
    (G4 : Int → Int → Int → Int → R) (n1 n2 n3 n4 : Int) : R :=
  (2 * G4 n1 n2 n3 n4 - G4 (n1 + 1) n2 n3 n4 - G4 (n1 - 1) n2 n3 n4) +
    (2 * G4 n1 n2 n3 n4 - G4 n1 (n2 + 1) n3 n4 - G4 n1 (n2 - 1) n3 n4) +
    (2 * G4 n1 n2 n3 n4 - G4 n1 n2 (n3 + 1) n4 - G4 n1 n2 (n3 - 1) n4) +
    (2 * G4 n1 n2 n3 n4 - G4 n1 n2 n3 (n4 + 1) - G4 n1 n2 n3 (n4 - 1))

/-- 1D / axis-projected 4D lattice Helmholtz operator `(-Δ_{\mathrm{lat}} + m_{\mathrm{lat}}²) G`. -/
def latticeHelmholtz1D {R : Type*} [CommRing R] (q qi : R) (G : Int → R) (n : Int) : R :=
  negLatticeLap1D G n + row34LatticeMassSq q qi * G n

/-- Candidate lattice Yukawa / Green's function profile `G_n = G_0 · (q⁻¹)^{|n|}` on `\mathbb{Z}`. -/
def latticeGreenMode {R : Type*} [CommRing R] (G0 qi : R) (n : Int) : R :=
  G0 * qi ^ n.natAbs

/-- **4D Hypercubic Zero-Transverse-Momentum Wall-Correlator Reduction (`N64 -> N65`):**
For any profile `G : \mathbb{Z} → R` lifted as a zero-transverse-momentum wall correlator
`\mathcal{G}(n_1, n_2, n_3, n_4) = G(n_1)` on `\mathbb{Z}^4`, all three transverse second differences
vanish identically, reducing `negLatticeLap4D` to `negLatticeLap1D G n_1`. -/
theorem axis_projected_4d_laplacian_reduces_to_1d
    {R : Type*} [CommRing R] (G : Int → R) (n1 n2 n3 n4 : Int) :
    negLatticeLap4D (fun m1 _ _ _ => G m1) n1 n2 n3 n4 = negLatticeLap1D G n1 := by
  unfold negLatticeLap4D negLatticeLap1D
  ring

/-- Evenness of `latticeGreenMode` under lattice reflection `n ↦ -n`. -/
theorem latticeGreenMode_even {R : Type*} [CommRing R] (G0 qi : R) (n : Int) :
    latticeGreenMode G0 qi (-n) = latticeGreenMode G0 qi n := by
  unfold latticeGreenMode
  rw [Int.natAbs_neg]

/-- Reflection symmetry of `latticeHelmholtz1D` on any even lattice profile `G (-m) = G m`. -/
theorem latticeHelmholtz1D_even {R : Type*} [CommRing R] (q qi : R) (G : Int → R)
    (hEven : ∀ m : Int, G (-m) = G m) (n : Int) :
    latticeHelmholtz1D q qi G (-n) = latticeHelmholtz1D q qi G n := by
  unfold latticeHelmholtz1D negLatticeLap1D
  have h1 : -n + 1 = -(n - 1) := by omega
  have h2 : -n - 1 = -(n + 1) := by omega
  rw [h1, h2, hEven n, hEven (n - 1), hEven (n + 1)]
  ring

private lemma latticeHelmholtz1D_pos_nat
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (G0 : R) (k : Nat) :
    latticeHelmholtz1D q qi (latticeGreenMode G0 qi) ((k + 1 : Nat) : Int) = 0 := by
  have hm : row34LatticeMassSq q qi = q + qi - 2 :=
    (lattice_helmholtz_unit_inverse_pole_factorization hq 0).1
  unfold latticeHelmholtz1D negLatticeLap1D latticeGreenMode
  rw [hm]
  have h_curr : (((k + 1 : Nat) : Int)).natAbs = k + 1 := rfl
  have h_next : ((((k + 1 : Nat) : Int) + 1)).natAbs = k + 2 := rfl
  have h_prev : ((((k + 1 : Nat) : Int) - 1)).natAbs = k := by
    have hsub : (((k + 1 : Nat) : Int) - 1) = ((k : Nat) : Int) := by omega
    rw [hsub]
    rfl
  rw [h_curr, h_next, h_prev]
  linear_combination (G0 * qi ^ k) * hq

/-- **Exact Lattice Green's Function Theorem (`N65`):**
Over any `[CommRing R]` with `q * qi = 1`, `G_n = G_0 · (q⁻¹)^{|n|}` satisfies:
1. **Exact homogeneous vanishing away from the origin:** for every `n ∈ \mathbb{Z}` with `n ≠ 0`,
   `(-Δ_{\mathrm{lat}} G + m_{\mathrm{lat}}² G)_n = 0` identically to all orders in `q`;
2. **Exact Wronskian point-source jump at `n = 0`:**
   `(-Δ_{\mathrm{lat}} G + m_{\mathrm{lat}}² G)_0 = (q - q⁻¹) · G_0`;
3. **Unified Kronecker delta point-source equation on `\mathbb{Z}`:**
   `∀ n ∈ \mathbb{Z}, (-Δ_{\mathrm{lat}} G + m_{\mathrm{lat}}² G)_n = if n = 0 then (q - q⁻¹) G_0 else 0`. -/
theorem lattice_greens_function_homogeneous_and_wronskian_origin
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (G0 : R) :
    (∀ n : Int, n ≠ 0 → latticeHelmholtz1D q qi (latticeGreenMode G0 qi) n = 0) ∧
      latticeHelmholtz1D q qi (latticeGreenMode G0 qi) 0 = (q - qi) * G0 ∧
      (∀ n : Int,
        latticeHelmholtz1D q qi (latticeGreenMode G0 qi) n =
          if n = 0 then (q - qi) * G0 else 0) := by
  have hm : row34LatticeMassSq q qi = q + qi - 2 :=
    (lattice_helmholtz_unit_inverse_pole_factorization hq 0).1
  have hHom : ∀ n : Int, n ≠ 0 → latticeHelmholtz1D q qi (latticeGreenMode G0 qi) n = 0 := by
    intro n hn
    cases n with
    | ofNat m =>
        cases m with
        | zero => exact absurd rfl hn
        | succ k => exact latticeHelmholtz1D_pos_nat hq G0 k
    | negSucc k =>
        have hneg : Int.negSucc k = -(((k + 1 : Nat) : Int)) := rfl
        rw [hneg, latticeHelmholtz1D_even q qi (latticeGreenMode G0 qi)
          (latticeGreenMode_even G0 qi)]
        exact latticeHelmholtz1D_pos_nat hq G0 k
  have hOrig : latticeHelmholtz1D q qi (latticeGreenMode G0 qi) 0 = (q - qi) * G0 := by
    unfold latticeHelmholtz1D negLatticeLap1D latticeGreenMode
    rw [hm]
    have h0 : (0 : Int).natAbs = 0 := rfl
    have hp1 : ((0 : Int) + 1).natAbs = 1 := rfl
    have hm1 : ((0 : Int) - 1).natAbs = 1 := rfl
    rw [h0, hp1, hm1]
    ring
  refine ⟨hHom, hOrig, ?_⟩
  intro n
  by_cases hn : n = 0
  · rw [if_pos hn, hn, hOrig]
  · rw [if_neg hn, hHom n hn]

end LatticeGreensFunction

/-! ## §3. Exact Per-Step Decay Ratio `G_n / G_{n+1} = q` & Uniqueness of Bounded Mode -/

section DecayRatioAndUniqueness

/-- **Inductive Bernoulli Linear Lower Bound (`1 < q` over `[IsStrictOrderedRing R]`):**
For `1 < q`, `1 + n (q - 1) ≤ qⁿ` holds for every `n ∈ \mathbb{N}`, forcing unbounded growth of `qⁿ`. -/
theorem bernoulli_linear_lower_bound_on_growing_mode
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq_gt1 : 1 < q) (n : Nat) :
    1 + (n : R) * (q - 1) ≤ q ^ n := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  induction n with
  | zero =>
      simp
  | succ k ih =>
      have hk_nonneg : (0 : R) ≤ (k : R) := Nat.cast_nonneg k
      have h_extra_nonneg : 0 ≤ (k : R) * (q - 1) ^ 2 :=
        mul_nonneg hk_nonneg (sq_nonneg (q - 1))
      have h_mul : q * (1 + (k : R) * (q - 1)) ≤ q * q ^ k :=
        mul_le_mul_of_nonneg_left ih (le_of_lt hq_pos)
      have h_pow : q * q ^ k = q ^ (k + 1) := by ring
      rw [h_pow] at h_mul
      have h_expand :
          q * (1 + (k : R) * (q - 1)) =
            (1 + ((k : R) + 1) * (q - 1)) + (k : R) * (q - 1) ^ 2 := by
        ring
      push_cast
      linarith

/-- **Two-Point Homogeneous Recurrence Uniqueness on `\mathbb{N}`:**
Any sequence `H : \mathbb{N} → R` solving the homogeneous lattice Helmholtz recurrence
`2 H(n + 1) - H(n + 2) - H(n) + m_{\mathrm{lat}}² H(n + 1) = 0` (`q * qi = 1`) with initial values
`H 0 = G0` and `H 1 = G0 * qi` equals `G0 * qi ^ n` for every `n ∈ \mathbb{N}`. -/
theorem homogeneous_recurrence_unique_from_initial_pair
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (G0 : R)
    (H : Nat → R)
    (hRec : ∀ n : Nat, 2 * H (n + 1) - H (n + 2) - H n + row34LatticeMassSq q qi * H (n + 1) = 0)
    (h0 : H 0 = G0) (h1 : H 1 = G0 * qi) :
    ∀ n : Nat, H n = G0 * qi ^ n := by
  have hm : row34LatticeMassSq q qi = q + qi - 2 :=
    (lattice_helmholtz_unit_inverse_pole_factorization hq 0).1
  have hPair : ∀ n : Nat, H n = G0 * qi ^ n ∧ H (n + 1) = G0 * qi ^ (n + 1) := by
    intro n
    induction n with
    | zero =>
        simp [h0, h1]
    | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have hk := hRec k
        rw [hm, ih.1, ih.2] at hk
        linear_combination -hk + (G0 * qi ^ k) * hq
  exact fun n => (hPair n).1

/-- **Exact Step-Ratio `G_n = q · G_{n+1}`, Strict Monotonicity, and Growing-Mode Exclusion (`N65`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, on any spacetime patch with `1 < q`,
`q * qi = 1`, and `0 < G0`:
1. `0 < qi ∧ qi < 1`;
2. For all `n ∈ \mathbb{N}`, `0 < G_{n+1} < G_n` and **`G_n = q · G_{n+1}`** (so the exact per-step
   spatial decay factor is `G_n / G_{n+1} = q = exp(a / ξ) ↔ ξ / a = 1 / ln q` at every lattice
   spacing `n ≥ 0`, not merely asymptotically);
3. Any growing-mode admixture `A · qⁿ + B · (q⁻¹)ⁿ` with `0 < A` and `0 ≤ B` is bounded below by
   `A + n · (A (q - 1))`, growing strictly and unboundedly with `n`;
4. Matching `A · q⁰ + B · (q⁻¹)⁰ = G0` and `A · q¹ + B · (q⁻¹)¹ = G0 · q⁻¹` forces `A = 0 ∧ B = G0`. -/
theorem decaying_greens_mode_step_ratio_and_uniqueness
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi G0 : R} (hq : q * qi = 1) (hq_gt1 : 1 < q) (hG0 : 0 < G0) :
    (0 < qi ∧ qi < 1) ∧
      (∀ n : Nat,
        0 < latticeGreenMode G0 qi ((n + 1 : Nat) : Int) ∧
          latticeGreenMode G0 qi ((n + 1 : Nat) : Int) <
            latticeGreenMode G0 qi ((n : Nat) : Int) ∧
          latticeGreenMode G0 qi ((n : Nat) : Int) =
            q * latticeGreenMode G0 qi ((n + 1 : Nat) : Int)) ∧
      (∀ (A B : R) (n : Nat),
        0 < A → 0 ≤ B →
          A + (n : R) * (A * (q - 1)) ≤ A * q ^ n + B * qi ^ n) ∧
      (∀ A B : R,
        A + B = G0 → A * q + B * qi = G0 * qi →
          A = 0 ∧ B = G0) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := lt_trans h1 hq_gt1
  have hqi_pos : 0 < qi := pos_of_pos_mul_pos hq_pos (by rw [hq]; exact h1)
  have hqi_lt1 : qi < 1 := by
    have hs : q * (1 - qi) = q - 1 := by linear_combination -hq
    exact sub_pos.mp (pos_of_pos_mul_pos hq_pos (by rw [hs]; linarith))
  refine ⟨⟨hqi_pos, hqi_lt1⟩, ?_, ?_, ?_⟩
  · intro n
    have h_abs_n : ((n : Nat) : Int).natAbs = n := rfl
    have h_abs_n1 : (((n + 1 : Nat) : Int)).natAbs = n + 1 := rfl
    unfold latticeGreenMode
    rw [h_abs_n, h_abs_n1]
    have h_pow_pos : 0 < qi ^ n := pow_pos hqi_pos n
    have h_pow1_pos : 0 < qi ^ (n + 1) := pow_pos hqi_pos (n + 1)
    have h_g1_pos : 0 < G0 * qi ^ (n + 1) := mul_pos hG0 h_pow1_pos
    have h_diff_pos : 0 < G0 * qi ^ n - G0 * qi ^ (n + 1) := by
      have hfac : G0 * qi ^ n - G0 * qi ^ (n + 1) = (G0 * qi ^ n) * (1 - qi) := by ring
      rw [hfac]
      exact mul_pos (mul_pos hG0 h_pow_pos) (by linarith)
    have h_ratio : G0 * qi ^ n = q * (G0 * qi ^ (n + 1)) := by
      linear_combination -(G0 * qi ^ n) * hq
    exact ⟨h_g1_pos, by linarith, h_ratio⟩
  · intro A B n hA hB
    have h_bern := bernoulli_linear_lower_bound_on_growing_mode hq_gt1 n
    have hA_mul : A * (1 + (n : R) * (q - 1)) ≤ A * q ^ n :=
      mul_le_mul_of_nonneg_left h_bern (le_of_lt hA)
    have hB_nonneg : 0 ≤ B * qi ^ n := mul_nonneg hB (le_of_lt (pow_pos hqi_pos n))
    linarith
  · intro A B h_sum h_step
    have h_wronsk : (q - qi) * A = 0 := by
      linear_combination h_step - qi * h_sum
    have h_gap_pos : 0 < q - qi := by linarith
    have hA_zero : A = 0 := by
      rcases lt_trichotomy A 0 with hA_neg | hA_eq | hA_pos
      · exfalso
        have hneg : (q - qi) * A < 0 := mul_neg_of_pos_of_neg h_gap_pos hA_neg
        linarith
      · exact hA_eq
      · exfalso
        have hpos : 0 < (q - qi) * A := mul_pos h_gap_pos hA_pos
        linarith
    refine ⟨hA_zero, ?_⟩
    linarith

end DecayRatioAndUniqueness

/-! ## §4. Continuum-vs-Lattice Dispersion Reconciliation -/

section DispersionReconciliation

/-- Cleared-`24` (`4!`) degree-4 exponential jet `24 · ∑_{k=0}^4 λᵏ / k!`. -/
def expJet24 {R : Type*} [CommRing R] (lam : R) : R :=
  24 + 24 * lam + 12 * lam ^ 2 + 4 * lam ^ 3 + lam ^ 4

/-- Cleared-`720` (`6!`) degree-6 exponential jet `720 · ∑_{k=0}^6 λᵏ / k!`. -/
def expJet720 {R : Type*} [CommRing R] (lam : R) : R :=
  720 + 720 * lam + 360 * lam ^ 2 + 120 * lam ^ 3 + 30 * lam ^ 4 + 6 * lam ^ 5 + lam ^ 6

/-- **Half-Step `(q^{1/2} - q^{-1/2})²` Identity & Divided-Power Dispersion Jet Reconciliation (`N65`):**
1. Over any `[CommRing R]` with half-step parameters `u, ui` satisfying `u * ui = 1`, `q = u²`, and
   `qi = ui²` (`u = e^{a/(2ξ)}`), the Row-34 lattice mass-squared equals `(u - ui)²`
   (`= 4 sinh²(a / (2ξ))`), while the lattice Helmholtz polynomial still factors with exact roots
   `z = u² = q` and `z = ui² = q⁻¹`;
2. At cleared degree-4 (`24 = 4!`) and degree-6 (`720 = 6!`) polynomial jet level (`λ = a / ξ`):
   - `expJet24(λ) * expJet24(-λ) - 576 = λ⁶ (8 + λ²)` (unit-inverse relation exact through `O(λ⁵)`),
   - `expJet24(λ) + expJet24(-λ) - 48 = 2 λ² (12 + λ²)` (`24 · λ² (1 + λ² / 12)`),
   - `expJet720(λ) + expJet720(-λ) - 1440 = 2 λ² (360 + 30 λ² + λ⁴)`
     (`720 · λ² (1 + λ² / 12 + λ⁴ / 360)`),
   proving algebraically why `|Q_{\mathrm{Row\,34}}| = (q - 1)² / q` differs from `(a / ξ)²` by the
   lattice dispersion series `1 + (a / ξ)² / 12 + (a / ξ)⁴ / 360 + ⋯` while keeping the **exact**
   lattice Green's function pole at `z = q⁻¹ = e^{-a/ξ}`. -/
theorem half_step_sinh_square_and_dispersion_jet_reconciliation
    {R : Type*} [CommRing R] {u ui q qi : R}
    (hu : u * ui = 1) (hq_u : q = u ^ 2) (hqi_u : qi = ui ^ 2) (z lam : R) :
    row34LatticeMassSq q qi = (u - ui) ^ 2 ∧
      (z - u ^ 2) * (z - ui ^ 2) = z ^ 2 - (2 + (u - ui) ^ 2) * z + 1 ∧
      expJet24 lam * expJet24 (-lam) - 576 = lam ^ 6 * (8 + lam ^ 2) ∧
      expJet24 lam + expJet24 (-lam) - 48 = 2 * lam ^ 2 * (12 + lam ^ 2) ∧
      expJet720 lam + expJet720 (-lam) - 1440 =
        2 * lam ^ 2 * (360 + 30 * lam ^ 2 + lam ^ 4) := by
  have hq : q * qi = 1 := by
    rw [hq_u, hqi_u]
    linear_combination (u * ui + 1) * hu
  have hm : row34LatticeMassSq q qi = q + qi - 2 :=
    (lattice_helmholtz_unit_inverse_pole_factorization hq 0).1
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hm, hq_u, hqi_u]
    linear_combination 2 * hu
  · linear_combination (u * ui + 1 - 2 * z) * hu
  · unfold expJet24
    ring
  · unfold expJet24
    ring
  · unfold expJet720
    ring

end DispersionReconciliation

end QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65
