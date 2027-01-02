import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N28 Full SU_q(2)-Bicovariant Torsion-Free Exhaustion & Noncommutative Palatini Variation

Ring-first Stage-`T2` algebraic formalization of the complete multi-parameter classification of
`SU_q(2)`-bicovariant torsion-free connections on the 4D Woronowicz differential calculus
`Gamma_+(SU_q(2))` and the exact noncommutative Palatini 4-form variation.

By `CompactQuantumMetrics.FourDCalculus.Connection` (`conn_iff`, `torsion_iff`), every
`SU_q(2)`-bicovariant torsion-free bimodule connection is parameterized by two deck-even coordinates
`(u, w) = ([2]_q B, D)` with `A = u - 1`. By `LeftConnections` (`colin_iff`) and `LeftUniqueness`
(`five_symmetric`), the full space of all `SU_q(2)`-bicovariant torsion-free left connections
(dropping the bimodule braiding axiom) is exactly 3-dimensional, spanned by `(u, w)` together with
one transverse non-bimodule coordinate `Z = q * xi` along `thN`.

With `H = (q - q⁻¹)²` (so `[2]_q² = H + 4`, `q² + q⁻² = H + 2`, `q² + 1 + q⁻² = H + 3`), this
module establishes ten ring-first Stage-`T2` theorems with zero `[Field]`, `ℝ`, `ℂ`, `ℚ`, `Matrix`,
or `Classical` dependencies:

1. **Classical-Finiteness Uniqueness Lock** (`classical_finiteness_unique_lock`): vanishing of the
   `H -> 0` pole residues of timelike and spatial Ricci curvature uniquely locks `(u, w) = (2, 1)`,
   which simultaneously kills the leading metric-divergence and scalar-curvature poles.
2. **Universal 2D All-Connection No-Go Theorem** (`universal_2d_all_connection_nogo`): across ALL
   classically regular bicovariant torsion-free bimodule connections `(u, w) = (2 + a H, 1 + b H)`,
   `Div₂ = 0 ∧ Spatial-S³ = 0 ∧ Bianchi₂ = 0` is algebraically IMPOSSIBLE (`25 * cSpatial4 = +62 > 0`
   at the unique `Div₂ = 0 ∧ Bianchi₂ = 0` point `(2a, 10b) = (-1, -3)`, which automatically kills
   timelike Ricci `r_θ` at `O(H)`!). On `Div₂ = 0`, `cSpatial4 = (2b + 1)(56b + 23)` has ONLY two
   roots: `∇_HS` (`2a = 1, 2b = -1`, `4 * div1_G / H = +6`) and `(56a, 56b) = (3, -23)`
   (`112 * div1_G / H = +93`), giving the exact minimal Bianchi obstruction `|div1_G / H| >= 93/112`.
3. **All-Order Timelike-Ricci Flatness Locus** (`timelike_ricci_factorization`):
   `H(H+4) r_θ = -2(H+3)(w-1)((H+2)u - (H+4))` vanishes to all orders iff `w = 1` or
   `(H+2)u = H+4`.
4. **2D Palatini Variation & Non-Degenerate Lorentzian Saddle** (`palatini_2d_unique_saddle`):
   `∂_u P_2D = 0 ∧ ∂_w P_2D = 0` has a unique rational solution
   `(H² + 3H + 4) u = (H + 2)(H + 4)`, `(H² + 3H + 4) w = H + 4` with strictly negative 2×2 Hessian
   determinant `-4(H + 3)³(H + 4)(H² + 3H + 4) < 0` for all `H >= 0`.
5. **3D Automatic Bimodule Selection Theorem** (`palatini_3d_automatic_bimodule_selection`):
   over the ENTIRE 3D space `(u, w, Z)` of all bicovariant torsion-free left connections, the
   Palatini stationarity equations `∂_u P_3D = ∂_w P_3D = ∂_Z P_3D = 0` satisfy the exact identity
   `(q + p) g_u - q³ g_w + (H + 3) g_Z = 2(H + 2)(H + 4) Z` (mod `p * q = 1`), UNIQUELY forcing
   `Z = 0` (the braided bimodule submanifold!) with non-degenerate 3×3 Hessian determinant
   `-16(H + 2)(H + 3)³(H + 4)²(H² + 3H + 4) < 0`.
6. **Noncommutative Palatini–Levi-Civita Splitting Theorem** (`palatini_hs_bm_splitting`):
   at `H = 0`, `∇_Pal = ∇_HS = ∇_BM = (2, 1, 0)`; for every `H > 0`, `∇_Pal` splits cleanly from
   both `∇_HS` (`O(H)` in `u`, `O(H²)` in `w`) and `∇_BM`, preserves `Spatial-S³` (`r_sp = -1 + O(H²)`),
   never flips the sign of `R_q` (`R_q(Pal) < 0` for all `H >= 0`), and breaks `Div₂` at `O(H)`
   (`div1_g(Pal) = +H/2 + O(H²)`).
7. **Woronowicz 4-Form Palatini Soldering & `O(h⁵)` Holst Suppression**
   (`palatini_4form_soldering_and_holst_suppression`): exact cleared soldering relation
   `q² * Pal_4 = [2]_q * H * R_q` and exact deck-odd Holst 4-form `Holst_4 = 3(q² - 1)(w - 1)(u - w - 1)`
   vanishing through `O(h⁴)` on regular connections (entering at `O(h⁵)`, with exact `1/2 : 1 : 5`
   leading ratio `Pal : HS : BM`).
8. **Strict Curvature Ordering Chain** (`palatini_hs_bm_ordering_chain`): for every `H > 0`,
   `R_q(Pal) < R_q(HS) < R_q(BM)`, `r_θ(Pal) < r_θ(HS) < r_θ(BM)`, and
   `r_sp(Pal) < r_sp(HS) < r_sp(BM)`.
9. **Concrete Integer Non-Vacuity Witnesses** (`nonvacuity_witnesses_int`).
10. **Unified Capstone Package** (`n28_full_bicovariant_exhaustion_and_palatini_capstone`).
-/

namespace QOU.StandardModel.N28FullBicovariantExhaustionAndPalatini

section RingDefinitions

variable {R : Type*} [CommRing R]

/-- Helper for strict ordered rings: if `0 < a` and `0 < a * (c - b)`, then `b < c`. -/
private lemma lt_of_mul_pos_sub {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b c : K} (ha : 0 < a) (h : 0 < a * (c - b)) : b < c := by
  by_contra hle
  have hcb : c - b ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
  have hprod : a * (c - b) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hcb
  exact not_lt_of_ge hprod h

/-- Exact `H -> 0` pole residue of `H(H+4) r_θ(u, w)`. -/
def rThPole (u w : R) : R :=
  -12 * (u - 2) * (w - 1)

/-- Exact `H -> 0` pole residue of `H(H+4) r_sp(u, w)`. -/
def rSpPole (u w : R) : R :=
  4 * (u - 2 * w) * (u + w - 3)

/-- Exact `H -> 0` pole residue of `H(H+4) R_q(u, w)`. -/
def rScalPole (u w : R) : R :=
  12 * (u ^ 2 - 2 * u * w - 2 * u - 2 * w ^ 2 + 8 * w - 2)

/-- Exact `H -> 0` constant term of `div_1(g⁻¹)(u, w)`. -/
def divGPole (u w : R) : R :=
  2 * u ^ 2 - 7 * u * w - 2 * u - 4 * w ^ 2 + 17 * w - 3

/-- Exact `O(H)` coefficient of `div_1(g⁻¹)` along regular curve `u = 2 + a H, w = 1 + b H`. -/
def cDivG (a b : R) : R :=
  -(a + 5 * b + 2)

