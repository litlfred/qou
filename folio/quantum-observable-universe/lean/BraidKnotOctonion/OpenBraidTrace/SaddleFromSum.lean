import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# The saddle equations of the open trace come from the steps of its sum

The open trace of `σ₀ⁿ σ₁⁻ᵐ` on `Hom(V_k, V_k^{⊗3})` is the sum over even colours `2e`, `2f` of
`λ_eⁿ λ_f⁻ᵐ` times the product of the two `6j` symbols `{k k 2e; k k 2f}` and their normalisations; each `6j` symbol is
a Racah sum, over `k + z` and `k + z'` (Kirillov-Reshetikhin 1989, §5; Kauffman-Lins 1994, Ch. 7). After the
cancellations each summand is `num / den` below. That the trace is this sum is cited, not proved here.

* `step_e`, `step_f`, `step_z`: raising one summation colour by one multiplies the summand by an explicit ratio of
  Laurent polynomials in `h = v`, `K = v^k`, `v^e`, `v^f`, `v^z`. This holds over every commutative ring, without
  division.
* `saddle_of_steps`: a saddle is a point where these ratios are `1` at `h = 1`, `K = -1`, `z = z'`. The saddle equations
  used in `TraceClass` follow, for every `n`. The other sign in the equation of `z` only has the degenerate solutions
  `v^(2e) = 1`, `v^(2f) = 1`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

section Ring

variable {R : Type*} [CommRing R]

/-- `{u} = u - u⁻¹`. -/
def br (u : Rˣ) : R := u - (u⁻¹ : Rˣ)

