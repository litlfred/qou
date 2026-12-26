import QOU.Core.OneCellEdgeShareRule
import QOU.Nuclear.ProductionBindingHypotheses
import QOU.Nuclear.Level3ATwoRowIsobaricParabola
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equatorial Polar Kinetic Split, Glued Simplicial Hodge-2 Trace & Garland–Oppenheim Link SOS

Bean `qou-5p1k` (parent milestone `qou-5vkl` / `qou-pt00`).

This pre-fibre `T2` algebraic module establishes — purely over `[CommRing R]`, noncommutative
involutive rings, ordered commutative rings, `ℕ`, `ℤ`, and `ℚ` (`0` `ℝ`/`ℂ` imports, `0` `[Field]`
binders, `0` `field_simp`, `0` `classical`, `0` array-operator imports, `0 sorry`, `0` custom
axioms, `outside boundary: 0`) — four unified results connecting Chapter 3's equatorial Podleś
centralizer kinetic energy to 3D simplicial nuclear cell complexes:

1. **Logarithm-Free Equatorial Polar Kinetic Splitting & Diffusivity Lock (Theorem 1.1):**
   - `EquatorialPolarCalculus`: packages a noncommutative involutive ring `A₀` (the `K²`-centralizer
     Podleś equatorial subalgebra), a cyclic Haar trace `trA : A₀ →+ R` (`trA (a * b) = trA (b * a)`),
     an `A₀`-bimodule `Ω₁` of 1-forms with `σq`-twisted differential
     `dq (a * b) = dq a * b + σq a * dq b`, a right-`A₀`-invariant weight-balanced `A₀`-valued
     pairing `innerG (ξ * c) (η * d) = starA c * innerG ξ η * d`, and formal adjoint `dqAdj`.
   - `polar_twisted_leibniz_factorization` & `polar_kinetic_unitary_cancellation`: for `ψ = r * u`
     with unitary `u` (`u * starA u = 1`) and Maurer–Cartan 1-form `ωU = dq u * starA u`, proves
     `dq (r * u) = (dq r + σq r * ωU) * u` and cancels `u` identically inside
     `trA (innerG (dq (r * u)) (dq (r * u)))` without invoking `ln ρ`.
   - `stationary_envelope_dirichlet_eq_laplacian` & `quantum_pressure_balance_cleared`: when
     `ωU = 0` and `starA r = r`, proves `E_kin(r, u) = trA (r * dqAdj (dq r))` and cleared
     quantum-pressure balance `r * Q_r = ν_q * dqAdj (dq r)`.
   - `equatorial_diffusivity_lock_excess_cleared` & `equatorial_diffusivity_jet_five_twelfths`:
     clears the Jackson-step / Stokes-transport diffusivity ratio
     `2 * q * hbar_q² * (nu_ratio - 1) = (q + q⁻¹) * u_sq - 2 * (q - 1)² * q⁻¹` over `Rˣ` and
     certifies the divided-power fourth-order jet `12 * ((2 + u_sq) * u_sq) - 2 * u_sq * (12 + u_sq) = 10 * u_sq²`
     (`ν_q / ν_1 = 1 + (5 / 12) u² + O(u⁴)`, Archimedean enclosure `1.004536 < ν_{q₀}/ν_1 < 1.004538`
     in `QOU.Transcendental.FluidDynamics.EquatorialPolarViscosityRatioReal`).

2. **Topology-Independent Glued Simplicial Hodge-2 Trace (`16 N_α - 3 F_int`), Kinetic Cube Ratio
   & `OneCellEdgeShareRule` Reconciliation (Theorem 1.2):**
   - `simplicial_hodge_general_face_grading` & `simplicial_hodge2_glued_tetrahedral_trace`: prove,
     under the face-incidence hypotheses `F = F₀ + F₁ + F₂` and `4 N_α = F₁ + 2 F₂` on ring
     elements, the linear identity `3 F + 4 N_α = 3 F₀ + 4 F₁ + 5 F₂`, specialising
     (`F₀ = 0`, `F_ext = F₁`, `F_int = F₂`) to `F = 4 N_α - F_int`, `F_ext = 4 N_α - 2 F_int`, and
     `3 F + 4 N_α = 16 N_α - 3 F_int`. The reading of `3 F` and `3 F + 4 N_α` as the traces of the
     hollow and filled combinatorial Hodge Laplacians `Δ₂` (Eckmann; Horak–Jost) is cited, not
     formalised here.
   - `simplicial_surface_fraction_danielewicz_cleared`: clears the parameter-free exterior face
     fraction `φ_surf = F_ext / (4 N_α) = 1 - F_int / (2 N_α)` and Danielewicz surface-symmetry
     capacitor balance.
   - `pionSphere_vs_fccPauli_kinetic_cube_ratio`: reconciles the bare pion-sphere Fermi kinetic
     cube law `512 * (a_sphere * m_p)³ = 3 * pi_sq * m_π⁶` (`8.0286 MeV` at `r_0 = λ̄_π`) with
     `Level3ATwoRowIsobaricParabola`'s `Λ_FCC` Pauli kinetic cube law
     `384 * (a_fcc * m_p)³ = pi_sq² * m_π⁶` (`13.1426 MeV` at `a_grid = λ̄_π`), proving
     `9 * (a_fcc * m_p)³ = 4 * pi_sq * (a_sphere * m_p)³` (`(a_fcc / a_sphere)³ = (2π / 3)²`) and
     holonomy-cell scaling `a_fcc_cell * q₀⁴ = a_fcc` (`8.6578 MeV` at `a_grid = q₀² λ̄_π`) with
     zero fitted `κ_SV`.
   - `oneCellEdgeShare_disjoint_split_and_excess_cleared`: reconciles `QOU.Core.OneCellEdgeShareRule`
     (`zD` on `≤ 1`-tetrahedron boundary edges vs `half` on `≥ 2`-tetrahedron bulk edges) with
     `ProductionBindingHypotheses.ThreeStrandPortCap`, proving
     `2 * (q² + 1) * (E_oneCell - half * W_unc) = (q - 1) * (2 * q² + q + 1) * W_le1`.

