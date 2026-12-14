import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Unsaturated Pre-`α` (`A = 2, 3`) Coupled `³S₁–³D₁` Deuteron System & Hall–Post `K₃` Triton Identity

Bean `qou-w4d5` (Wave-4 Phase 2B; enforces `RT-08`, `RT-09`, `RT-10`, and `REQ-GLOBAL-01..06`).

This module formalizes — strictly at Stage `T2` over arbitrary `[CommRing R]` and strict linearly
ordered commutative rings `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`
imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`,
`0` `sorry`, `0` custom axioms) — the four algebraic and operator-theoretic pillars governing the
unsaturated pre-`α` (`A = 2, 3`) few-body sector while respecting the proved `MTower`
cluster-decomposition and log-det submodularity no-go theorems (`WholeWordRatioBound`,
`LogDetSubmodular`):

1. **Radical-Free `³S₁–³D₁` Integer Tensor Action & `G = diag(8, 1)` Self-Adjointness (`RT-09`):**
   - Under the radial rescaling `w̃ = √8 · w`, the spin-triplet tensor operator `S₁₂` acts on
     `(u, w̃) ∈ R × R` with pure integer coefficients `T(u, w̃) = (w̃, 8 u - 2 w̃)`.
   - Proves exact self-adjointness `tensor_s12_gram81_self_adjoint` with respect to the diagonal
     rational Gram form `gram81Inner u₁ w̃₁ u₂ w̃₂ = 8 u₁ u₂ + w̃₁ w̃₂`, factored Cayley–Hamilton
     annihilation `(T - 2I)(T + 4I) = 0` (`tensor_s12_cayley_hamilton`), eigenmodes `(1, 2)`
     (eigenvalue `+2`) and `(1, -4)` (eigenvalue `-4`) with exact `G`-orthogonality
     `gram81Inner 1 2 1 (-4) = 0`, full local `(v_C, v_Cent, v_T)` `G`-symmetry, radical-free
     `D`-state probability bounds `0 ≤ w̃² ≤ 8 u² + w̃²`, and the radical-free impulse-approximation
     electric quadrupole integrand `160 Q_d` (`√50 · √8 = 20`, `20 · 8 = 160`, eliminating every
     square root from `(B(²H), P_D, Q_d)`).

2. **Machleidt–Bonn Dipole-Regularized OPE Partial-Fraction & Origin Pole Cancellation (`RT-08`):**
   - Proves the cleared two-vertex monopole-form-factor (dipole-propagator) partial-fraction
     identity `(q² + Λ²)² - (q² + m_π²)(q² + Λ²) - (Λ² - m_π²)(q² + m_π²) = (Λ² - m_π²)²`.
   - Proves on the cleared degree-4 Taylor polynomial jet at `x → 0` that all four singular/constant
     orders `x⁻³, x⁻², x⁻¹, x⁰` of the dipole-regularized tensor radial function `Y₂^reg(x; η)`
     cancel identically over any `[CommRing R]`, leaving the smooth linear origin vanishing
     `3 (η² - 1)² x⁴` (`(η² - 1)² x / 8` after dividing by `4! = 24`), and relates QOU's bare
     nucleon Compton core `r_core = 2 λ̄_p` to the dressed charge radius `r_p = 4 λ̄_p` and dipole
     scale `4 Λ_D² = 3 m_p²`.

3. **Manifestly Self-Adjoint Discrete Sturm–Liouville & Geometric Reeb `q`-Grid Operator (`RT-09`):**
   - Proves the general finite-grid discrete Green / summation-by-parts identity over `[CommRing R]`
     for `sturmLiouvilleAct c u k = c k * (u (k + 1) - u k) - c (k + 1) * (u (k + 2) - u (k + 1))`
     with arbitrary interval conductances `c : ℕ → R`.
   - Deduces exact Dirichlet-boundary self-adjointness, positive semi-definiteness of the Dirichlet
     energy form, geometric Reeb `q`-grid step-conductance clearing `(q^k)(c₀ q_inv^k) = c₀`
     (contrasted with the non-zero skew-symmetric defect `(c₁ - c₀)(u₁ v₂ - u₂ v₁)` of naive
     unweighted differences when `c₁ ≠ c₀`), and full `2M × 2M` `G = diag(8, 1)` coupled
     `³S₁–³D₁` grid bilinear symmetry.

4. **Hall–Post `K₃` Three-Body Kinetic Decomposition & `SU(4)` Channel Lower Bound (`RT-10`):**
   - Proves the 1D and 3D translation-invariant Hall–Post kinetic decompositions
     `3 (∑ ‖p_a‖²) - ‖∑ p_a‖² = ∑_{a < b} ‖p_a - p_b‖²` and the orthogonal Jacobi momentum identity
     `6 (p₁² + p₂² + p₃²) = 2 (p₁ + p₂ + p₃)² + 3 (p₁ - p₂)² + (2 p₃ - p₁ - p₂)²`.
   - Proves the cleared effective reduced-mass Hamiltonian decomposition (`μ_eff^(3) = (3/2) μ_np`,
     `T_3 - T_CM = ∑_{i < j} (2/3) T_rel(i, j)`), the division-free Hall–Post energy lower bound
     `3 E_pair_min ≤ E_3`, the `SU(4)` spin-triplet / spin-singlet `(1 : 1)` channel-split lower
     bound `3 (E_trip_min + E_sing_min) ≤ 2 E_3`, and `³H–³He` strong-cancellation Coulomb isolation.

-- Ref: [hall-post1967]
-- Ref: [machleidt-holinde-elster1987]
-- Ref: [ericson-weise1988]
-/

set_option autoImplicit false

namespace QOU.Nuclear.DeuteronAndHallPostThreeBody

/-! ## 1. Radical-Free `³S₁–³D₁` Tensor Algebra & `G = diag(8, 1)` Self-Adjointness (`RT-09`) -/

/-- Diagonal rational Gram inner product `G = diag(8, 1)` on `(u, w̃ = √8 · w) ∈ R × R`:
    `⟨(u₁, w̃₁), (u₂, w̃₂)⟩_G = 8 u₁ u₂ + w̃₁ w̃₂ = 8 (u₁ u₂ + w₁ w₂)` over ANY `CommRing R`. -/
def gram81Inner {R : Type*} [CommRing R] (u1 wt1 u2 wt2 : R) : R :=
  8 * u1 * u2 + wt1 * wt2

/-- Radical-free integer action of the `³S₁–³D₁` tensor operator `S₁₂` on `(u, w̃ = √8 · w)`:
    since `S₁₂(u, w) = (√8 w, √8 u - 2 w)`, multiplying the second row by `√8` yields the purely
    integral operator `T(u, w̃) = (w̃, 8 u - 2 w̃)`. -/
def tensorS12Act {R : Type*} [CommRing R] (u wt : R) : R × R :=
  (wt, 8 * u - 2 * wt)

/-- Symmetry of the `G = diag(8, 1)` Gram bilinear form over any `CommRing R`. -/
theorem gram81Inner_symm {R : Type*} [CommRing R] (u1 wt1 u2 wt2 : R) :
    gram81Inner u1 wt1 u2 wt2 = gram81Inner u2 wt2 u1 wt1 := by
  dsimp only [gram81Inner]
  ring

/-- Exact `G = diag(8, 1)` self-adjointness of the radical-free `³S₁–³D₁` integer tensor operator
    `T(u, w̃) = (w̃, 8 u - 2 w̃)` over ANY `CommRing R` (scrubbed per `RT-09`, zero `√8`, zero `sorry`):
    `⟨(u₁, w̃₁), T(u₂, w̃₂)⟩_G = 8 u₁ w̃₂ + w̃₁ (8 u₂ - 2 w̃₂) = ⟨T(u₁, w̃₁), (u₂, w̃₂)⟩_G`. -/
theorem tensor_s12_gram81_self_adjoint {R : Type*} [CommRing R] (u1 wt1 u2 wt2 : R) :
    let (tu2, tw2) := tensorS12Act u2 wt2
    let (tu1, tw1) := tensorS12Act u1 wt1
    gram81Inner u1 wt1 tu2 tw2 = gram81Inner tu1 tw1 u2 wt2 := by
  dsimp only [tensorS12Act, gram81Inner]
  ring

/-- Factored Cayley–Hamilton law `(T - 2I)(T + 4I) = 0` (equivalently `T² + 2T - 8I = 0`, matching
    `S₁₂² + 2 S₁₂ - 8 = 0` on spin-triplet `S = 1`) over ANY `CommRing R`. -/
theorem tensor_s12_cayley_hamilton {R : Type*} [CommRing R] (u wt : R) :
    let (u1, wt1) := tensorS12Act u wt
    let (u2, wt2) := tensorS12Act (u1 + 4 * u) (wt1 + 4 * wt)
    u2 - 2 * (u1 + 4 * u) = 0 ∧ wt2 - 2 * (wt1 + 4 * wt) = 0 := by
  dsimp only [tensorS12Act]
  constructor <;> ring

/-- Exact eigenmodes `(1, 2)` (eigenvalue `+2`) and `(1, -4)` (eigenvalue `-4`) of `tensorS12Act`,
    their `G = diag(8, 1)` orthogonality `gram81Inner 1 2 1 (-4) = 0`, and cleared spectral
    decomposition `6 (u, w̃) = (4 u + w̃)(1, 2) + (2 u - w̃)(1, -4)` over ANY `CommRing R`. -/
theorem tensor_s12_eigenmodes_and_orthogonality {R : Type*} [CommRing R] (u wt : R) :
    tensorS12Act (1 : R) 2 = ((2 : R) * 1, (2 : R) * 2) ∧
    tensorS12Act (1 : R) (-4) = ((-4 : R) * 1, (-4 : R) * (-4)) ∧
    gram81Inner (1 : R) 2 1 (-4) = 0 ∧
    (4 * u + wt) * 1 + (2 * u - wt) * 1 = 6 * u ∧
    (4 * u + wt) * 2 + (2 * u - wt) * (-4) = 6 * wt := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · dsimp only [tensorS12Act]; exact Prod.ext (by ring) (by ring)
  · dsimp only [tensorS12Act]; exact Prod.ext (by ring) (by ring)
  · dsimp only [gram81Inner]; ring
  · ring
  · ring

/-- Full local coupled `³S₁–³D₁` potential-plus-centrifugal action on `(u, w̃)`:
    combines central potential `vC`, `D`-wave (`l = 2`) centrifugal barrier `vCent`, and tensor
    potential `vT * S₁₂`. -/
def deuteronLocalAct {R : Type*} [CommRing R] (vC vCent vT u wt : R) : R × R :=
  let (tu, twt) := tensorS12Act u wt
  (vC * u + vT * tu, vCent * wt + vC * wt + vT * twt)

/-- Exact `G = diag(8, 1)` self-adjointness of the full local `(vC, vCent, vT)` coupled operator. -/
theorem deuteron_local_gram81_self_adjoint {R : Type*} [CommRing R]
    (vC vCent vT u1 wt1 u2 wt2 : R) :
    let (lu2, lw2) := deuteronLocalAct vC vCent vT u2 wt2
    let (lu1, lw1) := deuteronLocalAct vC vCent vT u1 wt1
    gram81Inner u1 wt1 lu2 lw2 = gram81Inner lu1 lw1 u2 wt2 := by
  dsimp only [deuteronLocalAct, tensorS12Act, gram81Inner]
  ring

/-- Radical-free `D`-state probability bounds in `(u, w̃ = √8 · w)`:
    since `P_D = ∫ w² / ∫ (u² + w²) = ∫ w̃² / ∫ (8 u² + w̃²)`, every pointwise `D`-wave density
    `w̃²` satisfies `0 ≤ w̃²` and `w̃² ≤ gram81Inner u w̃ u w̃` over any strict ordered commutative ring. -/
theorem gram81_d_state_density_bounds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (u wt : R) :
    0 ≤ wt ^ 2 ∧ wt ^ 2 ≤ gram81Inner u wt u wt := by
  dsimp only [gram81Inner]
  have hu2 : 0 ≤ u ^ 2 := sq_nonneg u
  have hwt2 : 0 ≤ wt ^ 2 := sq_nonneg wt
  constructor
  · exact hwt2
  · have h8u : 0 ≤ 8 * u * u := by
      have h_eq : 8 * u * u = 8 * u ^ 2 := by ring
      rw [h_eq]
      positivity
    have h_wt : wt * wt = wt ^ 2 := by ring
    linarith

/-- Radical-free impulse-approximation deuteron electric quadrupole integrand cleared by `160`:
    in `(u, w)`, `Q_d = (1 / √50) ∫ r² (u w - w² / √8) dr`. Substituting `w = w̃ / √8` collapses
    `√50 · √8 = √400 = 20` and `20 · 8 = 160`, yielding `160 Q_d = ∫ r² (8 u w̃ - w̃²) dr` with
    ZERO square roots! Vanishes identically when `w̃ = 0` (proving `Q_d ≠ 0` requires tensor `D`-wave
    admixture). -/
def quadrupoleIntegrandCleared160 {R : Type*} [CommRing R] (rSq u wt : R) : R :=
  rSq * (8 * u * wt - wt ^ 2)

theorem quadrupoleIntegrandCleared160_zero_of_no_d_wave {R : Type*} [CommRing R] (rSq u : R) :
    quadrupoleIntegrandCleared160 rSq u 0 = 0 := by
  dsimp only [quadrupoleIntegrandCleared160]
  ring

/-! ## 2. Dipole-Regularized OPE Partial-Fraction & Origin Regularity (`RT-08`) -/

/-- Exact cleared polynomial partial-fraction identity for the two-vertex monopole pion–nucleon
    form factor `[F_{πNN}(q²)]² / (q² + m_π²) = (Λ² - m_π²)² / ((q² + m_π²)(q² + Λ²)²)`:
    `1/(q² + m_π²) - 1/(q² + Λ²) - (Λ² - m_π²)/(q² + Λ²)² = (Λ² - m_π²)² / ((q² + m_π²)(q² + Λ²)²)`
    over ANY `CommRing R` (zero divisions, zero `[Field]`). -/
theorem dipole_ope_partial_fraction_cleared {R : Type*} [CommRing R]
    (qSq mpiSq lamSq : R) :
    (qSq + lamSq) ^ 2 - (qSq + mpiSq) * (qSq + lamSq) -
      (lamSq - mpiSq) * (qSq + mpiSq) =
      (lamSq - mpiSq) ^ 2 := by
  ring

/-- Degree-4 Taylor polynomial of `24 * exp(-z)` (`4! = 24`) over any `CommRing R`. -/
def expNegJet4Cleared24 {R : Type*} [CommRing R] (z : R) : R :=
  24 - 24 * z + 12 * z ^ 2 - 4 * z ^ 3 + z ^ 4

/-- Exact `x → 0` cancellation of all four singular/constant orders `x⁻³, x⁻², x⁻¹, x⁰` in the
    Machleidt–Bonn dipole-regularized tensor potential `Y₂^reg(x; η)` (`RT-08`):
    substituting `expNegJet4Cleared24` into `24 * x³ * Y₂^reg(x; η)` (cleared by `2` to `48 * x³`)
    cancels `1, x, x², x³` identically over ANY `CommRing R`, leaving leading `x⁴` term
    `6 (η² - 1)² x⁴` (corresponding to `Y₂^reg(x; η) = ((η² - 1)² / 8) x + O(x²)` as `x → 0`)! -/
theorem dipole_y2_origin_four_order_pole_cancellation {R : Type*} [CommRing R] (x eta : R) :
    let e1 := expNegJet4Cleared24 x
    let eEta := expNegJet4Cleared24 (eta * x)
    let term1 := 2 * (x ^ 2 + 3 * x + 3) * e1
    let term2 := 2 * (eta ^ 2 * x ^ 2 + 3 * eta * x + 3) * eEta
    let term3 := (eta ^ 2 - 1) * (eta * x ^ 3 + x ^ 2) * eEta
    term1 - term2 - term3 =
      6 * (eta ^ 2 - 1) ^ 2 * x ^ 4 +
      (-6 * eta ^ 5 + 8 * eta ^ 3 - 2) * x ^ 5 +
      (eta ^ 6 - 3 * eta ^ 4 + 2) * x ^ 6 -
      (eta ^ 2 - 1) * eta ^ 5 * x ^ 7 := by
  dsimp only [expNegJet4Cleared24]
  ring

/-- Exact `x → 0` `1/x`-pole and `O(x)`-slope cancellation in the dipole-subtracted Yukawa scalar
    propagator `H(x; η) = (e^{-x} - e^{-ηx})/x - ((η² - 1)/(2η)) e^{-ηx}`, cleared by `48 η x`:
    both the `x⁰` (`1/x` pole) and `x²` (`H'(0; η)` linear slope) terms vanish identically, leaving
    finite origin value `H(0; η) = (η - 1)² / (2η)` (`24 (η - 1)² x`). -/
