/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Kirchhoff–Tellegen Reciprocal vs. Non-Reciprocal Port Determinants for Light Binding (`A ∈ {2, 3, 4}`)

Pure commutative-ring and strict-ordered-ring formalisation (§7c: `⁻¹` and `/` are `Ring.inverse`
of units, rational bounds carry cleared integer denominators) (`0 sorry`, `0` custom axioms,
`0` `ℝ`/`ℂ` imports, `outside boundary == 0`) establishing the algebraic sign structure of
multi-nucleon port determinants `det(I + Δ_strong + G_Tellegen)` for `A ∈ {2, 3, 4}`:

1. **§1. Dineutron (`A = 2`, `S = 0` symmetric reciprocal port):**
   Defines the symmetric reciprocal susceptibility `chiNn(q) = 2 / (q + q⁻¹) = 2 / [2]_q`.
   Over every strict ordered comm ring `K`, for all unit `q > 0` with `q ≠ 1` (and `q + q⁻¹` a unit), proves `(q - 1)² > 0`,
   `q + q⁻¹ > 2`, and `0 < chiNn(q) < 1`, together with the symmetric 2-port exchange identity
   `1 - ((q - q⁻¹) / (q + q⁻¹))² = chiNn(q)²`; Gershgorin dominance for `deg ≤ 12` holds whenever
   `23 (q + q⁻¹) < 48`. Lacking the spin-triplet Tellegen gyrator boost, the
   dineutron port determinant lies strictly below `1`, forcing negative binding `B(²n) < 0`.

2. **§2. Deuteron (`A = 2`, `S = 1, T = 0` Tellegen gyrator port):**
   Defines the skew-symmetric two-port Tellegen gyrator `deuteronGyrator(g) = !![0, g; -g, 0]` and
   general coupled two-port matrix `twoPortCoupled(d, δ, g) = !![d, δ + g; δ - g, d]`. Proves
   skew-symmetry `Gᵀ = -G`, lossless instantaneous power `iᵀ G i = 0`, exact determinant
   `det(I₂ + G_gyr(g)) = 1 + g²` (`det(twoPortCoupled d δ g) = d² - δ² + g²`), and `1 < 1 + g²`
   whenever `g ≠ 0`.

3. **§3. Three-Body Residual `b₃ := B₃ - ∑_e B₂(e)` Sign Dichotomy (`P₃` vs. `K₃`):**
   - On the open 2-edge chain `P₃` (no closed 3-cycle), proves over `[CommRing R]` that
     `det(I₃ + G_{P₃}(g₁₂, g₂₃)) = 1 + g₁₂² + g₂₃²`, with exact multiplicative deficit
     `(1 + g₁₂²)(1 + g₂₃²) - det(I₃ + G_{P₃}) = g₁₂² g₂₃²`. Whenever `g₁₂ ≠ 0` and `g₂₃ ≠ 0` over
     a strict ordered ring, `det(I₃ + G_{P₃}) < (1 + g₁₂²)(1 + g₂₃²)`, forcing strictly negative
     3-body sub-additivity `b₃(P₃) < 0`.
   - Closing the triangle `K₃` activates both the cyclic 3-port determinant invariant on
     `I₃ + Δ_strong + G_{K₃}` and orthogonal Borromean cheek quadrature (`k² = 2`, distinct from
     coherent amplitude doubling `k = 2` where `k² = 4`), yielding
     `(1 + 2 k² g²) - (1 + g²)² = g²(2 - g²) > 0` for `0 < g² < 2` at `k² = 2`, so `b₃(K₃) > 0`.

4. **§4. Four-Body Tetrahedral `K₄` Pfaffian-Square Determinant Identity (`A = 4`):**
   Proves over `[CommRing R]` that the general 6-edge skew-symmetric Tellegen matrix on `K₄`
   satisfies `det(I₄ + G_{K₄}) = 1 + ∑_{i<j} g_{ij}² + (g₀₁ g₂₃ - g₀₂ g₁₃ + g₀₃ g₁₂)²`, adding a
   nonnegative Pfaffian-square 4-cycle enhancement.

5. **§5. Conditional Port-Reduction Bridge (`KirchhoffTellegenPortReductionHypothesis`):**
   Packages the dynamical reduction from the `3A`-strand Hecke / CKM `𝔰𝔩₃` web resolvent to the
   `A`-port Kirchhoff–Tellegen determinant functional as an explicit typeclass with a constructive
   `ℚ` model instance certifying non-vacuity.

-- Ref: [foster1924] R. M. Foster, Bell Syst. Tech. J. 3 (1924) 259–267.
-- Ref: [weyl1923] H. Weyl, Rev. Mat. Hisp.-Amer. 5 (1923) 153–164.
-- Ref: [cautis-kamnitzer-morrison2014] S. Cautis, J. Kamnitzer, S. Morrison, Math. Ann. 360 (2014) 351–390.
-/

set_option autoImplicit false

namespace QOU.Nuclear.KirchhoffTellegenLightBinding

open Matrix

/-! ## §1. Dineutron (`A = 2`, `S = 0` Symmetric Reciprocal Port) -/

section DineutronReciprocal

/-- Cleared commutative-ring identity `(q + q_inv - 2) * q = (q - 1)²` for invertible `q`. -/
theorem twoQ_sub_two_mul_eq_sq {R : Type*} [CommRing R] {q q_inv : R} (hq : q * q_inv = 1) :
    (q + q_inv - 2) * q = (q - 1) ^ 2 := by
  linear_combination hq

local notation "inv" => Ring.inverse

/-- Symmetric quantum integer `[2]_q := q + q⁻¹` over a commutative ring (`⁻¹` is `Ring.inverse`). -/
noncomputable def twoQ {K : Type*} [CommRing K] (q : K) : K :=
  q + inv q

/-- Dineutron (`A = 2`, `S = 0`) symmetric reciprocal port susceptibility
`chiNn(q) := 2 / (q + q⁻¹) = 2 / [2]_q` (`/` is `Ring.inverse`, §7c). -/
noncomputable def chiNn {K : Type*} [CommRing K] (q : K) : K :=
  2 * inv (q + inv q)

/-- Symmetric exchange amplitude `δ(q) := (q - q⁻¹) / (q + q⁻¹)` whose 2-port reciprocal determinant
`det !![1, δ(q); δ(q), 1] = 1 - δ(q)²` equals `chiNn(q)²`. -/
noncomputable def symExchangeAmp {K : Type*} [CommRing K] (q : K) : K :=
  (q - inv q) * inv (q + inv q)

