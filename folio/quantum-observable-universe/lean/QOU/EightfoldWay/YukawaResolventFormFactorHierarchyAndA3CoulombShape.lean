import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.Choose.Central

/-!
# Discrete Graph-Laplacian Yukawa Resolvent Form-Factor Hierarchy (`f_(3) = 189√2 / 512`) and `A = 3` Coulomb Shape Algebra (SM Wall 7)

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports,
`0` choice tactics, `0` division-ring/field or real/complex imports, `0` empirical literals)
formalization attacking **Standard Model Wall 7** (deriving the 3D nuclear/nucleon electric
form-factor shape hierarchy on deformed patches `q(x) > 1` without Bożejko–Speicher `q < 1`
or Tsallis imports, and without any fourth fitted constant beyond `CAL-1/2/3`):

1. **Section 1 — Graph-Laplacian `k`-Pole Yukawa Resolvent Positivity on `q(x) > 1`, Exact
   Lattice-Spacing Invariance of `⟨r²⟩`, & Minimal Cusp-Free 3D Origin Regularity (`k = 3`):**
   - **Resolvent positivity vs Bożejko–Speicher failure
     (`graph_laplacian_resolvent_positivity_vs_bozejko_speicher`):** On every deformed patch
     `q(x) > 1` (`q · q⁻¹ = 1`, `0 < q⁻¹`), for any scale `Λ > 0` and any non-negative discrete
     graph-Laplacian symbol `Δ_lat ≥ 0`, the cleared `k`-pole resolvent denominator
     `(Λ² + Δ_lat)^k` is strictly positive and bounded below by `Λ^{2k} > 0`, while the
     Bożejko–Speicher compact-support parameters are negative (`1 - q < 0` and `1 - q² < 0`).
   - **Lattice moments extracted from the resolvent 2-jet
     (`lattice_yukawa_moments_from_taylor_jet`):** For the discrete lattice Laplacian dispersion
     `Δ̂_lat(u; a_q) = u - c_lat a_q² u²` (`u = Q²`, lattice spacing `a_q = (1 - q⁻¹) ℓ_0`), the
     cleared quadratic jet `J_k(u)` of `2 (1 + λ_inv² Δ̂_lat(u; a_q))^{-k}` is characterised by
     `J_k(u) · (1 + λ_inv² Δ̂_lat(u; a_q))^k = 2 + u³ · Q_k(u)` (proved by induction on `k : ℕ`,
     with an explicit remainder `Q_k`). Any pair `(M_2, M_4)` matching the moment expansion
     `60 J_k(u) = 120 - 20 M_2 u + M_4 u²` is forced to be `M_2 = 6 k λ_inv²` (independent of
     `a_q`, `c_lat`, `q⁻¹`) and `M_4 = 60 k(k + 1) λ_inv⁴ + 120 k c_lat ℓ_0² (1 - q⁻¹)² λ_inv²`;
     the continuum kurtosis identity `3 k · M_{4,cont} = 5 (k + 1) · M_2²` follows.
   - **Radial envelopes from the Helmholtz step-down
     (`radial_envelope_jets_from_helmholtz_stepdown`):** writing `x ρ_{(k)} = e^{-x} F_k(x)`, the
     radial step-down `2 F_k' - F_k'' = c_k F_{k-1}` with `F_k(0) = 0` determines the polynomial
     `F_k` up to scale (`2 F_2 = c x`, `4 F_3 = c (x + x²)`, `6 F_4 = c (3x + 3x² + x³)`), hence the
     envelope jets used by `minimal_cusp_free_3d_density_selects_k_eq_3`.
   - **Minimal cusp-free 3D origin regularity (`minimal_cusp_free_3d_density_selects_k_eq_3`):**
     The 3D inverse Fourier radial profile `ρ_{(k)}(r) ∝ e^{-Λ r} R_k(Λ r)` (`k ≥ 2`) has formal
     origin slope `(R'_k(0) - R_k(0))`: non-zero conical cusp `-1 ≠ 0` at `k = 2` (`R_2(x) = 1`),
     singular `1/r` pole at `k = 1`, and **vanishing origin cusp `R'_3(0) - R_3(0) = 1 - 1 = 0`
     with negative curvature `-1 < 0`** at `k = 3` (`R_3(x) = 1 + x`), establishing `k = 3` as
     the unique minimal integer pole order with a finite, smooth (`C¹` at `r = 0`) 3D charge
     density alongside the 3-strand `B_3` / `A = 3` Borromean body count.

2. **Section 2 — Exact Wallis Rational-Square Shape Hierarchy (`f_(3) = 189√2 / 512`), Universal
   Strict Monotone Descent `∀ k ≥ 1`, & Rational Hierarchy:**
   - **Exact Pascal/Wallis squared shape values (`yukawa_resolvent_exact_shape_squares_k1_to_k5`):**
     Defines `pascalBinom : ℕ → ℕ → ℕ` and the exact rational-square numerator/denominator of
     `f_{(k)} = √(6k) · C(4k - 2, 2k - 1) / 2^{4k - 1}`, proving reduced rational identities and
     radical factorizations:
     * `k = 1` (monopole Yukawa): `f_(1)² = 3 / 8` (`f_(1) = √6 / 4`);
     * `k = 2` (dipole / 3D exponential): `f_(2)² = 75 / 256` (`f_(2) = 5√3 / 16 ≈ 0.54126588`);
     * **`k = 3` (3-pole Borromean resolvent): `f_(3)² = 35721 / 131072` (`189² · 2 / 512² =
       35721 / 131072`, so `f_(3) = 189√2 / 512`)**;
     * `k = 4`: `f_(4)² = 552123 / 2097152` (`f_(4) = 429√6 / 2048 ≈ 0.51310112`);
     * `k = 5`: `f_(5)² = 2216160375 / 8589934592` (`f_(5) = 12155√30 / 131072 ≈ 0.50793210`).
   - **Universal strict monotone descent for all `k ≥ 1`
     (`yukawa_resolvent_shape_sq_strict_descent_all_k`, `yukawaWallisBinom_recurrence`,
     `yukawaWallisBinom_shape_sq_strict_descent`, `yukawa_shape_sq_strict_descent_nat`):**
     the polynomial gap identity
     `64 k³ (2k + 1)² - (k + 1)(4k - 1)² (4k + 1)² = 96 m³ + 320 m² + 351 m + 126 > 0`
     (`k = m + 1`) turns the two-step central-binomial recurrence
     `k (2k + 1) B_{k+1} = 2 (4k - 1)(4k + 1) B_k` into `(k + 1) B_{k+1}² < 256 k B_k²`. The
     recurrence is proved for `B_k = yukawaWallisBinom k = C(4k - 2, 2k - 1)` from Mathlib's
     `Nat.succ_mul_centralBinom_succ`, so `f_{(k+1)}² < f_{(k)}²` holds for the defined sequence.
   - **Rational hierarchy (`shape_square_rational_hierarchy`):**
     `1/12 < 27/125 < 1/4 < f_(5)² < f_(4)² < f_(3)² < f_(2)² < f_(1)² = 3/8`, cleared.

3. **Section 3 — Closed-Form `k`-Pole Pair Potentials `V_{[2k]}(r)`, `A = 3` Equilateral-Triangle
   (`CAL-3` `m_π`) Convolution Dichotomy, & Falsifiable Premise Isolation:**
   - **Helmholtz step-down ladder & origin Wallis limit of `P_{2k-1}(x)`
     (`pair_potential_helmholtz_stepdown_and_origin_limit`):** Formalizes the exact cleared
     attenuation polynomials `2 P_1(x) = 2 + x` (`k = 1`),
     `48 P_3(x) = 48 + 33x + 9x² + x³` (`k = 2`), and
     `3840 P_5(x) = 3840 + 2895x + 975x² + 185x³ + 20x⁴ + x⁵` (`k = 3`) in
     `r V_{[2k]}(r) = 1 - e^{-Λ r} P_{2k-1}(Λ r)`, proving under the shifted radial Helmholtz
     operator `𝓓(F) = 2 F' - F''` (`e^{-x} 𝓓(F) = (1 - d²/dx²)(e^{-x} F)`) that
     `𝓓²(3840 P_5) = 80 · (48 P_3)`, `𝓓²(48 P_3) = 24 · (2 P_1)`, `𝓓(2 P_1) = 2`,
     `𝓓⁶(3840 P_5) = 0`, and that the `x → 0⁺` linear defect `(1 - p_1)` recovers `2 E_C^{(k)} / Λ`
     (`1/2`, `5/16`, `63/256`).
   - **`A = 3` `CAL-3` equilateral-triangle variance additivity & rigid-vs-`0s_{1/2}²` dichotomy
     (`a3_equilateral_triangle_core_convolution_and_rigid_ceiling`):** Proves `4 R_{cm}² = 3 λ̄_π²`
     for side `2 d = 3 λ̄_π`, second-moment additivity `M_{2,tot} = R_{cm}² + M_{2,core}`, rigid
     point-vertex ceiling `f_{tri,∞}² = 1/12 < 27/125` ruling out classical rigid non-overlapping
     protons, and concentric `d = 0` recovery of `f_{(3)}² = 35721 / 131072`.
   - **Falsifiable zero-instance premise (`ThreePoleBorromeanFormFactorPremise`):** Isolates the
     open first-principles `B_3` Faddeev / Hecke-trace derivation of `G_E^{(3)}(Q²)` (`0`
     instances, `selected = "none"`), accompanied by both satisfiability (`k = 3`) and
     refutability (`k = 2`) witnesses over `ℤ`.

Aether deformation note: `q(x) > 1` is a **locally varying aether deformation field**
across cosmic and gravitational patches (increasing in gravitational cusps and approaching `1⁺`
near conformal/horizon boundaries); `q_0 ≈ 1.10997858` is solely our local ambient patch
benchmark (`q0Anchor = "proton"`).
-/

set_option autoImplicit false

namespace QOU.EightfoldWay

/-! ## Section 1: Graph-Laplacian `k`-Pole Yukawa Resolvent on `q(x) > 1`, Lattice Moment Invariance & Minimal Cusp-Free `k = 3` Density -/

/-- **Theorem (`graph_laplacian_resolvent_positivity_vs_bozejko_speicher`, SM Wall 7 Route 7A).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, on every deformed cosmic patch
`q > 1` (`q * q_inv = 1`, `0 < q_inv`), for any mass/inverse-length scale `Λ > 0`, any lattice
reference scale `ℓ_0 > 0`, any non-negative discrete graph-Laplacian symbol `Δ_lat ≥ 0`, and any
pole order `k : ℕ`:
1. The deformation spacing `a_q := (1 - q_inv) * ℓ_0` is strictly positive (`0 < a_q`);
2. The cleared `k`-pole graph-Laplacian Yukawa resolvent denominator `(Λ² + Δ_lat)^k` satisfies
   `0 < Λ ^ (2 * k)` and `Λ ^ (2 * k) ≤ (Λ ^ 2 + Δ_lat) ^ k` (hence strictly positive and UV
   regular without singularities across the entire Brillouin zone);
3. The Bożejko–Speicher compact-support parameters are negative: `1 - q < 0` and
   `1 - q² < 0`. -/
theorem graph_laplacian_resolvent_positivity_vs_bozejko_speicher {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv Lam ell0 Delta_lat : R) (k : ℕ)
    (hq_unit : q * q_inv = 1) (hq_gt1 : 1 < q) (hq_inv_pos : 0 < q_inv)
    (hLam_pos : 0 < Lam) (hell_pos : 0 < ell0) (hDelta_nn : 0 ≤ Delta_lat) :
    0 < (1 - q_inv) * ell0 ∧
      0 < Lam ^ (2 * k) ∧
      Lam ^ (2 * k) ≤ (Lam ^ 2 + Delta_lat) ^ k ∧
      0 < (Lam ^ 2 + Delta_lat) ^ k ∧
      1 - q < 0 ∧
      1 - q ^ 2 < 0 := by
  have h1_sub_qinv : 0 < 1 - q_inv := by
    have hfac : (q - 1) * q_inv = 1 - q_inv := by
      linear_combination hq_unit
    rw [← hfac]
    exact mul_pos (sub_pos.mpr hq_gt1) hq_inv_pos
  have haq_pos : 0 < (1 - q_inv) * ell0 := mul_pos h1_sub_qinv hell_pos
  have hLam2_pos : 0 < Lam ^ 2 := pow_pos hLam_pos 2
  have h_base_le : Lam ^ 2 ≤ Lam ^ 2 + Delta_lat := le_add_of_nonneg_right hDelta_nn
  have h_pow_le : (Lam ^ 2) ^ k ≤ (Lam ^ 2 + Delta_lat) ^ k := by
    induction k with
    | zero =>
        simp
    | succ n ih =>
        have h_lhs_nn : 0 ≤ (Lam ^ 2) ^ n := le_of_lt (pow_pos hLam2_pos n)
        have h_rhs_nn : 0 ≤ Lam ^ 2 + Delta_lat := le_trans (le_of_lt hLam2_pos) h_base_le
        have h_alg :
            (Lam ^ 2 + Delta_lat) ^ (n + 1) - (Lam ^ 2) ^ (n + 1) =
              ((Lam ^ 2 + Delta_lat) ^ n - (Lam ^ 2) ^ n) * (Lam ^ 2 + Delta_lat) +
                (Lam ^ 2) ^ n * Delta_lat := by
          simp only [pow_succ]
          ring
        have h_diff_nn : 0 ≤ (Lam ^ 2 + Delta_lat) ^ (n + 1) - (Lam ^ 2) ^ (n + 1) := by
          rw [h_alg]
          exact add_nonneg (mul_nonneg (sub_nonneg.mpr ih) h_rhs_nn)
            (mul_nonneg h_lhs_nn hDelta_nn)
        exact sub_nonneg.mp h_diff_nn
  have hLam2k_eq : Lam ^ (2 * k) = (Lam ^ 2) ^ k := pow_mul Lam 2 k
  have hLam2k_pos : 0 < Lam ^ (2 * k) := pow_pos hLam_pos (2 * k)
  rw [← hLam2k_eq] at h_pow_le
  have h_res_pos : 0 < (Lam ^ 2 + Delta_lat) ^ k := lt_of_lt_of_le hLam2k_pos h_pow_le
  have hbs1 : 1 - q < 0 := sub_neg.mpr hq_gt1
  have hbs2 : 1 - q ^ 2 < 0 := by
    have hq_pos : 0 < q := lt_trans zero_lt_one hq_gt1
    have hq2_sub : 0 < (q - 1) * (q + 1) :=
      mul_pos (sub_pos.mpr hq_gt1) (add_pos hq_pos zero_lt_one)
    have hfac : 1 - q ^ 2 = -((q - 1) * (q + 1)) := by ring
    rw [hfac]
    exact neg_neg_of_pos hq2_sub
  exact ⟨haq_pos, hLam2k_pos, h_pow_le, h_res_pos, hbs1, hbs2⟩