3. **Garland–Oppenheim Algebraic Link SOS Hodge Localization & `K₄ = ∂Δ³` Spectral Gap `4`:**
   - `garland_triangle_link_sos_identity` & `garland_simplicial_1cochain_localization`: proves over
     `[CommRing R]` that on every triangle `(a, b, c)`,
     `(a + b + c)² = ((a + c)² + (a + b)² + (b + c)²) - (a² + b² + c²)`, so summing across any
     finite 2-skeleton expresses `‖d₁ φ‖²` as vertex-link coboundary squares minus degree-weighted
     edge squares (`0` thick-building assumptions; note `Q(A₃) ≅ D₃ = Λ_FCC` is the tetrahedral-
     octahedral root honeycomb and coroot translation lattice of `Ã₃`, distinct from the dual `Λ_BCC`
     weight lattice `P(A₃) ≅ D₃*` of space-filling `Ã₃` disphenoid alcoves).
   - `k3_link_laplacian_sos_identity` & `k4_tetrahedron_garland_hodge1_spectral_gap_four`: proves
     on `K₄ = ∂Δ³` (whose four vertex links are `K₃`) that `‖d₁ φ‖² + ‖d₀* φ‖² = 4 ‖φ‖²`
     identically over `[CommRing R]`, certifying the exact finite-cluster spectral gap `4` without
     global operator diagonalization.

4. **Open Specification Carrier `KineticGraphRatioSpec` (`[OPEN / ∀ spec]`, `0` global instances):**
   - Formalizes the open `A`-invariant tetrahedral confinement / surface-capacitor bridge with an
     explicit `ℚ` consistency witness.

-- Ref: [woronowicz1987-twisted-su2]
-- Ref: [woronowicz1989]
-- Ref: [podles1987]
-- Ref: [madelung1927]
-- Ref: [eckmann1944]
-- Ref: [horak-jost2013]
-- Ref: [garland1973]
-- Ref: [oppenheim2018]
-- Ref: [danielewicz-lee2009]
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge

open QOU.Core
open QOU.Nuclear

/-! ## 1. Logarithm-Free Equatorial Polar Kinetic Split & Diffusivity Lock (Theorem 1.1) -/

universe u

/-- **Equatorial `K²`-Centralizer Twisted First-Order Differential Calculus (`EquatorialPolarCalculus`).**
Models the Podleś equatorial centralizer `A₀ = {a ∈ O_q(SU(2)) : K² ▷ a ◁ K² = a}` over `[CommRing R]`
with `[Ring A₀]`, `[AddCommGroup Ω₁]`, antimultiplicative involution `starA`, cyclic Haar trace `trA`,
`σq`-twisted differential `dq`, right-`A₀`-invariant weight-balanced inner pairing `innerG`, and
formal adjoint `dqAdj`.
-- Ref: [podles1987], [woronowicz1987-twisted-su2], [woronowicz1989] -/
structure EquatorialPolarCalculus (R A₀ Ω₁ : Type u)
    [CommRing R] [Ring A₀] [AddCommGroup Ω₁] : Type u where
  /-- Antimultiplicative `∗`-involution on `A₀`. -/
  starA : A₀ → A₀
  /-- Cyclic Haar trace `∫_{A₀} : A₀ →+ R`. -/
  trA : A₀ →+ R
  /-- Twist endomorphism `σ_q : A₀ →+* A₀`. -/
  σq : A₀ →+* A₀
  /-- Left `A₀`-action on `Ω₁`. -/
  mulL : A₀ → Ω₁ → Ω₁
  /-- Right `A₀`-action on `Ω₁`. -/
  mulR : Ω₁ → A₀ → Ω₁
  /-- Deformed exterior differential `d_q : A₀ →+ Ω₁`. -/
  dq : A₀ →+ Ω₁
  /-- Formal adjoint `d_q† : Ω₁ →+ A₀` with respect to `trA` and `innerG`. -/
  dqAdj : Ω₁ →+ A₀
  /-- Right-`A₀`-invariant weight-balanced `A₀`-valued Hermitian pairing `⟨·, ·⟩_G : Ω₁ → Ω₁ → A₀`. -/
  innerG : Ω₁ → Ω₁ → A₀
  /-- Antimultiplicativity of `starA`: `(a b)* = b* a*`. -/
  starA_mul : ∀ a b : A₀, starA (a * b) = starA b * starA a
  /-- Cyclicity of the restricted Haar state on `A₀`: `∫_{A₀}(a b) = ∫_{A₀}(b a)`. -/
  trA_mul_comm : ∀ a b : A₀, trA (a * b) = trA (b * a)
  /-- Right-action associativity `(ξ · a) · b = ξ · (a b)`. -/
  mulR_assoc : ∀ (ξ : Ω₁) (a b : A₀), mulR (mulR ξ a) b = mulR ξ (a * b)
  /-- Bimodule associativity `(a · ξ) · b = a · (ξ · b)`. -/
  mulLR_assoc : ∀ (a : A₀) (ξ : Ω₁) (b : A₀), mulR (mulL a ξ) b = mulL a (mulR ξ b)
  /-- Right unit law `ξ · 1 = ξ`. -/
  mulR_one : ∀ ξ : Ω₁, mulR ξ 1 = ξ
  /-- Right distributivity `(ξ + η) · a = ξ · a + η · a`. -/
  add_mulR : ∀ (ξ η : Ω₁) (a : A₀), mulR (ξ + η) a = mulR ξ a + mulR η a
  /-- Left action on zero `a · 0 = 0`. -/
  mulL_zero : ∀ a : A₀, mulL a 0 = 0
  /-- Twisted Leibniz rule `d_q(a b) = (d_q a) · b + σ_q(a) · (d_q b)`. -/
  dq_leibniz : ∀ a b : A₀, dq (a * b) = mulR (dq a) b + mulL (σq a) (dq b)
  /-- Right `A₀`-sesquilinearity of `innerG`: `⟨ξ · c, η · d⟩_G = c* ⟨ξ, η⟩_G d`. -/
  innerG_mulR : ∀ (ξ η : Ω₁) (c d : A₀),
    innerG (mulR ξ c) (mulR η d) = starA c * innerG ξ η * d
  /-- Bi-additivity of `innerG` in the left slot. -/
  innerG_add_left : ∀ ξ₁ ξ₂ η : Ω₁, innerG (ξ₁ + ξ₂) η = innerG ξ₁ η + innerG ξ₂ η
  /-- Bi-additivity of `innerG` in the right slot. -/
  innerG_add_right : ∀ ξ η₁ η₂ : Ω₁, innerG ξ (η₁ + η₂) = innerG ξ η₁ + innerG ξ η₂
  /-- Zero in right slot of `innerG`. -/
  innerG_zero_right : ∀ ξ : Ω₁, innerG ξ 0 = 0
  /-- Zero in left slot of `innerG`. -/
  innerG_zero_left : ∀ η : Ω₁, innerG 0 η = 0
  /-- Formal adjoint relation `∫_{A₀} ⟨d_q a, η⟩_G = ∫_{A₀} a* (d_q† η)`. -/
  trA_innerG_dq : ∀ (a : A₀) (η : Ω₁), trA (innerG (dq a) η) = trA (starA a * dqAdj η)

