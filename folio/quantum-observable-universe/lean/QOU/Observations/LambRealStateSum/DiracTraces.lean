import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.LambRealStateSum.DiracTraces — Dirac spinors in a plane, and the spinor sums

The electron has mass `2` and moves in the plane of `x` and `z`; the photon moves along `z`. A spinor is
a quadruple of ring elements.

* `dirac p_x p_z = α·p + 2β`; `dirac_sq`: its square is `4 + p²`.
* `proj s e p_x p_z v = e v + s (α·p + 2β) v`: for `e² = 4
    + p²` this is `2e` times the projection on
  the states of energy `s e` (`dirac_proj`).
* `electron E p_x p_z A B`: the state of momentum `p`, energy `E` and spin `(A,
    B)` (`dirac_electron`).
* `pol f X g`: the sum of `⟨α_i f, X α_i g⟩` over the two polarisations `x`,
    `y`. `alphaY` is `i α_y`, which
  is real and antisymmetric, so no `i` is needed.

The `_tr` theorems give the spinor sums as polynomials, to second order in the electron momentum
`∓2t(a, b)`, `t³ = 0`. No division, no measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

variable {R : Type*} [CommRing R]

/-- Dirac spinors. -/
abbrev Spinor (R : Type*) := R × R × R × R

/-- Sum of spinors. -/
def add (v w : Spinor R) : Spinor R := (v.1 + w.1, v.2.1 + w.2.1, v.2.2.1 + w.2.2.1, v.2.2.2
    + w.2.2.2)
/-- Scalar multiple. -/
def smul (s : R) (v : Spinor R) : Spinor R := (s * v.1, s * v.2.1, s * v.2.2.1, s * v.2.2.2)
/-- The real scalar product. -/
def dot (v w : Spinor R) : R := v.1 * w.1 + v.2.1 * w.2.1 + v.2.2.1 * w.2.2.1 + v.2.2.2 * w.2.2.2
/-- `α_x`. -/
def alphaX (v : Spinor R) : Spinor R := (v.2.2.2, v.2.2.1, v.2.1, v.1)
/-- `i α_y`. -/
def alphaY (v : Spinor R) : Spinor R := (v.2.2.2, -v.2.2.1, v.2.1, -v.1)
/-- `α_z`. -/
def alphaZ (v : Spinor R) : Spinor R := (v.2.2.1, -v.2.2.2, v.1, -v.2.1)
/-- `β`. -/
def beta (v : Spinor R) : Spinor R := (v.1, v.2.1, -v.2.2.1, -v.2.2.2)
/-- `α·p + 2β`. -/
def dirac (px pz : R) (v : Spinor R) : Spinor R :=
  add (add (smul px (alphaX v)) (smul pz (alphaZ v))) (smul 2 (beta v))
/-- `2e` times the projection on energy `s e`. -/
def proj (s e px pz : R) (v : Spinor R) : Spinor R := add (smul e v) (smul s (dirac px pz v))
/-- The electron state of momentum `p`, energy `E`, spin `(A, B)`, of square norm `2E(E + 2)`. -/
def electron (E px pz A B : R) : Spinor R :=
  ((E + 2) * A, (E + 2) * B, pz * A + px * B, px * A - pz * B)
/-- Sum over the two transverse polarisations of a photon along `z`. -/
def pol (f : Spinor R) (X : Spinor R → Spinor R) (g : Spinor R) : R :=
  dot (alphaX f) (X (alphaX g)) + dot (alphaY f) (X (alphaY g))