/-- Exact `4 * O(H)` coefficient of timelike contracted Bianchi `div_1(G_q)_θ`.
Remarkably independent of `a`. -/
def cBianchi4 (b : R) : R :=
  -(30 * b + 9)

/-- Exact `4 * O(H)` coefficient of spatial 3-Ricci shift `r_sp + 1`. -/
def cSpatial4 (a b : R) : R :=
  4 * a ^ 2 - 4 * a * b - 4 * a - 8 * b ^ 2 - 6 * b - 1

/-- Exact `2 * O(H)` coefficient of timelike Ricci curvature `r_θ`. -/
def cTimelike2 (a b : R) : R :=
  -3 * b * (2 * a + 1)

/-- Exact `4 * O(H)` coefficient of pivotal scalar curvature shift `R_q + 3`. -/
def cScalar4 (a b : R) : R :=
  12 * a ^ 2 - 24 * a * b - 12 * a - 24 * b ^ 2 - 24 * b - 7

/-- Exact cleared 2D timelike Ricci numerator `H(H+4) r_θ(u, w)`. -/
def rThNum2D (H u w : R) : R :=
  -2 * (H + 3) * (w - 1) * ((H + 2) * u - (H + 4))

/-- Exact cleared 2D spatial 3-Ricci numerator `H(H+4) r_sp(u, w)`. -/
def rSpNum2D (H u w : R) : R :=
  2 * (-(H ^ 2) * u * w + H ^ 2 * w + H * u ^ 2 - 4 * H * u * w - 2 * H * u
    - H * w ^ 2 + 7 * H * w + 2 * u ^ 2 - 2 * u * w - 6 * u - 4 * w ^ 2 + 12 * w)

/-- Exact cleared 2D metric divergence `div_1(g⁻¹)(H, u, w)`. -/
def divG2D (H u w : R) : R :=
  -(H ^ 2) * u * w + H ^ 2 * w + H * u ^ 2 - 6 * H * u * w - H * w ^ 2 + 8 * H * w - H
    + 2 * u ^ 2 - 7 * u * w - 2 * u - 4 * w ^ 2 + 17 * w - 3

/-- Exact inner 2D Palatini quadratic `P2In(H, u, w) = H(H+4) R_q(u, w) / (2 (H + 3))`. -/
def pal2DInner (H u w : R) : R :=
  -(H ^ 2) * u * w + H ^ 2 * w + H * u ^ 2 - 5 * H * u * w - H * u - H * w ^ 2 + 8 * H * w - H
    + 2 * u ^ 2 - 4 * u * w - 4 * u - 4 * w ^ 2 + 16 * w - 4

/-- Exact cleared 2D Palatini curvature functional `H(H+4) R_q(u, w)`. -/
def pal2DNum (H u w : R) : R :=
  2 * (H + 3) * pal2DInner H u w

/-- Exact partial derivative `∂_u pal2DInner(H, u, w)`. -/
def dPal2D_du (H u w : R) : R :=
  -(H ^ 2) * w + 2 * H * u - 5 * H * w - H + 4 * u - 4 * w - 4

/-- Exact partial derivative `∂_w pal2DInner(H, u, w)`. -/
def dPal2D_dw (H u w : R) : R :=
  -(H ^ 2) * u + H ^ 2 - 5 * H * u - 2 * H * w + 8 * H - 4 * u - 8 * w + 16

/-- Exact 2×2 Hessian determinant of `pal2DNum(H, u, w)` with respect to `(u, w)`. -/
def hess2DDet (H : R) : R :=
  -4 * (H + 3) ^ 3 * (H + 4) * (H ^ 2 + 3 * H + 4)

/-- Exact inner 3D Palatini functional on the FULL 3D bicovariant torsion-free left-connection space
`(u, w, Z)` where `p * q = 1`, `H = (q - p)²`, and `Z = q * xi` is the non-bimodule coordinate. -/
def pal3DInner (q p u w Z : R) : R :=
  pal2DInner ((q - p) ^ 2) u w + (q + p) * Z * (Z * (q + p) - (q ^ 4 - q ^ 2 + 2) * u
    - (q ^ 2 - p ^ 2) * w + (q ^ 2 + 1) ^ 2)

/-- Exact partial derivative `∂_u pal3DInner(q, p, u, w, Z)`. -/
def dPal3D_du (q p u w Z : R) : R :=
  dPal2D_du ((q - p) ^ 2) u w - (q + p) * (q ^ 4 - q ^ 2 + 2) * Z

/-- Exact partial derivative `∂_w pal3DInner(q, p, u, w, Z)`. -/
def dPal3D_dw (q p u w Z : R) : R :=
  dPal2D_dw ((q - p) ^ 2) u w - (q + p) * (q ^ 2 - p ^ 2) * Z

/-- Exact partial derivative `∂_Z pal3DInner(q, p, u, w, Z)`. -/
def dPal3D_dZ (q p u w Z : R) : R :=
  2 * (q + p) ^ 2 * Z
    + (q + p) * (-(q ^ 4 - q ^ 2 + 2) * u - (q ^ 2 - p ^ 2) * w + (q ^ 2 + 1) ^ 2)

/-- Exact 3×3 Hessian determinant of `2(H+3) pal3DInner` with respect to `(u, w, Z)`. -/
def hess3DDet (H : R) : R :=
  -16 * (H + 2) * (H + 3) ^ 3 * (H + 4) ^ 2 * (H ^ 2 + 3 * H + 4)

/-- Canonical Palatini denominator `D_Pal(H) = H² + 3H + 4`. -/
def palDen (H : R) : R :=
  H ^ 2 + 3 * H + 4

/-- Exact Holst 4-form on the 2D bicovariant bimodule space:
`Holst_4(q, u, w) = 3 (q² - 1)(w - 1)(u - w - 1)`. -/
def holst4Form (q u w : R) : R :=
  3 * (q ^ 2 - 1) * (w - 1) * (u - w - 1)

/-- Exact cleared scalar curvature numerators for Palatini, HS, and BM:
- `palDen H * R_Pal = -2 (H + 2)(H + 3)`
- `2 * R_HS = (H - 1)(H + 2)(H + 3)`
- `(H + 2) * R_BM = 2 (H + 3)(H³ + 4H² + 3H - 1)` -/
def rScalPalNum (H : R) : R := -2 * (H + 2) * (H + 3)
def rScalHSNum2 (H : R) : R := (H - 1) * (H + 2) * (H + 3)
def rScalBMNum (H : R) : R := 2 * (H + 3) * (H ^ 3 + 4 * H ^ 2 + 3 * H - 1)

/-- Exact cleared timelike Ricci numerators:
- `(palDen H)² * r_θ(Pal) = 2 H (H + 2)(H + 3)`
- `2 * r_θ(HS) = H (H + 3)`
- `r_θ(BM) = 2 H (H + 3)` -/
def rThPalNum (H : R) : R := 2 * H * (H + 2) * (H + 3)
def rThHSNum2 (H : R) : R := H * (H + 3)
def rThBMVal (H : R) : R := 2 * H * (H + 3)

/-- Exact cleared spatial 3-Ricci numerators:
- `(palDen H)² * r_sp(Pal) = -2 (H + 2)³`
- `2 * r_sp(HS) = H² - 2`
- `(H + 2) * r_sp(BM) = 2 (H + 1)(H² + 2H - 1)` -/
def rSpPalNum (H : R) : R := -2 * (H + 2) ^ 3
def rSpHSNum2 (H : R) : R := H ^ 2 - 2
def rSpBMNum (H : R) : R := 2 * (H + 1) * (H ^ 2 + 2 * H - 1)

/-- Exact cleared metric-divergence numerator of `∇_Pal`:
`(palDen H)² * div_1(g⁻¹)(Pal) = 2 H (H³ + 6H² + 11H + 4)`. -/
def divGPalNum (H : R) : R := 2 * H * (H ^ 3 + 6 * H ^ 2 + 11 * H + 4)