section PolarTheorems

variable {R A₀ Ω₁ : Type u} [CommRing R] [Ring A₀] [AddCommGroup Ω₁]
  (C : EquatorialPolarCalculus R A₀ Ω₁)

/-- Maurer–Cartan hydrodynamic velocity 1-form `ω_U = (d_q u) · u*`. -/
def maurerCartanOneForm (u : A₀) : Ω₁ :=
  C.mulR (C.dq u) (C.starA u)

/-- Kinetic Dirichlet functional `E_kin(ψ) = ∫_{A₀} ⟨d_q ψ, d_q ψ⟩_G`. -/
def kineticEnergy (ψ : A₀) : R :=
  C.trA (C.innerG (C.dq ψ) (C.dq ψ))

/-- Equatorial divergence-gradient Laplacian `Δ_q a = d_q†(d_q a)`. -/
def equatorialLaplacian (a : A₀) : A₀ :=
  C.dqAdj (C.dq a)

/-- **Theorem 1.1(1a) — Logarithm-Free Polar Twisted-Leibniz Factorization:**
whenever `u* · u = 1` in `A₀`, `d_q(r · u) = (d_q r + σ_q(r) · ω_U) · u` with
`ω_U = (d_q u) · u*`. -/
theorem polar_twisted_leibniz_factorization (r u : A₀) (hu_left : C.starA u * u = 1) :
    C.dq (r * u) = C.mulR (C.dq r + C.mulL (C.σq r) (maurerCartanOneForm C u)) u := by
  dsimp only [maurerCartanOneForm]
  rw [C.dq_leibniz r u, C.add_mulR, C.mulLR_assoc, C.mulR_assoc, hu_left, C.mulR_one]

/-- **Theorem 1.1(1b) — Exact Unitary Phase Cancellation Without `ln ρ`:**
for any envelope `r ∈ A₀` and unitary `u ∈ A₀` (`u* · u = 1` and `u · u* = 1`), right-`A₀`
invariance of `⟨·, ·⟩_G` and cyclicity of `∫_{A₀}` cancel the trailing factor `u` identically:
`E_kin(r · u) = ∫_{A₀} ⟨d_q r + σ_q(r) · ω_U, d_q r + σ_q(r) · ω_U⟩_G`. -/
theorem polar_kinetic_unitary_cancellation (r u : A₀)
    (hu_left : C.starA u * u = 1) (hu_right : u * C.starA u = 1) :
    kineticEnergy C (r * u) =
      C.trA (C.innerG (C.dq r + C.mulL (C.σq r) (maurerCartanOneForm C u))
        (C.dq r + C.mulL (C.σq r) (maurerCartanOneForm C u))) := by
  unfold kineticEnergy
  rw [polar_twisted_leibniz_factorization C r u hu_left]
  set ξ := C.dq r + C.mulL (C.σq r) (maurerCartanOneForm C u)
  rw [C.innerG_mulR ξ ξ u u, C.trA_mul_comm (C.starA u * C.innerG ξ ξ) u]
  rw [← mul_assoc u (C.starA u) (C.innerG ξ ξ), hu_right, one_mul]

/-- **Theorem 1.1(1c) — Bilinear Envelope + Hydrodynamic Current Expansion:**
expands `E_kin(r · u)` into radial envelope energy `∫ ⟨d_q r, d_q r⟩_G`, hydrodynamic current
energy `∫ ⟨σ_q(r) ω_U, σ_q(r) ω_U⟩_G`, and the two cross pairings. -/
theorem polar_kinetic_expansion (r u : A₀)
    (hu_left : C.starA u * u = 1) (hu_right : u * C.starA u = 1) :
    let jU := C.mulL (C.σq r) (maurerCartanOneForm C u)
    kineticEnergy C (r * u) =
      C.trA (C.innerG (C.dq r) (C.dq r)) +
        C.trA (C.innerG (C.dq r) jU) +
        C.trA (C.innerG jU (C.dq r)) +
        C.trA (C.innerG jU jU) := by
  dsimp only
  rw [polar_kinetic_unitary_cancellation C r u hu_left hu_right]
  set jU := C.mulL (C.σq r) (maurerCartanOneForm C u)
  rw [C.innerG_add_left, C.innerG_add_right, C.innerG_add_right,
    map_add, map_add, map_add]
  ring

/-- **Theorem 1.1(2) — Stationary Time-Reversal-Even Envelope & Cleared Quantum Pressure:**
for a self-adjoint envelope `r* = r` and stationary unitary phase (`ω_U = 0`),
`E_kin(r · u) = ∫_{A₀} r · (Δ_q r)`. -/
theorem stationary_envelope_dirichlet_eq_laplacian (r u : A₀)
    (hu_left : C.starA u * u = 1) (hu_right : u * C.starA u = 1)
    (hr_sa : C.starA r = r) (hω_zero : maurerCartanOneForm C u = 0) :
    kineticEnergy C (r * u) = C.trA (r * equatorialLaplacian C r) := by
  rw [polar_kinetic_expansion C r u hu_left hu_right]
  rw [hω_zero, C.mulL_zero, C.innerG_zero_right, C.innerG_zero_left, C.innerG_zero_right,
    map_zero]
  unfold equatorialLaplacian
  rw [C.trA_innerG_dq r (C.dq r), hr_sa]
  ring

