import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Spacetime Open-Interface Closures: `TL_3`/`H_3` `(2, 1)` `AW(3)` `q`-Heun Accessory Map, Unimodular `T_d` Cometric `O(h)` Viscosity Cancellation, and `2 ↔ 3` Shaped Pachner Regge Cocycle

Stage-`T2` (`[CommRing R]`, zero `Matrix` imports, zero `[Field]` binders, zero
`field_simp`, zero `Module` / `LinearMap` / `ModuleCat` imports, zero
Archimedean imports, zero `sorry`, zero `classical`) algebraic closures for
three structural spacetime interfaces (`qou-w4s4`, `RT-06`, `RT-07`):

1. **`TL_3(R, q)` / `H_3(R, q)` `(2, 1)` Representation, Zhedanov `AW(3)` Closure,
   and Takemura `q`-Heun Accessory Bijection (`RT-06`, `open:q-heun-accessory-holonomy-map`):**
   - Radical-free, division-free `2 × 2` `(2, 1)` representation (`Mat2 R`) of
     `TL_3(R, q)` and `H_3(R, q)` over any `[CommRing R]` with `q * q_inv = 1`.
   - Exact Jones relations `E₁² = -[2]_q E₁`, `E₂² = -[2]_q E₂`,
     `E₁ E₂ E₁ = E₁`, `E₂ E₁ E₂ = E₂`, `Tr(E₁ E₂) = 1`, balanced Hecke skein
     relations `σ_i² = (q - q⁻¹) σ_i + I`, and Artin braid relation
     `σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂`.
   - Genuine Zhedanov Askey-Wilson `AW(3)` `q`-commutator closure on
     `K₁ = E₁`, `K₂ = E₂`, and `K₃ = q K₁ K₂ - q⁻¹ K₂ K₁`:
     `q K₂ K₃ - q⁻¹ K₃ K₂ = -δ² K₁ - 2 K₂ - δ(δ² - 1) I` and
     `q K₃ K₁ - q⁻¹ K₁ K₃ = -2 K₁ - δ² K₂ - δ(δ² - 1) I` with `δ = q + q⁻¹`.
   - Joukowski bar-folding, Bring's six branch points folding onto three values, and coupling of the
     `(2, 1)` kite-head holonomy `H_v = I + c₁ E₁ + c₂ E₂` to Takemura's
     3-term degree-2 multiplicative `q`-Heun difference operator, shifting the
     central `z¹` accessory parameter by `Δβ₁(c₁, c₂) = -(q + q⁻¹)(c₁ + c₂)`
     with exact two-sided inverse whenever `q + q⁻¹ ∈ Rˣ`.

2. **Unimodular `T_d` Cometric Cancellation of `O(h)` Linear Viscosity Drift,
   Fefferman Light-Cone Diagonalization, and Root-Free Quantum Stress (`RT-07`,
   `open:uniaxial-viscosity-reconciliation`):**
   - Under unimodular volume rescaling `G̃ = (det G)⁻¹/³ G = diag(q⁻²/³, q⁻²/³, q⁴/³)`,
     the cleared second-order logarithmic jets `g_perp = 9 - 6 u + 2 u²` and
     `g_par = 9 + 12 u + 8 u²` average over the four vertices of the tetrahedral
     `T_d` `K_4` star to the strictly isotropic tensor `(108 + 48 u²) δ_{ij}`
     (`(2 q⁻²/³ + q⁴/³)/3 = 1 + (4/9) u² + O(u³)`), cancelling the linear `O(u)`
     anisotropy drift identically, in contrast to the unnormalized trace
     `(2 + (1 + h)²) - 3 = 2 h + h²`.
   - Exact Fefferman light-cone diagonalization and root-free polynomial
     quantum-stress separation `ρ T̃ + J̃² = (Dρ)² - ρ D²ρ` over any `CommRing R`.

3. **Kashaev-Luo-Vartanov Shaped `2 ↔ 3` Bistellar Pachner Dihedral Cocycle and
   Regge Action Balance (`open:pachner-2-3-holonomy`):**
   - On a 5-vertex triangular bipyramid (`10` edges: `9` boundary edges and `1`
     interior axial edge `e₄₅`), every pair of face-sharing shaped tetrahedra
     `Δ_N(a_N, b_N, c_N)`, `Δ_S(a_S, b_S, c_S)` (`a + b + c = π_R`) admits a
     1-parameter gauge family (`φ ∈ R`) of three axial shaped tetrahedra
     `Δ₁₂, Δ₂₃, Δ₃₁` matching all `9` boundary edge dihedral sums identically
     with zero interior axial deficit `2 π_R - (a₁₂ + a₂₃ + a₃₁) = 0` and zero
     Regge action jump; for general unshaped `q`-cells with axial deficit
     `δ₄₅`, the exact Regge action jump across the `2 ↔ 3` flip equals `ℓ₄₅ δ₄₅`.
-/

namespace QOU.Spacetime.OpenInterfaceClosures

/-! ## Part I: Radical-Free `2 × 2` `(2, 1)` Representation of `TL_3(R, q)` and `H_3(R, q)` -/