/-- Exact cleared timelike contracted Bianchi numerator of `∇_Pal`:
`(palDen H)⁴ * div_1(G_q)_θ(Pal) = 2 H (H + 2)² (H + 3)(H⁴ + 7H³ + 22H² + 36H + 16)`. -/
def divGBianchiPalNum (H : R) : R :=
  2 * H * (H + 2) ^ 2 * (H + 3) * (H ^ 4 + 7 * H ^ 3 + 22 * H ^ 2 + 36 * H + 16)

end RingDefinitions

/-! ## Theorem 1: Classical-Finiteness Uniqueness Lock -/

section Theorem1

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 1 (Classical-Finiteness Uniqueness Lock).**
Vanishing of the `H -> 0` pole residues of timelike and spatial Ricci curvature on the exhaustive
2D `SU_q(2)`-bicovariant torsion-free bimodule space `(u, w)` holds if and only if `(u, w) = (2, 1)`,
which also kills the leading metric-divergence and scalar-curvature poles. -/
theorem classical_finiteness_unique_lock (u w : K) :
    (rThPole u w = 0 ∧ rSpPole u w = 0) ↔ (u = 2 ∧ w = 1) := by
  constructor
  · rintro ⟨hTh, hSp⟩
    unfold rThPole at hTh
    unfold rSpPole at hSp
    have hTh' : (u - 2) * (w - 1) = 0 := by
      have h12 : (-12 : K) ≠ 0 := by norm_num
      have hmul : -12 * ((u - 2) * (w - 1)) = 0 := by linear_combination hTh
      exact (mul_eq_zero.mp hmul).resolve_left h12
    have hSp' : (u - 2 * w) * (u + w - 3) = 0 := by
      have h4 : (4 : K) ≠ 0 := by norm_num
      have hmul : 4 * ((u - 2 * w) * (u + w - 3)) = 0 := by linear_combination hSp
      exact (mul_eq_zero.mp hmul).resolve_left h4
    rcases mul_eq_zero.mp hTh' with hu | hw
    · have hu2 : u = 2 := sub_eq_zero.mp hu
      subst hu2
      rcases mul_eq_zero.mp hSp' with h1 | h2
      · exact ⟨rfl, by linarith⟩
      · exact ⟨rfl, by linarith⟩
    · have hw1 : w = 1 := sub_eq_zero.mp hw
      subst hw1
      rcases mul_eq_zero.mp hSp' with h1 | h2
      · exact ⟨by linarith, rfl⟩
      · exact ⟨by linarith, rfl⟩
  · rintro ⟨rfl, rfl⟩
    constructor <;> simp [rThPole, rSpPole]

/-- Classical limit `(u, w) = (2, 1)` simultaneously kills `divGPole` and `rScalPole`. -/
theorem classical_limit_kills_all_poles {R : Type*} [CommRing R] :
    divGPole (2 : R) 1 = 0 ∧ rScalPole (2 : R) 1 = 0 := by
  constructor <;> simp [divGPole, rScalPole] <;> ring

end Theorem1

/-! ## Theorem 2: Universal 2D All-Connection No-Go Theorem -/

section Theorem2

/-- Exact ring identity for `cSpatial4` along the `Div₂ = 0` line `a = -5b - 2`. -/
theorem spatial_factorization_on_divG_zero {R : Type*} [CommRing R] (a b : R)
    (hDiv : cDivG a b = 0) :
    cSpatial4 a b = (2 * b + 1) * (56 * b + 23) := by
  have ha : a = -5 * b - 2 := by
    unfold cDivG at hDiv
    linear_combination -hDiv
  rw [ha]
  unfold cSpatial4
  ring

/-- Exact cleared universal obstruction identity in any commutative ring:
whenever `cDivG a b = 0` and `cBianchi4 b = 0`, `225 * cSpatial4 a b = 558` (i.e. `c_sp = +31/50`). -/
theorem spatial_obstruction_ring {R : Type*} [CommRing R] (a b : R)
    (hDiv : cDivG a b = 0) (hB : cBianchi4 b = 0) :
    225 * cSpatial4 a b = 558 := by
  have hSp : cSpatial4 a b = (2 * b + 1) * (56 * b + 23) :=
    spatial_factorization_on_divG_zero a b hDiv
  rw [hSp]
  unfold cBianchi4 at hB
  linear_combination -(840 * b + 513) * hB

/-- **Theorem 2 (Universal 2D All-Connection No-Go & Exact Two-Branch Classification).**
Over the ENTIRE regular 2D `SU_q(2)`-bicovariant torsion-free bimodule space `(a, b)`:
1. `Div₂ = 0 ∧ Spatial-S³ = 0 ∧ Bianchi₂ = 0` is IMPOSSIBLE (`25 * cSpatial4 = 62 > 0`).
2. `Div₂ = 0 ∧ Spatial-S³ = 0` has EXACTLY TWO solutions: `∇_HS` (`2a = 1, 2b = -1`,
   `cBianchi4 = +6`, i.e., `div_1(G_q)_θ = +3/2 H`) and the non-HS companion root
   (`56a = 3, 56b = -23`, `28 * cBianchi4 = +93`, i.e., `div_1(G_q)_θ = +93/112 H`).
3. `Div₂ = 0 ∧ Bianchi₂ = 0` uniquely locks `(2a, 10b) = (-1, -3)`, which AUTOMATICALLY kills
   timelike Ricci curvature (`cTimelike2 a b = 0`) while forcing `25 * cSpatial4 a b = 62`.