/-- Write a spinor sum as a polynomial in the components. -/
macro "spinor_simp" : tactic =>
  `(tactic| simp only [pol, dot, proj, smul, add, dirac, electron, alphaX, alphaY, alphaZ, beta])

/-- `(α·p + 2β)² = 4 + p²`. -/
theorem dirac_sq (px pz : R) (v : Spinor R) :
    dirac px pz (dirac px pz v) = smul (4 + px ^ 2 + pz ^ 2) v := by
  simp only [dirac, add, smul, alphaX, alphaZ, beta]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> dsimp only <;> ring

/-- `proj s e` lands in the states of energy `s e`. -/
theorem dirac_proj {s e px pz : R} (he : e ^ 2 = 4 + px ^ 2 + pz ^ 2) (hs : s ^ 2 = 1)
    (v : Spinor R) : dirac px pz (proj s e px pz v) = smul (s * e) (proj s e px pz v) := by
  simp only [proj, dirac, add, smul, alphaX, alphaZ, beta]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> dsimp only
  · linear_combination (-(s * v.1)) * he - e * (px * v.2.2.2 + pz * v.2.2.1 + 2 * v.1) * hs
  · linear_combination (-(s * v.2.1)) * he - e * (px * v.2.2.1 - pz * v.2.2.2 + 2 * v.2.1) * hs
  · linear_combination (-(s * v.2.2.1)) * he - e * (px * v.2.1 + pz * v.1 - 2 * v.2.2.1) * hs
  · linear_combination (-(s * v.2.2.2)) * he - e * (px * v.1 - pz * v.2.1 - 2 * v.2.2.2) * hs

/-- The electron state has energy `E`. -/
theorem dirac_electron {E px pz : R} (hE : E ^ 2 = 4 + px ^ 2 + pz ^ 2) (A B : R) :
    dirac px pz (electron E px pz A B) = smul E (electron E px pz A B) := by
  simp only [electron, dirac, add, smul, alphaX, alphaZ, beta]
  refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ ?_)) <;> dsimp only
  · linear_combination (-A) * hE
  · linear_combination (-B) * hE
  · ring
  · ring

theorem tPP_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e e' k : R) :
    pol (electron E (2 * t * a) (2 * t * b) A B) (fun v => proj 1 e' (2 * t * a) (2 * t * b
        - k) (proj 1 e (-(2 * t * a)) (-(2 * t * b)
        - k) v)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^2*e*e' - 4*E^2*e - 4*E^2*e' + 2*E^2*k^2 + 8*E^2 + 8*E*e*e' - 16*E*e - 16*E*e'
      + 8*E*k^2 + 32*E + 8*e*e' - 16*e - 16*e' + (a ^ 2 * t ^ 2)*(-8*E^2 - 32*E - 8*e*e'
      - 16*e - 16*e' - 8*k^2 - 64) + (b ^ 2 * t ^ 2)*(-8*E^2 + 32*E - 8*e*e' - 16*e - 16*e'
      - 8*k^2 + 64) + 8*k^2 + 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (32*a^4*t + 64*a^2*b^2*t + 32*b^4*t) * (A ^ 2 + B ^ 2) * ht

theorem tNN_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e e' k : R) :
    pol (electron E (2 * t * a) (2 * t * b) A B) (fun v => proj (-1) e' (2 * t * a) (2 * t * b
        - k) (proj (-1) e (-(2 * t * a)) (-(2 * t * b)
        - k) v)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^2*e*e' + 4*E^2*e + 4*E^2*e' + 2*E^2*k^2 + 8*E^2 + 8*E*e*e' + 16*E*e + 16*E*e'
      + 8*E*k^2 + 32*E + 8*e*e' + 16*e + 16*e' + (a ^ 2 * t ^ 2)*(-8*E^2 - 32*E - 8*e*e'
      + 16*e + 16*e' - 8*k^2 - 64) + (b ^ 2 * t ^ 2)*(-8*E^2 + 32*E - 8*e*e' + 16*e + 16*e'
      - 8*k^2 + 64) + 8*k^2 + 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (32*a^4*t + 64*a^2*b^2*t + 32*b^4*t) * (A ^ 2 + B ^ 2) * ht

theorem tPN_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e e' k : R) :
    pol (electron E (2 * t * a) (2 * t * b) A B) (fun v => proj 1 e' (2 * t * a) (2 * t * b
        - k) (proj (-1) e (-(2 * t * a)) (-(2 * t * b)
        - k) v)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^2*e*e' - 4*E^2*e + 4*E^2*e' - 2*E^2*k^2 - 8*E^2 + 8*E*e*e' - 16*E*e + 16*E*e'
      - 8*E*k^2 - 32*E + 8*e*e' - 16*e + 16*e' + (a ^ 2 * t ^ 2)*(8*E^2 + 32*E - 8*e*e' - 16*e
      + 16*e' + 8*k^2 + 64) + (b ^ 2 * t ^ 2)*(8*E^2 - 32*E - 8*e*e' - 16*e + 16*e' + 8*k^2
      - 64) - 8*k^2 - 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (-32*a^4*t - 64*a^2*b^2*t - 32*b^4*t) * (A ^ 2 + B ^ 2) * ht

theorem tNP_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e e' k : R) :
    pol (electron E (2 * t * a) (2 * t * b) A B) (fun v => proj (-1) e' (2 * t * a) (2 * t * b
        - k) (proj 1 e (-(2 * t * a)) (-(2 * t * b)
        - k) v)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^2*e*e' + 4*E^2*e - 4*E^2*e' - 2*E^2*k^2 - 8*E^2 + 8*E*e*e' + 16*E*e - 16*E*e'
      - 8*E*k^2 - 32*E + 8*e*e' + 16*e - 16*e' + (a ^ 2 * t ^ 2)*(8*E^2 + 32*E - 8*e*e' + 16*e
      - 16*e' + 8*k^2 + 64) + (b ^ 2 * t ^ 2)*(8*E^2 - 32*E - 8*e*e' + 16*e - 16*e' + 8*k^2
      - 64) - 8*k^2 - 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (-32*a^4*t - 64*a^2*b^2*t - 32*b^4*t) * (A ^ 2 + B ^ 2) * ht

theorem cX_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e e' k : R) :
    dot (electron E (2 * t * a) (2 * t * b) A B) (proj 1 e' (2 * t * a) (2 * t * b
        - k) (proj (-1) e (-(2 * t * a)) (-(2 * t * b)
        - k) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)))
        + dot (electron E (2 * t * a) (2 * t * b) A B) (proj (-1) e' (2 * t * a) (2 * t * b
        - k) (proj 1 e (-(2 * t * a)) (-(2 * t * b)
        - k) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)))
      = (2*E^2*e*e' - 2*E^2*k^2 - 8*E^2 + 8*E*e*e' - 8*E*k^2 - 32*E + 8*e*e'
      + (a ^ 2 * t ^ 2)*(8*E^2 - 32*E - 8*e*e' + 8*k^2 - 64) + (b ^ 2 * t ^ 2)*(8*E^2 - 32*E
      - 8*e*e' + 8*k^2 - 64) - 8*k^2 - 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (-32*a^4*t - 64*a^2*b^2*t - 32*b^4*t) * (A ^ 2 + B ^ 2) * ht

theorem ov_tr {t : R} (E a b A B : R) :
    dot (electron E (2 * t * a) (2 * t * b) A B) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (E^2 + 4*E - 4*(a ^ 2 * t ^ 2) - 4*(b ^ 2 * t ^ 2) + 4) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem zP_tr {t : R} (E a b A B e k : R) :
    pol (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (proj 1 e (-(2 * t * a)) (-(2 * t * b)
        - k)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^2*e - 4*E^2 + 8*E*e - 16*E + 8*e + (a ^ 2 * t ^ 2)*(8*e + 16)
      + (b ^ 2 * t ^ 2)*(-16*E + 8*e - 16) + (b * t)*(-8*E*k - 16*k) - 16) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem zN_tr {t : R} (E a b A B e k : R) :
    pol (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (proj (-1) e (-(2 * t * a)) (-(2 * t * b) - k)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^2*e + 4*E^2 + 8*E*e + 16*E + 8*e + (a ^ 2 * t ^ 2)*(8*e - 16)
      + (b ^ 2 * t ^ 2)*(16*E + 8*e + 16) + (b * t)*(8*E*k + 16*k) + 16) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem cD_tr {t : R} (E a b A B e k : R) :
    dot (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (proj 1 e (-(2 * t * a)) (-(2 * t * b)
        - k) (electron E (-(2 * t * a)) (-(2 * t * b)) A B))
        - dot (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (proj (-1) e (-(2 * t * a)) (-(2 * t * b) - k) (electron E (-(2 * t * a)) (-(2 * t * b)) A B))
      = (4*E^2 + 16*E + (a ^ 2 * t ^ 2)*(16*E + 16) + (b ^ 2 * t ^ 2)*(16*E + 16)
      + (b * t)*(8*E*k + 16*k) + 16) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem mP_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e k : R) :
    pol (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (proj 1 e (-(2 * t * a)) (-(2 * t * b) - k)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^3*e - 4*E^3 + 4*E^2*e - 8*E^2 - 8*E*e + 16*E - 16*e + (a ^ 2 * t ^ 2)*(-8*E*e
      - 48*E - 16*e - 96) + (b ^ 2 * t ^ 2)*(8*E^2 - 8*E*e + 16*E - 16*e) + (b * t)*(4*E^2*k
      + 32*E*k + 48*k) + 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (-32*a^2*b^2*t - 16*a^2*b*k - 32*b^4*t - 16*b^3*k) * (A ^ 2 + B ^ 2) * ht

theorem mN_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e k : R) :
    pol (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (proj (-1) e (-(2 * t * a)) (-(2 * t * b) - k)) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)
      = (2*E^3*e + 4*E^3 + 4*E^2*e + 8*E^2 - 8*E*e - 16*E - 16*e + (a ^ 2 * t ^ 2)*(-8*E*e
      + 48*E - 16*e + 96) + (b ^ 2 * t ^ 2)*(-8*E^2 - 8*E*e - 16*E - 16*e) + (b * t)*(-4*E^2*k
      - 32*E*k - 48*k) - 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (32*a^2*b^2*t + 16*a^2*b*k + 32*b^4*t + 16*b^3*k) * (A ^ 2 + B ^ 2) * ht

theorem nD_tr {t : R} (ht : t ^ 3 = 0) (E a b A B e k : R) :
    dot (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (proj 1 e (-(2 * t * a)) (-(2 * t * b) - k) (electron E (-(2 * t * a)) (-(2 * t * b)) A B)) - dot (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (proj (-1) e (-(2 * t * a)) (-(2 * t * b) - k) (electron E (-(2 * t * a)) (-(2 * t * b)) A B))
      = (4*E^3 + 8*E^2 - 16*E + (a ^ 2 * t ^ 2)*(-8*E^2 - 16*E) + (b ^ 2 * t ^ 2)*(-8*E^2
      - 16*E) + (b * t)*(-4*E^2*k - 32*E*k - 48*k) - 32) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (32*a^4*t + 64*a^2*b^2*t + 16*a^2*b*k + 32*b^4*t + 16*b^3*k) * (A ^ 2
      + B ^ 2) * ht

theorem fb_tr {t : R} (E a b A B : R) :
    dot (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (beta (electron E (-(2 * t * a)) (-(2 * t * b)) A B))
      = (E^3 + 2*E^2 - 4*E + (a ^ 2 * t ^ 2)*(12*E + 24) + (b ^ 2 * t ^ 2)*(12*E + 24)
      - 8) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem fx_tr {t : R} (ht : t ^ 3 = 0) (E a b A B : R) :
    dot (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (smul (-(2 * t * a)) (alphaX (electron E (-(2 * t * a)) (-(2 * t * b)) A B)))
      = ((a ^ 2 * t ^ 2)*(-4*E^2 - 32*E - 48)) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (16*a^4*t + 16*a^2*b^2*t) * (A ^ 2 + B ^ 2) * ht

theorem fz_tr {t : R} (ht : t ^ 3 = 0) (E a b A B : R) :
    dot (proj (-1) E (-(2 * t * a)) (-(2 * t * b)) (electron E (2 * t * a) (2 * t * b) A B)) (smul (-(2 * t * b)) (alphaZ (electron E (-(2 * t * a)) (-(2 * t * b)) A B)))
      = ((b ^ 2 * t ^ 2)*(-4*E^2 - 32*E - 48)) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  linear_combination (16*a^2*b^2*t + 16*b^4*t) * (A ^ 2 + B ^ 2) * ht

theorem bb_tr {t : R} (E a b A B : R) :
    dot (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (beta (electron E (-(2 * t * a)) (-(2 * t * b)) A B))
      = (E^2 + 4*E - 4*(a ^ 2 * t ^ 2) - 4*(b ^ 2 * t ^ 2) + 4) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem xx_tr {t : R} (E a b A B : R) :
    dot (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (smul (-(2 * t * a)) (alphaX (electron E (-(2 * t * a)) (-(2 * t * b)) A B)))
      = ((a ^ 2 * t ^ 2)*(8*E + 16)) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

theorem zz_tr {t : R} (E a b A B : R) :
    dot (electron E (-(2 * t * a)) (-(2 * t * b)) A B) (smul (-(2 * t * b)) (alphaZ (electron E (-(2 * t * a)) (-(2 * t * b)) A B)))
      = ((b ^ 2 * t ^ 2)*(8*E + 16)) * (A ^ 2 + B ^ 2) := by
  spinor_simp
  ring

end QOU.Observations.LambRealStateSum