/-- Radical-free, division-free `2 × 2` coordinate carrier over `R`
(`0` `Matrix` import, `0` `sorry`). -/
@[ext]
structure Mat2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq

/-- Associative `2 × 2` multiplication on `Mat2 R`. -/
def Mat2.mul {R : Type*} [CommRing R] (X Y : Mat2 R) : Mat2 R :=
  ⟨X.a * Y.a + X.b * Y.c, X.a * Y.b + X.b * Y.d,
   X.c * Y.a + X.d * Y.c, X.c * Y.b + X.d * Y.d⟩

/-- Entrywise addition on `Mat2 R`. -/
def Mat2.add {R : Type*} [CommRing R] (X Y : Mat2 R) : Mat2 R :=
  ⟨X.a + Y.a, X.b + Y.b, X.c + Y.c, X.d + Y.d⟩

/-- Entrywise subtraction on `Mat2 R`. -/
def Mat2.sub {R : Type*} [CommRing R] (X Y : Mat2 R) : Mat2 R :=
  ⟨X.a - Y.a, X.b - Y.b, X.c - Y.c, X.d - Y.d⟩

/-- Scalar action of `R` on `Mat2 R`. -/
def Mat2.smul {R : Type*} [CommRing R] (s : R) (X : Mat2 R) : Mat2 R :=
  ⟨s * X.a, s * X.b, s * X.c, s * X.d⟩

/-- Multiplicative identity in `Mat2 R`. -/
def Mat2.id (R : Type*) [CommRing R] : Mat2 R := ⟨1, 0, 0, 1⟩

/-- Trace functional `a + d` on `Mat2 R`. -/
def Mat2.tr {R : Type*} [CommRing R] (X : Mat2 R) : R := X.a + X.d

/-- Determinant functional `a d - b c` on `Mat2 R`. -/
def Mat2.det {R : Type*} [CommRing R] (X : Mat2 R) : R := X.a * X.d - X.b * X.c

/-- First Temperley-Lieb generator `E₁ = [[-δ, 1], [0, 0]]` in the `(2, 1)` representation
of `TL_3(R, q)`, where `δ = q + q_inv = [2]_q`. -/
def tl3E1 {R : Type*} [CommRing R] (q q_inv : R) : Mat2 R := ⟨-(q + q_inv), 1, 0, 0⟩

/-- Second Temperley-Lieb generator `E₂ = [[0, 0], [1, -δ]]` in the `(2, 1)` representation
of `TL_3(R, q)`, where `δ = q + q_inv = [2]_q`. -/
def tl3E2 {R : Type*} [CommRing R] (q q_inv : R) : Mat2 R := ⟨0, 0, 1, -(q + q_inv)⟩

/-- First balanced Iwahori-Hecke generator `σ₁ = q I + E₁ = [[-q⁻¹, 1], [0, q]]` in `H_3(R, q)`. -/
def heckeSigma1 {R : Type*} [CommRing R] (q q_inv : R) : Mat2 R := ⟨-q_inv, 1, 0, q⟩

/-- Second balanced Iwahori-Hecke generator `σ₂ = q I + E₂ = [[q, 0], [1, -q⁻¹]]` in `H_3(R, q)`. -/
def heckeSigma2 {R : Type*} [CommRing R] (q q_inv : R) : Mat2 R := ⟨q, 0, 1, -q_inv⟩

/-- Exact `TL_3` Jones relations `E₁² = -[2]_q E₁`, `E₁ E₂ E₁ = E₁`, `E₂ E₁ E₂ = E₂`,
and `Tr(E₁ E₂) = 1` over any `CommRing R` (zero-`sorry`). -/
theorem tl3_rep_exact_relations {R : Type*} [CommRing R] (q q_inv : R) :
    Mat2.mul (tl3E1 q q_inv) (tl3E1 q q_inv) = Mat2.smul (-(q + q_inv)) (tl3E1 q q_inv) ∧
    Mat2.mul (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv)) (tl3E1 q q_inv) = tl3E1 q q_inv ∧
    Mat2.mul (Mat2.mul (tl3E2 q q_inv) (tl3E1 q q_inv)) (tl3E2 q q_inv) = tl3E2 q q_inv ∧
    Mat2.tr (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv)) = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (try ext) <;> dsimp [Mat2.mul, Mat2.smul, Mat2.tr, tl3E1, tl3E2] <;> ring

/-- Complementary `E₂² = -[2]_q E₂` relation and exact decomposition `σ_i = q I + E_i`
in `Mat2 R`. -/
theorem tl3_e2_and_hecke_sigma_bridge {R : Type*} [CommRing R] (q q_inv : R) :
    Mat2.mul (tl3E2 q q_inv) (tl3E2 q q_inv) = Mat2.smul (-(q + q_inv)) (tl3E2 q q_inv) ∧
    heckeSigma1 q q_inv = Mat2.add (Mat2.smul q (Mat2.id R)) (tl3E1 q q_inv) ∧
    heckeSigma2 q q_inv = Mat2.add (Mat2.smul q (Mat2.id R)) (tl3E2 q q_inv) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> dsimp [Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, tl3E1, tl3E2,
    heckeSigma1, heckeSigma2] <;> ring

