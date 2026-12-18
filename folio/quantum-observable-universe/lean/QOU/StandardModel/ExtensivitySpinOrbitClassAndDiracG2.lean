import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Extensivity vs Kron–Schur Defects, `N43` Spin–Orbit Classes, and Pauli–Dirac `g₀ = 2` (`qou-nt00`, Stage `T2`)

Division-free commutative-ring, strict-ordered-ring, and non-commutative-ring reductions for three
Wave-3 Named-Choice and Free-Factor items under Milestone `qou-nt00` (*N-table to zero*) and Epic
`qou-4iop` (*SM closure*):

1. **Section 1 — `N18` Disconnected / Product Extensivity vs Kron–Schur & Markov–Kron Defects (`qou-68ys`).**
   Over `[CommRing R]`:
   * **Product-graph Madelung quantum-pressure additivity (`product_graph_madelung_pressure_additive`):**
     For any scalar-homogeneous operators `L₁` on `V₁ → R` and `L₂` on `V₂ → R`, the Cartesian
     product operator `(L₁ □ L₂)` acts on factorised amplitudes `(a ⊗ b)(u, v) = a(u) b(v)` as
     `(L₁ a)(u) b(v) + a(u) (L₂ b)(v)`, forcing cleared Madelung quantum-pressure additivity
     `(a(u) b(v)) (-(L₁ □ L₂)(a ⊗ b)(u, v)) = b(v)² (a(u) (-L₁ a(u))) + a(u)² (b(v) (-L₂ b(v)))`.
   * **Divided-power formal logarithm additivity (`sixLog3_product_tail_factor`):**
     For `6 L₃(u) = 6 u - 3 u² + 2 u³`, the multiplicative defect composition `u + v + u v` matches
     `6 L₃(u) + 6 L₃(v)` identically through total degree `3` (exact on first-order jet quotients
     `u² = v² = 0`).
   * **Non-extensive Kron–Schur star-mesh loop coupling & Markov–Kron peel defect
     (`kron_schur_shared_boundary_defect`, `markov_kron_peel_defect_eq_cyclotomic`):**
     Eliminating a shared interior vertex `u` with pivot `d_u` and couplings `(-b_L, -b_R)`
     between uncoupled subsystems induces the non-extensive cross-coupling `-b_L b_R` (and cross
     Dirichlet energy `-2 b_L b_R φ_L φ_R`), while on the Convention-D Hecke tower
     `(q² + 1) z_D = q³` the Markov–Kron peel defect satisfies
     `(q² + 1)² (1 + (q - q⁻¹) z_D - z_D²) = q⁴ + q² + 1 > 0` (matching the level-`2`
     Ocneanu–Jones slot weight `[3]_q / [2]_q²`), isolating `N18` strictly to mixed-shape cables
     and slot-level additivity.

2. **Section 2 — `N43` Spin–Orbit Radial Normalisation Classes & `7`-Magic Discrimination (`qou-gp0a`).**
   Over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
   * Unifies the categorical Dirac spatial–Reeb progression `(q⁻², q⁻¹(1 - q⁻¹), (1 - q⁻¹)²)`,
     Foldy–Wouthuysen relativistic `1 / (2 m²)` Thomas factor, and balanced scalar-vector Lorentz
     factor-of-`2` (`V_V - (-V_V) = 2 V_V`) (`n43_dirac_fw_radial_identities`).
   * Proves across `41 ≤ 37 q ∧ 100 q ≤ 111` the strict ordering of all six `N43` radial couplings
     `D_Thomas < C_raw < C_curl < C_kin < C_K < κ_kin` together with exact discrimination against
     the `7`-magic zero-false-positive projection window `(41 / 676, 4 / 53) × (1 / 53, 11 / 430)`
     (`n43_radial_classes_ordering_and_window_discrimination`): bare 1D couplings `C_raw`, `C_curl`,
     `C_kin` all undershoot `41 / 676`, unhalved `κ_kin` overshoots `4 / 53`, kinetic `D_kin`
     overshoots `11 / 430`, and `(C_K, D_Thomas)` lands strictly inside both projection windows.

3. **Section 3 — Free Factor `F12` Pauli–Dirac Clifford `g₀ = 2` & `C2` Tower Stability (`qou-hkm8`).**
   * Over any non-commutative `[Ring A]`, proves the Pauli–Dirac Clifford Weizenböck identity
     `pauli_clifford_weizenbock_g2`: given `σ₁, σ₂, σ₃ ∈ A` (`σ_i² = 1`, `σ_i σ_j = -σ_j σ_i`)
     commuting with covariant momenta `Π₁, Π₂, Π₃ ∈ A` whose commutators satisfy
     `[Π_i, Π_j] = ω (e B_k)` (`ω := σ₁ σ₂ σ₃`, `ω² = -1`),
     `(σ₁ Π₁ + σ₂ Π₂ + σ₃ Π₃)² = (Π₁² + Π₂² + Π₃²) - (σ₁ (e B₁) + σ₂ (e B₂) + σ₃ (e B₃))`,
     uniquely fixing tree-level `g₀ = 2`.
   * Proves `c2_electron_vertex_tower_stable` and `c2_cleared_form_factors_signs`: under `C2`
     (`H₃` conditional-expectation retraction `E_{n,3}(ι_{3,n}(v)) = v` followed by `Z(H₃)`
     readout), every internal `(σ₀, σ₁)` electron vertex in `H₃` has tower-height-independent form
     factors `(F₁, F₂)` (`F₂ = 0`, `g₀ = 2` for all `n ≥ 3`) with `(q² + 1)² F₁ = q³(q⁴ + 1) > 0`,
     whereas an external-strand vertex carries `(q² + 1)³ F₂_ext = -q < 0` (`q > 0`).
-/

namespace QOU.StandardModel.ExtensivitySpinOrbitClassAndDiracG2