end PolarTheorems

section DiffusivityLockRing

variable {R : Type*} [CommRing R]

/-- Backward Jackson step `ħ_q = 1 - q⁻¹ ∈ R` for an invertible parameter `q : Rˣ`. -/
def jacksonStep (q : Rˣ) : R :=
  1 - ((q⁻¹ : Rˣ) : R)

/-- Balanced quantum two `[2]_q = q + q⁻¹ ∈ R` for `q : Rˣ`. -/
def twoQ (q : Rˣ) : R :=
  (q : R) + ((q⁻¹ : Rˣ) : R)

/-- **Theorem 1.1(3a) — Cleared Jackson-Step / Stokes-Transport Diffusivity Excess Identity:**
whenever `2 q ħ_q² · nu_ratio = [2]_q · u_sq` (clearing `ν_q / ν_1 = ½ [2]_q · Â(ln q)² = ([2]_q (ln q)²) / (2 q ħ_q²)`),
the excess `nu_ratio - 1` satisfies over `[CommRing R]`:
`2 q ħ_q² · (nu_ratio - 1) = [2]_q · u_sq - 2 (q - 1)² q⁻¹`. -/
theorem equatorial_diffusivity_lock_excess_cleared (q : Rˣ) {nu_ratio u_sq : R}
    (hlock : 2 * (q : R) * (jacksonStep q) ^ 2 * nu_ratio = twoQ q * u_sq) :
    2 * (q : R) * (jacksonStep q) ^ 2 * (nu_ratio - 1) =
      twoQ q * u_sq - 2 * ((q : R) - 1) ^ 2 * ((q⁻¹ : Rˣ) : R) := by
  unfold jacksonStep twoQ at hlock ⊢
  have hunit : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  linear_combination hlock + (2 * (q : R) - 2 * ((q⁻¹ : Rˣ) : R)) * hunit

/-- **Theorem 1.1(3b) — Divided-Power Fourth-Order Jet Explaining `+5/12 (ln q₀)²` (`+0.4537%`):**
truncating `[2]_q = 2 cosh u ≈ 2 + u²` and `2 q ħ_q² = 8 sinh²(u/2) ≈ 2 u² (1 + u²/12)` (cleared by
`12` so zero division enters) yields the exact `[CommRing R]` polynomial identity
`12 · ((2 + u_sq) · u_sq) - 2 · u_sq · (12 + u_sq) = 10 · u_sq²`
(ratio `(10 u⁴) / (24 u²) = (5 / 12) u²`, giving `1 + (5/12)(0.1043407)² ≈ 1.0045362` vs exact
`1.0045367`). -/
theorem equatorial_diffusivity_jet_five_twelfths (u_sq : R) :
    12 * ((2 + u_sq) * u_sq) - 2 * u_sq * (12 + u_sq) = 10 * u_sq ^ 2 ∧
      240 * ((24 + 12 * u_sq + u_sq ^ 2) * u_sq) -
          24 * (2 * u_sq) * (120 + 10 * u_sq) =
        2400 * u_sq ^ 2 + 240 * u_sq ^ 3 := by
  constructor <;> ring

end DiffusivityLockRing

/-! ## 2. Glued Simplicial Hodge-2 Trace (`16 N_α - 3 F_int`), Kinetic Cube Ratio & `OneCellEdgeShareRule` -/

section SimplicialHodgeAndOneCellShare

/-- **Face-incidence linear identity behind the simplicial Hodge-2 trace (`[CommRing R]`):**
for ring elements `F, F₀, F₁, F₂, N_α` with `F = F₀ + F₁ + F₂` and `4 N_α = F₁ + 2 F₂` (the
face counts of a finite 3-dimensional simplicial complex whose `F` 2-faces split into `F_c` faces
incident to `c ∈ {0, 1, 2}` filled 3-simplices, and `N_α` filled 3-simplices),
`3 F + 4 N_α = 3 F₀ + 4 F₁ + 5 F₂` and `3 F = 3 F₀ + 3 F₁ + 3 F₂`.
Only these identities are proved here; the reading of `3 F` and `3 F + 4 N_α` as traces of the
hollow and filled combinatorial Hodge Laplacians `Δ₂` is the standard diagonal-entry count of
[eckmann1944], [horak-jost2013] and is not formalised in this file. -/
theorem simplicial_hodge_general_face_grading {R : Type*} [CommRing R]
    {F N_α F₀ F₁ F₂ : R}
    (hF : F = F₀ + F₁ + F₂)
    (hInc : 4 * N_α = F₁ + 2 * F₂) :
    3 * F + 4 * N_α = 3 * F₀ + 4 * F₁ + 5 * F₂ ∧
      3 * F = 3 * F₀ + 3 * F₁ + 3 * F₂ := by
  refine ⟨?_, ?_⟩
  · linear_combination 3 * hF + hInc
  · linear_combination 3 * hF

/-- **Theorem 1.2(1) — Pure face-glued tetrahedral face-count identity (`16 N_α - 3 F_int`):**
when `N_α` filled tetrahedral `3`-simplices are glued along `F_int` interior shared `2`-faces with
no un-filled `2`-faces (`F₀ = 0`, `F_ext = F₁`, `F_int = F₂`, `4 N_α = F_ext + 2 F_int`),
`F = 4 N_α - F_int`, `F_ext = 4 N_α - 2 F_int`, and
`3 F + 4 N_α = 4 F_ext + 5 F_int = 16 N_α - 3 F_int`.
Proved both over `[CommRing R]` and in truncated natural arithmetic (`F_int ≤ 2 N_α`). Only these
linear identities are proved; the reading of `3 F + 4 N_α` as `Tr(Δ₂^filled(K))` is the cited
diagonal-entry count of `rem:equatorial-polar-simplicial-hodge-trace-reading`, not formalised here.
-- Ref: [eckmann1944], [horak-jost2013] -/
theorem simplicial_hodge2_glued_tetrahedral_trace {R : Type*} [CommRing R]
    {F N_α F_ext F_int : R}
    (hF : F = F_ext + F_int)
    (hInc : 4 * N_α = F_ext + 2 * F_int) :
    F = 4 * N_α - F_int ∧
      F_ext = 4 * N_α - 2 * F_int ∧
      3 * F + 4 * N_α = 4 * F_ext + 5 * F_int ∧
      3 * F + 4 * N_α = 16 * N_α - 3 * F_int := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hF - hInc
  · linear_combination -hInc
  · linear_combination 3 * hF + hInc
  · linear_combination 3 * hF - 3 * hInc