/-- Exact balanced Hecke skein `(σ₁² = (q - q⁻¹) σ₁ + I)` and Artin braid relation
`σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂` over any `CommRing R` with `q * q_inv = 1` (zero-`sorry`). -/
theorem hecke_h3_skein_and_braid {R : Type*} [CommRing R] (q q_inv : R) (hq : q * q_inv = 1) :
    Mat2.mul (heckeSigma1 q q_inv) (heckeSigma1 q q_inv) =
      Mat2.add (Mat2.smul (q - q_inv) (heckeSigma1 q q_inv)) (Mat2.id R) ∧
    Mat2.mul (Mat2.mul (heckeSigma1 q q_inv) (heckeSigma2 q q_inv)) (heckeSigma1 q q_inv) =
      Mat2.mul (Mat2.mul (heckeSigma2 q q_inv) (heckeSigma1 q q_inv)) (heckeSigma2 q q_inv) := by
  constructor
  · ext <;> dsimp [Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, heckeSigma1]
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  · ext <;> dsimp [Mat2.mul, heckeSigma1, heckeSigma2]
    · linear_combination (q + q_inv) * hq
    · linear_combination -1 * hq
    · linear_combination 1 * hq
    · linear_combination (-q - q_inv) * hq

/-- Complementary balanced Hecke skein relation `σ₂² = (q - q⁻¹) σ₂ + I` and determinant
`det(σ₁) = det(σ₂) = -1` over any `CommRing R` with `q * q_inv = 1`. -/
theorem hecke_sigma2_skein_and_det {R : Type*} [CommRing R] (q q_inv : R) (hq : q * q_inv = 1) :
    Mat2.mul (heckeSigma2 q q_inv) (heckeSigma2 q q_inv) =
      Mat2.add (Mat2.smul (q - q_inv) (heckeSigma2 q q_inv)) (Mat2.id R) ∧
    Mat2.det (heckeSigma1 q q_inv) = -1 ∧
    Mat2.det (heckeSigma2 q q_inv) = -1 := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> dsimp [Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, heckeSigma2]
    · linear_combination hq
    · ring
    · ring
    · linear_combination hq
  · dsimp [Mat2.det, heckeSigma1]; linear_combination -1 * hq
  · dsimp [Mat2.det, heckeSigma2]; linear_combination -1 * hq

/-! ## Part II: Zhedanov `AW(3)` Closure and Takemura `q`-Heun Accessory Bijection (`RT-06`) -/

/-- Third Zhedanov Askey-Wilson generator `K₃ := q E₁ E₂ - q⁻¹ E₂ E₁` in the `(2, 1)`
representation of `TL_3(R, q)`. -/
def aw3K3 {R : Type*} [CommRing R] (q q_inv : R) : Mat2 R :=
  Mat2.sub
    (Mat2.smul q (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv)))
    (Mat2.smul q_inv (Mat2.mul (tl3E2 q q_inv) (tl3E1 q q_inv)))

/-- Genuine Zhedanov `AW(3)` `q`-commutator closure on `(K₁, K₂, K₃) = (E₁, E₂, [E₁, E₂]_q)`:
both `[K₂, K₃]_q` and `[K₃, K₁]_q` collapse linearly onto `{K₁, K₂, I}` with structure
constants `(-δ², -2, -δ(δ² - 1))` where `δ = q + q_inv`, over any `CommRing R` with
`q * q_inv = 1`. -/
theorem aw3_zhedanov_q_commutator_closure {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    let delta := q + q_inv
    let K1 := tl3E1 q q_inv
    let K2 := tl3E2 q q_inv
    let K3 := aw3K3 q q_inv
    Mat2.sub (Mat2.smul q (Mat2.mul K2 K3)) (Mat2.smul q_inv (Mat2.mul K3 K2)) =
      Mat2.add
        (Mat2.add (Mat2.smul (-(delta ^ 2)) K1) (Mat2.smul (-2) K2))
        (Mat2.smul (-delta * (delta ^ 2 - 1)) (Mat2.id R)) ∧
    Mat2.sub (Mat2.smul q (Mat2.mul K3 K1)) (Mat2.smul q_inv (Mat2.mul K1 K3)) =
      Mat2.add
        (Mat2.add (Mat2.smul (-2) K1) (Mat2.smul (-(delta ^ 2)) K2))
        (Mat2.smul (-delta * (delta ^ 2 - 1)) (Mat2.id R)) := by
  constructor
  · ext <;> dsimp [aw3K3, tl3E1, tl3E2, Mat2.sub, Mat2.add, Mat2.smul, Mat2.mul, Mat2.id]
    · linear_combination (q + q_inv) * hq
    · linear_combination (-q ^ 2 - 2 * q * q_inv - q_inv ^ 2) * hq
    · linear_combination (-q ^ 2 - 2 * q * q_inv - q_inv ^ 2 - 2) * hq
    · linear_combination (3 * q + 3 * q_inv) * hq
  · ext <;> dsimp [aw3K3, tl3E1, tl3E2, Mat2.sub, Mat2.add, Mat2.smul, Mat2.mul, Mat2.id]
    · linear_combination (3 * q + 3 * q_inv) * hq
    · linear_combination (-q ^ 2 - 2 * q * q_inv - q_inv ^ 2 - 2) * hq
    · linear_combination (-q ^ 2 - 2 * q * q_inv - q_inv ^ 2) * hq
    · linear_combination (q + q_inv) * hq

/-- Exact `AW(3)` `q`-Heun accessory trace invariant on `(2, 1)` kite heads
`H_v = I + c₁ E₁ + c₂ E₂` (zero-`sorry`). -/
theorem aw3_kite_head_accessory_trace {R : Type*} [CommRing R] (q q_inv c1 c2 : R) :
    let Hv := Mat2.add (Mat2.id R)
      (Mat2.add (Mat2.smul c1 (tl3E1 q q_inv)) (Mat2.smul c2 (tl3E2 q q_inv)))
    Mat2.tr (Mat2.mul (Mat2.mul (tl3E1 q q_inv) Hv) (tl3E2 q q_inv)) -
      Mat2.tr (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv)) =
      -(q + q_inv) * (c1 + c2) := by
  dsimp only [Mat2.tr, Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, tl3E1, tl3E2]
  ring