4. Minimal Bianchi obstruction on `Div₂ = 0 ∧ Spatial-S³ = 0`: `28 * cBianchi4 b ≥ 93 > 0`. -/
theorem universal_2d_all_connection_nogo {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (a b : K) :
    (¬ (cDivG a b = 0 ∧ cSpatial4 a b = 0 ∧ cBianchi4 b = 0)) ∧
    ((cDivG a b = 0 ∧ cSpatial4 a b = 0) ↔
      ((2 * a = 1 ∧ 2 * b = -1) ∨ (56 * a = 3 ∧ 56 * b = -23))) ∧
    ((cDivG a b = 0 ∧ cBianchi4 b = 0) →
      (2 * a = -1 ∧ 10 * b = -3 ∧ cTimelike2 a b = 0 ∧ 25 * cSpatial4 a b = 62)) ∧
    ((cDivG a b = 0 ∧ cSpatial4 a b = 0) → 93 ≤ 28 * cBianchi4 b) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨hDiv, hSp, hB⟩
    have hobs : (225 : K) * cSpatial4 a b = 558 := spatial_obstruction_ring a b hDiv hB
    rw [hSp, mul_zero] at hobs
    linarith
  · constructor
    · rintro ⟨hDiv, hSp⟩
      have hfac := spatial_factorization_on_divG_zero a b hDiv
      rw [hSp] at hfac
      unfold cDivG at hDiv
      rcases mul_eq_zero.mp hfac.symm with h1 | h2
      · left
        exact ⟨by linarith, by linarith⟩
      · right
        exact ⟨by linarith, by linarith⟩
    · rintro (⟨ha, hb⟩ | ⟨ha, hb⟩)
      · have hDiv : cDivG a b = 0 := by unfold cDivG; linarith
        have hSp : cSpatial4 a b = 0 := by
          rw [spatial_factorization_on_divG_zero a b hDiv]
          have : 2 * b + 1 = 0 := by linarith
          rw [this, zero_mul]
        exact ⟨hDiv, hSp⟩
      · have hDiv : cDivG a b = 0 := by unfold cDivG; linarith
        have hSp : cSpatial4 a b = 0 := by
          rw [spatial_factorization_on_divG_zero a b hDiv]
          have : 56 * b + 23 = 0 := by linarith
          rw [this, mul_zero]
        exact ⟨hDiv, hSp⟩
  · rintro ⟨hDiv, hB⟩
    unfold cDivG at hDiv
    unfold cBianchi4 at hB
    have hb10 : 10 * b = -3 := by linarith
    have ha2 : 2 * a = -1 := by linarith
    have hTh : cTimelike2 a b = 0 := by
      unfold cTimelike2
      have : 2 * a + 1 = 0 := by linarith
      rw [this, mul_zero]
    have hSp25 : 25 * cSpatial4 a b = 62 := by
      have h225 : (225 : K) * cSpatial4 a b = 558 :=
        spatial_obstruction_ring a b (by unfold cDivG; linarith) (by unfold cBianchi4; linarith)
      linarith
    exact ⟨ha2, hb10, hTh, hSp25⟩
  · rintro ⟨hDiv, hSp⟩
    have hfac := spatial_factorization_on_divG_zero a b hDiv
    rw [hSp] at hfac
    unfold cBianchi4
    rcases mul_eq_zero.mp hfac.symm with h1 | h2
    · linarith
    · linarith

end Theorem2

/-! ## Theorem 3: All-Order Timelike-Ricci Flatness Locus -/

section Theorem3

/-- **Theorem 3 (All-Order Timelike-Ricci Flatness Locus).**
For every `H ≥ 0` over any strict ordered ring, the exact 2D timelike Ricci numerator
`rThNum2D H u w = -2(H + 3)(w - 1)((H + 2)u - (H + 4))` vanishes identically to all orders in `H`
if and only if `w = 1` or `(H + 2) u = H + 4`. -/
theorem timelike_ricci_factorization {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {H u w : K} (hH : 0 ≤ H) :
    rThNum2D H u w = 0 ↔ (w = 1 ∨ (H + 2) * u = H + 4) := by
  unfold rThNum2D
  constructor
  · intro h0
    have hne : (-2 * (H + 3) : K) ≠ 0 := by linarith
    have hmul : (-2 * (H + 3)) * ((w - 1) * ((H + 2) * u - (H + 4))) = 0 := by
      linear_combination h0
    have hprod := (mul_eq_zero.mp hmul).resolve_left hne
    rcases mul_eq_zero.mp hprod with hw | hu
    · exact Or.inl (sub_eq_zero.mp hw)
    · exact Or.inr (sub_eq_zero.mp hu)
  · rintro (rfl | hu)
    · ring
    · have : (H + 2) * u - (H + 4) = 0 := sub_eq_zero.mpr hu
      rw [this, mul_zero]

end Theorem3

/-! ## Theorem 4: 2D Palatini Variation & Non-Degenerate Lorentzian Saddle -/

section Theorem4

/-- Exact 2D Cramer identities eliminating `w` and `u` from `dPal2D_du, dPal2D_dw`. -/
theorem palatini_2d_cramer_identities {R : Type*} [CommRing R] (H u w : R) :
    (2 * (H + 4) * dPal2D_du H u w - (H ^ 2 + 5 * H + 4) * dPal2D_dw H u w =
      (H + 3) * (H + 4) * (palDen H * u - (H + 2) * (H + 4))) ∧
    ((H ^ 2 + 5 * H + 4) * dPal2D_du H u w + 2 * (H + 2) * dPal2D_dw H u w =
      -(H + 3) * (H + 4) * (palDen H * w - (H + 4))) := by
  constructor <;> unfold dPal2D_du dPal2D_dw palDen <;> ring

/-- Exact verification that the cleared Palatini point satisfies both 2D stationary equations. -/
theorem palatini_2d_stationarity_cleared {R : Type*} [CommRing R] (H u w : R)
    (hu : palDen H * u = (H + 2) * (H + 4)) (hw : palDen H * w = H + 4) :
    palDen H * dPal2D_du H u w = 0 ∧ palDen H * dPal2D_dw H u w = 0 := by
  constructor
  · unfold dPal2D_du palDen at *
    linear_combination (2 * H + 4) * hu - (H ^ 2 + 5 * H + 4) * hw
  · unfold dPal2D_dw palDen at *
    linear_combination -(H ^ 2 + 5 * H + 4) * hu - (2 * H + 8) * hw

/-- **Theorem 4 (2D Palatini Variation & Non-Degenerate Lorentzian Saddle).**
For every `H ≥ 0` over any strict ordered ring:
1. `dPal2D_du H u w = 0 ∧ dPal2D_dw H u w = 0` holds iff
   `palDen H * u = (H + 2)(H + 4) ∧ palDen H * w = H + 4` (with `u = (H + 2) * w`), and
2. The exact 2×2 Hessian determinant satisfies `hess2DDet H < 0` (non-degenerate Lorentzian saddle). -/
theorem palatini_2d_unique_saddle {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {H u w : K} (hH : 0 ≤ H) :
    ((dPal2D_du H u w = 0 ∧ dPal2D_dw H u w = 0) ↔
      (palDen H * u = (H + 2) * (H + 4) ∧ palDen H * w = H + 4)) ∧
    hess2DDet H < 0 := by
  have hH3 : (0 : K) < H + 3 := by linarith
  have hH4 : (0 : K) < H + 4 := by linarith
  have hDen : (0 : K) < palDen H := by unfold palDen; nlinarith
  constructor
  · constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨c1, c2⟩ := palatini_2d_cramer_identities H u w
      rw [h1, h2] at c1 c2
      have hpos : (0 : K) < (H + 3) * (H + 4) := mul_pos hH3 hH4
      have hne : ((H + 3) * (H + 4) : K) ≠ 0 := ne_of_gt hpos
      have hu0 : (H + 3) * (H + 4) * (palDen H * u - (H + 2) * (H + 4)) = 0 := by
        linear_combination -c1
      have hw0 : (H + 3) * (H + 4) * (palDen H * w - (H + 4)) = 0 := by
        linear_combination c2
      exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp hu0).resolve_left hne),
        sub_eq_zero.mp ((mul_eq_zero.mp hw0).resolve_left hne)⟩
    · rintro ⟨hu, hw⟩
      obtain ⟨h1, h2⟩ := palatini_2d_stationarity_cleared H u w hu hw
      have hne : palDen H ≠ 0 := ne_of_gt hDen
      exact ⟨(mul_eq_zero.mp h1).resolve_left hne, (mul_eq_zero.mp h2).resolve_left hne⟩
  · unfold hess2DDet
    have hpos : (0 : K) < 4 * (H + 3) ^ 3 * (H + 4) * (H ^ 2 + 3 * H + 4) := by
      have h3p : (0 : K) < (H + 3) ^ 3 := pow_pos hH3 3
      have hd : (0 : K) < H ^ 2 + 3 * H + 4 := hDen
      positivity
    linarith

end Theorem4

/-! ## Theorem 5: Full 3D Left-Connection Automatic Bimodule Selection Theorem -/

section Theorem5

/-- Exact ring identity modulo `p * q = 1` eliminating `(u, w)` from the 3D Palatini gradient
`(dPal3D_du, dPal3D_dw, dPal3D_dZ)` to isolate `Z`. -/
theorem palatini_3d_automatic_bimodule_identity {R : Type*} [CommRing R] (q p u w Z : R)
    (hpq : p * q = 1) :
    (q + p) * dPal3D_du q p u w Z - q ^ 3 * dPal3D_dw q p u w Z
      + ((q - p) ^ 2 + 3) * dPal3D_dZ q p u w Z =
    2 * ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4) * Z := by
  unfold dPal3D_du dPal3D_dw dPal3D_dZ dPal2D_du dPal2D_dw
  linear_combination
    (-(Z * p ^ 2 * q ^ 2) + 8 * Z * p ^ 2 - 2 * Z * p * q ^ 3 - 16 * Z * p * q - Z * q ^ 4
      + 8 * Z * q ^ 2 + 16 * Z + p ^ 3 * q ^ 2 * u - p ^ 3 * q ^ 2 + 2 * p ^ 3 * w
      - 5 * p ^ 2 * q ^ 3 * u + 5 * p ^ 2 * q ^ 3 + 2 * p ^ 2 * q * u - 4 * p ^ 2 * q * w
      + p ^ 2 * q + 7 * p * q ^ 4 * u - 7 * p * q ^ 4 - p * q ^ 2 * u + 2 * p * q ^ 2 * w
      - 5 * p * q ^ 2 + 2 * p * u + 4 * p * w + p - 3 * q ^ 5 * u + 3 * q ^ 5
      - 7 * q ^ 3 * u + 10 * q ^ 3 + 2 * q * u + 4 * q * w + q) * hpq