/-- `{1} {2} ⋯ {n}`. -/
def brFact (v : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => brFact v n * br (v ^ (n + 1))

/-- The eigenvalue of a crossing on the channel `2e`, up to a constant. -/
def eig (v : Rˣ) (e : ℕ) : Rˣ := (-1) ^ e * v ^ (e * (e + 1))

/-- The numerator of the summand. -/
def num (v : Rˣ) (n k e f z z' : ℕ) : R :=
  (-1) ^ (z + z') * (eig v e : R) ^ n * br (v ^ (2 * e + 1)) * br (v ^ (2 * f + 1)) *
    (brFact v (k - e) ^ 2 * brFact v (k - f) ^ 2 * brFact v e ^ 4 * brFact v f ^ 4) *
      (brFact v (k + z + 1) * brFact v (k + z' + 1))

/-- The denominator of the summand. -/
def den (v : Rˣ) (m k e f z z' : ℕ) : R :=
  (eig v f : R) ^ m * (brFact v (k + e + 1) ^ 2 * brFact v (k + f + 1) ^ 2) *
    (brFact v (z - e) ^ 2 * brFact v (z - f) ^ 2 * brFact v (k - z) * brFact v (e + f - z) ^ 2) *
      (brFact v (z' - e) ^ 2 * brFact v (z' - f) ^ 2 * brFact v (k - z') * brFact v (e + f - z') ^ 2)

/-- Numerator of the ratio for `e ↦ e + 1`, in `h = v`, `x = v^e`, `z = v^z`, `z' = v^z'`. -/
def upE (n : ℕ) (h x z z' : Rˣ) : R :=
  (-((h * x) ^ 2 : Rˣ)) ^ n * br (h ^ 3 * x ^ 2) * br (h * x) ^ 4 * (br (z / x) ^ 2 * br (z' / x) ^ 2)

/-- Denominator of the ratio for `e ↦ e + 1`. -/
def downE (h K x y z z' : Rˣ) : R :=
  br (h * x ^ 2) * br (K / x) ^ 2 * br (h ^ 2 * K * x) ^ 2 * (br (h * x * y / z) ^ 2 * br (h * x * y / z') ^ 2)

/-- Numerator of the ratio for `z ↦ z + 1`. -/
def upZ (h K x y z : Rˣ) : R := -(br (h ^ 2 * K * z) * br (K / z) * br (x * y / z) ^ 2)

/-- Denominator of the ratio for `z ↦ z + 1`. -/
def downZ (h x y z : Rˣ) : R := br (h * z / x) ^ 2 * br (h * z / y) ^ 2

theorem eig_succ (v : Rˣ) (e : ℕ) : (eig v (e + 1) : R) = eig v e * -((v * v ^ e) ^ 2 : Rˣ) := by
  simp only [eig, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one]; ring

theorem brFact_sub (v : Rˣ) {a b : ℕ} (h : b + 1 ≤ a) :
    brFact v (a - b) = brFact v (a - (b + 1)) * br (v ^ a / v ^ b) := by
  obtain ⟨c, rfl⟩ : ∃ c, a = b + 1 + c := ⟨a - (b + 1), by omega⟩
  rw [show b + 1 + c - b = c + 1 by omega, Nat.add_sub_cancel_left, brFact]
  congr 2
  rw [eq_div_iff_mul_eq', ← pow_add]; congr 1; ring

theorem br_congr {u w : Rˣ} (h : u = w) : br u = br w := by rw [h]

/-- **Raising `e`.** -/
theorem step_e (v : Rˣ) {n m k e f z z' : ℕ} (h1 : e + 1 ≤ k) (h2 : e + 1 ≤ z) (h3 : e + 1 ≤ z') (h4 : z ≤ e + f)
    (h5 : z' ≤ e + f) :
    num v n k (e + 1) f z z' * den v m k e f z z' * downE v (v ^ k) (v ^ e) (v ^ f) (v ^ z) (v ^ z') =
      num v n k e f z z' * den v m k (e + 1) f z z' * upE n v (v ^ e) (v ^ z) (v ^ z') := by
  have q1 : ∀ w, w ≤ e + f → brFact v (e + 1 + f - w) = brFact v (e + f - w) * br (v * v ^ e * v ^ f / v ^ w) := by
    intro w hw
    obtain ⟨c, hc⟩ : ∃ c, e + f = w + c := ⟨e + f - w, by omega⟩
    rw [show e + 1 + f - w = c + 1 by omega, show e + f - w = c by omega, brFact]
    congr 2
    rw [eq_div_iff_mul_eq', ← pow_add, ← pow_succ', ← pow_add]; congr 1; omega
  have q2 : brFact v (k + (e + 1) + 1) = brFact v (k + e + 1) * br (v ^ 2 * v ^ k * v ^ e) := by
    rw [show k + (e + 1) + 1 = k + e + 1 + 1 by ring, brFact]; congr 2
    rw [← pow_add, ← pow_add]; congr 1; ring
  have q3 : brFact v (e + 1) = brFact v e * br (v * v ^ e) := by rw [brFact, pow_succ']
  have q4 : br (v ^ (2 * (e + 1) + 1)) = br (v ^ 3 * (v ^ e) ^ 2) := br_congr (by rw [← pow_mul, ← pow_add]; congr 1; ring)
  have q5 : br (v ^ (2 * e + 1)) = br (v * (v ^ e) ^ 2) := br_congr (by rw [← pow_mul, ← pow_succ']; congr 1; ring)
  simp only [num, den, upE, downE]
  rw [q1 z h4, q1 z' h5, q2, q3, q4, q5, eig_succ, brFact_sub v h1, brFact_sub v h2, brFact_sub v h3]
  ring

/-- **Raising `f`.** The ratio is the one for `e`, with the exponent `-m`. -/
theorem step_f (v : Rˣ) {n m k e f z z' : ℕ} (h1 : f + 1 ≤ k) (h2 : f + 1 ≤ z) (h3 : f + 1 ≤ z') (h4 : z ≤ e + f)
    (h5 : z' ≤ e + f) :
    num v n k e (f + 1) z z' * den v m k e f z z' *
        ((-((v * v ^ f) ^ 2 : Rˣ)) ^ m * downE v (v ^ k) (v ^ f) (v ^ e) (v ^ z) (v ^ z')) =
      num v n k e f z z' * den v m k e (f + 1) z z' * upE 0 v (v ^ f) (v ^ z) (v ^ z') := by
  have q1 : ∀ w, w ≤ e + f → brFact v (e + (f + 1) - w) = brFact v (e + f - w) * br (v * v ^ f * v ^ e / v ^ w) := by
    intro w hw
    obtain ⟨c, hc⟩ : ∃ c, e + f = w + c := ⟨e + f - w, by omega⟩
    rw [show e + (f + 1) - w = c + 1 by omega, show e + f - w = c by omega, brFact]
    congr 2
    rw [eq_div_iff_mul_eq', ← pow_add, ← pow_succ', ← pow_add]; congr 1; omega
  have q2 : brFact v (k + (f + 1) + 1) = brFact v (k + f + 1) * br (v ^ 2 * v ^ k * v ^ f) := by
    rw [show k + (f + 1) + 1 = k + f + 1 + 1 by ring, brFact]; congr 2
    rw [← pow_add, ← pow_add]; congr 1; ring
  have q3 : brFact v (f + 1) = brFact v f * br (v * v ^ f) := by rw [brFact, pow_succ']
  have q4 : br (v ^ (2 * (f + 1) + 1)) = br (v ^ 3 * (v ^ f) ^ 2) := br_congr (by rw [← pow_mul, ← pow_add]; congr 1; ring)
  have q5 : br (v ^ (2 * f + 1)) = br (v * (v ^ f) ^ 2) := br_congr (by rw [← pow_mul, ← pow_succ']; congr 1; ring)
  simp only [num, den, upE, downE]
  rw [q1 z h4, q1 z' h5, q2, q3, q4, q5, eig_succ, brFact_sub v h1, brFact_sub v h2, brFact_sub v h3]
  ring

/-- **Raising `z`.** -/
theorem step_z (v : Rˣ) {n m k e f z z' : ℕ} (h1 : z + 1 ≤ k) (h2 : z + 1 ≤ e + f) (h3 : e ≤ z) (h4 : f ≤ z) :
    num v n k e f (z + 1) z' * den v m k e f z z' * downZ v (v ^ e) (v ^ f) (v ^ z) =
      num v n k e f z z' * den v m k e f (z + 1) z' * upZ v (v ^ k) (v ^ e) (v ^ f) (v ^ z) := by
  have q1 : ∀ w, w ≤ z → brFact v (z + 1 - w) = brFact v (z - w) * br (v * v ^ z / v ^ w) := by
    intro w hw
    obtain ⟨c, rfl⟩ : ∃ c, z = w + c := ⟨z - w, by omega⟩
    rw [show w + c + 1 - w = c + 1 by omega, Nat.add_sub_cancel_left, brFact]
    congr 2
    rw [eq_div_iff_mul_eq', ← pow_add, ← pow_succ']; congr 1; ring
  have q2 : brFact v (k + (z + 1) + 1) = brFact v (k + z + 1) * br (v ^ 2 * v ^ k * v ^ z) := by
    rw [show k + (z + 1) + 1 = k + z + 1 + 1 by ring, brFact]; congr 2
    rw [← pow_add, ← pow_add]; congr 1; ring
  have q3 : brFact v (e + f - z) = brFact v (e + f - (z + 1)) * br (v ^ e * v ^ f / v ^ z) := by
    rw [brFact_sub v h2, pow_add]
  simp only [num, den, upZ, downZ]
  rw [q1 e h3, q1 f h4, q2, q3, brFact_sub v h1]
  ring

/-- The summand of the closed trace of `σ₀ⁿ` on two strands of colour `k`: the eigenvalue and the quantum dimension of the
channel `2e` (Rosso-Jones). By one Markov move this is also the closed trace of `σ₀ⁿ σ₁⁻¹`. -/
def closedTerm (v : Rˣ) (n e : ℕ) : R := (eig v e : R) ^ n * br (v ^ (2 * e + 1))

/-- **The closed trace has no shapes.** Raising `e` multiplies the summand by a power of `-(v^(e+1))²` and a ratio of
brackets that is `1` at `v = 1`. There is no `q`-factorial in the summand. -/
theorem closed_step (v : Rˣ) (n e : ℕ) :
    closedTerm v n (e + 1) * br (v * (v ^ e) ^ 2) =
      closedTerm v n e * ((-((v * v ^ e) ^ 2 : Rˣ)) ^ n * br (v ^ 3 * (v ^ e) ^ 2)) := by
  have q4 : br (v ^ (2 * (e + 1) + 1)) = br (v ^ 3 * (v ^ e) ^ 2) := br_congr (by rw [← pow_mul, ← pow_add]; congr 1; ring)
  have q5 : br (v ^ (2 * e + 1)) = br (v * (v ^ e) ^ 2) := br_congr (by rw [← pow_mul, ← pow_succ']; congr 1; ring)
  simp only [closedTerm]
  rw [q4, q5, eig_succ]; ring

/-- **A stationary point of the closed sum is a root of unity**: `(-E)ⁿ = 1`, with no shape in the equation. -/
theorem closed_saddle {n : ℕ} {x : Rˣ} (hx : IsUnit (br (x ^ 2)))
    (e : (-((1 * x) ^ 2 : Rˣ) : R) ^ n * br (1 ^ 3 * x ^ 2) = br (1 * x ^ 2)) : (-(x : R) ^ 2) ^ n = 1 := by
  rw [one_pow, one_mul, one_mul] at e
  rw [Units.val_pow_eq_pow_val] at e
  exact hx.mul_right_cancel (by rw [one_mul, e])

end Ring

section Saddle

variable {F : Type*} [Field F]

theorem br_mul_val (u : Fˣ) : br u * (u : F) = (u : F) ^ 2 - 1 := by
  rw [br, sub_mul, Units.inv_mul]; ring

/-- **The saddle equations**, from the three ratios at `h = 1`, `K = -1`, `z = z'`. -/
theorem saddle_of_steps {n m : ℕ} {x y z : Fˣ} (hx : (x : F) ^ 2 ≠ 1) (hx' : (x : F) ^ 2 ≠ -1) (hy : (y : F) ^ 2 ≠ 1)
    (hy' : (y : F) ^ 2 ≠ -1)
    (e1 : upZ 1 (-1) x y z = downZ 1 x y z) (e2 : upE n 1 x z z = downE 1 (-1) x y z z)
    (e3 : upE 0 1 y z z = (-((1 * y) ^ 2 : Fˣ) : F) ^ m * downE 1 (-1) y x z z) :
    let E := (x : F) ^ 2; let A := (y : F) ^ 2; let Z := (z : F) ^ 2
    (1 - Z) * (1 - Z / (E * A)) = -((1 - Z / E) * (1 - Z / A)) ∧
      (-E) ^ n * (1 - Z / E) ^ 4 = A ^ 2 * (1 - Z / (E * A)) ^ 4 ∧
        (1 - Z / A) ^ 4 = (-A) ^ m * E ^ 2 * (1 - Z / (E * A)) ^ 4 := by
  have x0 := x.ne_zero
  have y0 := y.ne_zero
  have z0 := z.ne_zero
  have a1 : (x : F) ^ 2 - 1 ≠ 0 := sub_ne_zero.2 hx
  have a2 : (y : F) ^ 2 - 1 ≠ 0 := sub_ne_zero.2 hy
  have b1 : (x : F) ^ 2 + 1 ≠ 0 := fun h => hx' (by linear_combination h)
  have b2 : (y : F) ^ 2 + 1 ≠ 0 := fun h => hy' (by linear_combination h)
  have c1 : (x : F) ^ 4 - 1 ≠ 0 := by rw [show (x : F) ^ 4 - 1 = (x ^ 2 - 1) * (x ^ 2 + 1) by ring]; exact mul_ne_zero a1 b1
  have c2 : (y : F) ^ 4 - 1 ≠ 0 := by rw [show (y : F) ^ 4 - 1 = (y ^ 2 - 1) * (y ^ 2 + 1) by ring]; exact mul_ne_zero a2 b2
  have n1 : ∀ u : Fˣ, br (-1 / u) = br u := fun u => by
    rw [br, br, inv_div, Units.val_div_eq_div_val, Units.val_div_eq_div_val, Units.val_neg, Units.val_one,
      Units.val_inv_eq_inv_val]; field_simp; ring
  have n2 : ∀ u : Fˣ, br (-1 * u) = -br u := fun u => by
    rw [br, br, neg_one_mul, inv_neg, Units.val_neg, Units.val_neg]; ring
  have p0 : br z = -((1 - (z : F) ^ 2) / z) := by rw [br, Units.val_inv_eq_inv_val]; field_simp; ring
  have p1 : ∀ w : Fˣ, br (z / w) = -((w : F) / z * (1 - (z : F) ^ 2 / (w : F) ^ 2)) := fun w => by
    have := w.ne_zero
    rw [br, inv_div, Units.val_div_eq_div_val, Units.val_div_eq_div_val]; field_simp; ring
  have p3 : br (x * y / z) = (x : F) * y / z * (1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2)) := by
    rw [br, inv_div, Units.val_div_eq_div_val, Units.val_div_eq_div_val, Units.val_mul]; field_simp
  have p3' : br (y * x / z) = br (x * y / z) := by rw [mul_comm y x]
  have bx : ∀ w : Fˣ, (w : F) ^ 2 ≠ 1 → br w ≠ 0 := fun w h h' => h (by
    have := br_mul_val w; rw [h', zero_mul] at this; linear_combination -this)
  have bx2 : ∀ w : Fˣ, (w : F) ^ 4 - 1 ≠ 0 → br (w ^ 2) ≠ 0 := fun w h => bx _ (fun h' => h (by
    rw [Units.val_pow_eq_pow_val] at h'; linear_combination h'))
  simp only [upZ, downZ, upE, downE, one_pow, one_mul, n1, n2, pow_zero, p3'] at e1 e2 e3
  have k2 : (-((x : F) ^ 2)) ^ n * br (z / x) ^ 4 = br (x * y / z) ^ 4 := by
    apply mul_left_cancel₀ (mul_ne_zero (bx2 x c1) (pow_ne_zero 4 (bx x hx)))
    rw [Units.val_pow_eq_pow_val] at e2
    linear_combination e2
  have k3 : br (z / y) ^ 4 = (-((y : F) ^ 2)) ^ m * br (x * y / z) ^ 4 := by
    apply mul_left_cancel₀ (mul_ne_zero (bx2 y c2) (pow_ne_zero 4 (bx y hy)))
    rw [Units.val_pow_eq_pow_val] at e3
    linear_combination e3
  rw [p1, p3] at k2 k3
  rw [p0, p1, p1, p3] at e1
  refine ⟨?_, ?_, ?_⟩
  · have h : ((1 - (z : F) ^ 2) * (1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2)) -
        (1 - (z : F) ^ 2 / (x : F) ^ 2) * (1 - (z : F) ^ 2 / (y : F) ^ 2)) *
        ((1 - (z : F) ^ 2) * (1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2)) +
        (1 - (z : F) ^ 2 / (x : F) ^ 2) * (1 - (z : F) ^ 2 / (y : F) ^ 2)) = 0 := by
      have : (x : F) ^ 2 * (y : F) ^ 2 / (z : F) ^ 4 ≠ 0 := by simp [*]
      apply mul_left_cancel₀ this
      rw [mul_zero]
      generalize (1 - (z : F) ^ 2 / ((x : F) ^ 2 * (y : F) ^ 2)) = c at e1 ⊢
      generalize (1 - (z : F) ^ 2 / (x : F) ^ 2) = a at e1 ⊢
      generalize (1 - (z : F) ^ 2 / (y : F) ^ 2) = b at e1 ⊢
      linear_combination e1
    rcases mul_eq_zero.1 h with h | h
    · exfalso
      have h' : (z : F) ^ 2 * (((x : F) ^ 2 - 1) * ((y : F) ^ 2 - 1)) = 0 := by
        field_simp at h; linear_combination -h
      exact mul_ne_zero (pow_ne_zero 2 z0) (mul_ne_zero a1 a2) h'
    · linear_combination h
  · have : (x : F) ^ 4 / (z : F) ^ 4 ≠ 0 := by simp [*]
    apply mul_left_cancel₀ this
    linear_combination k2
  · have : (y : F) ^ 4 / (z : F) ^ 4 ≠ 0 := by simp [*]
    apply mul_left_cancel₀ this
    linear_combination k3

end Saddle

end BraidKnotOctonion.OpenBraidTrace