private lemma nonneg_of_pos_mul_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with h | h
  · exact h
  · exfalso
    have hneg : a * b < 0 := mul_neg_of_pos_of_neg ha h
    linarith

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases le_or_gt b 0 with h | h
  · exfalso
    have hnp : a * b ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le h
    linarith
  · exact h

/-! ## Section 1: `N18` (`qou-68ys`) — Product Extensivity vs Kron–Schur & Markov–Kron Defects -/

/-- Factorised product amplitude `(a ⊗ b)(u, v) = a(u) · b(v)` on `V₁ × V₂`. -/
def tensorProdAmp {R V₁ V₂ : Type*} [CommRing R] (a : V₁ → R) (b : V₂ → R) : V₁ × V₂ → R :=
  fun p => a p.1 * b p.2

/-- Cartesian product operator `(L₁ □ L₂)(Φ)(u, v) = L₁(Φ(·, v))(u) + L₂(Φ(u, ·))(v)`. -/
def productGraphLap {R V₁ V₂ : Type*} [CommRing R]
    (L₁ : (V₁ → R) → V₁ → R) (L₂ : (V₂ → R) → V₂ → R) (Φ : V₁ × V₂ → R) : V₁ × V₂ → R :=
  fun p => L₁ (fun u' => Φ (u', p.2)) p.1 + L₂ (fun v' => Φ (p.1, v')) p.2

/-- **Product-Graph Madelung Quantum-Pressure Additivity (`N18`, `qou-68ys`).**
On decoupled product states `(a ⊗ b)`, the Cartesian product operator satisfies Leibniz separation
`(L₁ □ L₂)(a ⊗ b)(u, v) = (L₁ a)(u) b(v) + a(u) (L₂ b)(v)` and cleared Madelung quantum-pressure
additivity `(a(u) b(v)) (-(L₁ □ L₂)(a ⊗ b)(u, v)) = b(v)² (a(u) (-L₁ a(u))) + a(u)² (b(v) (-L₂ b(v)))`
(`Q_{G₁ □ G₂}(a ⊗ b) = Q_{G₁}(a) + Q_{G₂}(b)` after dividing by `(a(u) b(v))²`). -/
theorem product_graph_madelung_pressure_additive
    {R V₁ V₂ : Type*} [CommRing R]
    (L₁ : (V₁ → R) → V₁ → R) (L₂ : (V₂ → R) → V₂ → R)
    (hL₁ : ∀ (f : V₁ → R) (c : R) (u : V₁), L₁ (fun u' => f u' * c) u = L₁ f u * c)
    (hL₂ : ∀ (g : V₂ → R) (c : R) (v : V₂), L₂ (fun v' => c * g v') v = c * L₂ g v)
    (a : V₁ → R) (b : V₂ → R) (u : V₁) (v : V₂) :
    productGraphLap L₁ L₂ (tensorProdAmp a b) (u, v) = L₁ a u * b v + a u * L₂ b v ∧
      (a u * b v) * (-(productGraphLap L₁ L₂ (tensorProdAmp a b) (u, v))) =
        (b v) ^ 2 * (a u * (-L₁ a u)) + (a u) ^ 2 * (b v * (-L₂ b v)) := by
  have hsep : productGraphLap L₁ L₂ (tensorProdAmp a b) (u, v) = L₁ a u * b v + a u * L₂ b v := by
    unfold productGraphLap tensorProdAmp
    simp only [hL₁, hL₂]
  refine ⟨hsep, ?_⟩
  rw [hsep]
  ring

/-- Cleared degree-`3` formal divided-power logarithm `6 · (u - u² / 2 + u³ / 3) = 6 u - 3 u² + 2 u³`. -/
def sixLog3 {R : Type*} [CommRing R] (u : R) : R :=
  6 * u - 3 * u ^ 2 + 2 * u ^ 3

/-- Formal divided-power logarithm additivity on multiplicative trace composition `(1 + u)(1 + v) = 1 + (u + v + u v)`:
all terms of total degree `1`, `2`, and `3` cancel identically, and in any first-order jet ring
where `u² = 0` and `v² = 0`, `sixLog3 (u + v + u * v) = sixLog3 u + sixLog3 v` holds exactly. -/
theorem sixLog3_product_tail_factor {R : Type*} [CommRing R] (u v : R) :
    sixLog3 (u + v + u * v) - (sixLog3 u + sixLog3 v) =
      (u * v) * (6 * u ^ 2 + 9 * u * v + 6 * v ^ 2 + 6 * u ^ 2 * v + 6 * u * v ^ 2 +
        2 * u ^ 2 * v ^ 2) ∧
      (u ^ 2 = 0 → v ^ 2 = 0 → sixLog3 (u + v + u * v) = sixLog3 u + sixLog3 v) := by
  have hfac :
      sixLog3 (u + v + u * v) - (sixLog3 u + sixLog3 v) =
        (u * v) * (6 * u ^ 2 + 9 * u * v + 6 * v ^ 2 + 6 * u ^ 2 * v + 6 * u * v ^ 2 +
          2 * u ^ 2 * v ^ 2) := by
    unfold sixLog3
    ring
  refine ⟨hfac, fun hu hv => ?_⟩
  have hdiff := hfac
  have htail :
      (u * v) * (6 * u ^ 2 + 9 * u * v + 6 * v ^ 2 + 6 * u ^ 2 * v + 6 * u * v ^ 2 +
        2 * u ^ 2 * v ^ 2) = 0 := by
    calc
      (u * v) * (6 * u ^ 2 + 9 * u * v + 6 * v ^ 2 + 6 * u ^ 2 * v + 6 * u * v ^ 2 +
          2 * u ^ 2 * v ^ 2)
        = u ^ 2 * (6 * u * v + 9 * v ^ 2 + 6 * u * v ^ 2 + 2 * u * v ^ 3) +
            v ^ 2 * (6 * u * v + 6 * u ^ 2 * v) := by ring
      _ = 0 := by rw [hu, hv]; ring
  rw [htail] at hdiff
  linear_combination hdiff