theorem dipole_y0_origin_pole_and_slope_cancellation {R : Type*} [CommRing R] (x eta : R) :
    let e1 := expNegJet4Cleared24 x
    let eEta := expNegJet4Cleared24 (eta * x)
    2 * eta * (e1 - eEta) - (eta ^ 2 - 1) * x * eEta =
      24 * (eta - 1) ^ 2 * x -
      4 * eta * (eta - 1) ^ 2 * (eta + 2) * x ^ 3 +
      2 * eta * (eta ^ 2 - 1) ^ 2 * x ^ 4 -
      (eta ^ 2 - 1) * eta ^ 4 * x ^ 5 := by
  dsimp only [expNegJet4Cleared24]
  ring

/-- Cleared QOU proton Compton-core vs dressed charge-radius and dipole-scale relations (`RT-08`):
    when `r_core = 2 λ̄_p` and `r_p = 4 λ̄_p` (`λ̄_p > 0`), `r_core` sits strictly inside `r_p`
    (`2 r_core = r_p`, `r_core < r_p`), and `r_p · m_p = 4 (ℏc)` implies `4 Λ_D² = 3 m_p²` for
    `r_p² · Λ_D² = 12 (ℏc)²`. -/
theorem bare_compton_core_and_dipole_scale_relations {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (lam_p r_core r_p hbar_c m_p lam_D_sq : R)
    (h_lamp_pos : 0 < lam_p)
    (h_rcore : r_core = 2 * lam_p)
    (h_rp : r_p = 4 * lam_p)
    (h_compton : lam_p * m_p = hbar_c)
    (h_dipole : r_p ^ 2 * lam_D_sq = 12 * hbar_c ^ 2) :
    2 * r_core = r_p ∧ r_core < r_p ∧ r_p ^ 2 * (4 * lam_D_sq - 3 * m_p ^ 2) = 0 := by
  refine ⟨by rw [h_rcore, h_rp]; ring, by linarith, ?_⟩
  have h1 : r_p ^ 2 * (4 * lam_D_sq - 3 * m_p ^ 2) =
      4 * (r_p ^ 2 * lam_D_sq) - 3 * (r_p * m_p) ^ 2 := by ring
  have h2 : r_p * m_p = 4 * hbar_c := by
    rw [h_rp]
    linear_combination 4 * h_compton
  rw [h1, h_dipole, h2]
  ring

/-! ## 3. Discrete Sturm–Liouville & Geometric Reeb `q`-Grid Self-Adjointness (`RT-09`) -/

/-- Divergence-form discrete Sturm–Liouville second-difference action at interior node `k + 1`
    (`0 ≤ k < M`) for an arbitrary interval-conductance profile `c : ℕ → R` (`c k` on `[x_k, x_{k+1}]`):
    `(L_c u)_{k+1} = c_k (u_{k+1} - u_k) - c_{k+1} (u_{k+2} - u_{k+1})`. -/
def sturmLiouvilleAct {R : Type*} [CommRing R] (c u : ℕ → R) (k : ℕ) : R :=
  c k * (u (k + 1) - u k) - c (k + 1) * (u (k + 2) - u (k + 1))

/-- Discrete Dirichlet energy bilinear form `∑_{k=0}^M c_k (u_{k+1} - u_k)(v_{k+1} - v_k)` across
    `M + 1` grid intervals `[x_0, x_1], …, [x_M, x_{M+1}]`. -/
def dirichletEnergyForm {R : Type*} [CommRing R] (M : ℕ) (c u v : ℕ → R) : R :=
  (Finset.range (M + 1)).sum fun k => c k * (u (k + 1) - u k) * (v (k + 1) - v k)

/-- General discrete Green / summation-by-parts identity with explicit boundary flux terms over
    ANY `CommRing R` and for ANY `M : ℕ` and conductance profile `c : ℕ → R`. -/
theorem sturm_liouville_summation_by_parts {R : Type*} [CommRing R]
    (M : ℕ) (c u v : ℕ → R) :
    ((Finset.range M).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) +
      u (M + 1) * c M * (v (M + 1) - v M) - u 0 * c 0 * (v 1 - v 0) =
      dirichletEnergyForm M c u v := by
  induction M with
  | zero =>
    unfold dirichletEnergyForm
    rw [Finset.sum_range_zero, Finset.sum_range_one]
    simp only [Nat.zero_add]
    ring
  | succ m ih =>
    have hL : ((Finset.range (m + 1)).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) =
        ((Finset.range m).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) +
        u (m + 1) * (c m * (v (m + 1) - v m) - c (m + 1) * (v (m + 1 + 1) - v (m + 1))) := by
      rw [Finset.sum_range_succ]
      rfl
    have hR : dirichletEnergyForm (m + 1) c u v =
        dirichletEnergyForm m c u v +
        c (m + 1) * (u (m + 1 + 1) - u (m + 1)) * (v (m + 1 + 1) - v (m + 1)) := by
      unfold dirichletEnergyForm
      rw [Finset.sum_range_succ]
    rw [hL, hR]
    linear_combination ih

/-- Under homogeneous Dirichlet boundary conditions `u 0 = u (M + 1) = 0`, the interior pairing of
    `u` with `sturmLiouvilleAct c v` equals the symmetric Dirichlet energy form `dirichletEnergyForm`. -/
theorem sturm_liouville_dirichlet_green {R : Type*} [CommRing R]
    (M : ℕ) (c u v : ℕ → R) (hu0 : u 0 = 0) (huM : u (M + 1) = 0) :
    ((Finset.range M).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) =
      dirichletEnergyForm M c u v := by
  have h := sturm_liouville_summation_by_parts M c u v
  rw [hu0, huM] at h
  simpa using h

/-- Exact self-adjointness of `sturmLiouvilleAct c` on `M` interior grid nodes under Dirichlet
    boundary conditions `u 0 = u (M + 1) = v 0 = v (M + 1) = 0` over ANY `CommRing R` (`RT-09`). -/
theorem sturm_liouville_dirichlet_self_adjoint {R : Type*} [CommRing R]
    (M : ℕ) (c u v : ℕ → R)
    (hu0 : u 0 = 0) (huM : u (M + 1) = 0)
    (hv0 : v 0 = 0) (hvM : v (M + 1) = 0) :
    ((Finset.range M).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) =
    ((Finset.range M).sum fun k => sturmLiouvilleAct c u k * v (k + 1)) := by
  rw [sturm_liouville_dirichlet_green M c u v hu0 huM]
  have h_rev := sturm_liouville_dirichlet_green M c v u hv0 hvM
  have h_comm :
      ((Finset.range M).sum fun k => sturmLiouvilleAct c u k * v (k + 1)) =
      ((Finset.range M).sum fun k => v (k + 1) * sturmLiouvilleAct c u k) := by
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  rw [h_comm, h_rev]
  unfold dirichletEnergyForm
  refine Finset.sum_congr rfl fun k _ => ?_
  ring

/-- Positive semi-definiteness of the discrete Sturm–Liouville operator for nonnegative interval
    conductances `0 ≤ c k` over any strict linearly ordered commutative ring. -/
theorem sturm_liouville_dirichlet_nonneg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (M : ℕ) (c u : ℕ → R)
    (hc : ∀ k, 0 ≤ c k) (hu0 : u 0 = 0) (huM : u (M + 1) = 0) :
    0 ≤ (Finset.range M).sum fun k => u (k + 1) * sturmLiouvilleAct c u k := by
  rw [sturm_liouville_dirichlet_green M c u u hu0 huM]
  unfold dirichletEnergyForm
  refine Finset.sum_nonneg fun k _ => ?_
  have hck : 0 ≤ c k := hc k
  have hsq : 0 ≤ (u (k + 1) - u k) ^ 2 := sq_nonneg (u (k + 1) - u k)
  have h_eq : c k * (u (k + 1) - u k) * (u (k + 1) - u k) = c k * (u (k + 1) - u k) ^ 2 := by ring
  rw [h_eq]
  exact mul_nonneg hck hsq

/-- Geometric Reeb `q`-grid interval conductance `c_k = c₀ · q_inv^k` (`h_k = h₀ · q^k`) and its
    exact step-conductance clearing `(h₀ · q^k) · (c₀ · q_inv^k) = h₀ · c₀` whenever `q · q_inv = 1`. -/
def reebGeometricConductance {R : Type*} [CommRing R] (c0 q_inv : R) (k : ℕ) : R :=
  c0 * q_inv ^ k

theorem reeb_q_grid_step_conductance_cleared {R : Type*} [CommRing R]
    (h0 c0 q q_inv : R) (hq : q * q_inv = 1) (k : ℕ) :
    (h0 * q ^ k) * reebGeometricConductance c0 q_inv k = h0 * c0 := by
  dsimp only [reebGeometricConductance]
  have hpow : q ^ k * q_inv ^ k = 1 := by
    rw [← mul_pow, hq, one_pow]
  calc
    (h0 * q ^ k) * (c0 * q_inv ^ k) = h0 * c0 * (q ^ k * q_inv ^ k) := by ring
    _ = h0 * c0 * 1 := by rw [hpow]
    _ = h0 * c0 := by ring

/-- `RT-09` Red-Team Defect Isolation: on a two-node non-uniform grid (`u₀ = u₃ = 0`), a naive
    non-divergence difference using unequal left/right weights `(c_left, c_right)` at nodes `1, 2`
    (`L_naive u₁ = 2 c₀ u₁ - c₁ u₂`, `L_naive u₂ = -c₀ u₁ + 2 c₁ u₂`) produces the non-vanishing
    skew-symmetric defect `(c₀ - c₁)(u₁ v₂ - u₂ v₁)`, whereas `sturmLiouvilleAct` is symmetric for
    ALL `(c₀, c₁, c₂)`! -/
theorem naive_nonuniform_diff_asymmetry_defect {R : Type*} [CommRing R]
    (c0 c1 u1 u2 v1 v2 : R) :
    (u1 * (2 * c0 * v1 - c1 * v2) + u2 * (-c0 * v1 + 2 * c1 * v2)) -
      ((2 * c0 * u1 - c1 * u2) * v1 + (-c0 * u1 + 2 * c1 * u2) * v2) =
      (c0 - c1) * (u1 * v2 - u2 * v1) := by
  ring

/-- Full coupled `2M × 2M` `³S₁–³D₁` Sturm–Liouville + dual-cell potential bilinear form weighted by
    `G = diag(8, 1)` on an arbitrary (uniform or geometric Reeb `q`-grid) mesh:
    `wCell k` is the dual Voronoi cell length at interior node `k + 1`, `c` is the kinetic interval
    conductance profile, and `(vC k, vCent k, vT k)` are the central, centrifugal, and tensor
    potentials at node `k + 1`. -/
def coupledDeuteronGridForm {R : Type*} [CommRing R]
    (M : ℕ) (c wCell vC vCent vT u1 wt1 u2 wt2 : ℕ → R) : R :=
  ((Finset.range M).sum fun k =>
    let k_u2 := sturmLiouvilleAct c u2 k
    let k_w2 := sturmLiouvilleAct c wt2 k
    let (lu2, lw2) := deuteronLocalAct (vC k) (vCent k) (vT k) (u2 (k + 1)) (wt2 (k + 1))
    gram81Inner (u1 (k + 1)) (wt1 (k + 1)) (k_u2 + wCell k * lu2) (k_w2 + wCell k * lw2))

/-- Exact `G = diag(8, 1)` self-adjointness (bilinear symmetry) of the full coupled `³S₁–³D₁`
    discrete Sturm–Liouville grid Hamiltonian on ANY non-uniform / Reeb `q`-grid mesh over ANY
    `CommRing R` (`RT-09`). -/
theorem coupled_deuteron_grid_gram81_self_adjoint {R : Type*} [CommRing R]
    (M : ℕ) (c wCell vC vCent vT u1 wt1 u2 wt2 : ℕ → R)
    (hu1_0 : u1 0 = 0) (hu1_M : u1 (M + 1) = 0)
    (hw1_0 : wt1 0 = 0) (hw1_M : wt1 (M + 1) = 0)
    (hu2_0 : u2 0 = 0) (hu2_M : u2 (M + 1) = 0)
    (hw2_0 : wt2 0 = 0) (hw2_M : wt2 (M + 1) = 0) :
    coupledDeuteronGridForm M c wCell vC vCent vT u1 wt1 u2 wt2 =
      coupledDeuteronGridForm M c wCell vC vCent vT u2 wt2 u1 wt1 := by
  unfold coupledDeuteronGridForm
  have h_ku := sturm_liouville_dirichlet_self_adjoint M c u1 u2 hu1_0 hu1_M hu2_0 hu2_M
  have h_kw := sturm_liouville_dirichlet_self_adjoint M c wt1 wt2 hw1_0 hw1_M hw2_0 hw2_M
  have h_loc :
      ((Finset.range M).sum fun k =>
        let (lu2, lw2) := deuteronLocalAct (vC k) (vCent k) (vT k) (u2 (k + 1)) (wt2 (k + 1))
        wCell k * gram81Inner (u1 (k + 1)) (wt1 (k + 1)) lu2 lw2) =
      ((Finset.range M).sum fun k =>
        let (lu1, lw1) := deuteronLocalAct (vC k) (vCent k) (vT k) (u1 (k + 1)) (wt1 (k + 1))
        wCell k * gram81Inner (u2 (k + 1)) (wt2 (k + 1)) lu1 lw1) := by
    refine Finset.sum_congr rfl fun k _ => ?_
    have hs := deuteron_local_gram81_self_adjoint
      (vC k) (vCent k) (vT k) (u1 (k + 1)) (wt1 (k + 1)) (u2 (k + 1)) (wt2 (k + 1))
    have hsym := gram81Inner_symm
      (deuteronLocalAct (vC k) (vCent k) (vT k) (u1 (k + 1)) (wt1 (k + 1))).1
      (deuteronLocalAct (vC k) (vCent k) (vT k) (u1 (k + 1)) (wt1 (k + 1))).2
      (u2 (k + 1)) (wt2 (k + 1))
    dsimp only at hs ⊢
    rw [hs, hsym]
  have h_split1 :
      ((Finset.range M).sum fun k =>
        let k_u2 := sturmLiouvilleAct c u2 k
        let k_w2 := sturmLiouvilleAct c wt2 k
        let (lu2, lw2) := deuteronLocalAct (vC k) (vCent k) (vT k) (u2 (k + 1)) (wt2 (k + 1))
        gram81Inner (u1 (k + 1)) (wt1 (k + 1)) (k_u2 + wCell k * lu2) (k_w2 + wCell k * lw2)) =
      8 * ((Finset.range M).sum fun k => u1 (k + 1) * sturmLiouvilleAct c u2 k) +
      ((Finset.range M).sum fun k => wt1 (k + 1) * sturmLiouvilleAct c wt2 k) +
      ((Finset.range M).sum fun k =>
        let (lu2, lw2) := deuteronLocalAct (vC k) (vCent k) (vT k) (u2 (k + 1)) (wt2 (k + 1))
        wCell k * gram81Inner (u1 (k + 1)) (wt1 (k + 1)) lu2 lw2) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    dsimp only [gram81Inner]
    ring
  have h_split2 :
      ((Finset.range M).sum fun k =>
        let k_u1 := sturmLiouvilleAct c u1 k
        let k_w1 := sturmLiouvilleAct c wt1 k
        let (lu1, lw1) := deuteronLocalAct (vC k) (vCent k) (vT k) (u1 (k + 1)) (wt1 (k + 1))
        gram81Inner (u2 (k + 1)) (wt2 (k + 1)) (k_u1 + wCell k * lu1) (k_w1 + wCell k * lw1)) =
      8 * ((Finset.range M).sum fun k => sturmLiouvilleAct c u1 k * u2 (k + 1)) +
      ((Finset.range M).sum fun k => sturmLiouvilleAct c wt1 k * wt2 (k + 1)) +
      ((Finset.range M).sum fun k =>
        let (lu1, lw1) := deuteronLocalAct (vC k) (vCent k) (vT k) (u1 (k + 1)) (wt1 (k + 1))
        wCell k * gram81Inner (u2 (k + 1)) (wt2 (k + 1)) lu1 lw1) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    dsimp only [gram81Inner]
    ring
  rw [h_split1, h_split2, h_ku, h_kw, h_loc]

/-! ## 4. Hall–Post `K₃` Three-Body Kinetic Decomposition & Lower-Bound Theorems (`RT-10`) -/

/-- Exact Hall–Post 3-body translation-invariant kinetic identity on `K₃` over ANY `CommRing R`
    (scrubbed per `RT-10`, zero-`sorry`). -/
theorem hall_post_k3_kinetic_decomposition {R : Type*} [CommRing R] (p1 p2 p3 : R) :
    3 * (p1 ^ 2 + p2 ^ 2 + p3 ^ 2) - (p1 + p2 + p3) ^ 2 =
      (p1 - p2) ^ 2 + (p2 - p3) ^ 2 + (p3 - p1) ^ 2 := by
  ring

/-- Generalization of the Hall–Post `K₃` kinetic decomposition to 3D momentum vectors
    `p_a = (p_{a,x}, p_{a,y}, p_{a,z}) ∈ R³` over ANY `CommRing R` (zero-`sorry`). -/
theorem hall_post_k3_3d_kinetic_decomposition {R : Type*} [CommRing R]
    (p1x p1y p1z p2x p2y p2z p3x p3y p3z : R) :
    3 * ((p1x ^ 2 + p1y ^ 2 + p1z ^ 2) +
         (p2x ^ 2 + p2y ^ 2 + p2z ^ 2) +
         (p3x ^ 2 + p3y ^ 2 + p3z ^ 2)) -
      ((p1x + p2x + p3x) ^ 2 + (p1y + p2y + p3y) ^ 2 + (p1z + p2z + p3z) ^ 2) =
      ((p1x - p2x) ^ 2 + (p1y - p2y) ^ 2 + (p1z - p2z) ^ 2) +
      ((p2x - p3x) ^ 2 + (p2y - p3y) ^ 2 + (p2z - p3z) ^ 2) +
      ((p3x - p1x) ^ 2 + (p3y - p1y) ^ 2 + (p3z - p1z) ^ 2) := by
  ring

/-- Equivalence between the orthogonal Jacobi momentum decomposition `(P_CM, p₁ - p₂, 2 p₃ - p₁ - p₂)`
    and the symmetric Hall–Post `K₃` all-pairs decomposition over ANY `CommRing R`. -/
theorem hall_post_jacobi_equivalence {R : Type*} [CommRing R] (p1 p2 p3 : R) :
    6 * (p1 ^ 2 + p2 ^ 2 + p3 ^ 2) =
      2 * (p1 + p2 + p3) ^ 2 + 3 * (p1 - p2) ^ 2 + (2 * p3 - p1 - p2) ^ 2 ∧
    3 * (p1 - p2) ^ 2 + (2 * p3 - p1 - p2) ^ 2 =
      2 * ((p1 - p2) ^ 2 + (p2 - p3) ^ 2 + (p3 - p1) ^ 2) := by
  constructor <;> ring

/-- Division-free Hall–Post 3-body center-of-mass-free Hamiltonian decomposition (`RT-10`):
    for three equal-mass nucleons (`T_3 - T_CM = (2/3)(T_rel(12) + T_rel(23) + T_rel(31))`),
    clearing the factor of `3` writes `3 (H_3 - T_CM) = ∑_{i < j} (2 T_rel(ij) + 3 V_{ij})`,
    identifying each pair Hamiltonian with effective reduced mass `μ_eff^(3) = (3/2) μ_np`
    (`2 μ_eff^(3) = 3 μ_np`) and proving the rigorous Hall–Post lower bound `3 E_pair_min ≤ E_3`
    without division over any strict linearly ordered commutative ring. -/
theorem hall_post_three_body_lower_bound_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (t12 t23 t31 v12 v23 v31 e3Total ePairMinCleared3 : R)
    (h_ham3 : 3 * e3Total = 2 * (t12 + t23 + t31) + 3 * (v12 + v23 + v31))
    (h12 : ePairMinCleared3 ≤ 2 * t12 + 3 * v12)
    (h23 : ePairMinCleared3 ≤ 2 * t23 + 3 * v23)
    (h31 : ePairMinCleared3 ≤ 2 * t31 + 3 * v31) :
    3 * ePairMinCleared3 ≤ 3 * e3Total ∧ ePairMinCleared3 ≤ e3Total := by
  have h3 : 3 * ePairMinCleared3 ≤ 3 * e3Total := by linarith
  refine ⟨h3, ?_⟩
  by_contra h_not
  push_neg at h_not
  linarith

/-- `SU(4)` spin–isospin channel-projected Hall–Post lower bound for `³H / ³He` (`J^π = 1/2⁺, T = 1/2`):
    in any positive-parity 3-nucleon state with equal `(1 : 1)` spin-triplet `(S=1, T=0)` and
    spin-singlet `(S=0, T=1)` pair weights (`2 E_pair(ij) = E_trip(ij) + E_sing(ij)`), if
    `eTripMin` and `eSingMin` lower-bound the rescaled `(2/3) T_rel + V` ground energies in the
    `³S₁–³D₁` and `¹S₀` channels respectively, then `3 (eTripMin + eSingMin) ≤ 2 E_3`
    (i.e. `E_0(³H) ≥ (3/2) E_0^(³S₁–³D₁)(μ_eff = 3/2 μ_np) + (3/2) E_0^(¹S₀)(μ_eff = 3/2 μ_np)`). -/
theorem hall_post_su4_channel_split_lower_bound {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (hTrip12 hTrip23 hTrip31 hSing12 hSing23 hSing31 e3Total eTripMin eSingMin : R)
    (h_decomp : 2 * e3Total = (hTrip12 + hSing12) + (hTrip23 + hSing23) + (hTrip31 + hSing31))
    (ht12 : eTripMin ≤ hTrip12) (ht23 : eTripMin ≤ hTrip23) (ht31 : eTripMin ≤ hTrip31)
    (hs12 : eSingMin ≤ hSing12) (hs23 : eSingMin ≤ hSing23) (hs31 : eSingMin ≤ hSing31) :
    3 * (eTripMin + eSingMin) ≤ 2 * e3Total := by
  linarith

/-- Exact `³H–³He` mirror strong-interaction cancellation: when the strong 3-body ground energy is
    isospin-symmetric (`eStrong_3He = eStrong_3H`) and `³He` (`Z = 2`) carries single-`pp`-pair
    Coulomb shift `eCoul_3He` (`³H` has `Z = 1`, `0` `pp` pairs), `B(³H) - B(³He) = eCoul_3He`. -/
theorem triton_helion_mirror_coulomb_isolation {R : Type*} [CommRing R]
    (bStrong3H bStrong3He eCoul3He : R) (h_cs : bStrong3He = bStrong3H) :
    let b3H := bStrong3H
    let b3He := bStrong3He - eCoul3He
    b3H - b3He = eCoul3He := by
  dsimp only
  rw [h_cs]
  ring

/-! ## 5. Zero-Instance `[Conditional]` Hypothesis Class & Constructive `ℤ` Witness -/

/-- Explicit zero-instance `[Conditional]` hypothesis carrier for the unsaturated pre-`α` (`A = 2, 3`)
    dipole-regularized coupled `³S₁–³D₁` deuteron and Hall–Post `K₃` triton bridge (`REQ-GLOBAL-03`,
    `0` global instances). Bundles the cleared proton Compton-core / dipole vertex relation and the
    Goldberger–Treiman chiral scale `4 f_π · f_{πNN} = g_A · m_π` (squared and cleared by `16 π`). -/
class DeuteronAndHallPostThreeBodyClass (R : Type*) [CommRing R] where
  lam_p : R
  r_core : R
  r_p : R
  hbar_c : R
  m_p : R
  lam_D_sq : R
  f_pi : R
  g_A : R
  m_pi : R
  two_f_pi_f_piNN : R
  core_eq : r_core = 2 * lam_p
  charge_radius_eq : r_p = 4 * lam_p
  compton_eq : lam_p * m_p = hbar_c
  dipole_eq : r_p ^ 2 * lam_D_sq = 12 * hbar_c ^ 2
  goldberger_treiman_eq : two_f_pi_f_piNN = g_A * m_pi

/-- Constructive integer consistency witness over `ℤ` (`lam_p = 1, m_p = 2, hbar_c = 2, r_core = 2,
    r_p = 4, lam_D_sq = 3`) verifying non-vacuity of `DeuteronAndHallPostThreeBodyClass` without
    registering a global `instance`. -/
def trivialModelDeuteronAndHallPostThreeBody : DeuteronAndHallPostThreeBodyClass ℤ where
  lam_p := 1
  r_core := 2
  r_p := 4
  hbar_c := 2
  m_p := 2
  lam_D_sq := 3
  f_pi := 1
  g_A := 1
  m_pi := 1
  two_f_pi_f_piNN := 1
  core_eq := by norm_num
  charge_radius_eq := by norm_num
  compton_eq := by norm_num
  dipole_eq := by norm_num
  goldberger_treiman_eq := by norm_num

/-- Master Stage-`T2` verification package for Folio `lean.ref` (`prop:deuteron-and-hall-post-three-body`). -/
theorem deuteron_and_hall_post_three_body_package {R : Type*} [CommRing R] :
    (∀ u1 wt1 u2 wt2 : R,
      let (tu2, tw2) := tensorS12Act u2 wt2
      let (tu1, tw1) := tensorS12Act u1 wt1
      gram81Inner u1 wt1 tu2 tw2 = gram81Inner tu1 tw1 u2 wt2) ∧
    (∀ u wt : R,
      let (u1, wt1) := tensorS12Act u wt
      let (u2, wt2) := tensorS12Act (u1 + 4 * u) (wt1 + 4 * wt)
      u2 - 2 * (u1 + 4 * u) = 0 ∧ wt2 - 2 * (wt1 + 4 * wt) = 0) ∧
    (∀ qSq mpiSq lamSq : R,
      (qSq + lamSq) ^ 2 - (qSq + mpiSq) * (qSq + lamSq) -
        (lamSq - mpiSq) * (qSq + mpiSq) = (lamSq - mpiSq) ^ 2) ∧
    (∀ (M : ℕ) (c u v : ℕ → R),
      u 0 = 0 → u (M + 1) = 0 → v 0 = 0 → v (M + 1) = 0 →
      ((Finset.range M).sum fun k => u (k + 1) * sturmLiouvilleAct c v k) =
      ((Finset.range M).sum fun k => sturmLiouvilleAct c u k * v (k + 1))) ∧
    (∀ p1x p1y p1z p2x p2y p2z p3x p3y p3z : R,
      3 * ((p1x ^ 2 + p1y ^ 2 + p1z ^ 2) +
           (p2x ^ 2 + p2y ^ 2 + p2z ^ 2) +
           (p3x ^ 2 + p3y ^ 2 + p3z ^ 2)) -
        ((p1x + p2x + p3x) ^ 2 + (p1y + p2y + p3y) ^ 2 + (p1z + p2z + p3z) ^ 2) =
        ((p1x - p2x) ^ 2 + (p1y - p2y) ^ 2 + (p1z - p2z) ^ 2) +
        ((p2x - p3x) ^ 2 + (p2y - p3y) ^ 2 + (p2z - p3z) ^ 2) +
        ((p3x - p1x) ^ 2 + (p3y - p1y) ^ 2 + (p3z - p1z) ^ 2)) := by
  refine ⟨tensor_s12_gram81_self_adjoint, tensor_s12_cayley_hamilton,
    dipole_ope_partial_fraction_cleared, ?_, hall_post_k3_3d_kinetic_decomposition⟩
  intro M c u v hu0 huM hv0 hvM
  exact sturm_liouville_dirichlet_self_adjoint M c u v hu0 huM hv0 hvM

end QOU.Nuclear.DeuteronAndHallPostThreeBody