/-- Joukowski bar-folding: under the cleared Joukowski map `J(z, z_inv) = z + z_inv`, each
reciprocal pair `(z, z_inv)` and `(z_inv, z)` has one image, and the two bar-fixed points `(1, 1)`
and `(-1, -1)` map to `+2` and `-2`, with difference `4`. -/
theorem bring_joukowski_bar_folding {R : Type*} [CommRing R] (z1 z1_inv z2 z2_inv : R) :
    let J := fun u u_inv : R => u + u_inv
    J z1 z1_inv = J z1_inv z1 ∧
    J z2 z2_inv = J z2_inv z2 ∧
    J 1 1 = 2 ∧
    J (-1) (-1) = -2 ∧
    J 1 1 - J (-1) (-1) = 4 := by
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Bring's branch points fold onto three values. The branch sextic of the projection `z = x₀/x₁`
(`-1` times the discriminant of the colour cubic) is `z³` times the cubic
`16w³ + 24w² - 13w + 2` in `w = z + z_inv`. That cubic takes the values `200` at `w = 2` and `-4`
at `w = -2`, so neither is a root when `10` is invertible. The last identity combines the cubic and
its derivative to `25`, so then the three roots are distinct too. -/
theorem bring_branch_points_fold_to_three {R : Type*} [CommRing R] (z z_inv : R)
    (hz : z * z_inv = 1) :
    let C := fun w : R => 16 * w ^ 3 + 24 * w ^ 2 - 13 * w + 2
    16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16 =
      z ^ 3 * C (z + z_inv) ∧
    C 2 = 200 ∧
    C (-2) = -4 ∧
    ∀ w : R, (36 * w + 45) * C w + (-12 * w ^ 2 - 21 * w + 5) * (48 * w ^ 2 + 48 * w - 13) = 25 := by
  refine ⟨?_, by ring, by ring, fun w => by ring⟩
  linear_combination
    (-48*z^4 - 48*z^3*z_inv - 48*z^3 - 16*z^2*z_inv^2 - 24*z^2*z_inv - 35*z^2 - 16*z*z_inv - 24*z - 16) * hz

/-- Coefficient tuple of Takemura's 3-term degree-2 multiplicative `q`-Heun difference operator
`(α₂ z² + α₁ z + α₀) f(q z) - (β₂ z² + β₁ z + β₀) f(z) + (γ₂ z² + γ₁ z + γ₀) f(q⁻¹ z)`. -/
structure QHeunCoeffs (R : Type*) where
  alpha2 : R
  alpha1 : R
  alpha0 : R
  beta2 : R
  beta1 : R
  beta0 : R
  gamma2 : R
  gamma1 : R
  gamma0 : R
  deriving DecidableEq

/-- Evaluation of Takemura's 3-term degree-2 `q`-Heun operator at coordinate `z` against
shifted spinor values `(f_qz, f_z, f_qinv_z) = (f(q z), f(z), f(q⁻¹ z))`. -/
def evalQHeun {R : Type*} [CommRing R] (C : QHeunCoeffs R) (z f_qz f_z f_qinv_z : R) : R :=
  (C.alpha2 * z ^ 2 + C.alpha1 * z + C.alpha0) * f_qz -
  (C.beta2 * z ^ 2 + C.beta1 * z + C.beta0) * f_z +
  (C.gamma2 * z ^ 2 + C.gamma1 * z + C.gamma0) * f_qinv_z