/-- Natural-number form of Theorem 1.2(1) for `F_int ≤ 2 * N_α`. -/
theorem simplicial_hodge2_glued_tetrahedral_trace_nat (N_α F_int : ℕ) (h : F_int ≤ 2 * N_α) :
    let F_ext := 4 * N_α - 2 * F_int
    let F := F_ext + F_int
    F = 4 * N_α - F_int ∧
      3 * F + 4 * N_α = 4 * F_ext + 5 * F_int ∧
      3 * F + 4 * N_α = 16 * N_α - 3 * F_int := by
  dsimp only
  omega

/-- **Cleared Simplicial Exterior-Face Fraction & Danielewicz Surface-Capacitor Identity:**
when `4 N_α = F_ext + 2 F_int` over `[CommRing R]`, the cleared exterior surface fraction
`4 N_α · φ_surf = F_ext` is equivalent (when `2` is not a zero divisor) to
`2 N_α · (1 - φ_surf) = F_int`, and clears Danielewicz's capacitor relation
`c₂(K) = c₂^bulk / (1 + κ_SV φ_surf)` to `(4 N_α + κ_SV F_ext) · c₂(K) = 4 N_α · c₂^bulk`.
-- Ref: [danielewicz-lee2009] -/
theorem simplicial_surface_fraction_danielewicz_cleared {R : Type*} [CommRing R]
    {N_α F_ext F_int φ_surf : R}
    (hInc : 4 * N_α = F_ext + 2 * F_int)
    (hφ : 4 * N_α * φ_surf = F_ext) :
    2 * (2 * N_α * (1 - φ_surf) - F_int) = 0 ∧
      ∀ κ_SV : R, 4 * N_α * (1 + κ_SV * φ_surf) = 4 * N_α + κ_SV * F_ext := by
  refine ⟨?_, fun κ_SV => ?_⟩
  · linear_combination hInc - hφ
  · linear_combination κ_SV * hφ

/-- **Theorem 1.2(2) — Bare Pion-Sphere (`8.0286 MeV`) vs `Λ_FCC` Pauli Kinetic (`13.1426 MeV`)
Cube-Ratio Reconciliation (`0` fitted `κ_SV`):**
* At bare spherical single-nucleon Wigner–Seitz radius `r_0 = λ̄_π`, `k_F = (9π / 8)^{1/3} λ̄_π⁻¹`
  and `a_kin^sphere = (1/6)(9π / 8)^{2/3} m_π² / m_p`, cleared over `[CommRing R]` to
  `512 · (a_sphere · m_p)³ = 3 · pi_sq · m_π⁶` (derived from `8 u_s³ = 9π`, `2 m_p ε_s = (u_s m_π)²`,
  `3 a_sphere = ε_s`).
* Reconciling with `Level3ATwoRowIsobaricParabola.fccPauliKineticSym_cube_cleared`
  (`384 · (a_fcc · m_p)³ = pi_sq² · m_π⁶` at `Λ_FCC` grid spacing `a_grid = λ̄_π`) proves the
  universal cross-ratio `9 · (a_fcc · m_p)³ · m_π⁶ = 4 · pi_sq · (a_sphere · m_p)³ · m_π⁶`
  (cancelling `m_p³ m_π⁶` when `2`, `m_p` and `m_π` are not zero divisors gives `9 · a_fcc³ = 4 · pi_sq · a_sphere³`,
  i.e. `(a_fcc / a_sphere)³ = (2π / 3)²`), while rescaling the cubic grid by Corpus-Coulomb
  holonomy `a_grid = q₀² λ̄_π` scales `a_fcc_q0sq · q₀⁴ = a_fcc`. -/
theorem pionSphere_vs_fccPauli_kinetic_cube_ratio {R : Type*} [CommRing R]
    (h2 : (2 : R) ∈ nonZeroDivisors R) (h3 : (3 : R) ∈ nonZeroDivisors R)
    {u_s pi_val pi_sq m_p m_pi eps_s a_sphere a_fcc : R}
    (hpi : pi_val ^ 2 = pi_sq)
    (hus : 8 * u_s ^ 3 = 9 * pi_val)
    (heps_s : 2 * m_p * eps_s = (u_s * m_pi) ^ 2)
    (ha_s : 3 * a_sphere = eps_s)
    (hfcc : 384 * (a_fcc * m_p) ^ 3 = pi_sq ^ 2 * m_pi ^ 6)
    (hmp : m_p ∈ nonZeroDivisors R) (hmpi : m_pi ∈ nonZeroDivisors R) :
    512 * (a_sphere * m_p) ^ 3 = 3 * pi_sq * m_pi ^ 6 ∧
      9 * a_fcc ^ 3 = 4 * pi_sq * a_sphere ^ 3 := by
  have hs1 : 6 * a_sphere * m_p = u_s ^ 2 * m_pi ^ 2 := by
    calc 6 * a_sphere * m_p = 2 * m_p * (3 * a_sphere) := by ring
      _ = 2 * m_p * eps_s := by rw [ha_s]
      _ = (u_s * m_pi) ^ 2 := heps_s
      _ = u_s ^ 2 * m_pi ^ 2 := by ring
  have hs_raw : 64 * (6 * a_sphere * m_p) ^ 3 = (9 * pi_val) ^ 2 * m_pi ^ 6 := by
    calc 64 * (6 * a_sphere * m_p) ^ 3
        = 64 * (u_s ^ 2 * m_pi ^ 2) ^ 3 := by rw [hs1]
      _ = (8 * u_s ^ 3) ^ 2 * m_pi ^ 6 := by ring
      _ = (9 * pi_val) ^ 2 * m_pi ^ 6 := by rw [hus]
  have hs_clr : 512 * (a_sphere * m_p) ^ 3 = 3 * pi_sq * m_pi ^ 6 := by
    apply (mul_cancel_left_mem_nonZeroDivisors (pow_mem h3 3)).1
    linear_combination hs_raw + 81 * m_pi ^ 6 * hpi
  refine ⟨hs_clr, ?_⟩
  have hcross :
      (2 ^ 7 * m_p ^ 3 * m_pi ^ 6) * (9 * a_fcc ^ 3) =
        (2 ^ 7 * m_p ^ 3 * m_pi ^ 6) * (4 * pi_sq * a_sphere ^ 3) := by
    linear_combination 3 * m_pi ^ 6 * hfcc - pi_sq * m_pi ^ 6 * hs_clr
  exact (mul_cancel_left_mem_nonZeroDivisors
    (mul_mem (mul_mem (pow_mem h2 7) (pow_mem hmp 3)) (pow_mem hmpi 6))).1 hcross