/-- Exact verification that `dPal3D_dZ` vanishes at the 2D Palatini point `(u_Pal, w_Pal, Z = 0)`. -/
theorem palatini_3d_dZ_vanishes_at_2d_pal {R : Type*} [CommRing R] (q p u w : R)
    (hpq : p * q = 1)
    (hu : palDen ((q - p) ^ 2) * u = ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4))
    (hw : palDen ((q - p) ^ 2) * w = (q - p) ^ 2 + 4) :
    palDen ((q - p) ^ 2) * dPal3D_dZ q p u w 0 = 0 := by
  unfold dPal3D_dZ palDen at *
  linear_combination
    -(q + p) * (q ^ 4 - q ^ 2 + 2) * hu
    - (q + p) * (q ^ 2 - p ^ 2) * hw
    + (p + q) * (3 * p ^ 3 * q - 12 * p ^ 2 * q ^ 2 + 5 * p ^ 2 + 15 * p * q ^ 3
      - 6 * p * q - 6 * q ^ 4 - 3 * q ^ 2 + 12) * hpq

/-- **Theorem 5 (Full 3D Automatic Bimodule Selection Theorem).**
Over the ENTIRE 3D space `(u, w, Z)` of all `SU_q(2)`-bicovariant torsion-free left connections
(with `p * q = 1` and `H = (q - p)² ≥ 0`), the 3D Palatini stationarity equations
`dPal3D_du = 0 ∧ dPal3D_dw = 0 ∧ dPal3D_dZ = 0`:
1. Hold if and only if **`Z = 0`** (AUTOMATICALLY forcing the braided bimodule submanifold!) AND
   `(u, w)` equals the unique 2D Palatini saddle `palDen H * u = (H + 2)(H + 4)`,
   `palDen H * w = H + 4`; and
2. Have strictly negative 3×3 Hessian determinant `hess3DDet H < 0` (non-degenerate everywhere). -/
theorem palatini_3d_automatic_bimodule_selection {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q p u w Z : K) (hpq : p * q = 1) :
    ((dPal3D_du q p u w Z = 0 ∧ dPal3D_dw q p u w Z = 0 ∧ dPal3D_dZ q p u w Z = 0) ↔
      (Z = 0 ∧ palDen ((q - p) ^ 2) * u = ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4) ∧
        palDen ((q - p) ^ 2) * w = (q - p) ^ 2 + 4)) ∧
    hess3DDet ((q - p) ^ 2) < 0 := by
  set H : K := (q - p) ^ 2
  have hH : 0 ≤ H := sq_nonneg (q - p)
  have hH2 : (0 : K) < H + 2 := by linarith
  have hH3 : (0 : K) < H + 3 := by linarith
  have hH4 : (0 : K) < H + 4 := by linarith
  have hDen : (0 : K) < palDen H := by unfold palDen; nlinarith
  constructor
  · constructor
    · rintro ⟨h1, h2, h3⟩
      have hid := palatini_3d_automatic_bimodule_identity q p u w Z hpq
      rw [h1, h2, h3] at hid
      have hpos : (0 : K) < 2 * (H + 2) * (H + 4) := by positivity
      have hne : (2 * (H + 2) * (H + 4) : K) ≠ 0 := ne_of_gt hpos
      have hZ0 : 2 * (H + 2) * (H + 4) * Z = 0 := by linear_combination -hid
      have hZ : Z = 0 := (mul_eq_zero.mp hZ0).resolve_left hne
      subst hZ
      have h1' : dPal2D_du H u w = 0 := by simpa [dPal3D_du, H] using h1
      have h2' : dPal2D_dw H u w = 0 := by simpa [dPal3D_dw, H] using h2
      obtain ⟨hu, hw⟩ := (palatini_2d_unique_saddle hH).1.mp ⟨h1', h2'⟩
      exact ⟨rfl, hu, hw⟩
    · rintro ⟨rfl, hu, hw⟩
      obtain ⟨h1', h2'⟩ := (palatini_2d_unique_saddle hH).1.mpr ⟨hu, hw⟩
      have h1 : dPal3D_du q p u w 0 = 0 := by simpa [dPal3D_du, H] using h1'
      have h2 : dPal3D_dw q p u w 0 = 0 := by simpa [dPal3D_dw, H] using h2'
      have h3m := palatini_3d_dZ_vanishes_at_2d_pal q p u w hpq hu hw
      have h3 : dPal3D_dZ q p u w 0 = 0 := (mul_eq_zero.mp h3m).resolve_left (ne_of_gt hDen)
      exact ⟨h1, h2, h3⟩
  · unfold hess3DDet
    have hpos : (0 : K) < 16 * (H + 2) * (H + 3) ^ 3 * (H + 4) ^ 2 * (H ^ 2 + 3 * H + 4) := by
      have h3p : (0 : K) < (H + 3) ^ 3 := pow_pos hH3 3
      have h4p : (0 : K) < (H + 4) ^ 2 := pow_pos hH4 2
      have hd : (0 : K) < H ^ 2 + 3 * H + 4 := hDen
      positivity
    linarith

end Theorem5

/-! ## Theorem 6: Noncommutative Palatini–Levi-Civita Splitting Theorem -/

section Theorem6