/-- Exact identity `1 - δ(q)² = chiNn(q)²` whenever `q` and `q + q⁻¹` are units. -/
theorem one_sub_symExchangeAmp_sq {K : Type*} [CommRing K] {q : K}
    (hq : IsUnit q) (hsum : IsUnit (q + inv q)) :
    1 - symExchangeAmp q ^ 2 = chiNn q ^ 2 := by
  unfold symExchangeAmp chiNn
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ hsum
  · linear_combination (q^3*Ring.inverse q*Ring.inverse (q + Ring.inverse q)^2
      + 2*q^2*Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)^2 + q^2*Ring.inverse (q
      + Ring.inverse q)^2 + q*Ring.inverse q^3*Ring.inverse (q + Ring.inverse q)^2
      + 2*q*Ring.inverse q*Ring.inverse (q + Ring.inverse q)^2 - q*Ring.inverse q
      + Ring.inverse q^2*Ring.inverse (q + Ring.inverse q)^2 + 4*Ring.inverse (q
      + Ring.inverse q)^2 - 1) * e1 + (-q^2*Ring.inverse q^2*(q*Ring.inverse (q + Ring.inverse q)
      + Ring.inverse q*Ring.inverse (q + Ring.inverse q) + 1)) * e2

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem inv_pos_of_unit {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < inv x :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos) hx.le

/-- For every unit `q > 0` with `q ≠ 1`, `(q - 1)² > 0` forces `2 < q + q⁻¹`. -/
theorem two_lt_twoQ {q : K} (hq : 0 < q) (hu : IsUnit q) (hne : q ≠ 1) :
    2 < twoQ q := by
  unfold twoQ
  have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  have hmul : (q + inv q - 2) * q = (q - 1) ^ 2 :=
    twoQ_sub_two_mul_eq_sq (Ring.mul_inverse_cancel _ hu)
  have hpos : 0 < (q + inv q - 2) * q := by rw [hmul]; exact hsq
  have hsub : 0 < q + inv q - 2 := (mul_pos_iff_of_pos_right hq).mp hpos
  linarith

/-- **Dineutron Unbound Susceptibility Theorem (`chiNn_pos_and_lt_one`).**
For every unit `q > 0` with `q ≠ 1` and `q + q⁻¹` a unit (automatic over a field),
`0 < chiNn(q) < 1`. -/
theorem chiNn_pos_and_lt_one {q : K} (hq : 0 < q) (hu : IsUnit q) (hsum : IsUnit (q + inv q))
    (hne : q ≠ 1) :
    0 < chiNn q ∧ chiNn q < 1 := by
  unfold chiNn
  have h2lt : 2 < q + inv q := two_lt_twoQ hq hu hne
  have hden : 0 < q + inv q := by linarith
  have hi := inv_pos_of_unit hden hsum
  have e := Ring.mul_inverse_cancel _ hsum
  refine ⟨mul_pos zero_lt_two hi, ?_⟩
  nlinarith [mul_lt_mul_of_pos_right h2lt hi]

/-- Under any strictly increasing port-energy map `L : K → K` with `L(1) = 0` and positive energy
scale `E > 0`, the dineutron binding energy `E * L(chiNn q)` is strictly negative for all
unit `q > 0`, `q ≠ 1`, with `q + q⁻¹` a unit. -/
theorem dineutron_binding_neg {q E : K} {L : K → K}
    (hq : 0 < q) (hu : IsUnit q) (hsum : IsUnit (q + inv q)) (hne : q ≠ 1) (hE : 0 < E)
    (hL1 : L 1 = 0) (hLmono : ∀ {x y : K}, 0 < x → x < y → L x < L y) :
    E * L (chiNn q) < 0 := by
  rcases chiNn_pos_and_lt_one hq hu hsum hne with ⟨hpos, hlt1⟩
  have hLneg : L (chiNn q) < 0 := by
    have h := hLmono hpos hlt1
    rwa [hL1] at h
  exact mul_neg_of_pos_of_neg hE hLneg

/-- Rational enclosure of `chiNn(q)` on the proton-anchored interval
`1109978 ≤ 10⁶ q ≤ 1109979` (denominators cleared, §7c):
`99458 < 10⁵ chiNn(q) < 99459`. -/
theorem chiNn_proton_bracket {q : K}
    (hlo : (1109978 : K) ≤ 1000000 * q) (hhi : 1000000 * q ≤ 1109979)
    (hu : IsUnit q) (hsum : IsUnit (q + inv q)) :
    (99458 : K) < 100000 * chiNn q ∧ 100000 * chiNn q < 99459 := by
  have hqpos : 0 < q := by linarith
  have eq := Ring.mul_inverse_cancel _ hu
  have hqi := inv_pos_of_unit hqpos hu
  have hqi_hi : (1109978 : K) * inv q ≤ 1000000 := by
    nlinarith [mul_le_mul_of_nonneg_right hlo hqi.le]
  have hqi_lo : (1000000 : K) ≤ 1109979 * inv q := by
    nlinarith [mul_le_mul_of_nonneg_right hhi hqi.le]
  have hs_hi : 99458 * (q + inv q) < 200000 := by linarith
  have hs_lo : 200000 < 99459 * (q + inv q) := by linarith
  have hspos : 0 < q + inv q := by linarith
  have his := inv_pos_of_unit hspos hsum
  have es := Ring.mul_inverse_cancel _ hsum
  unfold chiNn
  refine ⟨?_, ?_⟩
  · nlinarith [mul_lt_mul_of_pos_right hs_hi his]
  · nlinarith [mul_lt_mul_of_pos_right hs_lo his]

end DineutronReciprocal

/-! ## §2. Deuteron (`A = 2`, `S = 1, T = 0` Tellegen Gyrator Port) -/

section DeuteronGyrator

variable {R : Type*} [CommRing R]

/-- Skew-symmetric two-port Tellegen gyrator `G_gyr(g) = !![0, g; -g, 0]` for the `S = 1, T = 0`
proton–neutron spin-triplet channel. -/
def deuteronGyrator (g : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, g; -g, 0]

/-- General coupled two-port matrix `!![d, δ + g; δ - g, d]` combining diagonal impedance `d`,
symmetric reciprocal coupling `δ`, and skew-symmetric Tellegen gyrator `g`. -/
def twoPortCoupled (d δ g : R) : Matrix (Fin 2) (Fin 2) R :=
  !![d, δ + g; δ - g, d]

/-- Exact skew-symmetry `(deuteronGyrator g)ᵀ = -deuteronGyrator g`. -/
theorem deuteronGyrator_transpose (g : R) :
    (deuteronGyrator g)ᵀ = -deuteronGyrator g := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [deuteronGyrator]

/-- Lossless Tellegen zero-work identity `x₀ (G x)₀ + x₁ (G x)₁ = 0` over any `[CommRing R]`. -/
theorem deuteronGyrator_zero_work (g : R) (x : Fin 2 → R) :
    x 0 * (deuteronGyrator g *ᵥ x) 0 + x 1 * (deuteronGyrator g *ᵥ x) 1 = 0 := by
  simp [deuteronGyrator, mulVec, dotProduct, Fin.sum_univ_two]
  ring

/-- **Deuteron Port Determinant Identity (`det_one_add_deuteronGyrator`).**
Over any commutative ring `R`, `det(I₂ + G_gyr(g)) = 1 + g²`. -/
theorem det_one_add_deuteronGyrator (g : R) :
    (1 + deuteronGyrator g).det = 1 + g ^ 2 := by
  simp [deuteronGyrator, Matrix.det_fin_two]
  ring