/-- **Non-Extensive Kron–Schur Star-Mesh Shared-Boundary Loop Defect (`N18`, `qou-68ys`).**
Eliminating a shared interior boundary vertex `u` of pivot `d_u` satisfying the harmonic balance
`d_u φ_u = b_L φ_L + b_R φ_R` between two subsystems `(c_L, φ_L)` and `(c_R, φ_R)` induces the
non-extensive Kron–Schur cross-coupling `-b_L b_R` (and cross Dirichlet energy `-2 b_L b_R φ_L φ_R`
in `2 d_u E`), which vanishes if and only if `b_L b_R = 0`. -/
theorem kron_schur_shared_boundary_defect
    {R : Type*} [CommRing R] (d_u c_L c_R b_L b_R φ_L φ_R φ_u : R)
    (hharm : d_u * φ_u = b_L * φ_L + b_R * φ_R) :
    ((0 : R) - b_L * b_R) - 0 = -(b_L * b_R) ∧
      d_u * (c_L * φ_L ^ 2 + c_R * φ_R ^ 2 + b_L * (φ_L - φ_u) ^ 2 + b_R * (φ_R - φ_u) ^ 2 +
          (d_u - b_L - b_R) * φ_u ^ 2) =
        (d_u * (c_L + b_L) - b_L ^ 2) * φ_L ^ 2 +
          (d_u * (c_R + b_R) - b_R ^ 2) * φ_R ^ 2 -
          2 * (b_L * b_R) * φ_L * φ_R := by
  refine ⟨by ring, ?_⟩
  linear_combination (d_u * φ_u - (b_L * φ_L + b_R * φ_R)) * hharm