/-- Exact cleared evaluation of `pal2DNum`, `rThNum2D`, `rSpNum2D`, and `divG2D` at `∇_Pal`. -/
theorem palatini_exact_curvatures_cleared {R : Type*} [CommRing R] (H u w : R)
    (hu : palDen H * u = (H + 2) * (H + 4)) (hw : palDen H * w = H + 4) :
    ((palDen H) ^ 2 * pal2DNum H u w = H * (H + 4) * palDen H * rScalPalNum H) ∧
    ((palDen H) ^ 2 * rThNum2D H u w = H * (H + 4) * rThPalNum H) ∧
    ((palDen H) ^ 2 * rSpNum2D H u w = H * (H + 4) * rSpPalNum H) ∧
    ((palDen H) ^ 2 * divG2D H u w = divGPalNum H) := by
  have h1 : (palDen H) ^ 2 * pal2DInner H u w = -(H * (H + 2) * (H + 4) * palDen H) := by
    unfold pal2DInner palDen at *
    linear_combination
      ((H + 2) * ((H ^ 2 + 3 * H + 4) * u + (H + 2) * (H + 4))
        - (H ^ 2 + 5 * H + 4) * (H ^ 2 + 3 * H + 4) * w - (H + 4) * (H ^ 2 + 3 * H + 4)) * hu
      + (-(H ^ 2 + 5 * H + 4) * (H + 2) * (H + 4)
        - (H + 4) * ((H ^ 2 + 3 * H + 4) * w + (H + 4))
        + (H ^ 2 + 8 * H + 16) * (H ^ 2 + 3 * H + 4)) * hw
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold pal2DNum rScalPalNum
    linear_combination 2 * (H + 3) * h1
  · unfold rThNum2D rThPalNum palDen at *
    linear_combination
      -2 * (H + 3) * ((H + 2) * (H ^ 2 + 3 * H + 4) * u - (H + 4) * (H ^ 2 + 3 * H + 4)) * hw
      + 2 * (H + 3) * (H + 2) * (H ^ 2 + 2 * H) * hu
  · unfold rSpNum2D rSpPalNum palDen at *
    linear_combination
      2 * ((H + 2) * ((H ^ 2 + 3 * H + 4) * u + (H + 2) * (H + 4))
        - (H ^ 2 + 4 * H + 2) * (H ^ 2 + 3 * H + 4) * w - (2 * H + 6) * (H ^ 2 + 3 * H + 4)) * hu
      + 2 * (-(H ^ 2 + 4 * H + 2) * (H + 2) * (H + 4)
        - (H + 4) * ((H ^ 2 + 3 * H + 4) * w + (H + 4))
        + (H ^ 2 + 7 * H + 12) * (H ^ 2 + 3 * H + 4)) * hw
  · unfold divG2D divGPalNum palDen at *
    linear_combination
      ((H + 2) * ((H ^ 2 + 3 * H + 4) * u + (H + 2) * (H + 4))
        - (H ^ 2 + 6 * H + 7) * (H ^ 2 + 3 * H + 4) * w - 2 * (H ^ 2 + 3 * H + 4)) * hu
      + (-(H ^ 2 + 6 * H + 7) * (H + 2) * (H + 4)
        - (H + 4) * ((H ^ 2 + 3 * H + 4) * w + (H + 4))
        + (H ^ 2 + 8 * H + 17) * (H ^ 2 + 3 * H + 4)) * hw

/-- **Theorem 6 (Noncommutative Palatini–Levi-Civita Splitting & Curvature Permanence).**
For every `H > 0`:
1. `∇_Pal` splits strictly from `∇_HS`: `u_Pal < u_HS` (`O(H)` splitting) and `w_HS < w_Pal`
   (`O(H²)` splitting).