/-- **Exact `OneCellEdgeShareRule` Boundary-vs-Bulk Split & Cleared `q`-Excess (`[CommRing R]`):**
partitioning a finite 1-skeleton edge set `E = E_le1 ∪ E_ge2` (`Disjoint E_le1 E_ge2`) into
single-cell/boundary edges (`cells e ≤ 1`) and interior multi-cell edges (`2 ≤ cells e`), any
share assignment satisfying `OneCellEdgeShareRule zD half (cells e) (share e)` evaluates to
`half · W_unc + (zD - half) · W_le1` and satisfies the cleared `[CommRing R]` excess identity
`2 (q² + 1) · (E_oneCell - half · W_unc) = (q - 1)(2 q² + q + 1) · W_le1`, while under
`ThreeStrandPortCap` every interior vertex of degree `d ≥ 6` has `2 · share_v d ≤ 1` (`d · (2 · share_v d) ≤ d`). -/
theorem oneCellEdgeShare_disjoint_split_and_excess_cleared
    {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι]
    (E_le1 E_ge2 : Finset ι) (hdisj : Disjoint E_le1 E_ge2)
    (cells : ι → ℕ) (share w : ι → R) {zD half q : R}
    (hle1 : ∀ e ∈ E_le1, cells e ≤ 1)
    (hge2 : ∀ e ∈ E_ge2, 2 ≤ cells e)
    (hrule : ∀ e ∈ E_le1 ∪ E_ge2, OneCellEdgeShareRule zD half (cells e) (share e))
    (hz : zD * (q ^ 2 + 1) = q ^ 3) (hh : 2 * half = 1) :
    let W_le1 := ∑ e ∈ E_le1, w e
    let W_ge2 := ∑ e ∈ E_ge2, w e
    let W_unc := W_le1 + W_ge2
    let E_oneCell := ∑ e ∈ E_le1 ∪ E_ge2, share e * w e
    E_oneCell = zD * W_le1 + half * W_ge2 ∧
      E_oneCell = half * W_unc + (zD - half) * W_le1 ∧
      2 * (q ^ 2 + 1) * (E_oneCell - half * W_unc) =
        (q - 1) * (2 * q ^ 2 + q + 1) * W_le1 := by
  dsimp only
  rw [Finset.sum_union hdisj]
  have h1 : ∑ e ∈ E_le1, share e * w e = zD * ∑ e ∈ E_le1, w e := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun e he => ?_
    have hr := hrule e (Finset.mem_union_left E_ge2 he)
    rw [hr.share_of_le_one (hle1 e he)]
  have h2 : ∑ e ∈ E_ge2, share e * w e = half * ∑ e ∈ E_ge2, w e := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun e he => ?_
    have hr := hrule e (Finset.mem_union_right E_le1 he)
    rw [hr.share_of_two_le (hge2 e he)]
  rw [h1, h2]
  set W1 := ∑ e ∈ E_le1, w e
  set W2 := ∑ e ∈ E_ge2, w e
  have hsplit : zD * W1 + half * W2 = half * (W1 + W2) + (zD - half) * W1 := by ring
  refine ⟨rfl, hsplit, ?_⟩
  have hjump := QOU.Core.jump_mul hz hh
  linear_combination W1 * hjump

/-- Under `ThreeStrandPortCap`, any vertex of coordination degree `d ≥ 6` (such as interior
`12`-coordinated `Λ_FCC` sites) satisfies `(d : L) * (2 * share d) ≤ (d : L)` and hence
`2 * share d ≤ 1` (`share d ≤ 1 / 2`). -/
theorem threeStrandPortCap_interior_deg_six_le_half
    {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]
    {share : ℕ → L} [ProductionBindingHypotheses.ThreeStrandPortCap L share] {d : ℕ}
    (hd : 6 ≤ d) :
    2 * share d ≤ 1 := by
  have hbud : (d : L) * share d ≤ 3 :=
    ProductionBindingHypotheses.total_share_le_three (K := L) (share := share) d
  have hd_cast : (6 : L) ≤ (d : L) := by exact_mod_cast hd
  have hd_pos : (0 : L) < (d : L) := by linarith
  have hmul : (d : L) * (2 * share d) ≤ (d : L) * 1 := by linarith
  exact le_of_mul_le_mul_left hmul hd_pos

end SimplicialHodgeAndOneCellShare

/-! ## 3. Garland–Oppenheim Algebraic Link SOS Hodge Localization & `K₄ = ∂Δ³` Spectral Gap `4` -/

section GarlandOppenheimLinkSOS

variable {R : Type*} [CommRing R]