/-- Division-free cleared (`× 2`) quadratic Taylor polynomial of the discrete graph-Laplacian
`k`-pole Yukawa resolvent `2 G_{E,lat}^{(k)}(u; a_q)` in `u = Q² ∈ R`, for discrete dispersion
`Δ̂_lat(u; a_q) = u - c_lat a_q² u²` with `a_q = (1 - q⁻¹) ℓ_0` and `λ_inv = Λ⁻¹`:
`2 (1 + λ_inv² (u - c_lat a_q² u²))^{-k} = 2 - 2 k λ_inv² u + (k(k + 1) λ_inv⁴ + 2 k c_lat a_q² λ_inv²) u² + O(u³)`. -/
structure ClearedLatticeYukawaTaylor2 (R : Type*) where
  k : R
  lamInvSq : R
  cLat : R
  ell0 : R
  qInv : R

/-- Cleared (`× 2`) evaluation of `2 G_{E,lat}^{(k)}(u)` up to `O(u²)`. -/
def evalClearedLatticeYukawa2 {R : Type*} [CommRing R]
    (T : ClearedLatticeYukawaTaylor2 R) (u : R) : R :=
  let aq := (1 - T.qInv) * T.ell0
  2 - 2 * T.k * T.lamInvSq * u +
    (T.k * (T.k + 1) * T.lamInvSq ^ 2 + 2 * T.k * T.cLat * aq ^ 2 * T.lamInvSq) * u ^ 2

/-- Closed form `6 k λ_inv²` of the second radial charge moment; that it is the moment carried by
`evalClearedLatticeYukawa2` is proved in `lattice_yukawa_moments_from_taylor_jet`. -/
def latticeYukawaSecondMoment {R : Type*} [CommRing R]
    (T : ClearedLatticeYukawaTaylor2 R) : R :=
  6 * T.k * T.lamInvSq

/-- Closed form `60 · [u²](2 G_E) = 60 k(k + 1) λ_inv⁴ + 120 k c_lat a_q² λ_inv²` of the fourth radial
charge moment (from `sin(Qr)/(Qr) = 1 - Q² r² / 6 + Q⁴ r⁴ / 120`); that it is the moment carried by
`evalClearedLatticeYukawa2` is proved in `lattice_yukawa_moments_from_taylor_jet`. -/
def latticeYukawaFourthMoment {R : Type*} [CommRing R]
    (T : ClearedLatticeYukawaTaylor2 R) : R :=
  let aq := (1 - T.qInv) * T.ell0
  60 * (T.k * (T.k + 1) * T.lamInvSq ^ 2 + 2 * T.k * T.cLat * aq ^ 2 * T.lamInvSq)

/-- Continuum (`q = 1`, `a_q = 0`) fourth radial charge moment `M_{4,cont} = 60 k(k + 1) λ_inv⁴`. -/
def continuumYukawaFourthMoment {R : Type*} [CommRing R] (k lamInvSq : R) : R :=
  60 * k * (k + 1) * lamInvSq ^ 2

/-- Cleared quadratic jet `J_k(u) = 2 - 2 k L u + (k(k + 1) L² + 2 k e) u²` of
`2 (1 + L u - e u²)^{-k}` (`L = λ_inv²`, `e = c_lat a_q² λ_inv²`), for a pole order `k : ℕ`. -/
def yukawaJet2 {R : Type*} [CommRing R] (k : ℕ) (L e u : R) : R :=
  2 - 2 * (k : R) * L * u + ((k : R) * ((k : R) + 1) * L ^ 2 + 2 * (k : R) * e) * u ^ 2

/-- One-step cubic remainder: `J_{k+1}(u) · (1 + L u - e u²) = J_k(u) + u³ · yukawaJetStepRem k L e u`. -/
def yukawaJetStepRem {R : Type*} [CommRing R] (k : ℕ) (L e u : R) : R :=
  2 * ((k : R) + 1) * L * e +
    (((k : R) + 1) * ((k : R) + 2) * L ^ 2 + 2 * ((k : R) + 1) * e) * L -
    (((k : R) + 1) * ((k : R) + 2) * L ^ 2 + 2 * ((k : R) + 1) * e) * e * u

/-- Accumulated remainder `Q_k` with `J_k(u) · (1 + L u - e u²)^k = 2 + u³ Q_k(u)`. -/
def yukawaJetRem {R : Type*} [CommRing R] : ℕ → R → R → R → R
  | 0, _, _, _ => 0
  | k + 1, L, e, u =>
      yukawaJetRem k L e u + yukawaJetStepRem k L e u * (1 + L * u - e * u ^ 2) ^ k

/-- **`J_k` is the 2-jet of `2 (1 + L u - e u²)^{-k}`:** `J_k(u) (1 + L u - e u²)^k = 2 + u³ Q_k(u)`
identically, for every `k : ℕ` (division-free; instantiating `R` at a polynomial ring gives the
congruence `J_k · D^k ≡ 2 (mod u³)`, which fixes the jet uniquely because `D(0) = 1`). -/
theorem yukawaJet2_mul_resolvent_pow {R : Type*} [CommRing R] (k : ℕ) (L e u : R) :
    yukawaJet2 k L e u * (1 + L * u - e * u ^ 2) ^ k = 2 + u ^ 3 * yukawaJetRem k L e u := by
  induction k with
  | zero => simp [yukawaJet2, yukawaJetRem]
  | succ n ih =>
      have hstep : yukawaJet2 (n + 1) L e u * (1 + L * u - e * u ^ 2) =
          yukawaJet2 n L e u + u ^ 3 * yukawaJetStepRem n L e u := by
        simp only [yukawaJet2, yukawaJetStepRem]
        push_cast
        ring
      simp only [yukawaJetRem]
      linear_combination (1 + L * u - e * u ^ 2) ^ n * hstep + ih