2. `∇_Pal` splits strictly from `∇_BM`: `u_Pal < u_BM` and `w_BM < w_Pal`.
3. **Curvature Permanence**: `rScalPalNum H < 0` (`R_q(Pal)` NEVER flips sign!).
4. **Exact `Spatial-S³` Preservation**: `rSpPalNum H + (palDen H)² = H² (H² + 4H + 5)` (ZERO `O(H)`).
5. **Noncommutative Metricity Trade-off**: `0 < divGPalNum H` (`div_1(g⁻¹)(Pal) = +H/2 + O(H²)`). -/
theorem palatini_hs_bm_splitting {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {H uPal wPal uHS wHS uBM wBM : K} (hH : 0 < H)
    (huP : palDen H * uPal = (H + 2) * (H + 4)) (hwP : palDen H * wPal = H + 4)
    (huH : 2 * uHS = 4 + H) (hwH : 2 * wHS = 2 - H)
    (huB : (H + 2) * uBM = (H + 4) * (H + 1)) (hwB : wBM = 1 - H) :
    (uPal < uHS ∧ wHS < wPal) ∧
    (uPal < uBM ∧ wBM < wPal) ∧
    (rScalPalNum H < 0 ∧
      rSpPalNum H + (palDen H) ^ 2 = H ^ 2 * (H ^ 2 + 4 * H + 5) ∧
      0 < divGPalNum H) := by
  have hDen : (0 : K) < palDen H := by unfold palDen; nlinarith
  have h2Den : (0 : K) < 2 * palDen H := by linarith
  have hH2Den : (0 : K) < (H + 2) * palDen H := mul_pos (by linarith) hDen
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · refine lt_of_mul_pos_sub h2Den ?_
    have hid : 2 * palDen H * (uHS - uPal) = H * (H + 1) * (H + 4) := by
      unfold palDen at *; linear_combination (H ^ 2 + 3 * H + 4) * huH - 2 * huP
    rw [hid]; positivity
  · refine lt_of_mul_pos_sub h2Den ?_
    have hid : 2 * palDen H * (wPal - wHS) = H ^ 2 * (H + 1) := by
      unfold palDen at *; linear_combination 2 * hwP - (H ^ 2 + 3 * H + 4) * hwH
    rw [hid]; positivity
  · refine lt_of_mul_pos_sub hH2Den ?_
    have hid : (H + 2) * palDen H * (uBM - uPal) = H * (H + 4) * (H ^ 2 + 3 * H + 3) := by
      unfold palDen at *; linear_combination (H ^ 2 + 3 * H + 4) * huB - (H + 2) * huP
    rw [hid]
    have hq : (0 : K) < H ^ 2 + 3 * H + 3 := by nlinarith
    positivity
  · refine lt_of_mul_pos_sub hDen ?_
    have hid : palDen H * (wPal - wBM) = H * (H ^ 2 + 2 * H + 2) := by
      unfold palDen at *; linear_combination hwP - (H ^ 2 + 3 * H + 4) * hwB
    rw [hid]
    have hq : (0 : K) < H ^ 2 + 2 * H + 2 := by nlinarith
    positivity
  · unfold rScalPalNum
    have : (0 : K) < 2 * (H + 2) * (H + 3) := by positivity
    linarith
  · unfold rSpPalNum palDen; ring
  · unfold divGPalNum
    have hq : (0 : K) < H ^ 3 + 6 * H ^ 2 + 11 * H + 4 := by positivity
    positivity

end Theorem6

/-! ## Theorem 7: Woronowicz 4-Form Palatini Soldering & `O(h⁵)` Holst Suppression -/

section Theorem7

/-- **Theorem 7 (Woronowicz 4-Form Palatini Soldering & `O(h⁵)` Holst Suppression).**
1. From the canonical Woronowicz 4-form contraction `M_2to2 = [2]_q² · lift` (`lift² = lift`),
   `Pal_4 = [2]_q² * R_unscaled` and `H * R_q = q² * [2]_q * R_unscaled` obey the exact cleared
   soldering identity `q² * Pal_4 = [2]_q * H * R_q`.
2. The exact Holst 4-form `holst4Form q u w = 3(q² - 1)(w - 1)(u - w - 1)` is:
   - Deck-odd under `q ↔ p` (`p * q = 1`): `q² * holst4Form p u w = -holst4Form q u w`;
   - Exact `O(h⁵)` on `∇_HS`: `4 * holst4Form q uHS wHS = -6(q² - 1) H²`;
   - Exact `O(h⁵)` on `∇_Pal` (`1/2` of HS at leading order):
     `(palDen H)² * holst4Form q uPal wPal = -6(q² - 1) H² (H + 2)`;
   - Exact `O(h⁵)` on `∇_BM` (`5×` larger than HS at leading order):
     `(H + 2) * holst4Form q uBM wBM = -3(q² - 1) H² (2H + 5)`. -/
theorem palatini_4form_soldering_and_holst_suppression {R : Type*} [CommRing R]
    (q p q2 H R_unscaled Pal4 Rq uHS wHS uPal wPal uBM wBM : R)
    (hpq : p * q = 1)
    (hPal : Pal4 = q2 ^ 2 * R_unscaled)
    (hRq : H * Rq = q ^ 2 * q2 * R_unscaled)
    (huH : 2 * uHS = 4 + H) (hwH : 2 * wHS = 2 - H)
    (huP : palDen H * uPal = (H + 2) * (H + 4)) (hwP : palDen H * wPal = H + 4)
    (huB : (H + 2) * uBM = (H + 4) * (H + 1)) (hwB : wBM = 1 - H) :
    (q ^ 2 * Pal4 = q2 * H * Rq) ∧
    (∀ u w : R, q ^ 2 * holst4Form p u w = -holst4Form q u w) ∧
    (4 * holst4Form q uHS wHS = -6 * (q ^ 2 - 1) * H ^ 2) ∧
    ((palDen H) ^ 2 * holst4Form q uPal wPal = -6 * (q ^ 2 - 1) * H ^ 2 * (H + 2)) ∧
    ((H + 2) * holst4Form q uBM wBM = -3 * (q ^ 2 - 1) * H ^ 2 * (2 * H + 5)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination q ^ 2 * hPal - q2 * hRq
  · intro u w
    unfold holst4Form
    linear_combination 3 * (w - 1) * (u - w - 1) * (p * q + 1) * hpq
  · unfold holst4Form
    linear_combination
      3 * (q ^ 2 - 1) * (2 * uHS - 2 * wHS - 2) * hwH
      - 3 * (q ^ 2 - 1) * H * (huH - hwH)
  · unfold holst4Form palDen at *
    linear_combination
      3 * (q ^ 2 - 1) * ((H ^ 2 + 3 * H + 4) * uPal - (H ^ 2 + 3 * H + 4) * wPal
        - (H ^ 2 + 3 * H + 4)) * hwP
      - 3 * (q ^ 2 - 1) * (H ^ 2 + 2 * H) * (huP - hwP)
  · unfold holst4Form
    linear_combination
      3 * (q ^ 2 - 1) * ((H + 2) * uBM - (H + 2) * wBM - (H + 2)) * hwB
      - 3 * (q ^ 2 - 1) * H * (huB - (H + 2) * hwB)

end Theorem7

/-! ## Theorem 8: Strict Curvature Ordering Chain `Pal < HS < BM` -/

section Theorem8

/-- **Theorem 8 (Strict Curvature Ordering Chain).**
For every `H > 0` over any strict ordered ring, the pivotal scalar curvature `R_q`, timelike Ricci
eigenvalue `r_θ`, and spatial 3-Ricci eigenvalue `r_sp` obey the exact strict ordering chains:
`R_q(Pal) < R_q(HS) < R_q(BM)`, `r_θ(Pal) < r_θ(HS) < r_θ(BM)`, and
`r_sp(Pal) < r_sp(HS) < r_sp(BM)`. -/
theorem palatini_hs_bm_ordering_chain {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    {H RPal RHS RBM rThPal rThHS rThBM rSpPal rSpHS rSpBM : K} (hH : 0 < H)
    (hRP : palDen H * RPal = rScalPalNum H)
    (hRH : 2 * RHS = rScalHSNum2 H)
    (hRB : (H + 2) * RBM = rScalBMNum H)
    (hTP : (palDen H) ^ 2 * rThPal = rThPalNum H)
    (hTH : 2 * rThHS = rThHSNum2 H)
    (hTB : rThBM = rThBMVal H)
    (hSP : (palDen H) ^ 2 * rSpPal = rSpPalNum H)
    (hSH : 2 * rSpHS = rSpHSNum2 H)
    (hSB : (H + 2) * rSpBM = rSpBMNum H) :
    (RPal < RHS ∧ RHS < RBM) ∧
    (rThPal < rThHS ∧ rThHS < rThBM) ∧
    (rSpPal < rSpHS ∧ rSpHS < rSpBM) := by
  have hDen : (0 : K) < palDen H := by unfold palDen; nlinarith
  have h2Den : (0 : K) < 2 * palDen H := by linarith
  have h2DenSq : (0 : K) < 2 * (palDen H) ^ 2 := by positivity
  have h2H2 : (0 : K) < 2 * (H + 2) := by linarith
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · refine lt_of_mul_pos_sub h2Den ?_
    have hid : 2 * palDen H * (RHS - RPal) = H * (H + 1) ^ 2 * (H + 2) * (H + 3) := by
      unfold palDen rScalPalNum rScalHSNum2 at *
      linear_combination (H ^ 2 + 3 * H + 4) * hRH - 2 * hRP
    rw [hid]; positivity
  · refine lt_of_mul_pos_sub h2H2 ?_
    have hid : 2 * (H + 2) * (RBM - RHS) = H * (H + 3) ^ 2 * (3 * H + 4) := by
      unfold rScalBMNum rScalHSNum2 at *
      linear_combination 2 * hRB - (H + 2) * hRH
    rw [hid]; positivity
  · refine lt_of_mul_pos_sub h2DenSq ?_
    have hid : 2 * (palDen H) ^ 2 * (rThHS - rThPal) =
        H * (H + 1) ^ 2 * (H + 3) * (H ^ 2 + 4 * H + 8) := by
      unfold palDen rThPalNum rThHSNum2 at *
      linear_combination (H ^ 2 + 3 * H + 4) ^ 2 * hTH - 2 * hTP
    rw [hid]
    have hq : (0 : K) < H ^ 2 + 4 * H + 8 := by nlinarith
    positivity
  · refine lt_of_mul_pos_sub (by norm_num : (0 : K) < 2) ?_
    have hid : 2 * (rThBM - rThHS) = 3 * H * (H + 3) := by
      unfold rThBMVal rThHSNum2 at *
      linear_combination 2 * hTB - hTH
    rw [hid]; positivity
  · refine lt_of_mul_pos_sub h2DenSq ?_
    have hid : 2 * (palDen H) ^ 2 * (rSpHS - rSpPal) =
        H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) := by
      unfold palDen rSpPalNum rSpHSNum2 at *
      linear_combination (H ^ 2 + 3 * H + 4) ^ 2 * hSH - 2 * hSP
    rw [hid]
    have hq : (0 : K) < H ^ 2 + 4 * H + 6 := by nlinarith
    positivity
  · refine lt_of_mul_pos_sub h2H2 ?_
    have hid : 2 * (H + 2) * (rSpBM - rSpHS) = H * (3 * H ^ 2 + 10 * H + 6) := by
      unfold rSpBMNum rSpHSNum2 at *
      linear_combination 2 * hSB - (H + 2) * hSH
    rw [hid]
    have hq : (0 : K) < 3 * H ^ 2 + 10 * H + 6 := by nlinarith
    positivity

end Theorem8

/-! ## Theorem 9: Concrete Integer Non-Vacuity Witnesses -/

section Theorem9

/-- **Theorem 9 (Concrete Integer Non-Vacuity Witnesses).**
Demonstrates satisfiability on `ℤ` with concrete evaluations at classical `H = 0` (`q = p = 1`)
and quantum `H = 1`, `H = 2`: exact pole zeros, Hessian signs, Palatini curvature permanence,
and strict positive obstructions. -/
theorem nonvacuity_witnesses_int :
    (rThPole (2 : ℤ) 1 = 0 ∧ rSpPole (2 : ℤ) 1 = 0 ∧ divGPole (2 : ℤ) 1 = 0 ∧
      rScalPole (2 : ℤ) 1 = 0) ∧
    (hess2DDet (0 : ℤ) = -1728 ∧ hess2DDet (1 : ℤ) = -10240 ∧
      hess3DDet (0 : ℤ) = -55296 ∧ hess3DDet (1 : ℤ) = -614400) ∧
    (rScalPalNum (0 : ℤ) = -12 ∧ rScalPalNum (1 : ℤ) = -24 ∧
      rScalHSNum2 (1 : ℤ) = 0 ∧ divGPalNum (1 : ℤ) = 44 ∧
      divGBianchiPalNum (1 : ℤ) = 5904) ∧
    (dPal3D_du (1 : ℤ) 1 2 1 0 = 0 ∧ dPal3D_dw (1 : ℤ) 1 2 1 0 = 0 ∧
      dPal3D_dZ (1 : ℤ) 1 2 1 0 = 0) := by
  decide

end Theorem9

/-! ## Theorem 10: Unified Capstone Package -/

section Theorem10

/-- **Theorem 10 (N28 Full Bicovariant Exhaustion & Noncommutative Palatini Capstone).**
Assembles the complete exhaustive classification across the 2D bimodule space `(u, w)` and the
full 3D torsion-free bicovariant left-connection space `(u, w, Z)`:
1. Classical-finiteness uniqueness lock `(u, w) = (2, 1)`;
2. Universal 2D all-connection No-Go (`Div₂ ∧ Spatial-S³ ∧ Bianchi₂` impossible, exact two-branch
   classification `∇_HS` vs `(3/56, -23/56)`, minimal Bianchi obstruction `|div_1(G_q)_θ / H| ≥ 93/112`);
3. Full 3D Palatini automatic bimodule selection (`Z = 0` forced with `hess3DDet < 0`);
4. Noncommutative Palatini–Levi-Civita splitting (`u_Pal < u_HS`, `w_HS < w_Pal`, `R_q(Pal) < 0`
   permanence, zero `O(H)` `Spatial-S³` shift, `+H/2` `Div₂` trade-off);
5. Exact Woronowicz 4-form soldering `q² * Pal_4 = [2]_q * H * R_q` and `O(h⁵)` Holst suppression. -/
theorem n28_full_bicovariant_exhaustion_and_palatini_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q p q2 u w Z a b R_unscaled Pal4 Rq uPal wPal uHS wHS uBM wBM : K)
    (hpq : p * q = 1) (hH : 0 < (q - p) ^ 2)
    (hPal : Pal4 = q2 ^ 2 * R_unscaled)
    (hRq : (q - p) ^ 2 * Rq = q ^ 2 * q2 * R_unscaled)
    (huP : palDen ((q - p) ^ 2) * uPal = ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4))
    (hwP : palDen ((q - p) ^ 2) * wPal = (q - p) ^ 2 + 4)
    (huH : 2 * uHS = 4 + (q - p) ^ 2) (hwH : 2 * wHS = 2 - (q - p) ^ 2)
    (huB : ((q - p) ^ 2 + 2) * uBM = ((q - p) ^ 2 + 4) * ((q - p) ^ 2 + 1))
    (hwB : wBM = 1 - (q - p) ^ 2) :
    ((rThPole u w = 0 ∧ rSpPole u w = 0) ↔ (u = 2 ∧ w = 1)) ∧
    (¬ (cDivG a b = 0 ∧ cSpatial4 a b = 0 ∧ cBianchi4 b = 0)) ∧
    (((dPal3D_du q p u w Z = 0 ∧ dPal3D_dw q p u w Z = 0 ∧ dPal3D_dZ q p u w Z = 0) ↔
      (Z = 0 ∧ palDen ((q - p) ^ 2) * u = ((q - p) ^ 2 + 2) * ((q - p) ^ 2 + 4) ∧
        palDen ((q - p) ^ 2) * w = (q - p) ^ 2 + 4)) ∧
      hess3DDet ((q - p) ^ 2) < 0) ∧
    ((uPal < uHS ∧ wHS < wPal) ∧ rScalPalNum ((q - p) ^ 2) < 0 ∧
      0 < divGPalNum ((q - p) ^ 2)) ∧
    (q ^ 2 * Pal4 = q2 * (q - p) ^ 2 * Rq ∧
      4 * holst4Form q uHS wHS = -6 * (q ^ 2 - 1) * ((q - p) ^ 2) ^ 2) := by
  have h1 := classical_finiteness_unique_lock u w
  have h2 := (universal_2d_all_connection_nogo a b).1
  have h3 := palatini_3d_automatic_bimodule_selection q p u w Z hpq
  have h4 := palatini_hs_bm_splitting hH huP hwP huH hwH huB hwB
  have h5 := palatini_4form_soldering_and_holst_suppression q p q2 ((q - p) ^ 2)
    R_unscaled Pal4 Rq uHS wHS uPal wPal uBM wBM hpq hPal hRq huH hwH huP hwP huB hwB
  exact ⟨h1, h2, h3, ⟨h4.1, h4.2.2.1, h4.2.2.2.2⟩, ⟨h5.1, h5.2.2.1⟩⟩