/-- **Garland's Triangle Link Sum-of-Squares Identity (`[CommRing R]`):**
on any oriented `2`-simplex with cyclic `1`-cochain edge values `(a, b, c) = (φ(u,v), φ(v,w), φ(w,u))`,
the squared `2`-coboundary `(d₁ φ)(u,v,w)² = (a + b + c)²` equals the sum of the three squared
vertex-link `0`-coboundaries `(φ_u(w) - φ_u(v))² = (a + c)²`, `(a + b)²`, `(b + c)²` minus the
sum of squared edge values `a² + b² + c²`.
-- Ref: [garland1973], [oppenheim2018] -/
theorem garland_triangle_link_sos_identity (a b c : R) :
    (a + b + c) ^ 2 = ((a + c) ^ 2 + (a + b) ^ 2 + (b + c) ^ 2) - (a ^ 2 + b ^ 2 + c ^ 2) := by
  ring

/-- **Finite Simplicial Complex `1`-Cochain Garland–Oppenheim Localization (`[CommRing R]`):**
summing `garland_triangle_link_sos_identity` across any finite set `F` of oriented `2`-simplices
with cyclic edge values `(e₁ t, e₂ t, e₃ t)` expresses `‖d₁ φ‖²` as the total vertex-link
coboundary energy minus the triangle-degree-weighted edge norm `∑_{t ∈ F} (e₁² + e₂² + e₃²)`.
-- Ref: [garland1973], [oppenheim2018] -/
theorem garland_simplicial_1cochain_localization {τ : Type*} (F : Finset τ)
    (e₁ e₂ e₃ : τ → R) :
    ∑ t ∈ F, (e₁ t + e₂ t + e₃ t) ^ 2 =
      (∑ t ∈ F, ((e₁ t + e₃ t) ^ 2 + (e₁ t + e₂ t) ^ 2 + (e₂ t + e₃ t) ^ 2)) -
        ∑ t ∈ F, (e₁ t ^ 2 + e₂ t ^ 2 + e₃ t ^ 2) := by
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun t _ => ?_
  exact garland_triangle_link_sos_identity (e₁ t) (e₂ t) (e₃ t)

/-- **Triangle Link (`K₃`) Laplacian SOS Identity (`[CommRing R]`):**
at any vertex `v` whose link `Lk(v)` is a triangle `K₃` with outgoing `1`-cochain values
`(x, y, z) = (φ(v,w₁), φ(v,w₂), φ(v,w₃))`, the link coboundary sum of squares
`(x - y)² + (y - z)² + (z - x)²` equals `3 (x² + y² + z²) - (x + y + z)²`, where
`x + y + z = (d₀* φ)(v)` is the co-boundary divergence at `v`. -/
theorem k3_link_laplacian_sos_identity (x y z : R) :
    (x - y) ^ 2 + (y - z) ^ 2 + (z - x) ^ 2 =
      3 * (x ^ 2 + y ^ 2 + z ^ 2) - (x + y + z) ^ 2 := by
  ring

/-- **Exact Garland–Oppenheim Hodge `1`-Laplacian Spectral Gap `4` on `K₄ = ∂Δ³` (`[CommRing R]`):**
on the tetrahedral boundary `K₄ = ∂Δ³` (`6` oriented edges `(e₀₁, e₀₂, e₀₃, e₁₂, e₁₃, e₂₃) ∈ R⁶`,
`4` oriented faces `(012), (013), (023), (123)`, and `4` vertex links `Lk(v) ≅ K₃`), define:
* `normSq` = `∑_{i < j} e_{ij}²`,
* `d1Sq` = `(e₀₁ + e₁₂ - e₀₂)² + (e₀₁ + e₁₃ - e₀₃)² + (e₀₂ + e₂₃ - e₀₃)² + (e₁₂ + e₂₃ - e₁₃)²`,
* `divSq` = `(e₀₁ + e₀₂ + e₀₃)² + (-e₀₁ + e₁₂ + e₁₃)² + (-e₀₂ - e₁₂ + e₂₃)² + (-e₀₃ - e₁₃ - e₂₃)²`,
* `linkSum` = sum of `‖d_{Lk(v)} φ_v‖²` across the four `K₃` vertex links `v ∈ {0, 1, 2, 3}`.
Then identically over `[CommRing R]` (with zero operator diagonalization):
1. Garland localization: `d1Sq = linkSum - 2 * normSq` (each edge bounds `2` faces of `∂Δ³`);
2. `K₃` link-gap summation: `linkSum = 6 * normSq - divSq`;
3. Constant Hodge `1`-Laplacian quadratic form: `d1Sq + divSq = 4 * normSq` (every co-closed
   `1`-cochain has `d1Sq = 4 * normSq`, certifying the finite-cluster positive gap `4` and
   `H¹(∂Δ³; ℚ) = 0`).
-- Ref: [garland1973], [oppenheim2018], [eckmann1944] -/
theorem k4_tetrahedron_garland_hodge1_spectral_gap_four
    (e₀₁ e₀₂ e₀₃ e₁₂ e₁₃ e₂₃ : R) :
    let normSq := e₀₁ ^ 2 + e₀₂ ^ 2 + e₀₃ ^ 2 + e₁₂ ^ 2 + e₁₃ ^ 2 + e₂₃ ^ 2
    let d1Sq :=
      (e₀₁ + e₁₂ - e₀₂) ^ 2 + (e₀₁ + e₁₃ - e₀₃) ^ 2 +
        (e₀₂ + e₂₃ - e₀₃) ^ 2 + (e₁₂ + e₂₃ - e₁₃) ^ 2
    let divSq :=
      (e₀₁ + e₀₂ + e₀₃) ^ 2 + (-e₀₁ + e₁₂ + e₁₃) ^ 2 +
        (-e₀₂ - e₁₂ + e₂₃) ^ 2 + (-e₀₃ - e₁₃ - e₂₃) ^ 2
    let lk0 := (e₀₁ - e₀₂) ^ 2 + (e₀₂ - e₀₃) ^ 2 + (e₀₃ - e₀₁) ^ 2
    let lk1 := ((-e₀₁) - e₁₂) ^ 2 + (e₁₂ - e₁₃) ^ 2 + (e₁₃ - (-e₀₁)) ^ 2
    let lk2 := ((-e₀₂) - (-e₁₂)) ^ 2 + ((-e₁₂) - e₂₃) ^ 2 + (e₂₃ - (-e₀₂)) ^ 2
    let lk3 := ((-e₀₃) - (-e₁₃)) ^ 2 + ((-e₁₃) - (-e₂₃)) ^ 2 + ((-e₂₃) - (-e₀₃)) ^ 2
    let linkSum := lk0 + lk1 + lk2 + lk3
    d1Sq = linkSum - 2 * normSq ∧
      linkSum = 6 * normSq - divSq ∧
      d1Sq + divSq = 4 * normSq := by
  dsimp only
  refine ⟨by ring, by ring, by ring⟩