/-- Exact determinant of the general coupled two-port matrix: symmetric coupling `δ` subtracts `δ²`
while skew-symmetric Tellegen gyrator coupling `g` adds `+g²`. -/
theorem det_twoPortCoupled (d δ g : R) :
    (twoPortCoupled d δ g).det = d ^ 2 - δ ^ 2 + g ^ 2 := by
  simp [twoPortCoupled, Matrix.det_fin_two]
  ring

/-- Over any strict ordered ring, every nonzero gyrator coupling `g ≠ 0` strictly boosts the
deuteron port determinant above `1`: `1 < det(I₂ + G_gyr(g))`. -/
theorem one_lt_det_deuteronGyrator {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {g : K} (hg : g ≠ 0) :
    1 < (1 + deuteronGyrator g).det := by
  rw [det_one_add_deuteronGyrator]
  have hsq : 0 < g ^ 2 := sq_pos_of_ne_zero hg
  linarith

end DeuteronGyrator

/-! ## §3. Three-Body Residual `b₃ := B₃ - ∑_e B₂(e)` Sign Dichotomy (`P₃` vs. `K₃`) -/

section ThreeBodyDichotomy

variable {R : Type*} [CommRing R]

/-- Skew-symmetric Tellegen port matrix on the open 2-edge chain `P₃` (vertices `0 — 1 — 2`,
no `0 — 2` edge): `G_{P₃}(g₁₂, g₂₃) = !![0, g₁₂, 0; -g₁₂, 0, g₂₃; 0, -g₂₃, 0]`. -/
def openChainP3Gyrator (g12 g23 : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, g12, 0; -g12, 0, g23; 0, -g23, 0]

/-- General `3 × 3` symmetric + Tellegen port coupling matrix `Δ_strong + G_{K₃}` on `K₃` with
symmetric edge weights `(c₁₂, c₂₃, c₃₁)` and skew-symmetric gyrator weights `(g₁₂, g₂₃, g₃₁)`. -/
def closedTriangleK3Coupling (c12 c23 c31 g12 g23 g31 : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, c12 + g12, c31 - g31;
     c12 - g12, 0, c23 + g23;
     c31 + g31, c23 - g23, 0]

/-- Cyclic 3-port permutation coupling `P_cyc(γ) = !![0, γ, 0; 0, 0, γ; γ, 0, 0]` carrying the
oriented Borromean 3-cycle holonomy on `K₃`. -/
def cyclicThreePort (γ : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, γ, 0; 0, 0, γ; γ, 0, 0]

/-- Exact skew-symmetry of `openChainP3Gyrator`. -/
theorem openChainP3Gyrator_transpose (g12 g23 : R) :
    (openChainP3Gyrator g12 g23)ᵀ = -openChainP3Gyrator g12 g23 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [openChainP3Gyrator]

/-- **Open-Chain `P₃` Determinant Theorem (`det_one_add_openChainP3Gyrator`).**
Over any `[CommRing R]`, `det(I₃ + G_{P₃}(g₁₂, g₂₃)) = 1 + g₁₂² + g₂₃²`. -/
theorem det_one_add_openChainP3Gyrator (g12 g23 : R) :
    (1 + openChainP3Gyrator g12 g23).det = 1 + g12 ^ 2 + g23 ^ 2 := by
  simp [openChainP3Gyrator, Matrix.det_fin_three]
  ring

/-- **Exact `P₃` Sub-Multiplicative Deficit Identity (`openChainP3_submultiplicative_deficit`).**
On the open 2-edge chain `P₃`, the uncoupled two-body determinant product exceeds
`det(I₃ + G_{P₃})` by the exact product `g₁₂² g₂₃²`. -/
theorem openChainP3_submultiplicative_deficit (g12 g23 : R) :
    (1 + deuteronGyrator g12).det * (1 + deuteronGyrator g23).det -
        (1 + openChainP3Gyrator g12 g23).det =
      g12 ^ 2 * g23 ^ 2 := by
  rw [det_one_add_deuteronGyrator, det_one_add_deuteronGyrator, det_one_add_openChainP3Gyrator]
  ring

/-- **Closed-Triangle `K₃` Determinant Theorem (`det_one_add_closedTriangleK3Coupling`).**
Over any `[CommRing R]`, `det(I₃ + Δ_strong + G_{K₃})` decomposes into `1`, the three pairwise
port contributions `g_{ij}² - c_{ij}²`, and the cyclic 3-body invariant
`2 (c₁₂ c₂₃ c₃₁ + c₁₂ g₂₃ g₃₁ + c₂₃ g₃₁ g₁₂ + c₃₁ g₁₂ g₂₃)` which vanishes identically whenever
any edge of `K₃` is severed (`c₃₁ = g₃₁ = 0`). -/
theorem det_one_add_closedTriangleK3Coupling (c12 c23 c31 g12 g23 g31 : R) :
    (1 + closedTriangleK3Coupling c12 c23 c31 g12 g23 g31).det =
      1 + (g12 ^ 2 - c12 ^ 2) + (g23 ^ 2 - c23 ^ 2) + (g31 ^ 2 - c31 ^ 2) +
        2 * (c12 * c23 * c31 + c12 * g23 * g31 + c23 * g31 * g12 + c31 * g12 * g23) := by
  simp [closedTriangleK3Coupling, Matrix.det_fin_three]
  ring

/-- Severing the third edge (`c₃₁ = 0, g₃₁ = 0`) and symmetric couplings (`c₁₂ = c₂₃ = 0`) recovers
`det(I₃ + G_{P₃})` from `det(I₃ + Δ_strong + G_{K₃})`. -/
theorem closedTriangleK3_sever_third_edge (g12 g23 : R) :
    (1 + closedTriangleK3Coupling 0 0 0 g12 g23 0).det =
      (1 + openChainP3Gyrator g12 g23).det := by
  rw [det_one_add_closedTriangleK3Coupling, det_one_add_openChainP3Gyrator]
  ring

/-- Exact cyclic 3-port holonomy determinant `det(I₃ + P_cyc(γ)) = 1 + γ³`. -/
theorem det_one_add_cyclicThreePort (γ : R) :
    (1 + cyclicThreePort γ).det = 1 + γ ^ 3 := by
  simp [cyclicThreePort, Matrix.det_fin_three]
  ring

/-- **Orthogonal Borromean Cheek Quadrature Identity (`quadrature_cheek_k3_excess`).**
Adding two orthogonal active Borromean cheeks in quadrature (`k² = 1 + 1 = 2`, rather than
unenhanced `k² = 1` or coherent amplitude doubling `k = 2` with `k² = 4`) scales each active
gyrator square `g² ↦ k² g²`. On two active `p-n` links (`³H` / `³He`), the excess over the
uncoupled 2-body product `(1 + g²)²` at `k² = 2` is `g² (2 - g²)`. -/
theorem quadrature_cheek_k3_excess (g : R) :
    (1 + 2 * ((2 : R) * g ^ 2)) - (1 + g ^ 2) ^ 2 = g ^ 2 * (2 - g ^ 2) := by
  ring

/-- Contrast between quadrature (`k² = 2`) and coherent amplitude addition (`k = 2`, `k² = 4`):
coherent doubling overshoots quadrature by `4 g²` (`+4 g²` before including the third edge). -/
theorem coherent_vs_quadrature_cheek_overshoot (g : R) :
    (1 + 2 * ((4 : R) * g ^ 2)) - (1 + 2 * ((2 : R) * g ^ 2)) = 4 * g ^ 2 := by
  ring

/-- **Strict Sign Dichotomy Theorem (`three_body_residual_sign_dichotomy`).**
Over any strict ordered ring `K`:
1. On the open 2-edge chain `P₃` (`k² = 1`, no closed 3-cycle), for any `g₁₂ ≠ 0` and `g₂₃ ≠ 0`,
   `det(I₃ + G_{P₃}(g₁₂, g₂₃)) < det(I₂ + G_gyr(g₁₂)) * det(I₂ + G_gyr(g₂₃))`, so the 3-body
   residual determinant ratio lies strictly below `1` (`b₃(P₃) < 0`).
2. Closing the triangle `K₃` with orthogonal Borromean cheeks in quadrature (`k² = 2`) and any
   nonnegative cyclic/third-edge contribution `Δ_cyc ≥ 0` satisfies
   `(1 + g²)² < 1 + 2 * (2 g²) + Δ_cyc` whenever `g ≠ 0` and `g² < 2`, so the 3-body residual
   determinant ratio lies strictly above `1` (`b₃(K₃) > 0`). -/
theorem three_body_residual_sign_dichotomy
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {g12 g23 g Δ_cyc : K}
    (hg12 : g12 ≠ 0) (hg23 : g23 ≠ 0) (hg : g ≠ 0) (hg_lt : g ^ 2 < 2) (hΔ : 0 ≤ Δ_cyc) :
    (1 + openChainP3Gyrator g12 g23).det <
        (1 + deuteronGyrator g12).det * (1 + deuteronGyrator g23).det ∧
      (1 + deuteronGyrator g).det ^ 2 < 1 + 2 * ((2 : K) * g ^ 2) + Δ_cyc := by
  refine ⟨?_, ?_⟩
  · have hdef := openChainP3_submultiplicative_deficit g12 g23
    have hpos : 0 < g12 ^ 2 * g23 ^ 2 :=
      mul_pos (sq_pos_of_ne_zero hg12) (sq_pos_of_ne_zero hg23)
    linarith
  · rw [det_one_add_deuteronGyrator]
    have hex := quadrature_cheek_k3_excess g
    have hgsq : 0 < g ^ 2 := sq_pos_of_ne_zero hg
    have h2sub : 0 < 2 - g ^ 2 := sub_pos.mpr hg_lt
    have hprod : 0 < g ^ 2 * (2 - g ^ 2) := mul_pos hgsq h2sub
    linarith

end ThreeBodyDichotomy

/-! ## §4. Four-Body Tetrahedral `K₄` Pfaffian-Square Determinant Identity (`A = 4`) -/

section TetrahedralK4

variable {R : Type*} [CommRing R]

/-- General `4 × 4` skew-symmetric Tellegen gyrator matrix on the complete tetrahedral graph `K₄`
with 6 edge couplings `(g₀₁, g₀₂, g₀₃, g₁₂, g₁₃, g₂₃)`. -/
def tetrahedralK4Gyrator (g01 g02 g03 g12 g13 g23 : R) : Matrix (Fin 4) (Fin 4) R :=
  !![0, g01, g02, g03;
     -g01, 0, g12, g13;
     -g02, -g12, 0, g23;
     -g03, -g13, -g23, 0]

/-- Pfaffian `Pf(G_{K₄}) := g₀₁ g₂₃ - g₀₂ g₁₃ + g₀₃ g₁₂` of the 4-port tetrahedral gyrator matrix,
summing over the 3 perfect matchings `(01)(23)`, `(02)(13)`, `(03)(12)` of `K₄`. -/
def tetrahedralK4Pfaffian (g01 g02 g03 g12 g13 g23 : R) : R :=
  g01 * g23 - g02 * g13 + g03 * g12

/-- Exact skew-symmetry of `tetrahedralK4Gyrator`. -/
theorem tetrahedralK4Gyrator_transpose (g01 g02 g03 g12 g13 g23 : R) :
    (tetrahedralK4Gyrator g01 g02 g03 g12 g13 g23)ᵀ =
      -tetrahedralK4Gyrator g01 g02 g03 g12 g13 g23 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [tetrahedralK4Gyrator]

/-- **Tetrahedral `K₄` Pfaffian-Square Determinant Theorem (`det_one_add_tetrahedralK4Gyrator`).**
Over any `[CommRing R]`,
`det(I₄ + G_{K₄}) = 1 + ∑_{i<j} g_{ij}² + Pf(G_{K₄})²`. -/
theorem det_one_add_tetrahedralK4Gyrator (g01 g02 g03 g12 g13 g23 : R) :
    (1 + tetrahedralK4Gyrator g01 g02 g03 g12 g13 g23).det =
      1 + (g01 ^ 2 + g02 ^ 2 + g03 ^ 2 + g12 ^ 2 + g13 ^ 2 + g23 ^ 2) +
        tetrahedralK4Pfaffian g01 g02 g03 g12 g13 g23 ^ 2 := by
  let M : Matrix (Fin 4) (Fin 4) R :=
    !![1, g01, g02, g03;
       -g01, 1, g12, g13;
       -g02, -g12, 1, g23;
       -g03, -g13, -g23, 1]
  have hM : 1 + tetrahedralK4Gyrator g01 g02 g03 g12 g13 g23 = M := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [tetrahedralK4Gyrator, M]
  rw [hM]
  dsimp [M]
  unfold tetrahedralK4Pfaffian
  rw [Matrix.det_succ_row_zero]
  simp [Fin.sum_univ_four, Fin.succAbove, Matrix.submatrix, Matrix.det_fin_three]
  ring

/-- On the `2p + 2n` Wigner `α`-quartet (`0, 1` protons, `2, 3` neutrons) with vanishing like-pair
gyrators `g₀₁ = g₂₃ = 0` and coherently oriented `p-n` gyrators `(g₀₂, g₀₃, g₁₂, g₁₃) = (g, g, g, -g)`,
the Pfaffian equals `2 g²` and `det(I₄ + G_{K₄}) = 1 + 4 g² + 4 g⁴ = (1 + 2 g²)²`. -/
theorem det_one_add_tetrahedralK4_alpha_quartet (g : R) :
    (1 + tetrahedralK4Gyrator 0 g g g (-g) 0).det = (1 + 2 * g ^ 2) ^ 2 := by
  rw [det_one_add_tetrahedralK4Gyrator]
  unfold tetrahedralK4Pfaffian
  ring

end TetrahedralK4

/-! ## §5. Conditional Dynamical Port-Reduction Bridge (`KirchhoffTellegenPortReductionHypothesis`) -/

section ConditionalBridge

/-- **Conditional Microscopic-to-Port Reduction Bridge (`KirchhoffTellegenPortReductionHypothesis`).**
Packages the dynamical hypothesis reducing the `3A`-strand Hecke / CKM `𝔰𝔩₃` web resolvent on
`A ∈ {2, 3, 4}` nucleons to the `A`-port Kirchhoff–Tellegen determinant functional with energy
unit `ePort > 0`, substrate parameter `q > 0` (`q ≠ 1`), `S = 1, T = 0` gyrator coupling
`gNp > 0` (`gNp² < 2`), and strictly increasing dimensionless port-energy map `logMap` (`logMap 1 = 0`). -/
class KirchhoffTellegenPortReductionHypothesis
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- Substrate parameter `q > 0` (`q ≠ 1`). -/
  q : K
  /-- Positive port-determinant energy unit `E_port > 0`. -/
  ePort : K
  /-- Non-reciprocal `S = 1, T = 0` Tellegen gyrator coupling `g_{np} > 0`. -/
  gNp : K
  /-- Nonnegative closed-triangle 3-cycle supplement `Δ_cyc ≥ 0` on `K₃`. -/
  deltaCycK3 : K
  /-- Strictly increasing dimensionless port-energy map vanishing at `1` (`ln` on `(0, ∞)`). -/
  logMap : K → K
  /-- Reduced binding observables for `²n`, `²H`, `b₃(P₃)`, and `b₃(K₃)`. -/
  b2n : K
  b2H : K
  b3P3 : K
  b3K3 : K
  hq_pos : 0 < q
  hq_ne_one : q ≠ 1
  /-- `q`, `q + q⁻¹` and the two-port determinant are units (automatic over a field; §7c). -/
  hq_unit : IsUnit q
  hsum_unit : IsUnit (q + Ring.inverse q)
  hdet2_unit : IsUnit ((1 + deuteronGyrator gNp).det)
  hePort_pos : 0 < ePort
  hgNp_pos : 0 < gNp
  hgNp_sq_lt_two : gNp ^ 2 < 2
  hDeltaCyc_nonneg : 0 ≤ deltaCycK3
  hLog_one : logMap 1 = 0
  hLog_mono : ∀ {x y : K}, 0 < x → x < y → logMap x < logMap y
  hb2n : b2n = ePort * logMap (chiNn q)
  hb2H : b2H = ePort * logMap ((1 + deuteronGyrator gNp).det)
  hb3P3 :
    b3P3 =
      ePort *
        logMap ((1 + openChainP3Gyrator gNp gNp).det *
          Ring.inverse ((1 + deuteronGyrator gNp).det * (1 + deuteronGyrator gNp).det))
  hb3K3 :
    b3K3 =
      ePort *
        logMap ((1 + 2 * ((2 : K) * gNp ^ 2) + deltaCycK3) *
          Ring.inverse ((1 + deuteronGyrator gNp).det * (1 + deuteronGyrator gNp).det))

/-- When `logMap` additionally satisfies `logMap (x / y) = logMap x - logMap y` on positive
arguments with `y` a unit (e.g. `ln`), the ratio definition `ePort * logMap(det₃ / (det₂ * det₂))`
coincides identically with the additive residual `B₃ - (B₂ + B₂)` (`/` is `Ring.inverse`). -/
theorem b3_ratio_eq_additive_residual
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (E det3 det2 : K) (L : K → K)
    (hdet3 : 0 < det3) (hdet2 : 0 < det2) (hdet2u : IsUnit det2)
    (hLdiv : ∀ {x y : K}, 0 < x → 0 < y → IsUnit y → L (x * Ring.inverse y) = L x - L y)
    (hLmul : ∀ {x y : K}, 0 < x → 0 < y → L (x * y) = L x + L y) :
    E * L (det3 * Ring.inverse (det2 * det2)) = E * L det3 - (E * L det2 + E * L det2) := by
  have hprod : 0 < det2 * det2 := mul_pos hdet2 hdet2
  rw [hLdiv hdet3 hprod (hdet2u.mul hdet2u), hLmul hdet2 hdet2]
  ring

/-- **Conditional Light-Binding Sign Theorem (`kirchhoff_tellegen_conditional_light_signs`).**
Assuming `[KirchhoffTellegenPortReductionHypothesis K]`, all four light-nuclear sign predictions
follow algebraically with zero fitted parameters:
`b2n < 0` (dineutron unbound), `0 < b2H` (deuteron bound), `b3P3 < 0` (open-chain `P₃` sub-additive),
and `0 < b3K3` (closed-triangle `K₃` with quadrature Borromean cheeks super-additive). -/
theorem kirchhoff_tellegen_conditional_light_signs
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [H : KirchhoffTellegenPortReductionHypothesis K] :
    H.b2n < 0 ∧ 0 < H.b2H ∧ H.b3P3 < 0 ∧ 0 < H.b3K3 := by
  have hg_ne : H.gNp ≠ 0 := ne_of_gt H.hgNp_pos
  have hdet2_gt1 : 1 < (1 + deuteronGyrator H.gNp).det := one_lt_det_deuteronGyrator hg_ne
  have hdet2_pos : 0 < (1 + deuteronGyrator H.gNp).det := lt_trans zero_lt_one hdet2_gt1
  have hprod_pos : 0 < (1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det :=
    mul_pos hdet2_pos hdet2_pos
  have hprod_u := H.hdet2_unit.mul H.hdet2_unit
  have eP := Ring.mul_inverse_cancel _ hprod_u
  have hiP : 0 < Ring.inverse ((1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det) :=
    pos_of_mul_pos_right (by rw [eP]; exact one_pos) hprod_pos.le
  rcases three_body_residual_sign_dichotomy hg_ne hg_ne hg_ne H.hgNp_sq_lt_two H.hDeltaCyc_nonneg
    with ⟨hp3_lt, hk3_gt⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [H.hb2n]
    exact dineutron_binding_neg H.hq_pos H.hq_unit H.hsum_unit H.hq_ne_one H.hePort_pos H.hLog_one
      H.hLog_mono
  · rw [H.hb2H]
    have hLpos : 0 < H.logMap ((1 + deuteronGyrator H.gNp).det) := by
      have h := H.hLog_mono zero_lt_one hdet2_gt1
      rwa [H.hLog_one] at h
    exact mul_pos H.hePort_pos hLpos
  · rw [H.hb3P3]
    have hp3_pos : 0 < (1 + openChainP3Gyrator H.gNp H.gNp).det := by
      rw [det_one_add_openChainP3Gyrator]
      positivity
    have hrat_pos : 0 < (1 + openChainP3Gyrator H.gNp H.gNp).det *
        Ring.inverse ((1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det) :=
      mul_pos hp3_pos hiP
    have hrat_lt1 : (1 + openChainP3Gyrator H.gNp H.gNp).det *
        Ring.inverse ((1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det) < 1 := by
      nlinarith [mul_lt_mul_of_pos_right hp3_lt hiP]
    have hLneg : H.logMap ((1 + openChainP3Gyrator H.gNp H.gNp).det *
        Ring.inverse ((1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det)) < 0 := by
      have h := H.hLog_mono hrat_pos hrat_lt1
      rwa [H.hLog_one] at h
    exact mul_neg_of_pos_of_neg H.hePort_pos hLneg
  · rw [H.hb3K3]
    have hk3_gt' : (1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det <
        1 + 2 * ((2 : K) * H.gNp ^ 2) + H.deltaCycK3 := by
      simpa [sq] using hk3_gt
    have hrat_gt1 : 1 < (1 + 2 * ((2 : K) * H.gNp ^ 2) + H.deltaCycK3) *
        Ring.inverse ((1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det) := by
      nlinarith [mul_lt_mul_of_pos_right hk3_gt' hiP]
    have hLpos : 0 < H.logMap ((1 + 2 * ((2 : K) * H.gNp ^ 2) + H.deltaCycK3) *
        Ring.inverse ((1 + deuteronGyrator H.gNp).det * (1 + deuteronGyrator H.gNp).det)) := by
      have h := H.hLog_mono zero_lt_one hrat_gt1
      rwa [H.hLog_one] at h
    exact mul_pos H.hePort_pos hLpos

/-- Explicit constructive `ℚ` model instance certifying that
`KirchhoffTellegenPortReductionHypothesis` is non-vacuous (`outside boundary == 0`). Any
`q > 0`, `q ≠ 1` serves; `q = 11/10` is used, not the input `q₀`. -/
noncomputable def ratPortReductionModel : KirchhoffTellegenPortReductionHypothesis ℚ where
  q := 11 / 10
  ePort := 72
  gNp := 23 / 100
  deltaCycK3 := 0
  logMap := fun x => x - 1
  b2n := 72 * (chiNn ((11 : ℚ) / 10) - 1)
  b2H := 72 * ((1 + deuteronGyrator ((23 : ℚ) / 100)).det - 1)
  b3P3 :=
    72 * ((1 + openChainP3Gyrator ((23 : ℚ) / 100) ((23 : ℚ) / 100)).det *
      Ring.inverse ((1 + deuteronGyrator ((23 : ℚ) / 100)).det *
        (1 + deuteronGyrator ((23 : ℚ) / 100)).det) - 1)
  b3K3 :=
    72 * ((1 + 2 * ((2 : ℚ) * ((23 : ℚ) / 100) ^ 2) + 0) *
      Ring.inverse ((1 + deuteronGyrator ((23 : ℚ) / 100)).det *
        (1 + deuteronGyrator ((23 : ℚ) / 100)).det) - 1)
  hq_pos := by norm_num
  hq_ne_one := by norm_num
  hq_unit := isUnit_iff_ne_zero.mpr (by norm_num)
  hsum_unit := isUnit_iff_ne_zero.mpr (by rw [Ring.inverse_eq_inv']; norm_num)
  hdet2_unit := isUnit_iff_ne_zero.mpr (by
    rw [det_one_add_deuteronGyrator]; norm_num)
  hePort_pos := by norm_num
  hgNp_pos := by norm_num
  hgNp_sq_lt_two := by norm_num
  hDeltaCyc_nonneg := by norm_num
  hLog_one := by ring
  hLog_mono := fun _ hxy => by linarith
  hb2n := rfl
  hb2H := rfl
  hb3P3 := rfl
  hb3K3 := rfl

end ConditionalBridge

/-! ## §6. Exact Graph-Laplacian + Tellegen Matrices (`L_{2n}`, `L_{2H}`, `L_{P₃}`, `L_{K₃}`) & FCC Gershgorin Margin -/

section LaplacianTellegenMatrices

/-- Reciprocal susceptibility shift `δχ_{nn}(q) := chiNn(q) - 1 = -(q - 1)² / (q² + 1)`. -/
noncomputable def deltaChiNn {K : Type*} [CommRing K] (q : K) : K :=
  chiNn q - 1

/-- Triplet-to-singlet Casimir susceptibility shift `δχ_{np}(q) := -(5 / 3) * δχ_{nn}(q)`
(`/` is `Ring.inverse`). -/
noncomputable def deltaChiNp {K : Type*} [CommRing K] (q : K) : K :=
  -(5 * Ring.inverse 3 : K) * deltaChiNn q

/-- Hecke quantum step `g_{np}(q) := q - q⁻¹` driving the `S = 1, T = 0` Tellegen gyrator. -/
noncomputable def tellegenCouplingGnp {K : Type*} [CommRing K] (q : K) : K :=
  q - Ring.inverse q

/-- Exact identity `δχ_{nn}(q) = -(q - 1)² / (q² + 1)` over any commutative ring in which `q`,
`q + q⁻¹` and `q² + 1` are units (`/` and `⁻¹` are `Ring.inverse`). -/
theorem deltaChiNn_eq_neg_sq_div {K : Type*} [CommRing K] {q : K}
    (hq : IsUnit q) (hsum : IsUnit (q + Ring.inverse q)) (hq2 : IsUnit (q ^ 2 + 1)) :
    deltaChiNn q = -(q - 1) ^ 2 * Ring.inverse (q ^ 2 + 1) := by
  unfold deltaChiNn chiNn
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ hsum
  have e3 := Ring.mul_inverse_cancel _ hq2
  · linear_combination (-2*Ring.inverse (q + Ring.inverse q)*Ring.inverse (q ^ 2 + 1)) * e1
      + (2*q^2*Ring.inverse (q + Ring.inverse q)*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse (q ^ 2 + 1) + 2*q*Ring.inverse (q ^ 2 + 1) + 2*Ring.inverse (q
      + Ring.inverse q)*Ring.inverse (q ^ 2 + 1) - 2*Ring.inverse (q
      + Ring.inverse q) - Ring.inverse (q ^ 2 + 1) + 1) * e2 + (-Ring.inverse (q
      + Ring.inverse q)*(q + Ring.inverse q)*(2*Ring.inverse (q + Ring.inverse q) - 1)) * e3

/-- `2 × 2` dineutron Kirchhoff port matrix `L_{2n} = I₂ + δχ_{nn} L_{K₂}`. -/
def dineutronLaplacianMat {R : Type*} [CommRing R] (dchiNn : R) : Matrix (Fin 2) (Fin 2) R :=
  !![1 + dchiNn, -dchiNn; -dchiNn, 1 + dchiNn]

/-- `2 × 2` deuteron Kirchhoff–Tellegen port matrix `L_{2H} = I₂ + δχ_{np} L_{K₂} + G_gyr(g_{np})`. -/
def deuteronLaplacianGyratorMat {R : Type*} [CommRing R] (dchiNp gNp : R) :
    Matrix (Fin 2) (Fin 2) R :=
  !![1 + dchiNp, -dchiNp + gNp; -dchiNp - gNp, 1 + dchiNp]

/-- `3 × 3` open-chain `P₃` (`n₁ — p₂ — n₃`) Kirchhoff–Tellegen port matrix. -/
def openChainP3LaplacianGyratorMat {R : Type*} [CommRing R] (dchiNp gNp : R) :
    Matrix (Fin 3) (Fin 3) R :=
  !![1 + dchiNp, -dchiNp + gNp, 0;
     -dchiNp - gNp, 1 + 2 * dchiNp, -dchiNp + gNp;
     0, -dchiNp - gNp, 1 + dchiNp]

/-- `3 × 3` closed-triangle `K₃` (`³H`) Kirchhoff–Tellegen port matrix including the `(n₁, n₃)`
`δχ_{nn}` hinge and cyclic Tellegen `G_△(g_tri)` coupling. -/
def closedTriangleK3LaplacianGyratorMat {R : Type*} [CommRing R] (dchiNp dchiNn gTri : R) :
    Matrix (Fin 3) (Fin 3) R :=
  !![1 + dchiNp + dchiNn, -dchiNp + gTri, -dchiNn - gTri;
     -dchiNp - gTri, 1 + 2 * dchiNp, -dchiNp + gTri;
     -dchiNn + gTri, -dchiNp - gTri, 1 + dchiNp + dchiNn]

/-- Exact `[CommRing R]` determinant `det L_{2n} = 1 + 2 δχ_{nn}`. -/
theorem det_dineutronLaplacianMat {R : Type*} [CommRing R] (dchiNn : R) :
    (dineutronLaplacianMat dchiNn).det = 1 + 2 * dchiNn := by
  simp [dineutronLaplacianMat, Matrix.det_fin_two]
  ring

/-- Exact `[CommRing R]` determinant `det L_{2H} = 1 + 2 δχ_{np} + g_{np}²`. -/
theorem det_deuteronLaplacianGyratorMat {R : Type*} [CommRing R] (dchiNp gNp : R) :
    (deuteronLaplacianGyratorMat dchiNp gNp).det = 1 + 2 * dchiNp + gNp ^ 2 := by
  simp [deuteronLaplacianGyratorMat, Matrix.det_fin_two]
  ring

/-- **Exact `[CommRing R]` `P₃` Sub-Multiplicativity Polynomial Identity
(`det_openChainP3LaplacianGyrator_sub_sq`).**
Over every commutative ring `R`,
`det L_{3,chain} - (det L_{2H})² = -δχ_{np}² - g_{np}⁴ - 2 δχ_{np} g_{np}² = -(δχ_{np} + g_{np}²)²`. -/
theorem det_openChainP3LaplacianGyrator_sub_sq {R : Type*} [CommRing R] (dchiNp gNp : R) :
    (openChainP3LaplacianGyratorMat dchiNp gNp).det -
        (deuteronLaplacianGyratorMat dchiNp gNp).det ^ 2 =
      -dchiNp ^ 2 - gNp ^ 4 - 2 * dchiNp * gNp ^ 2 ∧
    -dchiNp ^ 2 - gNp ^ 4 - 2 * dchiNp * gNp ^ 2 = -(dchiNp + gNp ^ 2) ^ 2 := by
  refine ⟨?_, by ring⟩
  simp [openChainP3LaplacianGyratorMat, deuteronLaplacianGyratorMat,
    Matrix.det_fin_three, Matrix.det_fin_two]
  ring

/-- Exact `[CommRing R]` determinant expansion of `L_{K₃}` (`³H` closed triangle): because `(1, 1, 1)ᵀ`
annihilates both the graph Laplacian and cyclic `G_△`, all `δχ · g_tri²` cross-terms cancel identically,
leaving `det L_{K₃} = (1 + 2 δχ_{nn} + δχ_{np})(1 + 3 δχ_{np}) + 3 g_tri²`. -/
theorem det_closedTriangleK3LaplacianGyratorMat {R : Type*} [CommRing R]
    (dchiNp dchiNn gTri : R) :
    (closedTriangleK3LaplacianGyratorMat dchiNp dchiNn gTri).det =
      (1 + 2 * dchiNn + dchiNp) * (1 + 3 * dchiNp) + 3 * gTri ^ 2 := by
  simp [closedTriangleK3LaplacianGyratorMat, Matrix.det_fin_three]
  ring

/-- **Gershgorin Strict Diagonal Dominance for FCC Coordination `deg(v) ≤ 12`
(`gershgorin_fcc_deg12_pos_def`).**
Over any strict ordered commutative ring `K`, on the proton-anchored interval
`1109978 ≤ 10⁶ q ≤ 1109979` (denominators cleared; `q`, `q + q⁻¹` units, §7c):
1. `-1 < 24 δχ_{nn}(q)` and `δχ_{nn}(q) < 0` (`|δχ_{nn}(q)| < 1 / 24`), and
2. For every vertex degree `d ≤ 12` in a 3D close-packed lattice (`deg(v) ≤ 12`), the symmetric
   Kirchhoff diagonal entry `1 + d · δχ_{nn}(q)` strictly dominates the off-diagonal `ℓ¹` radius
   `d · (-δχ_{nn}(q))`:
   `0 < (1 + d · δχ_{nn}(q)) - d · (-δχ_{nn}(q)) = 1 + 2 d · δχ_{nn}(q)`, guaranteeing Gershgorin
   strict positive-definiteness of the symmetric part `(L + Lᵀ) / 2` (and hence `det L > 0`). -/
theorem gershgorin_fcc_deg12_pos_def
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hlo : (1109978 : K) ≤ 1000000 * q) (hhi : 1000000 * q ≤ 1109979)
    (hu : IsUnit q) (hsum : IsUnit (q + Ring.inverse q))
    {d : ℕ} (hd : d ≤ 12) :
    -1 < 24 * deltaChiNn q ∧
      deltaChiNn q < 0 ∧
      0 < (1 + (d : K) * deltaChiNn q) - (d : K) * (-deltaChiNn q) := by
  rcases chiNn_proton_bracket hlo hhi hu hsum with ⟨hchi_lo, hchi_hi⟩
  unfold deltaChiNn
  have hneg : chiNn q - 1 < 0 := by linarith
  have hgt : -1 < 24 * (chiNn q - 1) := by linarith
  refine ⟨hgt, hneg, ?_⟩
  have hd_le : (d : K) ≤ 12 := by exact_mod_cast hd
  have hd_nonneg : (0 : K) ≤ (d : K) := Nat.cast_nonneg d
  have hprod : 2 * (d : K) * (1 - chiNn q) ≤ 24 * (1 - chiNn q) := by
    have h1pos : 0 < 1 - chiNn q := by linarith
    nlinarith
  have h24 : 24 * (1 - chiNn q) < 1 := by linarith
  linarith

/-- **Gershgorin Strict Diagonal Dominance for FCC Coordination, symbolic in `q`
(`gershgorin_fcc_deg12_pos_def_of_twoQ_lt`).**
Over any strict ordered commutative ring `K`, for every unit `q > 0` with `q ≠ 1`, `q + q⁻¹` a unit
and `23 (q + q⁻¹) < 48` (that is `[2]_q < 48 / 23`, a neighbourhood of `q = 1`):
`-1 < 24 δχ_{nn}(q) < 0`, and for every vertex degree `d ≤ 12` the symmetric Kirchhoff diagonal
entry `1 + d · δχ_{nn}(q)` strictly dominates the off-diagonal `ℓ¹` radius `d · (-δχ_{nn}(q))`.
No value of `q` is assumed (owner card 2026-12-07: theorems stay symbolic in `q`); the placement of
the input `q₀` inside this region is an evaluation recorded in the narrative. -/
theorem gershgorin_fcc_deg12_pos_def_of_twoQ_lt
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) (hne : q ≠ 1) (hu : IsUnit q) (hsum : IsUnit (q + Ring.inverse q))
    (hlt : 23 * (q + Ring.inverse q) < 48)
    {d : ℕ} (hd : d ≤ 12) :
    -1 < 24 * deltaChiNn q ∧
      deltaChiNn q < 0 ∧
      0 < (1 + (d : K) * deltaChiNn q) - (d : K) * (-deltaChiNn q) := by
  rcases chiNn_pos_and_lt_one hq hu hsum hne with ⟨_, hchi_lt1⟩
  have h2lt : 2 < q + Ring.inverse q := two_lt_twoQ hq hu hne
  have hden : 0 < q + Ring.inverse q := by linarith
  have hi : 0 < Ring.inverse (q + Ring.inverse q) :=
    pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hsum]; exact one_pos) hden.le
  have e := Ring.mul_inverse_cancel _ hsum
  have hchi_gt : 23 < 24 * chiNn q := by
    unfold chiNn
    nlinarith [mul_lt_mul_of_pos_right hlt hi]
  unfold deltaChiNn
  have hneg : chiNn q - 1 < 0 := by linarith
  have hgt : -1 < 24 * (chiNn q - 1) := by linarith
  refine ⟨hgt, hneg, ?_⟩
  have hd_le : (d : K) ≤ 12 := by exact_mod_cast hd
  have hd_nonneg : (0 : K) ≤ (d : K) := Nat.cast_nonneg d
  have hprod : 2 * (d : K) * (1 - chiNn q) ≤ 24 * (1 - chiNn q) := by
    have h1pos : 0 < 1 - chiNn q := by linarith
    nlinarith
  have h24 : 24 * (1 - chiNn q) < 1 := by linarith
  linarith

end LaplacianTellegenMatrices

section Statement

/-- **Proposition `prop:kirchhoff-tellegen-ckm-light-binding`, items 1–3** (resolving
declaration). Item 1 over a linearly ordered commutative ring `K` with `q > 0`, `q ≠ 1` and
`q`, `q + q⁻¹`, `q² + 1` units; items 2 and 3 over every commutative ring `R`, with the
ordered consequences over `K`. The conditional light-binding signs are not part of the
statement (`rem:kirchhoff-tellegen-light-binding-signs`). -/
theorem kirchhoff_tellegen_light_binding_items
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    -- item 1: dineutron and Gershgorin
    (∀ q : K, 0 < q → q ≠ 1 → IsUnit q → IsUnit (q + Ring.inverse q) → IsUnit (q ^ 2 + 1) →
      (0 < chiNn q ∧ chiNn q < 1) ∧
      deltaChiNn q = -(q - 1) ^ 2 * Ring.inverse (q ^ 2 + 1) ∧
      deltaChiNn q < 0 ∧
      (dineutronLaplacianMat (deltaChiNn q)).det = 1 + 2 * deltaChiNn q ∧
      (dineutronLaplacianMat (deltaChiNn q)).det < 1 ∧
      (23 * (q + Ring.inverse q) < 48 → ∀ d : ℕ, d ≤ 12 →
        -1 < 24 * deltaChiNn q ∧ deltaChiNn q < 0 ∧
        0 < (1 + (d : K) * deltaChiNn q) - (d : K) * (-deltaChiNn q))) ∧
    -- item 2: deuteron gyrator
    (∀ (R : Type) [CommRing R] (g δ : R) (x : Fin 2 → R),
      (deuteronGyrator g)ᵀ = -deuteronGyrator g ∧
      x 0 * (deuteronGyrator g *ᵥ x) 0 + x 1 * (deuteronGyrator g *ᵥ x) 1 = 0 ∧
      (1 + deuteronGyrator g).det = 1 + g ^ 2 ∧
      (deuteronLaplacianGyratorMat δ g).det = 1 + 2 * δ + g ^ 2) ∧
    (∀ g δ : K, g ≠ 0 → 0 ≤ δ → 1 < (deuteronLaplacianGyratorMat δ g).det) ∧
    -- item 3: P₃ versus K₃, and K₄
    (∀ (R : Type) [CommRing R] (g12 g23 δ g δnn gTri g01 g02 g03 g13 : R),
      (1 + openChainP3Gyrator g12 g23).det = 1 + g12 ^ 2 + g23 ^ 2 ∧
      (1 + deuteronGyrator g12).det * (1 + deuteronGyrator g23).det -
        (1 + openChainP3Gyrator g12 g23).det = g12 ^ 2 * g23 ^ 2 ∧
      (openChainP3LaplacianGyratorMat δ g).det - (deuteronLaplacianGyratorMat δ g).det ^ 2
        = -(δ + g ^ 2) ^ 2 ∧
      (closedTriangleK3LaplacianGyratorMat δ δnn gTri).det
        = (1 + 2 * δnn + δ) * (1 + 3 * δ) + 3 * gTri ^ 2 ∧
      (1 + 2 * ((2 : R) * g ^ 2)) - (1 + g ^ 2) ^ 2 = g ^ 2 * (2 - g ^ 2) ∧
      (1 + tetrahedralK4Gyrator g01 g02 g03 g12 g13 g23).det =
        1 + (g01 ^ 2 + g02 ^ 2 + g03 ^ 2 + g12 ^ 2 + g13 ^ 2 + g23 ^ 2) +
          tetrahedralK4Pfaffian g01 g02 g03 g12 g13 g23 ^ 2) ∧
    (∀ g : K, 0 < g ^ 2 → g ^ 2 < 2 → 0 < g ^ 2 * (2 - g ^ 2)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro q hq hne hu hsum hq2
    have hchi := chiNn_pos_and_lt_one hq hu hsum hne
    have hneg : deltaChiNn q < 0 := by unfold deltaChiNn; linarith [hchi.2]
    have hdet := det_dineutronLaplacianMat (deltaChiNn q)
    refine ⟨hchi, deltaChiNn_eq_neg_sq_div hu hsum hq2, hneg, hdet, by rw [hdet]; linarith,
      fun hlt d hd => gershgorin_fcc_deg12_pos_def_of_twoQ_lt hq hne hu hsum hlt hd⟩
  · intro R _ g δ x
    exact ⟨deuteronGyrator_transpose g, deuteronGyrator_zero_work g x,
      det_one_add_deuteronGyrator g, det_deuteronLaplacianGyratorMat δ g⟩
  · intro g δ hg hδ
    rw [det_deuteronLaplacianGyratorMat]
    have : 0 < g ^ 2 := by positivity
    linarith
  · intro R _ g12 g23 δ g δnn gTri g01 g02 g03 g13
    obtain ⟨h1, h2⟩ := det_openChainP3LaplacianGyrator_sub_sq δ g
    exact ⟨det_one_add_openChainP3Gyrator g12 g23, openChainP3_submultiplicative_deficit g12 g23,
      h1.trans h2, det_closedTriangleK3LaplacianGyratorMat δ δnn gTri,
      quadrature_cheek_k3_excess g, det_one_add_tetrahedralK4Gyrator g01 g02 g03 g12 g13 g23⟩
  · intro g h0 h2
    exact mul_pos h0 (by linarith)

end Statement

end QOU.Nuclear.KirchhoffTellegenLightBinding