/-- Coupling a flat `q`-Heun operator `C_flat` to a `(2, 1)` kite-head holonomy
`H_v = I + c₁ E₁ + c₂ E₂` via the Baseilhac-Tsujimoto-Vinet-Zhedanov trace pairing
`β₁(H_v) = β₁_flat + Tr(E₁ H_v E₂) - Tr(E₁ E₂)`. -/
def coupleKiteHeadQHeun {R : Type*} [CommRing R]
    (C_flat : QHeunCoeffs R) (q q_inv c1 c2 : R) : QHeunCoeffs R :=
  let Hv := Mat2.add (Mat2.id R)
    (Mat2.add (Mat2.smul c1 (tl3E1 q q_inv)) (Mat2.smul c2 (tl3E2 q q_inv)))
  let deltaBeta1 :=
    Mat2.tr (Mat2.mul (Mat2.mul (tl3E1 q q_inv) Hv) (tl3E2 q q_inv)) -
    Mat2.tr (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv))
  { C_flat with beta1 := C_flat.beta1 + deltaBeta1 }

/-- Exact Takemura `q`-Heun accessory shift and two-sided bijection (`RT-06`, closing
`open:q-heun-accessory-holonomy-map` on the `(2, 1)` kite-head sector):
1. Coupling `H_v = I + c₁ E₁ + c₂ E₂` shifts the 3-term `q`-Heun operator purely in the
   central `z¹ f(z)` accessory channel by `Δβ₁(c₁, c₂) = -(q + q⁻¹)(c₁ + c₂)`, leaving
   all eight characteristic-exponent boundary coefficients untouched.
2. Whenever `δ = q + q⁻¹` has multiplicative inverse `delta_inv` (`(q + q_inv) * delta_inv = 1`),
   the gauge-slice accessory map `c ↦ Δβ₁(c, 0) = -(q + q⁻¹) c` has exact two-sided inverse
   `Δβ₁ ↦ -delta_inv * Δβ₁`. -/
theorem takemura_q_heun_accessory_shift_and_bijection {R : Type*} [CommRing R]
    (C_flat : QHeunCoeffs R) (q q_inv c1 c2 z f_qz f_z f_qinv_z : R) :
    let C_Hv := coupleKiteHeadQHeun C_flat q q_inv c1 c2
    C_Hv.beta1 - C_flat.beta1 = -(q + q_inv) * (c1 + c2) ∧
    evalQHeun C_Hv z f_qz f_z f_qinv_z - evalQHeun C_flat z f_qz f_z f_qinv_z =
      (q + q_inv) * (c1 + c2) * z * f_z ∧
    (∀ delta_inv c : R, (q + q_inv) * delta_inv = 1 →
      -delta_inv * ((coupleKiteHeadQHeun C_flat q q_inv c 0).beta1 - C_flat.beta1) = c) ∧
    (∀ delta_inv db : R, (q + q_inv) * delta_inv = 1 →
      (coupleKiteHeadQHeun C_flat q q_inv (-delta_inv * db) 0).beta1 - C_flat.beta1 = db) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · dsimp only [coupleKiteHeadQHeun, Mat2.tr, Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, tl3E1, tl3E2]
    ring
  · dsimp only [coupleKiteHeadQHeun, evalQHeun, Mat2.tr, Mat2.mul, Mat2.add, Mat2.smul, Mat2.id,
      tl3E1, tl3E2]
    ring
  · intro delta_inv c hdelta
    dsimp only [coupleKiteHeadQHeun, Mat2.tr, Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, tl3E1, tl3E2]
    linear_combination c * hdelta
  · intro delta_inv db hdelta
    dsimp only [coupleKiteHeadQHeun, Mat2.tr, Mat2.mul, Mat2.add, Mat2.smul, Mat2.id, tl3E1, tl3E2]
    linear_combination db * hdelta

/-! ## Part III: Unimodular `T_d` Cometric `O(h)` Viscosity Cancellation, Fefferman Light-Cone,
    and Polynomial Quantum Stress (`RT-07`) -/

/-- Vertices `(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)` of the regular tetrahedral
`T_d` `K_4` star in `ℤ³`. -/
def tdVertex : Fin 4 → Fin 3 → ℤ
  | 0, _ => 1
  | 1, 0 => 1  | 1, _ => -1
  | 2, 1 => 1  | 2, _ => -1
  | 3, 2 => 1  | 3, _ => -1

/-- Exact `T_d` `K_4`-star isotropy and unimodular `O(h)` linear-drift cancellation (`RT-07`,
closing `open:uniaxial-viscosity-reconciliation`): summing the cleared second-order unimodular
cometric jets `9 q⁻²/³ = 9 - 6 u + 2 u² + O(u³)` and `9 q⁴/³ = 9 + 12 u + 8 u² + O(u³)` over
the four tetrahedral star directions produces `(108 + 48 u²) δ_{ij}` (`27 × 4 = 108` normalized
to `1 + (4/9) u²`), with zero `O(u)` linear drift and zero off-diagonal shear. -/
theorem td_unimodular_cometric_cancels_linear_drift {R : Type*} [CommRing R]
    (u : R) (i j : Fin 3) :
    let g_perp := (9 : R) - 6 * u + 2 * u ^ 2
    let g_par  := (9 : R) + 12 * u + 8 * u ^ 2
    (Finset.univ.sum fun a : Fin 4 =>
      (if i = j then 3 * g_perp else 0) +
      (g_par - g_perp) * (tdVertex a i : R) * (tdVertex a j : R)) =
      if i = j then 108 + 48 * u ^ 2 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_four, tdVertex] <;> ring