/-- **Theorem (`lattice_yukawa_moments_from_taylor_jet`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for a pole order `k : ℕ` and the
lattice dispersion `Δ̂_lat(u) = u - c_lat a_q² u²` with `a_q = (1 - q⁻¹) ℓ_0`:
1. `evalClearedLatticeYukawa2` is the 2-jet of `2 (1 + λ_inv² Δ̂_lat)^{-k}`:
   `J(u) (1 + λ_inv² Δ̂_lat(u))^k = 2 + u³ Q_k(u)`;
2. the closed forms `latticeYukawaSecondMoment`, `latticeYukawaFourthMoment` satisfy the moment
   expansion `60 J(u) = 120 - 20 M_2 u + M_4 u²`;
3. any `(M_2, M_4)` satisfying that expansion on patch `q₁⁻¹`, and any `(M_2', M_4')` satisfying it on
   patch `q₂⁻¹`, are forced: `M_2 = M_2' = 6 k λ_inv²` (no `a_q`, `c_lat` or `q⁻¹` dependence),
   `M_4 - M_{4,cont} = 120 k c_lat ℓ_0² (1 - q₁⁻¹)² λ_inv²`, and
   `3 k M_{4,cont} = 5 (k + 1) M_2²`. -/
theorem lattice_yukawa_moments_from_taylor_jet {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k : ℕ) (lamInvSq cLat ell0 qInv1 qInv2 M2 M4 M2' M4' : R)
    (hM : ∀ u : R, 60 * evalClearedLatticeYukawa2 ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ u =
      120 - 20 * M2 * u + M4 * u ^ 2)
    (hM' : ∀ u : R, 60 * evalClearedLatticeYukawa2 ⟨(k : R), lamInvSq, cLat, ell0, qInv2⟩ u =
      120 - 20 * M2' * u + M4' * u ^ 2) :
    (∀ u : R, evalClearedLatticeYukawa2 ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ u *
        (1 + lamInvSq * (u - cLat * ((1 - qInv1) * ell0) ^ 2 * u ^ 2)) ^ k =
      2 + u ^ 3 * yukawaJetRem k lamInvSq (cLat * ((1 - qInv1) * ell0) ^ 2 * lamInvSq) u) ∧
    (∀ u : R, 60 * evalClearedLatticeYukawa2 ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ u =
      120 - 20 * latticeYukawaSecondMoment ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ * u +
        latticeYukawaFourthMoment ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ * u ^ 2) ∧
    M2 = 6 * (k : R) * lamInvSq ∧
    M2' = M2 ∧
    M4 = latticeYukawaFourthMoment ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ ∧
    M4 - continuumYukawaFourthMoment (k : R) lamInvSq =
      120 * (k : R) * cLat * ell0 ^ 2 * (1 - qInv1) ^ 2 * lamInvSq ∧
    3 * (k : R) * continuumYukawaFourthMoment (k : R) lamInvSq = 5 * ((k : R) + 1) * M2 ^ 2 := by
  -- extraction: evaluate the moment expansion at `u = 1` and `u = -1`
  have extract : ∀ (qInv A B : R),
      (∀ u : R, 60 * evalClearedLatticeYukawa2 ⟨(k : R), lamInvSq, cLat, ell0, qInv⟩ u =
        120 - 20 * A * u + B * u ^ 2) →
      A = 6 * (k : R) * lamInvSq ∧
        B = latticeYukawaFourthMoment ⟨(k : R), lamInvSq, cLat, ell0, qInv⟩ := by
    intro qInv A B h
    have h1 := h 1
    have hm1 := h (-1)
    simp only [evalClearedLatticeYukawa2] at h1 hm1
    have h40 : (40 : R) * A = 40 * (6 * (k : R) * lamInvSq) := by
      linear_combination h1 - hm1
    have h2 : (2 : R) * B =
        2 * latticeYukawaFourthMoment ⟨(k : R), lamInvSq, cLat, ell0, qInv⟩ := by
      simp only [latticeYukawaFourthMoment]
      linear_combination -(h1 + hm1)
    exact ⟨mul_left_cancel₀ (by norm_num) h40, mul_left_cancel₀ (by norm_num) h2⟩
  obtain ⟨hA, hB⟩ := extract qInv1 M2 M4 hM
  obtain ⟨hA', -⟩ := extract qInv2 M2' M4' hM'
  refine ⟨?_, ?_, hA, by rw [hA, hA'], hB, ?_, ?_⟩
  · intro u
    have h := yukawaJet2_mul_resolvent_pow k lamInvSq (cLat * ((1 - qInv1) * ell0) ^ 2 * lamInvSq) u
    have hJ : evalClearedLatticeYukawa2 ⟨(k : R), lamInvSq, cLat, ell0, qInv1⟩ u =
        yukawaJet2 k lamInvSq (cLat * ((1 - qInv1) * ell0) ^ 2 * lamInvSq) u := by
      simp only [evalClearedLatticeYukawa2, yukawaJet2]
      ring
    have hD : 1 + lamInvSq * (u - cLat * ((1 - qInv1) * ell0) ^ 2 * u ^ 2) =
        1 + lamInvSq * u - cLat * ((1 - qInv1) * ell0) ^ 2 * lamInvSq * u ^ 2 := by ring
    rw [hJ, hD]
    exact h
  · intro u
    simp only [evalClearedLatticeYukawa2, latticeYukawaSecondMoment, latticeYukawaFourthMoment]
    ring
  · rw [hB]
    simp only [latticeYukawaFourthMoment, continuumYukawaFourthMoment]
    ring
  · rw [hA]
    simp only [continuumYukawaFourthMoment]
    ring

/-- Formal quadratic radial Taylor jet `(c_0, c_1, c_2)` of the polynomial envelope `R_k(x)` in
`ρ_{(k)}(r) ∝ e^{-x} R_k(x)` (`x = Λ r ≥ 0`) near the origin `x = 0`. -/
structure RadialEnvelopeJet2 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R

/-- First derivative at `x = 0⁺` of `e^{-x} (c_0 + c_1 x + c_2 x²)`, namely `c_1 - c_0`. -/
def expDampedOriginSlope {R : Type*} [CommRing R] (J : RadialEnvelopeJet2 R) : R :=
  J.c1 - J.c0

/-- Second derivative at `x = 0⁺` of `e^{-x} (c_0 + c_1 x + c_2 x²)`, namely `2 c_2 - 2 c_1 + c_0`. -/
def expDampedOriginCurvature {R : Type*} [CommRing R] (J : RadialEnvelopeJet2 R) : R :=
  2 * J.c2 - 2 * J.c1 + J.c0

/-- Radial polynomial envelope of `k = 2` (dipole / 3D exponential `e^{-x} · 1`). -/
def radialJetK2 (R : Type*) [CommRing R] : RadialEnvelopeJet2 R :=
  ⟨1, 0, 0⟩

/-- Radial polynomial envelope of `k = 3` (3-pole Borromean `e^{-x} (1 + x)`). -/
def radialJetK3 (R : Type*) [CommRing R] : RadialEnvelopeJet2 R :=
  ⟨1, 1, 0⟩

/-- Radial polynomial envelope of `k = 4` (4-pole `e^{-x} (3 + 3x + x²)`). -/
def radialJetK4 (R : Type*) [CommRing R] : RadialEnvelopeJet2 R :=
  ⟨3, 3, 1⟩

/-- **Theorem (`minimal_cusp_free_3d_density_selects_k_eq_3`).**
Over any `[CommRing R]`:
1. Multiply `(1 - x + c_half x²)` (where `2 c_half = 1`, cleared as `(2 - 2x + x²)`) by
   `(c_0 + c_1 x + c_2 x²)`: the linear coefficient of `2 e^{-x} R(x)` is `2(c_1 - c_0)` and the
   `x²` coefficient is `2 c_2 - 2 c_1 + c_0` (twice the quadratic Taylor term equals the exact
   second derivative at `x = 0`);
2. For `k = 2` (`ρ_{(2)}(r) ∝ e^{-Λ r}`), `expDampedOriginSlope (radialJetK2 R) = -1` (non-zero
   conical origin cusp whenever `(1 : R) ≠ 0`);
3. For `k = 3` (`ρ_{(3)}(r) ∝ (1 + Λ r) e^{-Λ r}`), `expDampedOriginSlope (radialJetK3 R) = 0`
   (**zero origin cusp**, smooth `C¹` origin!) with strictly negative concave origin curvature
   `expDampedOriginCurvature (radialJetK3 R) = -1` (and likewise `0` slope, `-1` curvature for
   `k = 4`), singling out `k = 3` as the minimal integer pole order `k ≥ 2` without an origin cusp
   (`k = 1` already having a `1/r` pole at `r = 0`). -/
theorem minimal_cusp_free_3d_density_selects_k_eq_3 {R : Type*} [CommRing R]
    (J : RadialEnvelopeJet2 R) (x : R) :
    (2 - 2 * x + x ^ 2) * (J.c0 + J.c1 * x + J.c2 * x ^ 2) =
        2 * J.c0 + 2 * expDampedOriginSlope J * x +
          expDampedOriginCurvature J * x ^ 2 +
          (J.c1 - 2 * J.c2) * x ^ 3 + J.c2 * x ^ 4 ∧
      expDampedOriginSlope (radialJetK2 R) = -1 ∧
      expDampedOriginSlope (radialJetK3 R) = 0 ∧
      expDampedOriginCurvature (radialJetK3 R) = -1 ∧
      expDampedOriginSlope (radialJetK4 R) = 0 ∧
      expDampedOriginCurvature (radialJetK4 R) = -1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold expDampedOriginSlope expDampedOriginCurvature
    ring
  · unfold expDampedOriginSlope radialJetK2
    ring
  · unfold expDampedOriginSlope radialJetK3
    ring
  · unfold expDampedOriginCurvature radialJetK3
    ring
  · unfold expDampedOriginSlope radialJetK4
    ring
  · unfold expDampedOriginCurvature radialJetK4
    ring

/-! ## Section 2: Exact Wallis Rational-Square Shape Hierarchy (`f_(3) = 189√2 / 512`), Universal Monotone Descent `∀ k ≥ 1`, & Rational Hierarchy -/

/-- Pure `ℕ` Pascal binomial coefficient `C(n, j)` (`0` extra Mathlib imports). -/
def pascalBinom : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, 0 => 1
  | n + 1, j + 1 => pascalBinom n j + pascalBinom n (j + 1)

/-- Central binomial factor `B_k = C(4k - 2, 2k - 1)` entering the Wallis integral
`∫_0^∞ (1 + u²)^{-2k} du = (π / 2) · B_k / 2^{4k - 2}` for `k ≥ 1`. -/
def yukawaWallisBinom (k : ℕ) : ℕ :=
  pascalBinom (4 * k - 2) (2 * k - 1)

/-- Exact unreduced numerator `6 k · C(4k - 2, 2k - 1)²` of `f_{(k)}²` (`k ≥ 1`). -/
def yukawaShapeSqNum (k : ℕ) : ℕ :=
  6 * k * (yukawaWallisBinom k) ^ 2

/-- Exact unreduced power-of-two denominator `2^{8k - 2}` of `f_{(k)}²` (`k ≥ 1`). -/
def yukawaShapeSqDen (k : ℕ) : ℕ :=
  2 ^ (8 * k - 2)

/-- **Theorem (`yukawa_resolvent_exact_shape_squares_k1_to_k5`).**
Exact arithmetic verification of the central binomials `B_1..B_5`, reduced rational squares
`f_{(1)}²..f_{(5)}²`, and quadratic-radical factorizations:
- `k = 1` (monopole Yukawa): `B_1 = 2`, `f_(1)² = 3 / 8` (`(√6 / 4)² = 6 / 16 = 3 / 8`);
- `k = 2` (dipole / exponential): `B_2 = 20`, `f_(2)² = 75 / 256` (`(5√3 / 16)² = 75 / 256`);
- **`k = 3` (3-pole Borromean): `B_3 = 252`, `f_(3)² = 35721 / 131072` (`(189√2 / 512)² =
  71442 / 262144 = 35721 / 131072`)**;
- `k = 4`: `B_4 = 3432`, `f_(4)² = 552123 / 2097152` (`(429√6 / 2048)² = 1104246 / 4194304 =
  552123 / 2097152`);
- `k = 5`: `B_5 = 48620`, `f_(5)² = 2216160375 / 8589934592` (`(12155√30 / 131072)²`). -/
theorem yukawa_resolvent_exact_shape_squares_k1_to_k5 :
    yukawaWallisBinom 1 = 2 ∧
      yukawaWallisBinom 2 = 20 ∧
      yukawaWallisBinom 3 = 252 ∧
      yukawaWallisBinom 4 = 3432 ∧
      yukawaWallisBinom 5 = 48620 ∧
      8 * yukawaShapeSqNum 1 = 3 * yukawaShapeSqDen 1 ∧
      256 * yukawaShapeSqNum 2 = 75 * yukawaShapeSqDen 2 ∧
      131072 * yukawaShapeSqNum 3 = 35721 * yukawaShapeSqDen 3 ∧
      2097152 * yukawaShapeSqNum 4 = 552123 * yukawaShapeSqDen 4 ∧
      8589934592 * yukawaShapeSqNum 5 = 2216160375 * yukawaShapeSqDen 5 ∧
      189 * 189 * 2 * 131072 = 35721 * (512 * 512) ∧
      5 * 5 * 3 * 256 = 75 * (16 * 16) ∧
      429 * 429 * 6 * 2097152 = 552123 * (2048 * 2048) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Theorem (`yukawa_resolvent_shape_sq_strict_descent_all_k`).**
**Universal strict monotone descent of `f_{(k)}²` for ALL integer pole orders `k = m + 1 ≥ 1`:**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, let `k_R = (m : R) + 1` (`m : ℕ`)
and suppose `B_k, B_{k+1} ∈ R` with `0 < B_k` satisfy the cleared two-step central-binomial
recurrence
`k_R * (2 * k_R + 1) * B_{k+1} = 2 * (4 * k_R - 1) * (4 * k_R + 1) * B_k`.
Then:
1. The polynomial numerator defect equals
   `64 * k_R ^ 3 * (2 * k_R + 1) ^ 2 - (k_R + 1) * (4 * k_R - 1) ^ 2 * (4 * k_R + 1) ^ 2 =
    96 * (m : R) ^ 3 + 320 * (m : R) ^ 2 + 351 * (m : R) + 126`, which is strictly positive in `R`;
2. Consequently `(k_R + 1) * B_{k+1} ^ 2 < 256 * k_R * B_k ^ 2`, i.e.
   `6 * (k_R + 1) * B_{k+1} ^ 2 < 256 * (6 * k_R * B_k ^ 2)` (`f_{(k+1)}² < f_{(k)}²` after dividing
   by `2^{8k + 6} = 256 · 2^{8k - 2}`). -/
theorem yukawa_resolvent_shape_sq_strict_descent_all_k {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m : ℕ) (B_k B_next : R)
    (hBk_pos : 0 < B_k)
    (h_rec : ((m : R) + 1) * (2 * ((m : R) + 1) + 1) * B_next =
      2 * (4 * ((m : R) + 1) - 1) * (4 * ((m : R) + 1) + 1) * B_k) :
    let kR : R := (m : R) + 1
    64 * kR ^ 3 * (2 * kR + 1) ^ 2 - (kR + 1) * (4 * kR - 1) ^ 2 * (4 * kR + 1) ^ 2 =
        96 * (m : R) ^ 3 + 320 * (m : R) ^ 2 + 351 * (m : R) + 126 ∧
      0 < 96 * (m : R) ^ 3 + 320 * (m : R) ^ 2 + 351 * (m : R) + 126 ∧
      6 * (kR + 1) * B_next ^ 2 < 256 * (6 * kR * B_k ^ 2) := by
  intro kR
  have h_poly :
      64 * kR ^ 3 * (2 * kR + 1) ^ 2 - (kR + 1) * (4 * kR - 1) ^ 2 * (4 * kR + 1) ^ 2 =
        96 * (m : R) ^ 3 + 320 * (m : R) ^ 2 + 351 * (m : R) + 126 := by
    dsimp [kR]
    ring
  have hm_nn : (0 : R) ≤ (m : R) := Nat.cast_nonneg m
  have hm2_nn : (0 : R) ≤ (m : R) ^ 2 := pow_nonneg hm_nn 2
  have hm3_nn : (0 : R) ≤ (m : R) ^ 3 := pow_nonneg hm_nn 3
  have h_gap_pos : 0 < 96 * (m : R) ^ 3 + 320 * (m : R) ^ 2 + 351 * (m : R) + 126 := by
    have h1 : (0 : R) ≤ 96 * (m : R) ^ 3 := mul_nonneg (by norm_num) hm3_nn
    have h2 : (0 : R) ≤ 320 * (m : R) ^ 2 := mul_nonneg (by norm_num) hm2_nn
    have h3 : (0 : R) ≤ 351 * (m : R) := mul_nonneg (by norm_num) hm_nn
    have h123 : (0 : R) ≤ 96 * (m : R) ^ 3 + 320 * (m : R) ^ 2 + 351 * (m : R) :=
      add_nonneg (add_nonneg h1 h2) h3
    have h126 : (0 : R) < 126 := by norm_num
    exact add_pos_of_nonneg_of_pos h123 h126
  have hk_pos : 0 < kR := by
    dsimp [kR]
    exact add_pos_of_nonneg_of_pos hm_nn zero_lt_one
  have h2k1_pos : 0 < 2 * kR + 1 :=
    add_pos (mul_pos (by norm_num) hk_pos) zero_lt_one
  have h_denom_pos : 0 < (kR * (2 * kR + 1)) ^ 2 :=
    pow_pos (mul_pos hk_pos h2k1_pos) 2
  have h_rec_sq :
      (kR * (2 * kR + 1)) ^ 2 * B_next ^ 2 =
        4 * (4 * kR - 1) ^ 2 * (4 * kR + 1) ^ 2 * B_k ^ 2 := by
    have hsq : (kR * (2 * kR + 1) * B_next) ^ 2 =
        (2 * (4 * kR - 1) * (4 * kR + 1) * B_k) ^ 2 := by
      dsimp [kR]
      rw [h_rec]
    linear_combination hsq
  have h_scaled_diff :
      (kR * (2 * kR + 1)) ^ 2 * (256 * (6 * kR * B_k ^ 2) - 6 * (kR + 1) * B_next ^ 2) =
        24 * B_k ^ 2 *
          (64 * kR ^ 3 * (2 * kR + 1) ^ 2 -
            (kR + 1) * (4 * kR - 1) ^ 2 * (4 * kR + 1) ^ 2) := by
    linear_combination -6 * (kR + 1) * h_rec_sq
  have h_rhs_pos :
      0 < 24 * B_k ^ 2 *
          (64 * kR ^ 3 * (2 * kR + 1) ^ 2 -
            (kR + 1) * (4 * kR - 1) ^ 2 * (4 * kR + 1) ^ 2) := by
    rw [h_poly]
    exact mul_pos (mul_pos (by norm_num) (pow_pos hBk_pos 2)) h_gap_pos
  rw [← h_scaled_diff] at h_rhs_pos
  have h_sub_pos : 0 < 256 * (6 * kR * B_k ^ 2) - 6 * (kR + 1) * B_next ^ 2 := by
    by_contra hnot
    have hle : 256 * (6 * kR * B_k ^ 2) - 6 * (kR + 1) * B_next ^ 2 ≤ 0 := le_of_not_gt hnot
    have hmul :
        (kR * (2 * kR + 1)) ^ 2 *
            (256 * (6 * kR * B_k ^ 2) - 6 * (kR + 1) * B_next ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_denom_pos) hle
    exact not_lt_of_ge hmul h_rhs_pos
  exact ⟨h_poly, h_gap_pos, sub_pos.mp h_sub_pos⟩

/-- Mathlib bridge: the local `pascalBinom` is `Nat.choose`. -/
theorem pascalBinom_eq_choose : ∀ n j : ℕ, pascalBinom n j = n.choose j
  | 0, 0 => rfl
  | 0, _ + 1 => rfl
  | n + 1, 0 => rfl
  | n + 1, j + 1 => by
      rw [pascalBinom, Nat.choose_succ_succ, pascalBinom_eq_choose n j,
        pascalBinom_eq_choose n (j + 1)]

/-- `B_{m+1} = C(4m + 2, 2m + 1)` is the central binomial coefficient `centralBinom (2m + 1)`. -/
theorem yukawaWallisBinom_succ_eq_centralBinom (m : ℕ) :
    yukawaWallisBinom (m + 1) = Nat.centralBinom (2 * m + 1) := by
  have h1 : 4 * (m + 1) - 2 = 2 * (2 * m + 1) := by omega
  have h2 : 2 * (m + 1) - 1 = 2 * m + 1 := by omega
  rw [yukawaWallisBinom, h1, h2, pascalBinom_eq_choose, Nat.centralBinom_eq_two_mul_choose]

/-- **Two-step central-binomial recurrence, proved for `yukawaWallisBinom`:** with `k = m + 1`,
`k (2k + 1) B_{k+1} = 2 (4k - 1)(4k + 1) B_k` in `ℕ` (written `(m + 1)(2m + 3) B_{m+2} =
2 (4m + 3)(4m + 5) B_{m+1}`), from two applications of `Nat.succ_mul_centralBinom_succ`. -/
theorem yukawaWallisBinom_recurrence (m : ℕ) :
    (m + 1) * (2 * m + 3) * yukawaWallisBinom (m + 2) =
      2 * (4 * m + 3) * (4 * m + 5) * yukawaWallisBinom (m + 1) := by
  rw [show m + 2 = (m + 1) + 1 from rfl, yukawaWallisBinom_succ_eq_centralBinom,
    yukawaWallisBinom_succ_eq_centralBinom]
  have e1 := Nat.succ_mul_centralBinom_succ (2 * m + 1)
  have e2 := Nat.succ_mul_centralBinom_succ (2 * m + 1 + 1)
  rw [show 2 * (m + 1) + 1 = 2 * m + 1 + 1 + 1 by ring]
  zify at e1 e2 ⊢
  linear_combination ((m : ℤ) + 1) * e2 + (4 * (m : ℤ) + 5) * e1

/-- **Strict descent of the defined shape squares (over any strict ordered ring):** for every
`k = m + 1 ≥ 1`, `6 (k + 1) B_{k+1}² < 256 · 6 k B_k²` with `B_k = yukawaWallisBinom k`, obtained by
instantiating `yukawa_resolvent_shape_sq_strict_descent_all_k` with the proved recurrence. -/
theorem yukawaWallisBinom_shape_sq_strict_descent {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (m : ℕ) :
    6 * ((m : R) + 2) * (yukawaWallisBinom (m + 2) : R) ^ 2 <
      256 * (6 * ((m : R) + 1) * (yukawaWallisBinom (m + 1) : R) ^ 2) := by
  have hpos : (0 : R) < (yukawaWallisBinom (m + 1) : R) := by
    rw [yukawaWallisBinom_succ_eq_centralBinom]
    exact_mod_cast Nat.centralBinom_pos _
  have hrec : ((m : R) + 1) * (2 * ((m : R) + 1) + 1) * (yukawaWallisBinom (m + 2) : R) =
      2 * (4 * ((m : R) + 1) - 1) * (4 * ((m : R) + 1) + 1) *
        (yukawaWallisBinom (m + 1) : R) := by
    have h' := congrArg (fun n : ℕ => (n : R)) (yukawaWallisBinom_recurrence m)
    push_cast at h'
    linear_combination h'
  have h := (yukawa_resolvent_shape_sq_strict_descent_all_k m _ _ hpos hrec).2.2
  have hk : ((m : R) + 1) + 1 = (m : R) + 2 := by ring
  simp only [hk] at h
  exact h

/-- **Strict descent of `f_{(k)}² = yukawaShapeSqNum k / yukawaShapeSqDen k` in `ℕ`, all `k ≥ 1`:**
`Num(k + 1) · Den(k) < Num(k) · Den(k + 1)`, i.e. `f_{(k+1)}² < f_{(k)}²`. -/
theorem yukawa_shape_sq_strict_descent_nat (m : ℕ) :
    yukawaShapeSqNum (m + 2) * yukawaShapeSqDen (m + 1) <
      yukawaShapeSqNum (m + 1) * yukawaShapeSqDen (m + 2) := by
  have hz := yukawaWallisBinom_shape_sq_strict_descent (R := ℤ) m
  have h' : 6 * (m + 2) * yukawaWallisBinom (m + 2) ^ 2 <
      256 * (6 * (m + 1) * yukawaWallisBinom (m + 1) ^ 2) := by
    exact_mod_cast hz
  have hden : yukawaShapeSqDen (m + 2) = 256 * yukawaShapeSqDen (m + 1) := by
    unfold yukawaShapeSqDen
    rw [show 8 * (m + 2) - 2 = (8 * (m + 1) - 2) + 8 by omega, pow_add]
    ring
  have hpos : 0 < yukawaShapeSqDen (m + 1) := by
    unfold yukawaShapeSqDen
    positivity
  unfold yukawaShapeSqNum
  rw [hden]
  calc 6 * (m + 2) * yukawaWallisBinom (m + 2) ^ 2 * yukawaShapeSqDen (m + 1)
      < 256 * (6 * (m + 1) * yukawaWallisBinom (m + 1) ^ 2) * yukawaShapeSqDen (m + 1) :=
        Nat.mul_lt_mul_of_pos_right h' hpos
    _ = 6 * (m + 1) * yukawaWallisBinom (m + 1) ^ 2 * (256 * yukawaShapeSqDen (m + 1)) := by ring

/-- **Theorem (`shape_square_rational_hierarchy`).** Over any
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, the cleared strict chain
`1/12 < 27/125 < 1/4 < f_(5)² < f_(4)² < f_(3)² < f_(2)² < f_(1)² = 3/8` (rigid triangle, uniform
ball, spherical shell, then the Wallis shape squares of `yukawa_resolvent_exact_shape_squares_k1_to_k5`). -/
theorem shape_square_rational_hierarchy {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (1 : R) * 125 < 27 * 12 ∧
      (27 : R) * 4 < 1 * 125 ∧
      (1 : R) * 8589934592 < 2216160375 * 4 ∧
      (2216160375 : R) * 2097152 < 552123 * 8589934592 ∧
      (552123 : R) * 131072 < 35721 * 2097152 ∧
      (35721 : R) * 256 < 75 * 131072 ∧
      (75 : R) * 8 < 3 * 256 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-! ## Section 3: Closed-Form `k`-Pole Pair Potentials `V_{[2k]}(r)`, `A = 3` `CAL-3` Equilateral-Triangle Convolution & Premise Isolation -/

/-- Formal degree-5 polynomial `(a_0, a_1, a_2, a_3, a_4, a_5)` over `R` representing
`a_0 + a_1 x + a_2 x² + a_3 x³ + a_4 x⁴ + a_5 x⁵` (avoiding Stage-T3 polynomial ring imports). -/
structure Poly5 (R : Type*) where
  a0 : R
  a1 : R
  a2 : R
  a3 : R
  a4 : R
  a5 : R
  deriving DecidableEq

/-- Evaluation of a `Poly5 R` at `x ∈ R`. -/
def evalPoly5 {R : Type*} [CommRing R] (P : Poly5 R) (x : R) : R :=
  P.a0 + P.a1 * x + P.a2 * x ^ 2 + P.a3 * x ^ 3 + P.a4 * x ^ 4 + P.a5 * x ^ 5

/-- Scalar multiplication `c • P` on `Poly5 R`. -/
def smulPoly5 {R : Type*} [CommRing R] (c : R) (P : Poly5 R) : Poly5 R :=
  ⟨c * P.a0, c * P.a1, c * P.a2, c * P.a3, c * P.a4, c * P.a5⟩

/-- Shifted radial 1D Helmholtz differential operator `𝓓(P) := 2 P' - P''` corresponding to
`e^x (1 - d²/dx²)(e^{-x} P(x))` on `x = Λ r > 0`. -/
def helmholtzShiftedStep {R : Type*} [CommRing R] (P : Poly5 R) : Poly5 R :=
  ⟨2 * P.a1 - 2 * P.a2,
   4 * P.a2 - 6 * P.a3,
   6 * P.a3 - 12 * P.a4,
   8 * P.a4 - 20 * P.a5,
   10 * P.a5,
   0⟩

/-- Iterated shifted Helmholtz operator `𝓓^n(P)`. -/
def helmholtzShiftedIter {R : Type*} [CommRing R] : ℕ → Poly5 R → Poly5 R
  | 0, P => P
  | n + 1, P => helmholtzShiftedStep (helmholtzShiftedIter n P)

/-- Cleared (`× 2`) pair-potential polynomial `2 P_1(x) = 2 + x` for two `k = 1` Yukawa charges
(`r V_{[2]}(r) = 1 - e^{-x} P_1(x)`). -/
def clearedPairPolyK1 (R : Type*) [CommRing R] : Poly5 R :=
  ⟨2, 1, 0, 0, 0, 0⟩

/-- Cleared (`× 48`) pair-potential polynomial `48 P_3(x) = 48 + 33x + 9x² + x³` for two `k = 2`
dipole charges (`r V_{[4]}(r) = 1 - e^{-x} P_3(x)`). -/
def clearedPairPolyK2 (R : Type*) [CommRing R] : Poly5 R :=
  ⟨48, 33, 9, 1, 0, 0⟩

/-- Cleared (`× 3840`) pair-potential polynomial
`3840 P_5(x) = 3840 + 2895x + 975x² + 185x³ + 20x⁴ + x⁵` (`1 + 193/256 x + 65/256 x² + 37/768 x³
+ 1/192 x⁴ + 1/3840 x⁵`) for two `k = 3` Borromean resolvent charges
(`r V_{[6]}(r) = 1 - e^{-x} P_5(x)`). -/
def clearedPairPolyK3 (R : Type*) [CommRing R] : Poly5 R :=
  ⟨3840, 2895, 975, 185, 20, 1⟩

/-- **Theorem (`pair_potential_helmholtz_stepdown_and_origin_limit`).**
Over any `[CommRing R]`:
1. **Exact Green's-function step-down ladder:** Applying `𝓓² = (2 d/dx - d²/dx²)²` steps the
   `k = 3` pair-potential polynomial down to `k = 2` (`𝓓²(3840 P_5) = 80 · (48 P_3)`), steps
   `k = 2` down to `k = 1` (`𝓓²(48 P_3) = 24 · (2 P_1)`), steps `k = 1` down to the constant
   Yukawa source (`𝓓(2 P_1) = 2`), and annihilates completely at the pole order
   (`𝓓⁶(3840 P_5) = 0`, `𝓓⁴(48 P_3) = 0`, `𝓓²(2 P_1) = 0`);
2. **Origin boundary conditions & `r → 0⁺` Wallis self-energy limits:** At every intermediate
   order `j < 2k`, `(𝓓^j P_{2k-1})(0) = 1` (cleared: `3840`, `48`, `2`), ensuring regularity of
   `(1 - d²/dx²)^j (1 - e^{-x} P_{2k-1}(x))` at `x = 0`, while the linear origin defect `a_0 - a_1`
   recovers the exact coinciding-pair Coulomb limit `V_{[2k]}(0) / Λ = 2 E_C^{(k)} / Λ`:
   - `k = 1`: `(2 - 1) / 2 = 1 / 2` (`2 - 1 = 1`),
   - `k = 2`: `(48 - 33) / 48 = 15 / 48 = 5 / 16` (`16 * (48 - 33) = 5 * 48`),
   - `k = 3`: `(3840 - 2895) / 3840 = 945 / 3840 = 63 / 256` (`256 * (3840 - 2895) = 63 * 3840`). -/
theorem pair_potential_helmholtz_stepdown_and_origin_limit {R : Type*} [CommRing R] (x : R) :
    evalPoly5 (helmholtzShiftedIter 2 (clearedPairPolyK3 R)) x =
        evalPoly5 (smulPoly5 80 (clearedPairPolyK2 R)) x ∧
      evalPoly5 (helmholtzShiftedIter 2 (clearedPairPolyK2 R)) x =
        evalPoly5 (smulPoly5 24 (clearedPairPolyK1 R)) x ∧
      evalPoly5 (helmholtzShiftedIter 1 (clearedPairPolyK1 R)) x = 2 ∧
      evalPoly5 (helmholtzShiftedIter 6 (clearedPairPolyK3 R)) x = 0 ∧
      evalPoly5 (helmholtzShiftedIter 4 (clearedPairPolyK2 R)) x = 0 ∧
      evalPoly5 (helmholtzShiftedIter 2 (clearedPairPolyK1 R)) x = 0 ∧
      (clearedPairPolyK1 R).a0 - (clearedPairPolyK1 R).a1 = 1 ∧
      16 * ((clearedPairPolyK2 R).a0 - (clearedPairPolyK2 R).a1) = 5 * 48 ∧
      256 * ((clearedPairPolyK3 R).a0 - (clearedPairPolyK3 R).a1) = 63 * 3840 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    · simp only [helmholtzShiftedIter, helmholtzShiftedStep, clearedPairPolyK3,
        clearedPairPolyK2, clearedPairPolyK1, smulPoly5, evalPoly5]
      ring

/-- Radial profile numerators `F_k` with `x ρ_{(k)}(x) = e^{-x} F_k(x)` (`x = Λ r`): `F_1 = 1`
(Yukawa `e^{-x}/x`), `F_2 = x`, `F_3 = x + x²`, `F_4 = 3x + 3x² + x³`. -/
def radialStepPolyK1 (R : Type*) [CommRing R] : Poly5 R := ⟨1, 0, 0, 0, 0, 0⟩
/-- `F_2 = x`. -/
def radialStepPolyK2 (R : Type*) [CommRing R] : Poly5 R := ⟨0, 1, 0, 0, 0, 0⟩
/-- `F_3 = x + x²`. -/
def radialStepPolyK3 (R : Type*) [CommRing R] : Poly5 R := ⟨0, 1, 1, 0, 0, 0⟩
/-- `F_4 = 3x + 3x² + x³`. -/
def radialStepPolyK4 (R : Type*) [CommRing R] : Poly5 R := ⟨0, 3, 3, 1, 0, 0⟩

/-- Origin jet `(F.a1, F.a2, F.a3)` of the envelope `R(x) = F(x) / x` (for `F(0) = 0`). -/
def envelopeJetOfStepPoly {R : Type*} [CommRing R] (F : Poly5 R) : RadialEnvelopeJet2 R :=
  ⟨F.a1, F.a2, F.a3⟩

/-- **Theorem (`radial_envelope_jets_from_helmholtz_stepdown`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`. Write `x ρ_{(k)} = e^{-x} F_k(x)`;
since `(1 - d²/dx²)(e^{-x} F) = e^{-x} 𝓓(F)` with `𝓓(F) = 2F' - F''`, the radial form of the
step-down `(Λ² - ∇²) ρ_{(k)} = c_k Λ² ρ_{(k-1)}` is `𝓓(F_k) = c_k F_{k-1}`. Then:
1. `𝓓` annihilates exactly the constants among polynomials of degree `≤ 5`, and `F_1 = 1` has
   `F_1(0) = 1 ≠ 0` (the `1/r` pole of the `k = 1` Yukawa profile);
2. every polynomial `F` with `F(0) = 0` and `𝓓 F = c F_1` satisfies `2 F = c F_2`; with
   `𝓓 F = c F_2`, `4 F = c F_3`; with `𝓓 F = c F_3`, `6 F = c F_4` (so `F_2, F_3, F_4` are
   determined up to scale, and are themselves solutions with `c = 2, 4, 6`);
3. hence the envelope jets: `2·S₁ = -c` at `k = 2` (a cusp when `c ≠ 0`), and at `k = 3`
   `S₁ = 0` and `4·S₂ = -c`, so `S₂ < 0` when `c > 0`; the normalised jets are
   `radialJetK2`, `radialJetK3`, `radialJetK4`. -/
theorem radial_envelope_jets_from_helmholtz_stepdown {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ F : Poly5 R, helmholtzShiftedStep F = ⟨0, 0, 0, 0, 0, 0⟩ →
        F = smulPoly5 F.a0 (radialStepPolyK1 R)) ∧
      helmholtzShiftedStep (radialStepPolyK1 R) = ⟨0, 0, 0, 0, 0, 0⟩ ∧
      (radialStepPolyK1 R).a0 ≠ 0 ∧
      helmholtzShiftedStep (radialStepPolyK2 R) = smulPoly5 2 (radialStepPolyK1 R) ∧
      helmholtzShiftedStep (radialStepPolyK3 R) = smulPoly5 4 (radialStepPolyK2 R) ∧
      helmholtzShiftedStep (radialStepPolyK4 R) = smulPoly5 6 (radialStepPolyK3 R) ∧
      (∀ (F : Poly5 R) (c : R), F.a0 = 0 →
        helmholtzShiftedStep F = smulPoly5 c (radialStepPolyK1 R) →
        smulPoly5 2 F = smulPoly5 c (radialStepPolyK2 R) ∧
          2 * expDampedOriginSlope (envelopeJetOfStepPoly F) = -c) ∧
      (∀ (F : Poly5 R) (c : R), F.a0 = 0 →
        helmholtzShiftedStep F = smulPoly5 c (radialStepPolyK2 R) →
        smulPoly5 4 F = smulPoly5 c (radialStepPolyK3 R) ∧
          expDampedOriginSlope (envelopeJetOfStepPoly F) = 0 ∧
          4 * expDampedOriginCurvature (envelopeJetOfStepPoly F) = -c ∧
          (0 < c → expDampedOriginCurvature (envelopeJetOfStepPoly F) < 0)) ∧
      (∀ (F : Poly5 R) (c : R), F.a0 = 0 →
        helmholtzShiftedStep F = smulPoly5 c (radialStepPolyK3 R) →
        smulPoly5 6 F = smulPoly5 c (radialStepPolyK4 R)) ∧
      envelopeJetOfStepPoly (radialStepPolyK2 R) = radialJetK2 R ∧
      envelopeJetOfStepPoly (radialStepPolyK3 R) = radialJetK3 R ∧
      envelopeJetOfStepPoly (radialStepPolyK4 R) = radialJetK4 R := by
  -- componentwise reading of `𝓓 F = G`
  have comps : ∀ (F G : Poly5 R), helmholtzShiftedStep F = G →
      2 * F.a1 - 2 * F.a2 = G.a0 ∧ 4 * F.a2 - 6 * F.a3 = G.a1 ∧ 6 * F.a3 - 12 * F.a4 = G.a2 ∧
        8 * F.a4 - 20 * F.a5 = G.a3 ∧ 10 * F.a5 = G.a4 := by
    intro F G h
    subst h
    exact ⟨rfl, rfl, rfl, rfl, rfl⟩
  have cancel : ∀ (n : ℕ) (a b : R), ((n : R) + 1) * a = ((n : R) + 1) * b → a = b := by
    intro n a b h
    have hn : ((n : R) + 1) ≠ 0 := by positivity
    exact mul_left_cancel₀ hn h
  -- when the top three components of `G` vanish, so do `F.a3, F.a4, F.a5`
  have top : ∀ (F G : Poly5 R), helmholtzShiftedStep F = G → G.a2 = 0 → G.a3 = 0 → G.a4 = 0 →
      F.a3 = 0 ∧ F.a4 = 0 ∧ F.a5 = 0 := by
    intro F G h h2 h3 h4
    obtain ⟨-, -, e2, e3, e4⟩ := comps F G h
    have h5 : F.a5 = 0 := cancel 9 _ _ (by push_cast; linear_combination e4 + h4)
    have h4' : F.a4 = 0 := cancel 7 _ _ (by push_cast; linear_combination e3 + h3 + 20 * h5)
    have h3' : F.a3 = 0 := cancel 5 _ _ (by push_cast; linear_combination e2 + h2 + 12 * h4')
    exact ⟨h3', h4', h5⟩
  refine ⟨?_, ?_, by simp [radialStepPolyK1], ?_, ?_, ?_, ?_, ?_, ?_, rfl, rfl, rfl⟩
  · intro F h
    obtain ⟨h3, h4, h5⟩ := top F _ h rfl rfl rfl
    obtain ⟨e0, e1, -, -, -⟩ := comps F _ h
    have h2 : F.a2 = 0 := cancel 3 _ _ (by push_cast; linear_combination e1 + 6 * h3)
    have h1 : F.a1 = 0 := cancel 1 _ _ (by push_cast; linear_combination e0 + 2 * h2)
    obtain ⟨a0, a1, a2, a3, a4, a5⟩ := F
    simp only at h1 h2 h3 h4 h5
    subst h1 h2 h3 h4 h5
    simp [smulPoly5, radialStepPolyK1]
  · simp [helmholtzShiftedStep, radialStepPolyK1]
  · simp only [helmholtzShiftedStep, smulPoly5, radialStepPolyK1, radialStepPolyK2, Poly5.mk.injEq]
    norm_num
  · simp only [helmholtzShiftedStep, smulPoly5, radialStepPolyK2, radialStepPolyK3, Poly5.mk.injEq]
    norm_num
  · simp only [helmholtzShiftedStep, smulPoly5, radialStepPolyK3, radialStepPolyK4, Poly5.mk.injEq]
    norm_num
  · intro F c h0 h
    obtain ⟨h3, h4, h5⟩ := top F _ h (by simp [smulPoly5, radialStepPolyK1])
      (by simp [smulPoly5, radialStepPolyK1]) (by simp [smulPoly5, radialStepPolyK1])
    obtain ⟨e0, e1, -, -, -⟩ := comps F _ h
    simp only [smulPoly5, radialStepPolyK1] at e0 e1
    have h2 : F.a2 = 0 := cancel 3 _ _ (by push_cast; linear_combination e1 + 6 * h3)
    refine ⟨?_, ?_⟩
    · obtain ⟨a0, a1, a2, a3, a4, a5⟩ := F
      simp only at h0 h2 h3 h4 h5 e0
      simp only [smulPoly5, radialStepPolyK2, Poly5.mk.injEq]
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
        first
        | (rw [h0]; ring)
        | (linear_combination e0 + 2 * h2)
        | (rw [h2]; ring)
        | (rw [h3]; ring)
        | (rw [h4]; ring)
        | (rw [h5]; ring)
    · simp only [expDampedOriginSlope, envelopeJetOfStepPoly]
      linear_combination -e0
  · intro F c h0 h
    obtain ⟨h3, h4, h5⟩ := top F _ h (by simp [smulPoly5, radialStepPolyK2])
      (by simp [smulPoly5, radialStepPolyK2]) (by simp [smulPoly5, radialStepPolyK2])
    obtain ⟨e0, e1, -, -, -⟩ := comps F _ h
    simp only [smulPoly5, radialStepPolyK2] at e0 e1
    have h12 : F.a1 = F.a2 := cancel 1 _ _ (by push_cast; linear_combination e0)
    have hc : 4 * F.a2 = c := by linear_combination e1 + 6 * h3
    have hslope : expDampedOriginSlope (envelopeJetOfStepPoly F) = 0 := by
      simp only [expDampedOriginSlope, envelopeJetOfStepPoly]
      linear_combination -h12
    have hcurv : 4 * expDampedOriginCurvature (envelopeJetOfStepPoly F) = -c := by
      simp only [expDampedOriginCurvature, envelopeJetOfStepPoly]
      linear_combination 8 * h3 + 4 * h12 - hc
    refine ⟨?_, hslope, hcurv, ?_⟩
    · obtain ⟨a0, a1, a2, a3, a4, a5⟩ := F
      simp only at h0 h12 hc h3 h4 h5
      simp only [smulPoly5, radialStepPolyK3, Poly5.mk.injEq]
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [h0]; ring
      · linear_combination 4 * h12 + hc
      · linear_combination hc
      · rw [h3]; ring
      · rw [h4]; ring
      · rw [h5]; ring
    · intro hcpos
      have hneg : 4 * expDampedOriginCurvature (envelopeJetOfStepPoly F) < 0 := by
        rw [hcurv]; exact neg_neg_of_pos hcpos
      by_contra hnot
      have hnn : 0 ≤ expDampedOriginCurvature (envelopeJetOfStepPoly F) := le_of_not_gt hnot
      exact absurd hneg (not_lt.mpr (mul_nonneg (by norm_num) hnn))
  · intro F c h0 h
    obtain ⟨e0, e1, e2, e3, e4⟩ := comps F _ h
    simp only [smulPoly5, radialStepPolyK3] at e0 e1 e2 e3 e4
    have h5 : F.a5 = 0 := cancel 9 _ _ (by push_cast; linear_combination e4)
    have h4 : F.a4 = 0 := cancel 7 _ _ (by push_cast; linear_combination e3 + 20 * h5)
    have h3 : 6 * F.a3 = c := by linear_combination e2 + 12 * h4
    have h2 : 2 * F.a2 = c := cancel 1 _ _ (by push_cast; linear_combination e1 + h3)
    have h12 : F.a1 = F.a2 := cancel 1 _ _ (by push_cast; linear_combination e0)
    obtain ⟨a0, a1, a2, a3, a4, a5⟩ := F
    simp only at h0 h12 h2 h3 h4 h5
    simp only [smulPoly5, radialStepPolyK4, Poly5.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [h0]; ring
    · linear_combination 6 * h12 + 3 * h2
    · linear_combination 3 * h2
    · linear_combination h3
    · rw [h4]; ring
    · rw [h5]; ring

/-- **Theorem (`a3_equilateral_triangle_core_convolution_and_rigid_ceiling`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for the `A = 3` (`³He` / `³H`)
equilateral-triangle geometry of side `d` fixed by the zero-fit `CAL-3` pion Compton relation
`2 d = 3 λ̄_π` (`3 R_{cm}² = d²`), convolved with an isotropic `k`-pole nucleon core of second
moment `M_{2,core}` (`Λ² M_{2,core} = 6 k`):
1. **Exact `CAL-3` triangle barycenter & convolved second-moment identities:**
   `4 R_{cm}² = 3 λ̄_π²`, and for `M_{2,tot} = R_{cm}² + M_{2,core}`,
   `4 * Λ² * M_{2,tot} = 3 * Λ² * λ̄_π² + 24 * k`;
2. **Rigid classical point-vertex ceiling (`d > 0`, `M_{2,core} = 0`):**
   In thecorpus `Z(Z - 1) = 2` normalization `E_C = 2 f_eff α ħc / r_rms` where a single rigid
   point-proton pair at separation `d` has `d · E_pair = α ħc` (`E_pair = α ħc / d`), the cleared
   effective shape square satisfies `4 * d² * f_{eff,pt}² = R_{cm}²`, hence `12 * f_{eff,pt}² = 1`
   whenever `d > 0` (`f_{eff,pt}² = 1/12 < 27/125 = f_unif²`), proving that classical rigid
   non-overlapping vertex pinning cannot produce `f ≥ f_unif`;
3. **Concentric `0s_{1/2}²` s-wave overlap limit (`d = 0`, `k = 3`):**
   When both `0s_{1/2}` protons share the common `k = 3` center-of-mass radial distribution
   (`R_{cm} = 0`, `M_{2,tot} = M_{2,core}` with `Λ² M_{2,core} = 18` and pair overlap energy
   `256 E_pair = 63 Λ`, so `2 f_eff = E_pair r_rms`), `Λ²` cancels identically by dilation
   invariance and `131072 * (E_pair ^ 2 * M_{2,core}) = 35721 * 4`, i.e.
   `131072 * f_eff² = 35721` (`f_eff = 189√2 / 512`). -/
theorem a3_equilateral_triangle_core_convolution_and_rigid_ceiling {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d lbar_pi R_cm Lam k M2_core f_eff_pt E_pair M2_k3 : R)
    (hd_cal3 : 2 * d = 3 * lbar_pi)
    (hRcm : 3 * R_cm ^ 2 = d ^ 2)
    (hcore : Lam ^ 2 * M2_core = 6 * k)
    (hd_pos : 0 < d)
    (h_pt_def : 4 * d ^ 2 * f_eff_pt ^ 2 = R_cm ^ 2)
    (h_k3_m2 : Lam ^ 2 * M2_k3 = 18)
    (h_k3_epair : 256 * E_pair = 63 * Lam) :
    4 * R_cm ^ 2 = 3 * lbar_pi ^ 2 ∧
      4 * Lam ^ 2 * (R_cm ^ 2 + M2_core) = 3 * Lam ^ 2 * lbar_pi ^ 2 + 24 * k ∧
      12 * f_eff_pt ^ 2 = 1 ∧
      125 * f_eff_pt ^ 2 < 27 ∧
      131072 * (E_pair ^ 2 * M2_k3) = 35721 * 4 := by
  have h4Rcm : 4 * R_cm ^ 2 = 3 * lbar_pi ^ 2 := by
    have hsq : (2 * d) ^ 2 = (3 * lbar_pi) ^ 2 := by rw [hd_cal3]
    have h3mul : (3 : R) * (4 * R_cm ^ 2 - 3 * lbar_pi ^ 2) = 0 := by
      linear_combination 4 * hRcm + hsq
    by_contra hneq
    rcases lt_or_gt_of_ne hneq with hlt | hgt
    · have hneg : (3 : R) * (4 * R_cm ^ 2 - 3 * lbar_pi ^ 2) < 0 :=
        mul_neg_of_pos_of_neg (by norm_num) (sub_neg.mpr hlt)
      rw [h3mul] at hneg
      exact lt_irrefl 0 hneg
    · have hpos : 0 < (3 : R) * (4 * R_cm ^ 2 - 3 * lbar_pi ^ 2) :=
        mul_pos (by norm_num) (sub_pos.mpr hgt)
      rw [h3mul] at hpos
      exact lt_irrefl 0 hpos
  have h_conv : 4 * Lam ^ 2 * (R_cm ^ 2 + M2_core) = 3 * Lam ^ 2 * lbar_pi ^ 2 + 24 * k := by
    linear_combination Lam ^ 2 * h4Rcm + 4 * hcore
  have h12_feff : 12 * f_eff_pt ^ 2 = 1 := by
    have h_d2 : d ^ 2 * (12 * f_eff_pt ^ 2 - 1) = 0 := by
      linear_combination 3 * h_pt_def + hRcm
    have hd2_pos : 0 < d ^ 2 := pow_pos hd_pos 2
    by_contra hneq
    rcases lt_or_gt_of_ne hneq with hlt | hgt
    · have hneg : d ^ 2 * (12 * f_eff_pt ^ 2 - 1) < 0 :=
        mul_neg_of_pos_of_neg hd2_pos (sub_neg.mpr hlt)
      rw [h_d2] at hneg
      exact lt_irrefl 0 hneg
    · have hpos : 0 < d ^ 2 * (12 * f_eff_pt ^ 2 - 1) :=
        mul_pos hd2_pos (sub_pos.mpr hgt)
      rw [h_d2] at hpos
      exact lt_irrefl 0 hpos
  have h_pt_lt_unif : 125 * f_eff_pt ^ 2 < 27 := by
    have h12 : 12 * (125 * f_eff_pt ^ 2) < 12 * 27 := by
      have heq : 12 * (125 * f_eff_pt ^ 2) = 125 * (12 * f_eff_pt ^ 2) := by ring
      rw [heq, h12_feff]
      norm_num
    by_contra hnot
    have hle : (27 : R) ≤ 125 * f_eff_pt ^ 2 := le_of_not_gt hnot
    have hmul : 12 * (27 : R) ≤ 12 * (125 * f_eff_pt ^ 2) :=
      mul_le_mul_of_nonneg_left hle (by norm_num)
    exact not_lt_of_ge hmul h12
  have h_k3_sq : 131072 * (E_pair ^ 2 * M2_k3) = 35721 * 4 := by
    have hep2 : 65536 * E_pair ^ 2 = 3969 * Lam ^ 2 := by
      have hsq : (256 * E_pair) ^ 2 = (63 * Lam) ^ 2 := by rw [h_k3_epair]
      linear_combination hsq
    linear_combination 2 * M2_k3 * hep2 + 7938 * h_k3_m2
  exact ⟨h4Rcm, h_conv, h12_feff, h_pt_lt_unif, h_k3_sq⟩

/-- **Zero-instance falsifiable premise carrier (`ThreePoleBorromeanFormFactorPremise`, SM Wall 7).**
Isolates the open first-principles bridge deriving the 3-pole graph-Laplacian electric form factor
`G_E^{(3)}(Q²) = (1 + Q² / Λ²)^{-3}` (with scale-free Coulomb shape square
`131072 f² = 35721`, i.e. `f_(3) = 189√2 / 512`, and origin-cusp-free 3D density
`ρ_{(3)}(r) ∝ (1 + Λ r) e^{-Λ r}`) directly from the 3-strand `B_3` Borromean Hecke-algebra /
Faddeev bound-state trace on locally varying patches `q(x) > 1`, together with the flavour-sector
charge-symmetry-breaking displacement `δ_{CSB}`.
Explicitly carries **zero** global instances (`selected = "none"`, `0` fitted parameters). -/
class ThreePoleBorromeanFormFactorPremise (R : Type*) [CommRing R] where
  poleOrder : ℕ
  shapeSqNum : R
  shapeSqDen : R
  originSlope : R
  h_three_strands : poleOrder = 3
  h_cusp_free : originSlope = 0
  h_wallis_shape : 131072 * shapeSqNum = 35721 * shapeSqDen
  h_nondegenerate : shapeSqDen ≠ 0

/-- **Theorem (`three_pole_borromean_premise_satisfiable_and_refutable`).**
`ThreePoleBorromeanFormFactorPremise ℤ` is strictly non-vacuous and falsifiable:
1. **Satisfiability (`k = 3`):** `(poleOrder := 3, shapeSqNum := 35721, shapeSqDen := 131072,
   originSlope := 0)` satisfies all four axioms of `ThreePoleBorromeanFormFactorPremise ℤ`;
2. **Refutability (`k = 2` dipole / exponential):** The `k = 2` dipole datum
   `(shapeSqNum := 75, shapeSqDen := 256, originSlope := -1)` violates both the origin cusp-free
   condition (`(-1 : ℤ) ≠ 0`) and the `k = 3` Wallis shape equation
   (`131072 * 75 ≠ 35721 * 256`). -/
theorem three_pole_borromean_premise_satisfiable_and_refutable :
    Nonempty (ThreePoleBorromeanFormFactorPremise ℤ) ∧
      ((-1 : ℤ) ≠ 0 ∧ (131072 * 75 : ℤ) ≠ 35721 * 256) := by
  refine ⟨⟨{
    poleOrder := 3
    shapeSqNum := 35721
    shapeSqDen := 131072
    originSlope := 0
    h_three_strands := rfl
    h_cusp_free := rfl
    h_wallis_shape := rfl
    h_nondegenerate := by decide
  }⟩, ⟨by decide, by decide⟩⟩

/-! ## Section 4: Item 2 as a jet extraction, item 3 from the Helmholtz pole ladder, all-`k` descent of the defined sequence, and the bundled statement -/

/-! ### Item 2: second-order jets in `R[u]/(u³)` and moment extraction -/

/-- A second-order jet `g₀ + g₁ u + g₂ u²` in `R[u]/(u³)` (`u = Q²`). -/
structure QuadJet (R : Type*) where
  g0 : R
  g1 : R
  g2 : R

/-- Truncated product in `R[u]/(u³)`. -/
def quadJetMul {R : Type*} [CommRing R] (A B : QuadJet R) : QuadJet R :=
  ⟨A.g0 * B.g0, A.g0 * B.g1 + A.g1 * B.g0, A.g0 * B.g2 + A.g1 * B.g1 + A.g2 * B.g0⟩

/-- Truncated `k`-th power in `R[u]/(u³)`. -/
def quadJetPow {R : Type*} [CommRing R] (A : QuadJet R) : ℕ → QuadJet R
  | 0 => ⟨1, 0, 0⟩
  | n + 1 => quadJetMul (quadJetPow A n) A

/-- Jet of the lattice resolvent denominator factor `Λ² + Δ̂_lat(u; a_q)` for the second-order
nearest-neighbour dispersion `Δ̂_lat(u; a_q) = u - c_lat a_q² u²`, with
`a_q = ħ_q ℓ₀` and `ħ_q = 1 - q⁻¹`. -/
def latticeDenomJet {R : Type*} [CommRing R] (Lam cLat ell0 qInv : R) : QuadJet R :=
  ⟨Lam ^ 2, 1, -(cLat * ((1 - qInv) * ell0) ^ 2)⟩

/-- **Cleared second-order resolvent coefficients.** The jet `G` is the second-order Taylor jet of
the `k`-pole lattice form factor `G^{(k)}(u) = Λ^{2k} / (Λ² + Δ̂_lat(u))^k` in the cleared
(division-free) sense: `(Λ² + Δ̂_lat)^k · G ≡ Λ^{2k}` modulo `u³`. -/
def IsClearedResolventJet {R : Type*} [CommRing R]
    (Lam cLat ell0 qInv : R) (k : ℕ) (G : QuadJet R) : Prop :=
  quadJetMul (quadJetPow (latticeDenomJet Lam cLat ell0 qInv) k) G = ⟨Lam ^ (2 * k), 0, 0⟩

/-- Extracted second radial moment: matching `G(u) = 1 - M₂ u / 3! + M₄ u² / 5! + O(u³)`
(the radial expansion of `sin(Qr)/(Qr)`) gives `M₂ = -6 g₁`. -/
def jetSecondMoment {R : Type*} [CommRing R] (G : QuadJet R) : R := -6 * G.g1

/-- Extracted fourth radial moment `M₄ = 120 g₂`. -/
def jetFourthMoment {R : Type*} [CommRing R] (G : QuadJet R) : R := 120 * G.g2

/-- `2 C(k,2) + k = k²` in any commutative ring. -/
theorem two_choose_two_add_self {R : Type*} [CommRing R] (k : ℕ) :
    2 * (Nat.choose k 2 : R) + k = (k : R) * k := by
  induction k with
  | zero => simp
  | succ n ih =>
      rw [Nat.choose_succ_succ, Nat.choose_one_right]
      push_cast
      linear_combination ih

/-- Closed form of the truncated power `(Λ² + u + e u²)^k` when `Λ · Λ⁻¹ = 1`:
`Λ^{2k} · (1, k Λ⁻², C(k,2) Λ⁻⁴ + k e Λ⁻²)`. -/
theorem quadJetPow_denom_closed {R : Type*} [CommRing R]
    (Lam LamInv e : R) (hLam : Lam * LamInv = 1) (k : ℕ) :
    quadJetPow (⟨Lam ^ 2, 1, e⟩ : QuadJet R) k =
      ⟨Lam ^ (2 * k), Lam ^ (2 * k) * ((k : R) * LamInv ^ 2),
        Lam ^ (2 * k) * ((Nat.choose k 2 : R) * LamInv ^ 4 + (k : R) * e * LamInv ^ 2)⟩ := by
  induction k with
  | zero => simp [quadJetPow]
  | succ n ih =>
      rw [quadJetPow, ih]
      have hp : Lam ^ (2 * (n + 1)) = Lam ^ (2 * n) * Lam ^ 2 := by
        rw [show 2 * (n + 1) = 2 * n + 2 by ring, pow_add]
      simp only [quadJetMul, QuadJet.mk.injEq]
      rw [hp, Nat.choose_succ_succ, Nat.choose_one_right]
      push_cast
      refine ⟨rfl, ?_, ?_⟩
      · linear_combination (-(Lam ^ (2 * n)) * (Lam * LamInv + 1)) * hLam
      · linear_combination (-(Lam ^ (2 * n)) * (e + (n : R) * LamInv ^ 2) *
          (Lam * LamInv + 1)) * hLam

/-- **Extraction of the cleared resolvent jet.** If `Λ · Λ⁻¹ = 1` and `G` is a cleared
second-order resolvent jet, then `G = (1, -k Λ⁻², C(k+1,2) Λ⁻⁴ + k c_lat a_q² Λ⁻²)`. -/
theorem cleared_resolvent_jet_extract {R : Type*} [CommRing R]
    (Lam LamInv cLat ell0 qInv : R) (hLam : Lam * LamInv = 1) (k : ℕ) (G : QuadJet R)
    (hG : IsClearedResolventJet Lam cLat ell0 qInv k G) :
    G.g0 = 1 ∧ G.g1 = -((k : R) * LamInv ^ 2) ∧
      G.g2 = (Nat.choose (k + 1) 2 : R) * LamInv ^ 4 +
        (k : R) * cLat * ((1 - qInv) * ell0) ^ 2 * LamInv ^ 2 := by
  unfold IsClearedResolventJet latticeDenomJet at hG
  rw [quadJetPow_denom_closed Lam LamInv _ hLam k] at hG
  simp only [quadJetMul, QuadJet.mk.injEq] at hG
  obtain ⟨h0, h1, h2⟩ := hG
  have hunit : Lam ^ (2 * k) * LamInv ^ (2 * k) = 1 := by
    rw [← mul_pow, hLam, one_pow]
  have hc := two_choose_two_add_self (R := R) k
  have hc1 : (Nat.choose (k + 1) 2 : R) = Nat.choose k 2 + k := by
    rw [Nat.choose_succ_succ, Nat.choose_one_right]; push_cast; ring
  have e0 : G.g0 = 1 := by
    linear_combination LamInv ^ (2 * k) * h0 + (1 - G.g0) * hunit
  have e1 : G.g1 = -((k : R) * LamInv ^ 2) := by
    linear_combination LamInv ^ (2 * k) * h1 + (-G.g1 - (k : R) * LamInv ^ 2 * G.g0) * hunit -
      (k : R) * LamInv ^ 2 * e0
  refine ⟨e0, e1, ?_⟩
  rw [hc1]
  linear_combination LamInv ^ (2 * k) * h2 +
    (-G.g2 - (k : R) * LamInv ^ 2 * G.g1 -
      ((Nat.choose k 2 : R) * LamInv ^ 4 +
        (k : R) * -(cLat * ((1 - qInv) * ell0) ^ 2) * LamInv ^ 2) * G.g0) * hunit -
    (k : R) * LamInv ^ 2 * e1 -
    ((Nat.choose k 2 : R) * LamInv ^ 4 +
        (k : R) * -(cLat * ((1 - qInv) * ell0) ^ 2) * LamInv ^ 2) * e0 +
    -LamInv ^ 4 * hc

/-- The cleared resolvent jet exists (non-vacuity): it is the extracted jet. -/
theorem cleared_resolvent_jet_exists {R : Type*} [CommRing R]
    (Lam LamInv cLat ell0 qInv : R) (hLam : Lam * LamInv = 1) (k : ℕ) :
    IsClearedResolventJet Lam cLat ell0 qInv k
      ⟨1, -((k : R) * LamInv ^ 2), (Nat.choose (k + 1) 2 : R) * LamInv ^ 4 +
        (k : R) * cLat * ((1 - qInv) * ell0) ^ 2 * LamInv ^ 2⟩ := by
  unfold IsClearedResolventJet latticeDenomJet
  rw [quadJetPow_denom_closed Lam LamInv _ hLam k]
  have hc := two_choose_two_add_self (R := R) k
  have hc1 : (Nat.choose (k + 1) 2 : R) = Nat.choose k 2 + k := by
    rw [Nat.choose_succ_succ, Nat.choose_one_right]; push_cast; ring
  simp only [quadJetMul, QuadJet.mk.injEq]
  rw [hc1]
  refine ⟨by ring, by ring, ?_⟩
  linear_combination Lam ^ (2 * k) * LamInv ^ 4 * hc

/-- **Item 2 (exact lattice-spacing invariance of `M₂`, quadratic `M₄` shift, continuum
kurtosis).** Over any `[CommRing R]` with `Λ · Λ⁻¹ = 1`, let `G` be any cleared second-order
lattice resolvent jet with dispersion `u - c_lat a_q² u²`, `a_q = ħ_q ℓ₀`, `ħ_q = 1 - q⁻¹`, let
`G'` be any cleared jet for any other choice `(c'_lat, ℓ₀', q'⁻¹)`, and let `G_c` be any cleared
continuum jet (`c_lat = 0`). Then the extracted moments satisfy
`M₂(G) = 6k Λ⁻²`, `M₂(G') = M₂(G)`, `M₄(G) - M₄(G_c) = 120 k c_lat ℓ₀² ħ_q² Λ⁻²` and
`3k M₄(G_c) = 5(k+1) M₂(G)²`. -/
theorem lattice_resolvent_jet_moment_extraction {R : Type*} [CommRing R]
    (Lam LamInv cLat ell0 qInv cLat' ell0' qInv' : R) (hLam : Lam * LamInv = 1) (k : ℕ)
    (G G' Gc : QuadJet R)
    (hG : IsClearedResolventJet Lam cLat ell0 qInv k G)
    (hG' : IsClearedResolventJet Lam cLat' ell0' qInv' k G')
    (hGc : IsClearedResolventJet Lam 0 ell0 qInv k Gc) :
    jetSecondMoment G = 6 * k * LamInv ^ 2 ∧
      jetSecondMoment G' = jetSecondMoment G ∧
      jetFourthMoment G - jetFourthMoment Gc =
        120 * k * cLat * ell0 ^ 2 * (1 - qInv) ^ 2 * LamInv ^ 2 ∧
      3 * k * jetFourthMoment Gc = 5 * ((k : R) + 1) * (jetSecondMoment G) ^ 2 := by
  obtain ⟨-, g1, g2⟩ := cleared_resolvent_jet_extract Lam LamInv cLat ell0 qInv hLam k G hG
  obtain ⟨-, g1', -⟩ := cleared_resolvent_jet_extract Lam LamInv cLat' ell0' qInv' hLam k G' hG'
  obtain ⟨-, -, gc2⟩ := cleared_resolvent_jet_extract Lam LamInv 0 ell0 qInv hLam k Gc hGc
  have hc := two_choose_two_add_self (R := R) k
  have hc1 : (Nat.choose (k + 1) 2 : R) = Nat.choose k 2 + k := by
    rw [Nat.choose_succ_succ, Nat.choose_one_right]; push_cast; ring
  unfold jetSecondMoment jetFourthMoment
  rw [g1, g1', g2, gc2, hc1]
  refine ⟨by ring, by ring, by ring, ?_⟩
  linear_combination (180 * (k : R) * LamInv ^ 4) * hc

/-! ### Item 3: origin regularity along the Helmholtz pole ladder -/

/-- A `k`-pole radial charge density is written `ρ(r) ∝ F(s) e^{-s} / s` with `s = Λ r` and `F`
a polynomial (`Poly5`). The density is finite at the origin iff `F(0) = 0`; otherwise it carries
a `1/r` pole. -/
def originFinite {R : Type*} [CommRing R] (F : Poly5 R) : Prop := F.a0 = 0

/-- For a finite profile (`F(0) = 0`), the exponentially damped envelope
`ρ ∝ (a₀ + a₁ s + a₂ s²) e^{-s} + O(s³)` has second-order origin jet `(F₁, F₂, F₃)`. -/
def envelopeJetOfProfile {R : Type*} [CommRing R] (F : Poly5 R) : RadialEnvelopeJet2 R :=
  ⟨F.a1, F.a2, F.a3⟩

/-- Pole order `1`: the Yukawa Green's function `e^{-s}/s` (`F₁ = 1`). -/
def yukawaPoleProfileK1 (R : Type*) [CommRing R] : Poly5 R := ⟨1, 0, 0, 0, 0, 0⟩

/-- Pole order `2`: `F₂ = s` (`ρ ∝ e^{-s}`). -/
def yukawaPoleProfileK2 (R : Type*) [CommRing R] : Poly5 R := ⟨0, 1, 0, 0, 0, 0⟩

/-- Pole order `3`: `F₃ = s + s²` (`ρ ∝ (1 + s) e^{-s}`). -/
def yukawaPoleProfileK3 (R : Type*) [CommRing R] : Poly5 R := ⟨0, 1, 1, 0, 0, 0⟩

/-- Pole-order indexed profile on `1 ≤ k ≤ 3`. -/
def yukawaPoleProfile (R : Type*) [CommRing R] : ℕ → Poly5 R
  | 1 => yukawaPoleProfileK1 R
  | 2 => yukawaPoleProfileK2 R
  | _ => yukawaPoleProfileK3 R

/-- In a strict ordered ring, `𝓓 F = c · F_k` with `F(0) = 0` determines `F` (`k = 1, 2`):
raising the pole order by one (`(1 - Δ/Λ²) ρ_{k+1} ∝ ρ_k`, i.e. `𝓓 F_{k+1} = 2k F_k`) has a
unique origin-regular solution. -/
theorem yukawa_pole_ladder_unique {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (μ : R) (F : Poly5 R) :
    (originFinite F → helmholtzShiftedStep F = smulPoly5 (2 * μ) (yukawaPoleProfileK1 R) →
        F = smulPoly5 μ (yukawaPoleProfileK2 R)) ∧
      (originFinite F → helmholtzShiftedStep F = smulPoly5 (4 * μ) (yukawaPoleProfileK2 R) →
        F = smulPoly5 μ (yukawaPoleProfileK3 R)) := by
  have cancel : ∀ (n x : R), n ≠ 0 → n * x = 0 → x = 0 := fun n x hn h =>
    (mul_eq_zero.mp h).resolve_left hn
  obtain ⟨a0, a1, a2, a3, a4, a5⟩ := F
  simp only [originFinite, helmholtzShiftedStep, smulPoly5, yukawaPoleProfileK1,
    yukawaPoleProfileK2, yukawaPoleProfileK3, Poly5.mk.injEq]
  refine ⟨fun h0 ⟨e0, e1, e2, e3, e4, _⟩ => ?_, fun h0 ⟨e0, e1, e2, e3, e4, _⟩ => ?_⟩
  · have h5 : a5 = 0 := cancel 10 _ (by norm_num) (by linear_combination e4)
    have h4 : a4 = 0 := cancel 8 _ (by norm_num) (by linear_combination e3 + 20 * h5)
    have h3 : a3 = 0 := cancel 6 _ (by norm_num) (by linear_combination e2 + 12 * h4)
    have h2 : a2 = 0 := cancel 4 _ (by norm_num) (by linear_combination e1 + 6 * h3)
    have h1 : a1 = μ := by
      have := cancel 2 (a1 - μ) (by norm_num) (by linear_combination e0 + 2 * h2)
      linear_combination this
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [h0, h1, h2, h3, h4, h5]
  · have h5 : a5 = 0 := cancel 10 _ (by norm_num) (by linear_combination e4)
    have h4 : a4 = 0 := cancel 8 _ (by norm_num) (by linear_combination e3 + 20 * h5)
    have h3 : a3 = 0 := cancel 6 _ (by norm_num) (by linear_combination e2 + 12 * h4)
    have h2 : a2 = μ := by
      have := cancel 4 (a2 - μ) (by norm_num) (by linear_combination e1 + 6 * h3)
      linear_combination this
    have h1 : a1 = μ := by
      have := cancel 2 (a1 - μ) (by norm_num) (by linear_combination e0 + 2 * h2)
      linear_combination this
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [h0, h1, h2, h3, h4, h5]

/-- **Item 3 (minimal cusp-free origin regularity at `k = 3`).** Over any strict ordered
commutative ring:
1. the profiles form the Helmholtz pole ladder `𝓓 F₂ = 2 F₁`, `𝓓 F₃ = 4 F₂`, and each step is the
   unique origin-regular solution (any `F` with `F(0) = 0` and `𝓓 F = 2μ F₁`, resp. `4μ F₂`, is
   `μ F₂`, resp. `μ F₃`);
2. `k = 1` carries a `1/r` pole (`F₁(0) = 1 ≠ 0`);
3. `k = 2` is finite with envelope jet `(1, 0, 0)` and conical cusp slope `S₁ = -1 ≠ 0`;
4. `k = 3` is finite with envelope jet `(1, 1, 0)`, `S₁ = 0`, `S₂ = -1 < 0`;
5. for every `1 ≤ k ≤ 3`, (finite and cusp-free) holds iff `k = 3`: `k = 3` is the smallest
   positive pole order that is finite and cusp-free at the origin. -/
theorem minimal_cusp_free_pole_order_eq_three {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    helmholtzShiftedStep (yukawaPoleProfileK2 R) = smulPoly5 2 (yukawaPoleProfileK1 R) ∧
      helmholtzShiftedStep (yukawaPoleProfileK3 R) = smulPoly5 4 (yukawaPoleProfileK2 R) ∧
      (∀ (μ : R) (F : Poly5 R),
        (originFinite F → helmholtzShiftedStep F = smulPoly5 (2 * μ) (yukawaPoleProfileK1 R) →
          F = smulPoly5 μ (yukawaPoleProfileK2 R)) ∧
        (originFinite F → helmholtzShiftedStep F = smulPoly5 (4 * μ) (yukawaPoleProfileK2 R) →
          F = smulPoly5 μ (yukawaPoleProfileK3 R))) ∧
      ¬ originFinite (yukawaPoleProfileK1 R) ∧
      (originFinite (yukawaPoleProfileK2 R) ∧
        envelopeJetOfProfile (yukawaPoleProfileK2 R) = radialJetK2 R ∧
        expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfileK2 R)) = -1 ∧
        expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfileK2 R)) ≠ 0) ∧
      (originFinite (yukawaPoleProfileK3 R) ∧
        envelopeJetOfProfile (yukawaPoleProfileK3 R) = radialJetK3 R ∧
        expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfileK3 R)) = 0 ∧
        expDampedOriginCurvature (envelopeJetOfProfile (yukawaPoleProfileK3 R)) = -1 ∧
        expDampedOriginCurvature (envelopeJetOfProfile (yukawaPoleProfileK3 R)) < 0) ∧
      (∀ k : ℕ, 1 ≤ k → k ≤ 3 →
        ((originFinite (yukawaPoleProfile R k) ∧
          expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfile R k)) = 0) ↔ k = 3)) := by
  refine ⟨?_, ?_, fun μ F => yukawa_pole_ladder_unique μ F, ?_, ?_, ?_, ?_⟩
  · simp only [helmholtzShiftedStep, yukawaPoleProfileK2, yukawaPoleProfileK1, smulPoly5,
      Poly5.mk.injEq]
    norm_num
  · simp only [helmholtzShiftedStep, yukawaPoleProfileK3, yukawaPoleProfileK2, smulPoly5,
      Poly5.mk.injEq]
    norm_num
  · simp [originFinite, yukawaPoleProfileK1]
  · refine ⟨rfl, rfl, ?_, ?_⟩ <;>
      simp [expDampedOriginSlope, envelopeJetOfProfile, yukawaPoleProfileK2]
  · refine ⟨rfl, rfl, ?_, ?_, ?_⟩ <;>
      simp [expDampedOriginSlope, expDampedOriginCurvature, envelopeJetOfProfile,
        yukawaPoleProfileK3]
    norm_num
  · intro k hk1 hk3
    interval_cases k <;>
      simp [yukawaPoleProfile, originFinite, expDampedOriginSlope, envelopeJetOfProfile,
        yukawaPoleProfileK1, yukawaPoleProfileK2, yukawaPoleProfileK3]

/-! ### Item 4: the central-binomial recurrence and descent of the defined sequence -/

/-- `B_{m+1} = C(4m+2, 2m+1) = C(2n, n)` with `n = 2m + 1`. -/
theorem yukawaWallisBinom_succ_eq (m : ℕ) :
    yukawaWallisBinom (m + 1) = Nat.choose (2 * (2 * m + 1)) (2 * m + 1) := by
  rw [yukawaWallisBinom, pascalBinom_eq_choose,
    show 4 * (m + 1) - 2 = 2 * (2 * m + 1) by omega,
    show 2 * (m + 1) - 1 = 2 * m + 1 by omega]

/-- Pascal step for the central binomial `c_n = C(2n, n)`: `(n+1) c_{n+1} = 2(2n+1) c_n`. -/
theorem central_choose_succ (n : ℕ) :
    (n + 1) * Nat.choose (2 * (n + 1)) (n + 1) = 2 * (2 * n + 1) * Nat.choose (2 * n) n := by
  have h1 : Nat.choose (2 * (n + 1)) (n + 1) =
      Nat.choose (2 * n + 1) n + Nat.choose (2 * n + 1) (n + 1) := by
    rw [show 2 * (n + 1) = (2 * n + 1) + 1 by ring, Nat.choose_succ_succ]
  have hsym : Nat.choose (2 * n + 1) (n + 1) = Nat.choose (2 * n + 1) n := by
    rw [Nat.choose_symm_of_eq_add]; ring
  have h2 : (n + 1) * Nat.choose (2 * n + 1) (n + 1) = (2 * n + 1) * Nat.choose (2 * n) n := by
    have := Nat.add_one_mul_choose_eq (2 * n) n
    rw [mul_comm] at this
    linarith [this]
  rw [h1, hsym]
  rw [hsym] at h2
  linarith [h2]

/-- **Universal strict descent of the defined shape squares.** For every `k ≥ 1`,
`f_{(k+1)}² < f_{(k)}²`, cleared: `Num(k+1) · Den(k) < Num(k) · Den(k+1)` in `R`. -/
theorem yukawa_shape_sq_defined_strict_descent {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (k : ℕ) (hk : 1 ≤ k) :
    (yukawaShapeSqNum (k + 1) : R) * (yukawaShapeSqDen k : R) <
      (yukawaShapeSqNum k : R) * (yukawaShapeSqDen (k + 1) : R) := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have hB_pos : 0 < yukawaWallisBinom (m + 1) := by
    rw [yukawaWallisBinom_succ_eq]; exact Nat.choose_pos (by omega)
  have hrec := yukawaWallisBinom_recurrence m
  have hrecR : ((m : R) + 1) * (2 * ((m : R) + 1) + 1) * (yukawaWallisBinom (m + 2) : R) =
      2 * (4 * ((m : R) + 1) - 1) * (4 * ((m : R) + 1) + 1) * (yukawaWallisBinom (m + 1) : R) := by
    have := congrArg (fun n : ℕ => (n : R)) hrec
    push_cast at this
    linear_combination this
  obtain ⟨-, -, hdesc⟩ := yukawa_resolvent_shape_sq_strict_descent_all_k (R := R) m
    (yukawaWallisBinom (m + 1) : R) (yukawaWallisBinom (m + 2) : R)
    (by exact_mod_cast hB_pos) hrecR
  have hden : yukawaShapeSqDen (m + 1 + 1) = 256 * yukawaShapeSqDen (m + 1) := by
    unfold yukawaShapeSqDen
    rw [show 8 * (m + 1 + 1) - 2 = (8 * (m + 1) - 2) + 8 by omega, pow_add]; ring
  have hD_pos : (0 : R) < (yukawaShapeSqDen (m + 1) : R) := by
    unfold yukawaShapeSqDen; positivity
  rw [hden]
  unfold yukawaShapeSqNum
  push_cast
  have key : (6 * ((m : R) + 1 + 1) * (yukawaWallisBinom (m + 2) : R) ^ 2) <
      256 * (6 * ((m : R) + 1) * (yukawaWallisBinom (m + 1) : R) ^ 2) := by
    simpa using hdesc
  have := mul_lt_mul_of_pos_right key hD_pos
  rw [show m + 1 + 1 = m + 2 by ring]
  linarith [this]

/-! ### Bundled statement (items 1–4) -/

/-- **Statement theorem (`yukawa_resolvent_formfactor_a3_coulomb_shape_statement`).** Bundles the
four items of `thm:yukawa-resolvent-formfactor-a3-coulomb-shape` over a strict linearly ordered
commutative ring `R`, with `q · q⁻¹ = 1`, `q > 1` (so `0 < q⁻¹` is derived), `Λ > 0`, `Λ · Λ⁻¹ = 1` (the
`.md`'s `Λ⁻²` presupposes that `Λ` is a unit), `ℓ₀ > 0`,
`Δ_lat ≥ 0`:
1. `0 < a_q`, `0 < Λ^{2k} ≤ (Λ² + Δ_lat)^k` for every `k`, and `1 - q < 0`, `1 - q² < 0`;
2. for every cleared lattice resolvent jet `G` (any `c_lat`), any jet `G'` for other
   `(c'_lat, ℓ₀', q'⁻¹)` and the continuum jet `G_c`: `M₂ = 6k Λ⁻²`, `M₂(G') = M₂(G)`,
   `M₄ - M₄,cont = 120 k c_lat ℓ₀² ħ_q² Λ⁻²`, `3k M₄,cont = 5(k+1) M₂²` (and the jet exists), and the
   explicit jet `J_k (1 + Λ⁻² Δ̂_lat)^k = 2 + u³ Q_k`;
3. the Helmholtz pole ladder `𝓓 F₂ = 2 F₁`, `𝓓 F₃ = 4 F₂`, `𝓓 F₄ = 6 F₃` with uniqueness of the
   origin-regular step, and minimal cusp-free origin regularity at `k = 3`
   (`minimal_cusp_free_pole_order_eq_three`);
4. the values `f_{(1)}²..f_{(5)}²`, descent `f_{(k+1)}² < f_{(k)}²` for every `k ≥ 1` of the
   defined sequence, the cleared chain `1/12 < 27/125 < 1/4 < f_{(5)}² < … < f_{(1)}²`, and the
   Helmholtz ladder `𝓓²P₆ = 80 P₄`, `𝓓²P₄ = 24 P₂`, `𝓓P₂ = 2`. -/
theorem yukawa_resolvent_formfactor_a3_coulomb_shape_statement {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv Lam LamInv ell0 DeltaLat cLat : R)
    (hq_unit : q * qInv = 1) (hq_gt1 : 1 < q)
    (hLam_pos : 0 < Lam) (hLam_unit : Lam * LamInv = 1) (hell_pos : 0 < ell0)
    (hDelta_nn : 0 ≤ DeltaLat) :
    -- Item 1
    (0 < (1 - qInv) * ell0 ∧ 1 - q < 0 ∧ 1 - q ^ 2 < 0 ∧
      ∀ k : ℕ, 1 ≤ k → 0 < Lam ^ (2 * k) ∧ Lam ^ (2 * k) ≤ (Lam ^ 2 + DeltaLat) ^ k) ∧
    -- Item 2
    (∀ (k : ℕ) (cLat' ell0' qInv' : R) (G G' Gc : QuadJet R),
      IsClearedResolventJet Lam cLat ell0 qInv k G →
      IsClearedResolventJet Lam cLat' ell0' qInv' k G' →
      IsClearedResolventJet Lam 0 ell0 qInv k Gc →
      jetSecondMoment G = 6 * k * LamInv ^ 2 ∧
        jetSecondMoment G' = jetSecondMoment G ∧
        jetFourthMoment G - jetFourthMoment Gc =
          120 * k * cLat * ell0 ^ 2 * (1 - qInv) ^ 2 * LamInv ^ 2 ∧
        3 * k * jetFourthMoment Gc = 5 * ((k : R) + 1) * (jetSecondMoment G) ^ 2) ∧
    (∀ k : ℕ, ∃ G : QuadJet R, IsClearedResolventJet Lam cLat ell0 qInv k G) ∧
    (∀ (k : ℕ) (u : R),
      yukawaJet2 k (LamInv ^ 2) (cLat * ((1 - qInv) * ell0) ^ 2 * LamInv ^ 2) u *
          (1 + LamInv ^ 2 * u - cLat * ((1 - qInv) * ell0) ^ 2 * LamInv ^ 2 * u ^ 2) ^ k =
        2 + u ^ 3 * yukawaJetRem k (LamInv ^ 2) (cLat * ((1 - qInv) * ell0) ^ 2 * LamInv ^ 2) u) ∧
    -- Item 3
    (helmholtzShiftedStep (radialStepPolyK4 R) = smulPoly5 6 (radialStepPolyK3 R) ∧
      ∀ (F : Poly5 R) (c : R), F.a0 = 0 →
        helmholtzShiftedStep F = smulPoly5 c (radialStepPolyK3 R) →
        smulPoly5 6 F = smulPoly5 c (radialStepPolyK4 R)) ∧
    (helmholtzShiftedStep (yukawaPoleProfileK2 R) = smulPoly5 2 (yukawaPoleProfileK1 R) ∧
      helmholtzShiftedStep (yukawaPoleProfileK3 R) = smulPoly5 4 (yukawaPoleProfileK2 R) ∧
      (∀ (μ : R) (F : Poly5 R),
        (originFinite F → helmholtzShiftedStep F = smulPoly5 (2 * μ) (yukawaPoleProfileK1 R) →
          F = smulPoly5 μ (yukawaPoleProfileK2 R)) ∧
        (originFinite F → helmholtzShiftedStep F = smulPoly5 (4 * μ) (yukawaPoleProfileK2 R) →
          F = smulPoly5 μ (yukawaPoleProfileK3 R))) ∧
      ¬ originFinite (yukawaPoleProfileK1 R) ∧
      expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfileK2 R)) = -1 ∧
      expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfileK3 R)) = 0 ∧
      expDampedOriginCurvature (envelopeJetOfProfile (yukawaPoleProfileK3 R)) = -1 ∧
      expDampedOriginCurvature (envelopeJetOfProfile (yukawaPoleProfileK3 R)) < 0 ∧
      (∀ k : ℕ, 1 ≤ k → k ≤ 3 →
        ((originFinite (yukawaPoleProfile R k) ∧
          expDampedOriginSlope (envelopeJetOfProfile (yukawaPoleProfile R k)) = 0) ↔ k = 3))) ∧
    -- Item 4
    (8 * yukawaShapeSqNum 1 = 3 * yukawaShapeSqDen 1 ∧
      256 * yukawaShapeSqNum 2 = 75 * yukawaShapeSqDen 2 ∧
      131072 * yukawaShapeSqNum 3 = 35721 * yukawaShapeSqDen 3 ∧
      2097152 * yukawaShapeSqNum 4 = 552123 * yukawaShapeSqDen 4 ∧
      8589934592 * yukawaShapeSqNum 5 = 2216160375 * yukawaShapeSqDen 5 ∧
      189 * 189 * 2 * 131072 = 35721 * (512 * 512) ∧
      (∀ k : ℕ, 1 ≤ k →
        (yukawaShapeSqNum (k + 1) : R) * (yukawaShapeSqDen k : R) <
          (yukawaShapeSqNum k : R) * (yukawaShapeSqDen (k + 1) : R)) ∧
      ((1 : R) * 125 < 27 * 12 ∧ (27 : R) * 4 < 1 * 125 ∧
        (1 : R) * 8589934592 < 2216160375 * 4 ∧
        (2216160375 : R) * 2097152 < 552123 * 8589934592 ∧
        (552123 : R) * 131072 < 35721 * 2097152 ∧
        (35721 : R) * 256 < 75 * 131072 ∧
        (75 : R) * 8 < 3 * 256) ∧
      (∀ x : R,
        evalPoly5 (helmholtzShiftedIter 2 (clearedPairPolyK3 R)) x =
            evalPoly5 (smulPoly5 80 (clearedPairPolyK2 R)) x ∧
          evalPoly5 (helmholtzShiftedIter 2 (clearedPairPolyK2 R)) x =
            evalPoly5 (smulPoly5 24 (clearedPairPolyK1 R)) x ∧
          evalPoly5 (helmholtzShiftedIter 1 (clearedPairPolyK1 R)) x = 2)) := by
  have hq_inv_pos : 0 < qInv := by
    by_contra hnot
    have hle : qInv ≤ 0 := le_of_not_gt hnot
    have : q * qInv ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt (lt_trans zero_lt_one hq_gt1)) hle
    rw [hq_unit] at this
    exact absurd this (not_le.mpr zero_lt_one)
  obtain ⟨haq, -, -, -, hbs1, hbs2⟩ := graph_laplacian_resolvent_positivity_vs_bozejko_speicher
    q qInv Lam ell0 DeltaLat 0 hq_unit hq_gt1 hq_inv_pos hLam_pos hell_pos hDelta_nn
  obtain ⟨l2, l3, luniq, h3a, ⟨-, -, h3b, -⟩, ⟨-, -, h3c, h3d, h3e⟩, h3f⟩ :=
    minimal_cusp_free_pole_order_eq_three (R := R)
  obtain ⟨-, -, -, -, -, v1, v2, v3, v4, v5, r3, -, -⟩ :=
    yukawa_resolvent_exact_shape_squares_k1_to_k5
  obtain ⟨-, -, -, -, -, r4, -, -, r4u, -, -, -⟩ :=
    radial_envelope_jets_from_helmholtz_stepdown (R := R)
  refine ⟨⟨haq, hbs1, hbs2, fun k _ => ?_⟩, ?_, ?_,
    fun k u => yukawaJet2_mul_resolvent_pow k _ _ u, ⟨r4, r4u⟩, ⟨l2, l3, luniq, h3a, h3b, h3c, h3d, h3e, h3f⟩,
    ⟨v1, v2, v3, v4, v5, r3, fun k hk => yukawa_shape_sq_defined_strict_descent k hk,
      ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
        by norm_num⟩, fun x => ?_⟩⟩
  · obtain ⟨-, h1, h2, -, -, -⟩ := graph_laplacian_resolvent_positivity_vs_bozejko_speicher
      q qInv Lam ell0 DeltaLat k hq_unit hq_gt1 hq_inv_pos hLam_pos hell_pos hDelta_nn
    exact ⟨h1, h2⟩
  · intro k cLat' ell0' qInv' G G' Gc hG hG' hGc
    exact lattice_resolvent_jet_moment_extraction Lam LamInv cLat ell0 qInv cLat' ell0' qInv'
      hLam_unit k G G' Gc hG hG' hGc
  · exact fun k => ⟨_, cleared_resolvent_jet_exists Lam LamInv cLat ell0 qInv hLam_unit k⟩
  · obtain ⟨p1, p2, p3, -⟩ := pair_potential_helmholtz_stepdown_and_origin_limit (R := R) x
    exact ⟨p1, p2, p3⟩

end QOU.EightfoldWay