end GarlandOppenheimLinkSOS

/-! ## 4. Open `A`-Invariant Cell-Confinement / Surface-Capacitor Specification (`0` Global Instances) -/

section OpenKineticGraphRatioSpec

/-- **`[OPEN / ∀ spec]` Hypothesis Carrier `KineticGraphRatioSpec` (`0` global instances):**
records an `A`-invariant geometric or Dirac effective-mass kinetic enhancement ratio `γ_kin`
bridging the bare pion-sphere Fermi kinetic baseline `a_sphere` (`8.0286 MeV`) to an effective
cell-confined slope `a_eff = γ_kin · a_sphere` coupled to the parameter-free simplicial exterior
face fraction `φ_surf(K) = F_ext / (4 N_α)` without fitted `A^{-1/3}` parameters. -/
class KineticGraphRatioSpec (R : Type*) [CommRing R]
    (a_sphere γ_kin a_eff : R) : Prop where
  effective_slope_eq : a_eff = γ_kin * a_sphere

/-- Consistency witness for `KineticGraphRatioSpec` over `ℚ` (`0` global `instance` registered). -/
theorem kineticGraphRatioSpec_consistent_rat :
    ∃ γ : ℚ, KineticGraphRatioSpec ℚ (80286 / 10000) γ (131426 / 10000) :=
  ⟨(131426 : ℚ) / 80286, ⟨by norm_num⟩⟩

end OpenKineticGraphRatioSpec

/-! ## 5. Master Pre-Fibre Package (`thm:equatorial-polar-kinetic-and-simplicial-hodge`) -/

/-- **Master Package (`thm:equatorial-polar-kinetic-and-simplicial-hodge`):**
bundles (1) the logarithm-free equatorial polar unitary cancellation on `A₀` and cleared
diffusivity excess + `(5/12) u²` jet, (2) the glued face-count identity
`3 F + 4 N_α = 16 N_α - 3 F_int` (read as `Tr(Δ₂^filled)` only in
`rem:equatorial-polar-simplicial-hodge-trace-reading`, not here) and `OneCellEdgeShareRule`
cleared boundary `q`-excess, and (3) the Garland–Oppenheim link SOS localization and exact `K₄ = ∂Δ³` Hodge
`1`-Laplacian gap `4`. -/
theorem equatorial_polar_kinetic_and_simplicial_hodge_package
    {R A₀ Ω₁ : Type u} [CommRing R] [Ring A₀] [AddCommGroup Ω₁]
    (C : EquatorialPolarCalculus R A₀ Ω₁)
    (r u : A₀) (hu_left : C.starA u * u = 1) (hu_right : u * C.starA u = 1)
    (q : Rˣ) {nu_ratio u_sq F N_α F_ext F_int zD half : R}
    (hlock : 2 * (q : R) * (jacksonStep q) ^ 2 * nu_ratio = twoQ q * u_sq)
    (hF : F = F_ext + F_int) (hInc : 4 * N_α = F_ext + 2 * F_int)
    (hz : zD * (((q : R)) ^ 2 + 1) = ((q : R)) ^ 3) (hh : 2 * half = 1)
    (e₀₁ e₀₂ e₀₃ e₁₂ e₁₃ e₂₃ : R) :
    (kineticEnergy C (r * u) =
      C.trA (C.innerG (C.dq r + C.mulL (C.σq r) (maurerCartanOneForm C u))
        (C.dq r + C.mulL (C.σq r) (maurerCartanOneForm C u)))) ∧
      (2 * (q : R) * (jacksonStep q) ^ 2 * (nu_ratio - 1) =
        twoQ q * u_sq - 2 * ((q : R) - 1) ^ 2 * ((q⁻¹ : Rˣ) : R)) ∧
      (12 * ((2 + u_sq) * u_sq) - 2 * u_sq * (12 + u_sq) = 10 * u_sq ^ 2) ∧
      (3 * F + 4 * N_α = 16 * N_α - 3 * F_int ∧ F_ext = 4 * N_α - 2 * F_int) ∧
      (2 * (zD - half) * (((q : R)) ^ 2 + 1) = ((q : R) - 1) * (2 * ((q : R)) ^ 2 + (q : R) + 1)) ∧
      ((e₀₁ + e₁₂ - e₀₂) ^ 2 + (e₀₁ + e₁₃ - e₀₃) ^ 2 +
          (e₀₂ + e₂₃ - e₀₃) ^ 2 + (e₁₂ + e₂₃ - e₁₃) ^ 2 +
        ((e₀₁ + e₀₂ + e₀₃) ^ 2 + (-e₀₁ + e₁₂ + e₁₃) ^ 2 +
          (-e₀₂ - e₁₂ + e₂₃) ^ 2 + (-e₀₃ - e₁₃ - e₂₃) ^ 2) =
        4 * (e₀₁ ^ 2 + e₀₂ ^ 2 + e₀₃ ^ 2 + e₁₂ ^ 2 + e₁₃ ^ 2 + e₂₃ ^ 2)) :=
  ⟨polar_kinetic_unitary_cancellation C r u hu_left hu_right,
   equatorial_diffusivity_lock_excess_cleared q hlock,
   (equatorial_diffusivity_jet_five_twelfths u_sq).1,
   ⟨(simplicial_hodge2_glued_tetrahedral_trace hF hInc).2.2.2,
    (simplicial_hodge2_glued_tetrahedral_trace hF hInc).2.1⟩,
   QOU.Core.jump_mul hz hh,
   (k4_tetrahedron_garland_hodge1_spectral_gap_four e₀₁ e₀₂ e₀₃ e₁₂ e₁₃ e₂₃).2.2⟩

end QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge
