import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import QOU.Confinement.NucleonPhotonColourWeights

/-!
# Three strands rotate by every angle

Let `a, b` satisfy the Hecke relations `a² = h a + 1`, `b² = h b + 1`, `a b a = b a b`, and put
`K = a b − b a`, `m = h² + 3` (at `h = q − q⁻¹` this is the quantum integer `[3] = q² + 1 + q⁻²`).

* `commutator_cube`: `K³ = −m K`. So `K` is, up to scale, the generator of a rotation.
* `turn_mul`: for `T(s, t) = 1 + s K + t K²`, two turns compose by the addition law of sine and cosine,
  with `c = 1 − m t` in the place of the cosine and `s` in the place of the sine over `√m`.
* `turn_mul_inv`: if `c² + m s² = 1` in the form `s² = 2 t − m t²`, then `T(s, t) T(−s, t) = 1`.
* `turn_quadratic`: on the same conic `(T² − 2 c T + 1) K = 0`, the equation of a rotation with cosine
  `c`. `conic_point` lists the rational points of the conic.
* `conic_mul`: the product of two turns is a turn.
* `rho_commutator_sq`, `rho_turn_quadratic`, `chi21_turn`: on the two-dimensional representation `rho` of
  `H₃(q)` one has `K² = −m`, the turn satisfies `T² − 2 c T + 1 = 0`, and its character is `2 c`.

Nothing here selects an angle. Bean qou-pdix.

-- Ref: [iwahori1964] https://doi.org/10.15083/00039809
-/

namespace QOU.QBeta.EigenphaseAnyAngle

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The commutator of the two crossings. -/
def comm (a b : A) : A := a * b - b * a

/-- The turn `1 + s K + t K²`. -/
def turn (a b : A) (s t : R) : A :=
  1 + s • comm a b + t • (comm a b * comm a b)

/-- The square of the commutator in normal form: `K² = a b + b a − h (a + b) − 2`. -/
theorem commutator_sq {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) :
    comm a b * comm a b = a * b + b * a - h • (a + b) - 2 := by
  have e1 : a * b * (a * b) = h • (a * b * a) + b * a := by
    calc a * b * (a * b) = (a * b * a) * b := by noncomm_ring
      _ = b * a * (b * b) := by rw [hab]; noncomm_ring
      _ = h • (b * a * b) + b * a := by rw [hb, mul_add, mul_smul_comm, mul_one]
      _ = _ := by rw [hab]
  have e2 : b * a * (b * a) = h • (a * b * a) + a * b := by
    calc b * a * (b * a) = (b * a * b) * a := by noncomm_ring
      _ = a * b * (a * a) := by rw [← hab]; noncomm_ring
      _ = _ := by rw [ha, mul_add, mul_smul_comm, mul_one]
  have e3 : a * b * (b * a) = h • (a * b * a) + h • a + 1 := by
    calc a * b * (b * a) = a * (b * b) * a := by noncomm_ring
      _ = h • (a * b * a) + a * a := by
        rw [hb, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
      _ = _ := by rw [ha]; abel
  have e4 : b * a * (a * b) = h • (a * b * a) + h • b + 1 := by
    calc b * a * (a * b) = b * (a * a) * b := by noncomm_ring
      _ = h • (b * a * b) + b * b := by
        rw [ha, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
      _ = _ := by rw [hb, hab]; abel
  have e : comm a b * comm a b =
      a * b * (a * b) - a * b * (b * a) - b * a * (a * b) + b * a * (b * a) := by
    unfold comm; noncomm_ring
  rw [e, e1, e2, e3, e4, smul_add, ← one_add_one_eq_two]
  abel

/-- **The commutator generates a rotation**: `K³ = −(h² + 3) K`. -/
theorem commutator_cube {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) :
    comm a b * comm a b * comm a b = -((h ^ 2 + 3) • comm a b) := by
  rw [commutator_sq ha hb hab]
  have f1 : a * b * (a * b) = h • (a * b * a) + b * a := by
    calc a * b * (a * b) = (a * b * a) * b := by noncomm_ring
      _ = b * a * (b * b) := by rw [hab]; noncomm_ring
      _ = h • (b * a * b) + b * a := by rw [hb, mul_add, mul_smul_comm, mul_one]
      _ = _ := by rw [hab]
  have f2 : b * a * (b * a) = h • (a * b * a) + a * b := by
    calc b * a * (b * a) = (b * a * b) * a := by noncomm_ring
      _ = a * b * (a * a) := by rw [← hab]; noncomm_ring
      _ = _ := by rw [ha, mul_add, mul_smul_comm, mul_one]
  have f3 : a * b * (b * a) = h • (a * b * a) + h • a + 1 := by
    calc a * b * (b * a) = a * (b * b) * a := by noncomm_ring
      _ = h • (a * b * a) + a * a := by
        rw [hb, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
      _ = _ := by rw [ha]; abel
  have f4 : b * a * (a * b) = h • (a * b * a) + h • b + 1 := by
    calc b * a * (a * b) = b * (a * a) * b := by noncomm_ring
      _ = h • (b * a * b) + b * b := by
        rw [ha, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
      _ = _ := by rw [hb, hab]; abel
  have g1 : a * (a * b) = h • (a * b) + b := by
    rw [← mul_assoc, ha, add_mul, smul_mul_assoc, one_mul]
  have g2 : b * (b * a) = h • (b * a) + a := by
    rw [← mul_assoc, hb, add_mul, smul_mul_assoc, one_mul]
  have g3 : a * (b * a) = a * b * a := by noncomm_ring
  have g4 : b * (a * b) = a * b * a := by rw [hab]; noncomm_ring
  have e : (a * b + b * a - h • (a + b) - 2) * comm a b =
      a * b * (a * b) - a * b * (b * a) + b * a * (a * b) - b * a * (b * a)
        - h • (a * (a * b) - a * (b * a) + b * (a * b) - b * (b * a)) - (2 : R) • comm a b := by
    unfold comm
    rw [show (2 : A) = (2 : R) • (1 : A) by rw [two_smul, one_add_one_eq_two]]
    simp only [sub_mul, add_mul, mul_sub, smul_mul_assoc, one_mul, smul_sub, smul_add]
    abel
  rw [e, f1, f2, f3, f4, g1, g2, g3, g4]
  unfold comm
  module

/-- **Turns compose by the addition law.** With `c = 1 − m t`, `m = h² + 3`, the product of the turns
`(s, t)` and `(s', t')` is the turn with `s'' = s c' + c s'` and `1 − m t'' = c c' − m s s'`. -/
theorem turn_mul {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) (s t s' t' : R) :
    turn a b s t * turn a b s' t' =
      turn a b (s * (1 - (h ^ 2 + 3) * t') + (1 - (h ^ 2 + 3) * t) * s')
        (t + t' + s * s' - (h ^ 2 + 3) * t * t') := by
  have k3 := commutator_cube ha hb hab
  have k3' : comm a b * (comm a b * comm a b) = -((h ^ 2 + 3) • comm a b) := by
    rw [← mul_assoc]; exact k3
  have k4 : comm a b * comm a b * (comm a b * comm a b) =
      -((h ^ 2 + 3) • (comm a b * comm a b)) := by
    rw [← mul_assoc, k3, neg_mul, smul_mul_assoc]
  unfold turn
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, k3, k3', k4]
  module

/-- A turn on the conic `s² = 2 t − m t²` is undone by the opposite turn. -/
theorem turn_mul_inv {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) {s t : R} (hc : s ^ 2 = 2 * t - (h ^ 2 + 3) * t ^ 2) :
    turn a b s t * turn a b (-s) t = 1 := by
  rw [turn_mul ha hb hab]
  have h1 : s * (1 - (h ^ 2 + 3) * t) + (1 - (h ^ 2 + 3) * t) * -s = 0 := by ring
  have h2 : t + t + s * -s - (h ^ 2 + 3) * t * t = 0 := by linear_combination -hc
  rw [h1, h2]
  simp [turn]

/-- **A turn satisfies the quadratic equation of a rotation wherever the commutator acts.** On the conic
`s² = 2 t − m t²`, with `c = 1 − m t`, `(T² − 2 c T + 1) K = 0`. -/
theorem turn_quadratic {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) {s t : R} (hc : s ^ 2 = 2 * t - (h ^ 2 + 3) * t ^ 2) :
    (turn a b s t * turn a b s t - (2 * (1 - (h ^ 2 + 3) * t)) • turn a b s t + 1) * comm a b = 0 := by
  have k3 := commutator_cube ha hb hab
  rw [turn_mul ha hb hab]
  unfold turn
  simp only [add_mul, sub_mul, one_mul, smul_mul_assoc, k3]
  match_scalars
  · linear_combination (-(h ^ 2 + 3)) * hc
  · ring

/-- The same equation before `K` is cancelled: `T² − 2 c T + 1 = 2 t (K² + m)` on the conic. So the
equation holds wherever `K² = −m`. -/
theorem turn_quadratic_eq {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) {s t : R} (hc : s ^ 2 = 2 * t - (h ^ 2 + 3) * t ^ 2) :
    turn a b s t * turn a b s t - (2 * (1 - (h ^ 2 + 3) * t)) • turn a b s t + 1 =
      (2 * t) • (comm a b * comm a b + (h ^ 2 + 3) • (1 : A)) := by
  rw [turn_mul ha hb hab]
  unfold turn
  match_scalars
  · ring
  · ring
  · linear_combination hc

/-- **The product of two turns is a turn**: the conic is closed under the addition law. -/
theorem conic_mul {m s t s' t' : R} (hc : s ^ 2 = 2 * t - m * t ^ 2)
    (hc' : s' ^ 2 = 2 * t' - m * t' ^ 2) :
    (s * (1 - m * t') + (1 - m * t) * s') ^ 2 =
      2 * (t + t' + s * s' - m * t * t') - m * (t + t' + s * s' - m * t * t') ^ 2 := by
  linear_combination (1 - m * (2 * t' - m * t' ^ 2) + m * s' ^ 2) * hc + hc'

/-- The turn in the normal-form basis `1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀`. -/
theorem turn_normal_form {h : R} {a b : A} (ha : a * a = h • a + 1) (hb : b * b = h • b + 1)
    (hab : a * b * a = b * a * b) (s t : R) :
    turn a b s t = (1 - 2 * t) • (1 : A) + (-(h * t)) • a + (-(h * t)) • b
      + (t - s) • (b * a) + (t + s) • (a * b) := by
  unfold turn
  rw [commutator_sq ha hb hab]
  unfold comm
  rw [show (2 : A) = (2 : R) • (1 : A) by rw [two_smul, one_add_one_eq_two]]
  module

/-- **Rational points of the conic.** For every `u` with `1 + m u²` invertible, `s = 2 u / (1 + m u²)`,
`t = 2 u² / (1 + m u²)` lies on `s² = 2 t − m t²`; its cosine is `(1 − m u²) / (1 + m u²)`. -/
theorem conic_point {m u w : R} (hw : (1 + m * u ^ 2) * w = 1) :
    (2 * u * w) ^ 2 = 2 * (2 * u ^ 2 * w) - m * (2 * u ^ 2 * w) ^ 2 ∧
      1 - m * (2 * u ^ 2 * w) = (1 - m * u ^ 2) * w := by
  constructor
  · linear_combination (4 * u ^ 2 * w) * hw
  · linear_combination -hw

end Algebra

section TwoDim

open QOU.QuarkState QOU.QuarkState.NucleonPhotonColourWeights QOU.Machinery.H3

/-- The coordinates of the turn in the basis `1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀`
(`turn_normal_form`). -/
def turnNF {R : Type*} [CommRing R] (h s t : R) : Fin 6 → R :=
  ![1 - 2 * t, -(h * t), -(h * t), t - s, t + s, 0]

/-- The value of the two-dimensional character on a turn is `2 (1 − (h² + 3) t)`. -/
theorem chi21_turn {R : Type*} [CommRing R] (h s t : R) :
    chi21 h (turnNF h s t) = 2 * (1 - (h ^ 2 + 3) * t) := by
  simp [chi21, turnNF]
  ring

/-- **On the two-dimensional representation `K² = −m`.** For a unit `q` of a commutative ring and
`h = q − q⁻¹`, the element `m + K²`, with coordinates `h² + 1, −h, −h, 1, 1, 0`, acts as zero. -/
theorem rho_commutator_sq {R : Type*} [CommRing R] {q : R} (hq : IsUnit q) :
    rho q ![(q - Ring.inverse q) ^ 2 + 1, -(q - Ring.inverse q), -(q - Ring.inverse q), 1, 1, 0]
      = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;> simp [rho, rA, rB] <;> grind

/-- **A turn is a rotation on the two-dimensional representation.** For a unit `q` and `(s, t)` on the
conic, the turn `T` satisfies `T² − 2 c T + 1 = 0` there, with `c = 1 − (h² + 3) t`. -/
theorem rho_turn_quadratic {R : Type*} [CommRing R] {q : R} (hq : IsUnit q) {s t : R}
    (hc : s ^ 2 = 2 * t - ((q - Ring.inverse q) ^ 2 + 3) * t ^ 2) :
    rho q (turnNF (q - Ring.inverse q) s t) * rho q (turnNF (q - Ring.inverse q) s t)
      - (2 * (1 - ((q - Ring.inverse q) ^ 2 + 3) * t)) • rho q (turnNF (q - Ring.inverse q) s t)
      + 1 = 0 := by
  have k := rho_commutator_sq hq
  have w : mulNF (q - Ring.inverse q) (turnNF (q - Ring.inverse q) s t)
      (turnNF (q - Ring.inverse q) s t) =
      fun i => 2 * (1 - ((q - Ring.inverse q) ^ 2 + 3) * t) * turnNF (q - Ring.inverse q) s t i
        + 2 * t * ![(q - Ring.inverse q) ^ 2 + 1, -(q - Ring.inverse q), -(q - Ring.inverse q),
          1, 1, 0] i - ![1, 0, 0, 0, 0, 0] i := by
    generalize q - Ring.inverse q = h at hc
    ext i
    fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁, turnNF] <;> grind
  have l : ∀ (c d : R) (u v : Fin 6 → R),
      rho q (fun i => c * u i + d * v i - ![1, 0, 0, 0, 0, 0] i) =
        c • rho q u + d • rho q v - 1 := by
    intro c d u v
    simp [rho]
    module
  rw [← rho_mul q hq]
  erw [w, l, k]
  simp

end TwoDim

end QOU.QBeta.EigenphaseAnyAngle