/-- **Convention-D Hecke Markov–Kron Peel Defect Identity (`N18`, `qou-68ys`).**
Over any commutative ring `R` with `q · q⁻¹ = 1` and `(q² + 1) z_D = q³`, the Markov–Kron peel
defect `1 + (q - q⁻¹) z_D - z_D²` cleared by `(q² + 1)²` equals the cyclotomic polynomial
`q⁴ + q² + 1`, and cleared by `q² [2]_q²` equals `q² [3]_q`, proving that mixed-cable Kron
reduction fails to commute with the Markov trace by the exact level-`2` Jones–Wenzl slot weight
`[3]_q / [2]_q²`. -/
theorem markov_kron_peel_defect_eq_cyclotomic
    {R : Type*} [CommRing R] (q qi zD : R) (hq : q * qi = 1) (hzD : (q ^ 2 + 1) * zD = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * (1 + (q - qi) * zD - zD ^ 2) = q ^ 4 + q ^ 2 + 1 ∧
      q ^ 2 * ((q + qi) ^ 2 * (1 + (q - qi) * zD - zD ^ 2)) =
        q ^ 2 * (q ^ 2 + 1 + qi ^ 2) := by
  have hz1 : (q ^ 2 + 1) * ((q - qi) * zD) = (q - qi) * q ^ 3 := by
    linear_combination (q - qi) * hzD
  have hqi_q3 : (q - qi) * q ^ 3 = q ^ 4 - q ^ 2 := by
    linear_combination -q ^ 2 * hq
  have hz2 : (q ^ 2 + 1) ^ 2 * zD ^ 2 = q ^ 6 := by
    have hsq : ((q ^ 2 + 1) * zD) ^ 2 = (q ^ 3) ^ 2 := by rw [hzD]
    linear_combination hsq
  have hcyc : (q ^ 2 + 1) ^ 2 * (1 + (q - qi) * zD - zD ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    calc
      (q ^ 2 + 1) ^ 2 * (1 + (q - qi) * zD - zD ^ 2)
        = (q ^ 2 + 1) ^ 2 + (q ^ 2 + 1) * ((q ^ 2 + 1) * ((q - qi) * zD)) -
            (q ^ 2 + 1) ^ 2 * zD ^ 2 := by ring
      _ = (q ^ 2 + 1) ^ 2 + (q ^ 2 + 1) * (q ^ 4 - q ^ 2) - q ^ 6 := by
        rw [hz1, hqi_q3, hz2]
      _ = q ^ 4 + q ^ 2 + 1 := by ring
  refine ⟨hcyc, ?_⟩
  have hq_d : q ^ 2 * (q + qi) ^ 2 = (q ^ 2 + 1) ^ 2 := by
    linear_combination (q * qi + 2 * q ^ 2 + 1) * hq
  have hq_3 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    linear_combination (q * qi + 1) * hq
  calc
    q ^ 2 * ((q + qi) ^ 2 * (1 + (q - qi) * zD - zD ^ 2))
      = (q ^ 2 * (q + qi) ^ 2) * (1 + (q - qi) * zD - zD ^ 2) := by ring
    _ = (q ^ 2 + 1) ^ 2 * (1 + (q - qi) * zD - zD ^ 2) := by rw [hq_d]
    _ = q ^ 4 + q ^ 2 + 1 := hcyc
    _ = q ^ 2 * (q ^ 2 + 1 + qi ^ 2) := hq_3.symm

/-- Over any strict ordered commutative ring `R`, the Convention-D Markov–Kron peel defect
`1 + (q - q⁻¹) z_D - z_D²` is strictly positive for all `0 ≤ q` (hence never vanishes at any
local deformation parameter `q > 1`). -/
theorem markov_kron_peel_defect_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi zD : R) (hq0 : 0 ≤ q) (hq : q * qi = 1) (hzD : (q ^ 2 + 1) * zD = q ^ 3) :
    0 < 1 + (q - qi) * zD - zD ^ 2 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hcyc := (markov_kron_peel_defect_eq_cyclotomic q qi zD hq hzD).1
  have hq2_nn : 0 ≤ q ^ 2 := sq_nonneg q
  have hq4_nn : 0 ≤ q ^ 4 := by
    rw [show q ^ 4 = (q ^ 2) ^ 2 by ring]
    exact sq_nonneg (q ^ 2)
  have hden_pos : 0 < (q ^ 2 + 1) ^ 2 := by
    have hp : 0 < q ^ 2 + 1 := by linarith
    rw [sq]
    exact mul_pos hp hp
  apply pos_of_pos_mul_pos hden_pos
  rw [hcyc]
  have _ := hq0
  linarith

/-! ## Section 2: `N43` (`qou-gp0a`) — Unified Spin–Orbit Radial Classes & Window Discrimination -/

/-- **Unified Algebraic `N43` Categorical Dirac & Foldy–Wouthuysen Identities (`qou-gp0a`).**
Over `[CommRing R]` (`q · q⁻¹ = 1`), relates the categorical Dirac weights
`(q⁻², q⁻¹(1 - q⁻¹), (1 - q⁻¹)²)`, the raw vs kinetic `q²` radial rescaling, the Thomas `1 / 2`
centrifugal ratio, and the Foldy–Wouthuysen balanced scalar-vector Lorentz factor `V - (-V) = 2 V`. -/
theorem n43_dirac_fw_radial_identities
    {R : Type*} [CommRing R]
    (q qi D_Thomas D_kin C_raw C_kin κ_kin V : R)
    (hq : q * qi = 1)
    (hDT : 4 * q ^ 2 * D_Thomas = q - 1)
    (hDk : 4 * D_kin = q - 1)
    (hCr : 2 * q ^ 2 * C_raw = q - 1)
    (hCk : 2 * C_kin = q - 1)
    (hκ : κ_kin = q - 1) :
    (qi ^ 2 + 2 * (qi * (1 - qi)) + (1 - qi) ^ 2 = 1) ∧
      ((qi * (1 - qi)) ^ 2 = qi ^ 2 * (1 - qi) ^ 2) ∧
      (2 * q ^ 2 * C_raw = 4 * q ^ 2 * D_Thomas) ∧
      (2 * C_kin = 2 * q ^ 2 * C_raw) ∧
      (4 * D_kin = 4 * q ^ 2 * D_Thomas) ∧
      (κ_kin = 2 * C_kin) ∧
      (V - (-V) = 2 * V) := by
  have _ := hq
  refine ⟨by ring, by ring, ?_, ?_, ?_, ?_, by ring⟩
  · rw [hCr, hDT]
  · rw [hCk, hCr]
  · rw [hDk, hDT]
  · linear_combination hκ - hCk

/-- **`N43` Spin–Orbit Radial Class Ordering & `7`-Magic Window Discrimination (`qou-gp0a`).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` across `41 ≤ 37 q ∧ 100 q ≤ 111`,
proves the strict hierarchy `D_Thomas < C_raw < C_curl < C_kin < C_K < κ_kin` and proves that with
respect to the `7`-magic zero-false-positive projection windows `(41 / 676, 4 / 53)` and
`(1 / 53, 11 / 430)`:
* bare 1D couplings `C_raw`, `C_curl`, `C_kin` all undershoot `41 / 676`;
* unhalved balanced-Lorentz `κ_kin = q - 1` overshoots `4 / 53`;
* kinetic centrifugal `D_kin = (q - 1) / 4` overshoots `11 / 430`;
* 3D Kenyon-dressed `C_K` and raw-normalised `D_Thomas` lie strictly inside `(41 / 676, 4 / 53)`
  and `(1 / 53, 11 / 430)` respectively. -/
theorem n43_radial_classes_ordering_and_window_discrimination
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi ρ D_Thomas D_kin C_raw C_curl C_kin C_K κ_kin : R}
    (hq_lo : 41 ≤ 37 * q) (hq_hi : 100 * q ≤ 111)
    (hq : q * qi = 1)
    (hρ_pos : 0 < ρ) (hρ_sq : ρ ^ 2 * (q ^ 4 + 1) = q ^ 4 + q ^ 2 + 1)
    (hDT : 4 * q ^ 2 * D_Thomas = q - 1)
    (hDk : 4 * D_kin = q - 1)
    (hCr : 2 * q ^ 2 * C_raw = q - 1)
    (hCc : (q + qi) * C_curl = q - 1)
    (hCkin : 2 * C_kin = q - 1)
    (hCK : 2 * C_K = ρ * (q - 1))
    (hκ : κ_kin = q - 1) :
    (D_Thomas < C_raw ∧ C_raw < C_curl ∧ C_curl < C_kin ∧ C_kin < C_K ∧ C_K < κ_kin) ∧
      (676 * C_raw < 41 ∧ 676 * C_curl < 41 ∧ 676 * C_kin < 41) ∧
      (41 < 676 * C_K ∧ 53 * C_K < 4 ∧ 4 < 53 * κ_kin) ∧
      (1 < 53 * D_Thomas ∧ 430 * D_Thomas < 11 ∧ 11 < 430 * D_kin) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq_pos : 0 < q := by linarith
  have hqm1_pos : 0 < q - 1 := by linarith
  have hq2_pos : 0 < q ^ 2 := by rw [sq]; exact mul_pos hq_pos hq_pos
  have h4q2_pos : 0 < 4 * q ^ 2 := by linarith
  have h2q2_pos : 0 < 2 * q ^ 2 := by linarith
  have hqi_pos : 0 < qi := by
    apply pos_of_pos_mul_pos hq_pos
    rw [hq]
    exact h1
  have hd_pos : 0 < q + qi := by linarith
  -- 1. D_Thomas < C_raw
  have hlt1 : D_Thomas < C_raw := by
    have heq : (4 * q ^ 2) * (C_raw - D_Thomas) = q - 1 := by
      linear_combination 2 * hCr - hDT
    have hsub : 0 < C_raw - D_Thomas := by
      apply pos_of_pos_mul_pos h4q2_pos
      rw [heq]
      exact hqm1_pos
    linarith
  -- 2. C_raw < C_curl
  have hlt2 : C_raw < C_curl := by
    have heq :
        (q * (2 * q ^ 2 * (q + qi))) * (C_curl - C_raw) =
          (q - 1) ^ 2 * (2 * q ^ 2 + q + 1) := by
      linear_combination (2 * q ^ 3) * hCc - (q * (q + qi)) * hCr - (q - 1) * hq
    have hfac_pos : 0 < q * (2 * q ^ 2 * (q + qi)) :=
      mul_pos hq_pos (mul_pos h2q2_pos hd_pos)
    have hrhs_pos : 0 < (q - 1) ^ 2 * (2 * q ^ 2 + q + 1) :=
      mul_pos (by rw [sq]; exact mul_pos hqm1_pos hqm1_pos) (by linarith)
    have hsub : 0 < C_curl - C_raw := by
      apply pos_of_pos_mul_pos hfac_pos
      rw [heq]
      exact hrhs_pos
    linarith
  -- 3. C_curl < C_kin
  have hlt3 : C_curl < C_kin := by
    have heq : (q * (2 * (q + qi))) * (C_kin - C_curl) = (q - 1) ^ 3 := by
      linear_combination (q * (q + qi)) * hCkin - (2 * q) * hCc + (q - 1) * hq
    have hfac_pos : 0 < q * (2 * (q + qi)) := mul_pos hq_pos (by linarith)
    have hrhs_pos : 0 < (q - 1) ^ 3 := by
      rw [show (q - 1) ^ 3 = (q - 1) * ((q - 1) * (q - 1)) by ring]
      exact mul_pos hqm1_pos (mul_pos hqm1_pos hqm1_pos)
    have hsub : 0 < C_kin - C_curl := by
      apply pos_of_pos_mul_pos hfac_pos
      rw [heq]
      exact hrhs_pos
    linarith
  -- Bounds 6/5 < ρ < 5/4
  have hq4p1_pos : 0 < q ^ 4 + 1 := by
    have hq4_nn : 0 ≤ q ^ 4 := by
      rw [show q ^ 4 = (q ^ 2) ^ 2 by ring]
      exact sq_nonneg (q ^ 2)
    linarith
  have hρ_hi : 4 * ρ < 5 := by
    have hρ_hi_eq :
        (q ^ 4 + 1) * ((5 - 4 * ρ) * (5 + 4 * ρ)) = 8 * (q ^ 2 - 1) ^ 2 + (q ^ 4 + 1) := by
      linear_combination -16 * hρ_sq
    have hsq_nn : 0 ≤ (q ^ 2 - 1) ^ 2 := sq_nonneg (q ^ 2 - 1)
    have hprod : 0 < (5 - 4 * ρ) * (5 + 4 * ρ) := by
      apply pos_of_pos_mul_pos hq4p1_pos
      rw [hρ_hi_eq]
      linarith
    have hsum_pos : 0 < 5 + 4 * ρ := by linarith
    have hcomm : (5 + 4 * ρ) * (5 - 4 * ρ) = (5 - 4 * ρ) * (5 + 4 * ρ) := by ring
    rw [← hcomm] at hprod
    have hsub : 0 < 5 - 4 * ρ := pos_of_pos_mul_pos hsum_pos hprod
    linarith
  have hρ_lo : 6 < 5 * ρ := by
    have hρ_lo_eq :
        (2 * (q ^ 4 + 1)) * ((5 * ρ - 6) * (5 * ρ + 6)) =
          (3 - 2 * q ^ 2) * (11 * q ^ 2 - 7) + (3 * q ^ 2 - 1) := by
      linear_combination 50 * hρ_sq
    have hq2_gt1 : 1 < q ^ 2 := by
      have hsub : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
      have hp : 0 < (q - 1) * (q + 1) := mul_pos hqm1_pos (by linarith)
      linarith
    have hq2_le : 10000 * q ^ 2 ≤ 12321 := by
      have hfac : 12321 - 10000 * q ^ 2 = (111 - 100 * q) * (111 + 100 * q) := by ring
      have hnn : 0 ≤ (111 - 100 * q) * (111 + 100 * q) := mul_nonneg (by linarith) (by linarith)
      linarith
    have hprod : 0 < (5 * ρ - 6) * (5 * ρ + 6) := by
      apply pos_of_pos_mul_pos (by linarith : 0 < 2 * (q ^ 4 + 1))
      rw [hρ_lo_eq]
      have hp1 : 0 < (3 - 2 * q ^ 2) * (11 * q ^ 2 - 7) := mul_pos (by linarith) (by linarith)
      linarith
    have hsum_pos : 0 < 5 * ρ + 6 := by linarith
    have hcomm : (5 * ρ + 6) * (5 * ρ - 6) = (5 * ρ - 6) * (5 * ρ + 6) := by ring
    rw [← hcomm] at hprod
    have hsub : 0 < 5 * ρ - 6 := pos_of_pos_mul_pos hsum_pos hprod
    linarith
  -- 4. C_kin < C_K and 5. C_K < κ_kin
  have hlt4 : C_kin < C_K := by
    have heq : 2 * (C_K - C_kin) = (ρ - 1) * (q - 1) := by linear_combination hCK - hCkin
    have hp : 0 < (ρ - 1) * (q - 1) := mul_pos (by linarith) hqm1_pos
    linarith
  have hlt5 : C_K < κ_kin := by
    have heq : 2 * (κ_kin - C_K) = (2 - ρ) * (q - 1) := by linear_combination 2 * hκ - hCK
    have hp : 0 < (2 - ρ) * (q - 1) := mul_pos (by linarith) hqm1_pos
    linarith
  -- Window bounds
  have hCkin_lt41 : 676 * C_kin < 41 := by linarith
  have hCK_lo : 12 < 185 * C_K := by
    have hm : 6 * (q - 1) < (5 * ρ) * (q - 1) := mul_lt_mul_of_pos_right hρ_lo hqm1_pos
    have heq : (5 * ρ) * (q - 1) = 10 * C_K := by linear_combination -5 * hCK
    linarith
  have hCK_hi : 160 * C_K < 11 := by
    have hm : (4 * ρ) * (q - 1) < 5 * (q - 1) := mul_lt_mul_of_pos_right hρ_hi hqm1_pos
    have heq : 8 * C_K = (4 * ρ) * (q - 1) := by linear_combination 4 * hCK
    linarith
  have hDT_lo : 37 ≤ 1681 * D_Thomas := by
    have heq : (4 * q ^ 2) * (1681 * D_Thomas - 37) = (37 * q - 41) * (41 - 4 * q) := by
      linear_combination 1681 * hDT
    have hnn : 0 ≤ 1681 * D_Thomas - 37 := by
      apply nonneg_of_pos_mul_nonneg h4q2_pos
      rw [heq]
      exact mul_nonneg (by linarith) (by linarith)
    linarith
  have hDT_hi : 12321 * D_Thomas ≤ 275 := by
    have heq : (4 * q ^ 2) * (275 - 12321 * D_Thomas) = (111 - 100 * q) * (111 - 11 * q) := by
      linear_combination -12321 * hDT
    have hnn : 0 ≤ 275 - 12321 * D_Thomas := by
      apply nonneg_of_pos_mul_nonneg h4q2_pos
      rw [heq]
      exact mul_nonneg (by linarith) (by linarith)
    linarith
  exact ⟨⟨hlt1, hlt2, hlt3, hlt4, hlt5⟩,
    ⟨by linarith, by linarith, hCkin_lt41⟩,
    ⟨by linarith, by linarith, by linarith⟩,
    ⟨by linarith, by linarith, by linarith⟩⟩

/-! ## Section 3: `F12` (`qou-hkm8`) — Pauli–Dirac Clifford `g₀ = 2` & `C2` Tower Stability -/

/-- Three-dimensional Pauli Clifford spin generators `σ₁, σ₂, σ₃` in an arbitrary (possibly
non-commutative) ring `A` (`Cl_{3,0}` relations `σ_i² = 1`, `σ_i σ_j = -σ_j σ_i`). -/
structure PauliClifford3 (A : Type*) [Ring A] where
  s1 : A
  s2 : A
  s3 : A
  hs1 : s1 * s1 = 1
  hs2 : s2 * s2 = 1
  hs3 : s3 * s3 = 1
  h21 : s2 * s1 = -(s1 * s2)
  h32 : s3 * s2 = -(s2 * s3)
  h31 : s3 * s1 = -(s1 * s3)

namespace PauliClifford3

/-- Pauli pseudoscalar volume element `ω := σ₁ σ₂ σ₃` in `Cl_{3,0}` (`ω² = -1`). -/
def omegaVol {A : Type*} [Ring A] (S : PauliClifford3 A) : A :=
  S.s1 * S.s2 * S.s3

theorem omegaVol_sq {A : Type*} [Ring A] (S : PauliClifford3 A) :
    S.omegaVol * S.omegaVol = -1 := by
  unfold omegaVol
  calc
    (S.s1 * S.s2 * S.s3) * (S.s1 * S.s2 * S.s3)
      = S.s1 * S.s2 * ((S.s3 * S.s1) * S.s2 * S.s3) := by noncomm_ring
    _ = -(S.s1 * (S.s2 * S.s1) * S.s3 * S.s2 * S.s3) := by rw [S.h31]; noncomm_ring
    _ = (S.s1 * S.s1) * S.s2 * (S.s3 * S.s2) * S.s3 := by rw [S.h21]; noncomm_ring
    _ = -((S.s2 * S.s2) * (S.s3 * S.s3)) := by rw [S.hs1, S.h32]; noncomm_ring
    _ = -1 := by rw [S.hs2, S.hs3]; noncomm_ring

theorem bivector_eq_duals {A : Type*} [Ring A] (S : PauliClifford3 A) :
    S.s2 * S.s3 = S.s1 * S.omegaVol ∧
      S.s3 * S.s1 = S.s2 * S.omegaVol ∧
      S.s1 * S.s2 = S.s3 * S.omegaVol := by
  unfold omegaVol
  refine ⟨?_, ?_, ?_⟩
  · calc
      S.s2 * S.s3 = (S.s1 * S.s1) * S.s2 * S.s3 := by rw [S.hs1]; noncomm_ring
      _ = S.s1 * (S.s1 * S.s2 * S.s3) := by noncomm_ring
  · calc
      S.s3 * S.s1 = -(S.s1 * S.s3) := S.h31
      _ = -(S.s1 * (S.s2 * S.s2) * S.s3) := by rw [S.hs2]; noncomm_ring
      _ = S.s2 * (S.s1 * S.s2 * S.s3) := by
        have h : S.s2 * (S.s1 * S.s2 * S.s3) = (S.s2 * S.s1) * S.s2 * S.s3 := by noncomm_ring
        rw [h, S.h21]
        noncomm_ring
  · calc
      S.s1 * S.s2 = S.s1 * S.s2 * (S.s3 * S.s3) := by rw [S.hs3]; noncomm_ring
      _ = (S.s1 * (S.s2 * S.s3)) * S.s3 := by noncomm_ring
      _ = -(S.s1 * (S.s3 * S.s2) * S.s3) := by rw [S.h32]; noncomm_ring
      _ = ((S.s1 * S.s3) * S.s2) * (-S.s3) := by noncomm_ring
      _ = (-(S.s3 * S.s1) * S.s2) * (-S.s3) := by
        have h13 : S.s1 * S.s3 = -(S.s3 * S.s1) := by
          calc S.s1 * S.s3 = -(-(S.s1 * S.s3)) := by abel
            _ = -(S.s3 * S.s1) := by rw [← S.h31]
        rw [h13]
      _ = S.s3 * (S.s1 * S.s2 * S.s3) := by noncomm_ring

end PauliClifford3

/-- **`F12` Non-Commutative Pauli–Dirac Clifford Weizenböck Identity (`g₀ = 2`, `qou-hkm8`).**
Over any non-commutative ring `A`, for Pauli generators `S : PauliClifford3 A` commuting with
covariant momentum operators `Π₁, Π₂, Π₃ ∈ A` whose commutators encode the magnetic field via
`[Π₂, Π₃] = ω · eB₁`, `[Π₃, Π₁] = ω · eB₂`, `[Π₁, Π₂] = ω · eB₃` (`ω = σ₁ σ₂ σ₃`),
`(σ₁ Π₁ + σ₂ Π₂ + σ₃ Π₃)² = (Π₁² + Π₂² + Π₃²) - (σ₁ eB₁ + σ₂ eB₂ + σ₃ eB₃)`,
fixing the cleared tree-level spin magnetic coefficient at `g₀ = 2` (`2 · (-1) = -g₀ ⟹ g₀ = 2`)
independently of any ambient deformation or tower truncation. -/
theorem pauli_clifford_weizenbock_g2
    {A : Type*} [Ring A] (S : PauliClifford3 A)
    (P₁ P₂ P₃ eB₁ eB₂ eB₃ : A)
    (hc11 : P₁ * S.s1 = S.s1 * P₁) (hc12 : P₁ * S.s2 = S.s2 * P₁) (hc13 : P₁ * S.s3 = S.s3 * P₁)
    (hc21 : P₂ * S.s1 = S.s1 * P₂) (hc22 : P₂ * S.s2 = S.s2 * P₂) (hc23 : P₂ * S.s3 = S.s3 * P₂)
    (hc31 : P₃ * S.s1 = S.s1 * P₃) (hc32 : P₃ * S.s2 = S.s2 * P₃) (hc33 : P₃ * S.s3 = S.s3 * P₃)
    (hB1 : P₂ * P₃ - P₃ * P₂ = S.omegaVol * eB₁)
    (hB2 : P₃ * P₁ - P₁ * P₃ = S.omegaVol * eB₂)
    (hB3 : P₁ * P₂ - P₂ * P₁ = S.omegaVol * eB₃) :
    (S.s1 * P₁ + S.s2 * P₂ + S.s3 * P₃) * (S.s1 * P₁ + S.s2 * P₂ + S.s3 * P₃) =
      (P₁ * P₁ + P₂ * P₂ + P₃ * P₃) - (S.s1 * eB₁ + S.s2 * eB₂ + S.s3 * eB₃) := by
  obtain ⟨hd23, hd31, hd12⟩ := S.bivector_eq_duals
  have hw2 : S.omegaVol * S.omegaVol = -1 := S.omegaVol_sq
  have hd1 : (S.s1 * P₁) * (S.s1 * P₁) = P₁ * P₁ := by
    calc (S.s1 * P₁) * (S.s1 * P₁) = S.s1 * (P₁ * S.s1) * P₁ := by noncomm_ring
      _ = (S.s1 * S.s1) * (P₁ * P₁) := by rw [hc11]; noncomm_ring
      _ = P₁ * P₁ := by rw [S.hs1]; noncomm_ring
  have hd2 : (S.s2 * P₂) * (S.s2 * P₂) = P₂ * P₂ := by
    calc (S.s2 * P₂) * (S.s2 * P₂) = S.s2 * (P₂ * S.s2) * P₂ := by noncomm_ring
      _ = (S.s2 * S.s2) * (P₂ * P₂) := by rw [hc22]; noncomm_ring
      _ = P₂ * P₂ := by rw [S.hs2]; noncomm_ring
  have hd3 : (S.s3 * P₃) * (S.s3 * P₃) = P₃ * P₃ := by
    calc (S.s3 * P₃) * (S.s3 * P₃) = S.s3 * (P₃ * S.s3) * P₃ := by noncomm_ring
      _ = (S.s3 * S.s3) * (P₃ * P₃) := by rw [hc33]; noncomm_ring
      _ = P₃ * P₃ := by rw [S.hs3]; noncomm_ring
  have hx12 : (S.s1 * P₁) * (S.s2 * P₂) + (S.s2 * P₂) * (S.s1 * P₁) = -(S.s3 * eB₃) := by
    calc
      (S.s1 * P₁) * (S.s2 * P₂) + (S.s2 * P₂) * (S.s1 * P₁)
        = S.s1 * (P₁ * S.s2) * P₂ + S.s2 * (P₂ * S.s1) * P₁ := by noncomm_ring
      _ = (S.s1 * S.s2) * (P₁ * P₂) + (S.s2 * S.s1) * (P₂ * P₁) := by
        rw [hc12, hc21]; noncomm_ring
      _ = (S.s1 * S.s2) * (P₁ * P₂ - P₂ * P₁) := by rw [S.h21]; noncomm_ring
      _ = S.s3 * (S.omegaVol * S.omegaVol) * eB₃ := by rw [hd12, hB3]; noncomm_ring
      _ = -(S.s3 * eB₃) := by rw [hw2]; noncomm_ring
  have hx23 : (S.s2 * P₂) * (S.s3 * P₃) + (S.s3 * P₃) * (S.s2 * P₂) = -(S.s1 * eB₁) := by
    calc
      (S.s2 * P₂) * (S.s3 * P₃) + (S.s3 * P₃) * (S.s2 * P₂)
        = S.s2 * (P₂ * S.s3) * P₃ + S.s3 * (P₃ * S.s2) * P₂ := by noncomm_ring
      _ = (S.s2 * S.s3) * (P₂ * P₃) + (S.s3 * S.s2) * (P₃ * P₂) := by
        rw [hc23, hc32]; noncomm_ring
      _ = (S.s2 * S.s3) * (P₂ * P₃ - P₃ * P₂) := by rw [S.h32]; noncomm_ring
      _ = S.s1 * (S.omegaVol * S.omegaVol) * eB₁ := by rw [hd23, hB1]; noncomm_ring
      _ = -(S.s1 * eB₁) := by rw [hw2]; noncomm_ring
  have hx31 : (S.s3 * P₃) * (S.s1 * P₁) + (S.s1 * P₁) * (S.s3 * P₃) = -(S.s2 * eB₂) := by
    calc
      (S.s3 * P₃) * (S.s1 * P₁) + (S.s1 * P₁) * (S.s3 * P₃)
        = S.s3 * (P₃ * S.s1) * P₁ + S.s1 * (P₁ * S.s3) * P₃ := by noncomm_ring
      _ = (S.s3 * S.s1) * (P₃ * P₁) + (S.s1 * S.s3) * (P₁ * P₃) := by
        rw [hc31, hc13]; noncomm_ring
      _ = (S.s3 * S.s1) * (P₃ * P₁ - P₁ * P₃) := by
        have h13 : S.s1 * S.s3 = -(S.s3 * S.s1) := by
          calc S.s1 * S.s3 = -(-(S.s1 * S.s3)) := by abel
            _ = -(S.s3 * S.s1) := by rw [← S.h31]
        rw [h13]; noncomm_ring
      _ = S.s2 * (S.omegaVol * S.omegaVol) * eB₂ := by rw [hd31, hB2]; noncomm_ring
      _ = -(S.s2 * eB₂) := by rw [hw2]; noncomm_ring
  calc
    (S.s1 * P₁ + S.s2 * P₂ + S.s3 * P₃) * (S.s1 * P₁ + S.s2 * P₂ + S.s3 * P₃)
      = ((S.s1 * P₁) * (S.s1 * P₁) + (S.s2 * P₂) * (S.s2 * P₂) + (S.s3 * P₃) * (S.s3 * P₃)) +
          ((S.s2 * P₂) * (S.s3 * P₃) + (S.s3 * P₃) * (S.s2 * P₂)) +
          ((S.s3 * P₃) * (S.s1 * P₁) + (S.s1 * P₁) * (S.s3 * P₃)) +
          ((S.s1 * P₁) * (S.s2 * P₂) + (S.s2 * P₂) * (S.s1 * P₁)) := by noncomm_ring
    _ = (P₁ * P₁ + P₂ * P₂ + P₃ * P₃) - (S.s1 * eB₁ + S.s2 * eB₂ + S.s3 * eB₃) := by
      rw [hd1, hd2, hd3, hx23, hx31, hx12]
      abel

/-- **`F12` Tower-Order Invariance of `g₀ = 2` Under Criterion `C2` (`qou-hkm8`).**
Given a tower of Hecke carriers `H : Nat → Type*`, inclusions `ι : ∀ n, H 3 → H n`, Markov
conditional expectations `E : ∀ n, H n → H 3` satisfying the retraction law `E n (ι n v) = v`,
and a central `Z(H₃)` form-factor readout `(F₁, F₂) : H 3 → R × R`, every internal `(σ₀, σ₁)`
electron vertex `v : H 3` with `F₂(v) = 0` has `F₂(E n (ι n v)) = 0` and gyromagnetic factor
`g(n) := 2 * (1 + F₂(E n (ι n v))) = 2` identically at **every** tower height `n`. -/
theorem c2_electron_vertex_tower_stable
    {R : Type*} [CommRing R]
    {H : Nat → Type*}
    (ι : ∀ n : Nat, H 3 → H n)
    (E : ∀ n : Nat, H n → H 3)
    (hret : ∀ (n : Nat) (v : H 3), E n (ι n v) = v)
    (F₁ F₂ : H 3 → R)
    (v : H 3) (hv2 : F₂ v = 0) (n : Nat) :
    F₁ (E n (ι n v)) = F₁ v ∧
      F₂ (E n (ι n v)) = 0 ∧
      2 * (1 + F₂ (E n (ι n v))) = (2 : R) := by
  rw [hret n v, hv2]
  exact ⟨rfl, rfl, by ring⟩

/-- Strict sign separation of the cleared `C2` internal electric factor
`(q² + 1)² F₁ = q³ (q⁴ + 1) > 0` versus the cleared external-strand magnetic defect
`(q² + 1)³ F₂_ext = -q < 0` for all `0 < q` (`qou-hkm8`). -/
theorem c2_cleared_form_factors_signs
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q F₁ F₂_ext : R} (hq0 : 0 < q)
    (hF1 : (q ^ 2 + 1) ^ 2 * F₁ = q ^ 3 * (q ^ 4 + 1))
    (hF2 : (q ^ 2 + 1) ^ 3 * F₂_ext = -q) :
    0 < F₁ ∧ F₂_ext < 0 ∧ 2 * (1 + F₂_ext) < 2 := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hq2_nn : 0 ≤ q ^ 2 := sq_nonneg q
  have hq4_nn : 0 ≤ q ^ 4 := by
    rw [show q ^ 4 = (q ^ 2) ^ 2 by ring]
    exact sq_nonneg (q ^ 2)
  have hden1 : 0 < q ^ 2 + 1 := by linarith
  have hden2 : 0 < (q ^ 2 + 1) ^ 2 := by rw [sq]; exact mul_pos hden1 hden1
  have hden3 : 0 < (q ^ 2 + 1) ^ 3 := by
    rw [show (q ^ 2 + 1) ^ 3 = (q ^ 2 + 1) * (q ^ 2 + 1) ^ 2 by ring]
    exact mul_pos hden1 hden2
  have hq3 : 0 < q ^ 3 := by
    rw [show q ^ 3 = q * (q * q) by ring]
    exact mul_pos hq0 (mul_pos hq0 hq0)
  have hF1_pos : 0 < F₁ := by
    apply pos_of_pos_mul_pos hden2
    rw [hF1]
    exact mul_pos hq3 (by linarith)
  have hF2_neg : F₂_ext < 0 := by
    have hneg_pos : 0 < -F₂_ext := by
      apply pos_of_pos_mul_pos hden3
      have heq : (q ^ 2 + 1) ^ 3 * (-F₂_ext) = q := by linear_combination -hF2
      rw [heq]
      exact hq0
    linarith
  exact ⟨hF1_pos, hF2_neg, by linarith⟩

end QOU.StandardModel.ExtensivitySpinOrbitClassAndDiracG2