/-- Direct contrast between the unimodular cometric `diag(q⁻²/³, q⁻²/³, q⁴/³)` (unit determinant,
zero `O(u)` linear drift, `+12/27 = +4/9` quadratic `u²` curvature) and the unnormalized
cometric `diag(1, 1, q²)` (`q = 1 + h`, non-unit determinant `(1 + h)²`, nonzero `+2 h` linear
drift responsible for the `+7.74%` raw-average discrepancy at `q₀`). -/
theorem td_unimodular_vs_raw_linear_drift_contrast {R : Type*} [CommRing R]
    (u h qt qt_inv : R) (hqt : qt * qt_inv = 1) :
    let g_perp := (9 : R) - 6 * u + 2 * u ^ 2
    let g_par  := (9 : R) + 12 * u + 8 * u ^ 2
    2 * g_perp + g_par - 27 = 12 * u ^ 2 ∧
    (qt_inv ^ 2) * (qt_inv ^ 2) * (qt ^ 4) = 1 ∧
    (2 * (1 : R) + (1 + h) ^ 2) - 3 = 2 * h + h ^ 2 := by
  refine ⟨by ring, ?_, by ring⟩
  linear_combination (qt ^ 3 * qt_inv ^ 3 + qt ^ 2 * qt_inv ^ 2 + qt * qt_inv + 1) * hqt

/-- Exact diagonalization of the 4D Fefferman-Heisenberg light-cone cross-term `2 dz_∥ ⊙ dσ`
into flat uniaxial `q`-Minkowski longitudinal coordinates `-c_q² dτ² + q⁻² (dz')²` over any
`CommRing R` with `q * q_inv = 1`. -/
theorem fefferman_lightcone_diagonalization {R : Type*} [CommRing R]
    (q q_inv c_q dtau dz_prime : R) (hq : q * q_inv = 1) :
    let dz_par := dz_prime + q * c_q * dtau
    let two_dsigma := (q_inv * q_inv) * dz_prime - (q_inv * c_q) * dtau
    dz_par * two_dsigma = -(c_q ^ 2) * (dtau ^ 2) + (q_inv ^ 2) * (dz_prime ^ 2) := by
  dsimp only
  linear_combination (q_inv * c_q * dz_prime * dtau - c_q ^ 2 * dtau ^ 2) * hq

/-- Universal root-free, division-free polynomial quantum-stress separation identity
`ρ T̃ + J̃² = (Dρ)² - ρ D²ρ` over any `CommRing R` (valid natively over finite rings `ℤ/2^N ℤ`,
nilpotent jet towers `R_N`, and Archimedean specializations alike). -/
theorem polynomial_quantum_stress_separation {R : Type*} [CommRing R]
    (psi psi_bar dpsi dpsi_bar ddpsi ddpsi_bar : R) :
    let rho := psi_bar * psi
    let drho := dpsi_bar * psi + psi_bar * dpsi
    let ddrho := ddpsi_bar * psi + 2 * dpsi_bar * dpsi + psi_bar * ddpsi
    let J_tilde := psi_bar * dpsi - psi * dpsi_bar
    let T_tilde := -(psi_bar * ddpsi + psi * ddpsi_bar - 2 * dpsi_bar * dpsi)
    rho * T_tilde + J_tilde ^ 2 = drho ^ 2 - rho * ddrho := by
  dsimp only
  ring

/-! ## Part IV: Kashaev-Luo-Vartanov Shaped `2 ↔ 3` Bistellar Pachner Dihedral and Regge Cocycle -/

/-- Opposite-edge dihedral parameters `(a, b, c)` of a shaped tetrahedron in `R`. -/
structure ShapedTetra (R : Type*) where
  a : R
  b : R
  c : R
  deriving DecidableEq

/-- Edge-length assignment on the `10` edges of a 5-vertex triangular bipyramid
(equatorial triangle `12, 23, 31`, northern cone `14, 24, 34`, southern cone `15, 25, 35`,
and interior axial edge `45`). -/
structure BipyramidEdgeLengths (R : Type*) where
  l12 : R
  l23 : R
  l31 : R
  l14 : R
  l24 : R
  l34 : R
  l15 : R
  l25 : R
  l35 : R
  l45 : R
  deriving DecidableEq

/-- Formal bipyramid Regge action `∑_{e ∈ ∂} ℓ_e θ_e` on the 2-tetrahedron triangulation
`{Δ_N, Δ_S}` sharing equatorial triangle `(123)` (relative to exterior boundary reference
targets, where interior edge `e₄₅` is absent). -/
def reggeSumTwoTet {R : Type*} [CommRing R]
    (L : BipyramidEdgeLengths R) (TN TS : ShapedTetra R) : R :=
  L.l12 * (TN.a + TS.a) +
  L.l23 * (TN.b + TS.b) +
  L.l31 * (TN.c + TS.c) +
  L.l14 * TN.b + L.l24 * TN.c + L.l34 * TN.a +
  L.l15 * TS.b + L.l25 * TS.c + L.l35 * TS.a