end Theorem10

/-! ## Theorem 11: The Einstein eigenvalue along the diagonal loop -/

section Theorem11

/-- The scalar of `∇_Pal` is the trace of its two Ricci eigenvalues: with `[3]_q = H + 3` the
quantum dimension of the `𝔰𝔩₂` block, `D² r_θ + (H + 3) D² r_sp = D · (D R_q)`. -/
theorem palatini_scalar_eq_trace {R : Type*} [CommRing R] (H : R) :
    rThPalNum H + (H + 3) * rSpPalNum H = palDen H * rScalPalNum H := by
  unfold rThPalNum rSpPalNum palDen rScalPalNum; ring

/-- **Theorem 11 (Einstein eigenvalues of `∇_Pal` along `θ` and along the loop).**
Let `rTh`, `rSp` be the Ricci eigenvalues of `∇_Pal` on `θ` and on the `𝔰𝔩₂` block, which contains
the diagonal loop `v = η₁₁ − η₂₂`, and `Rq` its scalar. For every `H ≥ 0`, the Einstein eigenvalue
`GLoop = rSp − Rq/2` satisfies `D² GLoop = (H + 2)(H³ + 4H² + 5H + 4) > 0`, and it is smaller than
`GTh = rTh − Rq/2`.

On `SU_q(2)` the direction `θ` is timelike and the energy density is `GTh > 0`. On `SU_q(1,1)` the
loop is timelike and lies on the minority side of the metric, so with the same coupling sign the
energy density is `−GLoop < 0`. -/
theorem palatini_loop_einstein_pos {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {H rTh rSp Rq GTh GLoop : K} (hH : 0 ≤ H)
    (hTh : palDen H ^ 2 * rTh = rThPalNum H) (hSp : palDen H ^ 2 * rSp = rSpPalNum H)
    (hR : palDen H * Rq = rScalPalNum H)
    (hGTh : 2 * GTh = 2 * rTh - Rq) (hGLoop : 2 * GLoop = 2 * rSp - Rq) :
    palDen H ^ 2 * (2 * GLoop) = 2 * ((H + 2) * (H ^ 3 + 4 * H ^ 2 + 5 * H + 4)) ∧
      0 < GLoop ∧ GLoop < GTh := by
  have hD : 0 < palDen H ^ 2 := by unfold palDen; positivity
  have e : palDen H ^ 2 * (2 * GLoop) =
      2 * ((H + 2) * (H ^ 3 + 4 * H ^ 2 + 5 * H + 4)) := by
    unfold palDen rSpPalNum rScalPalNum at *
    linear_combination (H ^ 2 + 3 * H + 4) ^ 2 * hGLoop + 2 * hSp - (H ^ 2 + 3 * H + 4) * hR
  have d : palDen H ^ 2 * (GTh - GLoop) = 2 * (H + 2) * (2 * H ^ 2 + 7 * H + 4) := by
    have h2 : 2 * (GTh - GLoop) = 2 * (rTh - rSp) := by linear_combination hGTh - hGLoop
    have h1 : GTh - GLoop = rTh - rSp := by linarith
    rw [h1]
    unfold palDen rThPalNum rSpPalNum at *
    linear_combination hTh - hSp
  refine ⟨e, ?_, ?_⟩
  · have hp : 0 < palDen H ^ 2 * (2 * GLoop) := by rw [e]; positivity
    linarith [pos_of_mul_pos_right hp hD.le]
  · have hp : 0 < palDen H ^ 2 * (GTh - GLoop) := by rw [d]; positivity
    linarith [pos_of_mul_pos_right hp hD.le]

end Theorem11

end QOU.StandardModel.N28FullBicovariantExhaustionAndPalatini