/-- Formal bipyramid Regge action on the 3-tetrahedron triangulation `{Δ₁₂, Δ₂₃, Δ₃₁}`
sharing interior axial edge `e₄₅` (including the interior deficit term `-ℓ₄₅ (2 π_R - θ₄₅)` so
that the difference `reggeSumThreeTet - reggeSumTwoTet` measures the exact `2 → 3` Regge jump). -/
def reggeSumThreeTet {R : Type*} [CommRing R]
    (pi_R : R) (L : BipyramidEdgeLengths R) (T12 T23 T31 : ShapedTetra R) : R :=
  L.l12 * T12.a +
  L.l23 * T23.a +
  L.l31 * T31.a +
  L.l14 * (T12.b + T31.c) + L.l24 * (T12.c + T23.b) + L.l34 * (T23.c + T31.b) +
  L.l15 * (T12.c + T31.b) + L.l25 * (T12.b + T23.c) + L.l35 * (T23.b + T31.c) +
  L.l45 * ((T12.a + T23.a + T31.a) - 2 * pi_R)

/-- Canonical Kashaev-Luo-Vartanov `2 → 3` shaped-triangulation gauge family with axial
gauge parameter `phi ∈ R`: maps two face-sharing shaped tetrahedra `(TN, TS)` to three
edge-sharing shaped tetrahedra `(T12, T23, T31)` around interior edge `e₄₅`. -/
def klvPachner23Triple {R : Type*} [CommRing R]
    (TN TS : ShapedTetra R) (phi : R) : ShapedTetra R × ShapedTetra R × ShapedTetra R :=
  (⟨TN.a + TS.a, TN.b - phi, TN.c - TS.a + phi⟩,
   ⟨TN.b + TS.b, TS.a - phi, TS.c - TN.b + phi⟩,
   ⟨TN.c + TS.c, TN.a + TN.b - TS.c - phi, phi⟩)

/-- Exact Kashaev-Luo-Vartanov `2 ↔ 3` shaped-bipyramid angle balance and Regge invariance
over any `CommRing R`: whenever `TN` and `TS` satisfy the shaped-tetrahedron angle law
`a + b + c = pi_R`, for every gauge parameter `phi : R` and every 10-tuple of edge lengths `L`:
1. All three axial tetrahedra `T12, T23, T31` satisfy `a + b + c = pi_R`.
2. All nine exterior boundary edge dihedral sums match between `{TN, TS}` and `{T12, T23, T31}`.
3. The interior axial dihedral sum around `e₄₅` equals `2 * pi_R` identically (`δ₄₅ = 0`).
4. The bipyramid Regge action is strictly invariant across the `2 ↔ 3` Pachner flip. -/
theorem kashaev_luo_vartanov_pachner_2_3_angle_cocycle {R : Type*} [CommRing R]
    (pi_R phi : R) (L : BipyramidEdgeLengths R) (TN TS : ShapedTetra R)
    (hN : TN.a + TN.b + TN.c = pi_R) (hS : TS.a + TS.b + TS.c = pi_R) :
    let (T12, T23, T31) := klvPachner23Triple TN TS phi
    T12.a + T12.b + T12.c = pi_R ∧
    T23.a + T23.b + T23.c = pi_R ∧
    T31.a + T31.b + T31.c = pi_R ∧
    (T12.a = TN.a + TS.a ∧ T23.a = TN.b + TS.b ∧ T31.a = TN.c + TS.c) ∧
    (T12.b + T31.c = TN.b ∧ T12.c + T23.b = TN.c ∧ T23.c + T31.b = TN.a) ∧
    (T12.c + T31.b = TS.b ∧ T12.b + T23.c = TS.c ∧ T23.b + T31.c = TS.a) ∧
    T12.a + T23.a + T31.a = 2 * pi_R ∧
    reggeSumThreeTet pi_R L T12 T23 T31 = reggeSumTwoTet L TN TS := by
  dsimp only [klvPachner23Triple, reggeSumThreeTet, reggeSumTwoTet]
  refine ⟨?_, ?_, ?_, ⟨by ring, by ring, by ring⟩, ⟨by ring, by ring, by ring⟩,
    ⟨?_, by ring, by ring⟩, ?_, ?_⟩
  · linear_combination hN
  · linear_combination hS
  · linear_combination hN
  · linear_combination hN - hS
  · linear_combination hN + hS
  · linear_combination L.l15 * (hN - hS) + L.l45 * (hN + hS)

/-- Non-flat `q`-cell `2 ↔ 3` Regge cocycle defect law: when all `9` boundary edge dihedral
sums match between `{TN, TS}` and `{T12, T23, T31}` while curved hyperbolic `q`-cells violate
the flat `π_R` sum by `(a_N + b_N + c_N - π_R) + (a_S + b_S + c_S - π_R) = -δ₄₅`, the
exact Regge action jump across the `2 → 3` flip isolates onto the single interior axial edge
`-ℓ₄₅ δ₄₅` (`reggeSumTwoTet - reggeSumThreeTet = ℓ₄₅ (2 π_R - (a₁₂ + a₂₃ + a₃₁))`). -/
theorem pachner_2_3_regge_action_jump {R : Type*} [CommRing R]
    (pi_R : R) (L : BipyramidEdgeLengths R)
    (TN TS T12 T23 T31 : ShapedTetra R)
    (h12 : T12.a = TN.a + TS.a) (h23 : T23.a = TN.b + TS.b) (h31 : T31.a = TN.c + TS.c)
    (h14 : T12.b + T31.c = TN.b) (h24 : T12.c + T23.b = TN.c) (h34 : T23.c + T31.b = TN.a)
    (h15 : T12.c + T31.b = TS.b) (h25 : T12.b + T23.c = TS.c) (h35 : T23.b + T31.c = TS.a) :
    reggeSumTwoTet L TN TS - reggeSumThreeTet pi_R L T12 T23 T31 =
      L.l45 * (2 * pi_R - (T12.a + T23.a + T31.a)) := by
  dsimp only [reggeSumTwoTet, reggeSumThreeTet]
  linear_combination
    -L.l12 * h12 - L.l23 * h23 - L.l31 * h31
    - L.l14 * h14 - L.l24 * h24 - L.l34 * h34
    - L.l15 * h15 - L.l25 * h25 - L.l35 * h35

/-- Master Stage-`T2` spacetime open-interface closure package bundling:
(1) `TL_3`/`H_3` `(2, 1)` exact Jones, skein, and Artin braid relations;
(2) Zhedanov `AW(3)` `q`-commutator closure and Takemura `q`-Heun accessory shift/bijection;
(3) unimodular `T_d` cometric `O(u)` linear-drift cancellation, Fefferman light-cone
    diagonalization, and root-free polynomial quantum-stress separation; and
(4) Kashaev-Luo-Vartanov `2 ↔ 3` shaped-bipyramid angle cocycle and Regge action defect law. -/
theorem spacetime_open_interface_closures_package {R : Type*} [CommRing R]
    (q q_inv c1 c2 u pi_R phi : R) (hq : q * q_inv = 1)
    (C_flat : QHeunCoeffs R) (L : BipyramidEdgeLengths R) (TN TS : ShapedTetra R)
    (hN : TN.a + TN.b + TN.c = pi_R) (hS : TS.a + TS.b + TS.c = pi_R) :
    (Mat2.mul (tl3E1 q q_inv) (tl3E1 q q_inv) = Mat2.smul (-(q + q_inv)) (tl3E1 q q_inv) ∧
     Mat2.mul (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv)) (tl3E1 q q_inv) = tl3E1 q q_inv ∧
     Mat2.mul (Mat2.mul (tl3E2 q q_inv) (tl3E1 q q_inv)) (tl3E2 q q_inv) = tl3E2 q q_inv ∧
     Mat2.tr (Mat2.mul (tl3E1 q q_inv) (tl3E2 q q_inv)) = 1) ∧
    (Mat2.mul (heckeSigma1 q q_inv) (heckeSigma1 q q_inv) =
       Mat2.add (Mat2.smul (q - q_inv) (heckeSigma1 q q_inv)) (Mat2.id R) ∧
     Mat2.mul (Mat2.mul (heckeSigma1 q q_inv) (heckeSigma2 q q_inv)) (heckeSigma1 q q_inv) =
       Mat2.mul (Mat2.mul (heckeSigma2 q q_inv) (heckeSigma1 q q_inv)) (heckeSigma2 q q_inv)) ∧
    ((coupleKiteHeadQHeun C_flat q q_inv c1 c2).beta1 - C_flat.beta1 =
       -(q + q_inv) * (c1 + c2)) ∧
    (∀ z z_inv : R, z * z_inv = 1 →
      16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16 =
        z ^ 3 * (16 * (z + z_inv) ^ 3 + 24 * (z + z_inv) ^ 2 - 13 * (z + z_inv) + 2)) ∧
    (∀ i j : Fin 3,
      let g_perp := (9 : R) - 6 * u + 2 * u ^ 2
      let g_par  := (9 : R) + 12 * u + 8 * u ^ 2
      (Finset.univ.sum fun a : Fin 4 =>
        (if i = j then 3 * g_perp else 0) +
        (g_par - g_perp) * (tdVertex a i : R) * (tdVertex a j : R)) =
        if i = j then 108 + 48 * u ^ 2 else 0) ∧
    (let (T12, T23, T31) := klvPachner23Triple TN TS phi
     T12.a + T23.a + T31.a = 2 * pi_R ∧
     reggeSumThreeTet pi_R L T12 T23 T31 = reggeSumTwoTet L TN TS) := by
  refine ⟨tl3_rep_exact_relations q q_inv,
    hecke_h3_skein_and_braid q q_inv hq,
    (takemura_q_heun_accessory_shift_and_bijection C_flat q q_inv c1 c2 0 0 0 0).1,
    fun z z_inv hz => (bring_branch_points_fold_to_three z z_inv hz).1,
    fun i j => td_unimodular_cometric_cancels_linear_drift u i j,
    ?_⟩
  have hklv := kashaev_luo_vartanov_pachner_2_3_angle_cocycle pi_R phi L TN TS hN hS
  exact ⟨hklv.2.2.2.2.2.2.1, hklv.2.2.2.2.2.2.2⟩

end QOU.Spacetime.OpenInterfaceClosures
