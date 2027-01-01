import BraidKnotOctonion.OpenBraidTrace.FiveTermCore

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

variable {R : Type*} [CommRing R]

theorem br_of_sq {u c : Rˣ} (h : 1 - ((u ^ 2 : Rˣ) : R) = c) : (br u : R) = (-(u⁻¹ * c) : Rˣ) := by
  have e := u.mul_inv
  rw [br]; push_cast at h ⊢; rw [← h]; linear_combination -(u : R) * e

theorem br_of_inv_sq {u c : Rˣ} (h : 1 - (((u⁻¹) ^ 2 : Rˣ) : R) = c) : (br u : R) = (u * c : Rˣ) := by
  have e := u.mul_inv
  rw [br]; push_cast at h ⊢; rw [← h]; linear_combination (u⁻¹ : Rˣ) * e

theorem isUnit_br {u : Rˣ} (h : IsUnit (1 - (u : R) ^ 2)) : IsUnit (br u : R) := by
  rw [br_of_sq (c := h.unit) (by push_cast; rfl)]; exact Units.isUnit _

/-- **The saddle equations**, from the three ratios at `h = 1`, `K = -1`, `z = z'`. The units `z0, …, z3` are the
complementary shapes. -/
theorem saddle_of_steps {n m : ℕ} {x y z z0 z1 z2 z3 : Rˣ} (h0 : 1 - ((z ^ 2 : Rˣ) : R) = z0)
    (h1 : 1 - ((z ^ 2 / x ^ 2 : Rˣ) : R) = z1) (h2 : 1 - ((z ^ 2 / y ^ 2 : Rˣ) : R) = z2)
    (h3 : 1 - ((z ^ 2 / (x ^ 2 * y ^ 2) : Rˣ) : R) = z3) (hx : IsUnit (1 - (x : R) ^ 2)) (hx' : IsUnit (1 + (x : R) ^ 2))
    (hy : IsUnit (1 - (y : R) ^ 2)) (hy' : IsUnit (1 + (y : R) ^ 2))
    (e1 : (upZ 1 (-1) x y z : R) = downZ 1 x y z) (e2 : (upE n 1 x z z : R) = downE 1 (-1) x y z z)
    (e3 : (upE 0 1 y z z : R) = (-((1 * y) ^ 2 : Rˣ) : R) ^ m * downE 1 (-1) y x z z) :
    z0 * z3 = -(z1 * z2) ∧ (-(x ^ 2)) ^ n * z1 ^ 4 = (y ^ 2) ^ 2 * z3 ^ 4 ∧
      z2 ^ 4 = (-(y ^ 2)) ^ m * (x ^ 2) ^ 2 * z3 ^ 4 := by
  have n1 : ∀ u : Rˣ, (br (-1 / u) : R) = br u := fun u => by
    rw [show -1 / u = -u⁻¹ by rw [div_eq_mul_inv, neg_one_mul], br, br, inv_neg, inv_inv, Units.val_neg, Units.val_neg]; ring
  have n2 : ∀ u : Rˣ, (br (-1 * u) : R) = -br u := fun u => by
    rw [br, br, neg_one_mul, inv_neg, Units.val_neg, Units.val_neg]; ring
  have p0 := br_of_sq h0
  have p1 : (br (z / x) : R) = _ := br_of_sq (c := z1) (by rw [div_pow]; exact h1)
  have p2 : (br (z / y) : R) = _ := br_of_sq (c := z2) (by rw [div_pow]; exact h2)
  have p3 : (br (x * y / z) : R) = _ := br_of_inv_sq (c := z3) (by rw [inv_div, div_pow, mul_pow]; exact h3)
  have p3' : (br (y * x / z) : R) = br (x * y / z) := by rw [mul_comm y x]
  have b : ∀ w : Rˣ, IsUnit (1 - (w : R) ^ 2) → IsUnit (1 + (w : R) ^ 2) → IsUnit (br (w ^ 2) : R) := fun w h h' =>
    isUnit_br (by rw [show 1 - ((w ^ 2 : Rˣ) : R) ^ 2 = (1 - (w : R) ^ 2) * (1 + (w : R) ^ 2) by push_cast; ring]; exact h.mul h')
  simp only [upZ, downZ, upE, downE, one_pow, one_mul, n1, n2, pow_zero, p3'] at e1 e2 e3
  refine ⟨?_, ?_, ?_⟩
  · rw [p0, p1, p2, p3] at e1
    have e : z0 ^ 2 * z3 ^ 2 = z1 ^ 2 * z2 ^ 2 := by
      have e' : z0 ^ 2 * z3 ^ 2 * (x ^ 2 * y ^ 2 / z ^ 4) = z1 ^ 2 * z2 ^ 2 * (x ^ 2 * y ^ 2 / z ^ 4) := by
        rw [show z0 ^ 2 * z3 ^ 2 * (x ^ 2 * y ^ 2 / z ^ 4) = (-(z⁻¹ * z0)) ^ 2 * (x * y / z * z3) ^ 2 by mono,
          show z1 ^ 2 * z2 ^ 2 * (x ^ 2 * y ^ 2 / z ^ 4) = (-((z / x)⁻¹ * z1)) ^ 2 * (-((z / y)⁻¹ * z2)) ^ 2 by mono]
        refine Units.ext ?_
        push_cast at e1 ⊢; linear_combination e1
      exact mul_right_cancel e'
    have q : ∀ u : Rˣ, 1 - ((z ^ 2 / (x ^ 2 * y ^ 2) : Rˣ) : R) = u → ((z ^ 2 / (x ^ 2 * y ^ 2) : Rˣ) : R) = 1 - u := fun u h => by
      rw [← h]; ring
    have q3 := q _ h3
    have q0 : ((z ^ 2 : Rˣ) : R) = (x : R) ^ 2 * y ^ 2 * (1 - z3) := by
      rw [← q3, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul]; congr 1; mono
    have q1 : ((z ^ 2 / x ^ 2 : Rˣ) : R) = (y : R) ^ 2 * (1 - z3) := by
      rw [← q3, ← Units.val_pow_eq_pow_val, ← Units.val_mul]; congr 1; mono
    have q2 : ((z ^ 2 / y ^ 2 : Rˣ) : R) = (x : R) ^ 2 * (1 - z3) := by
      rw [← q3, ← Units.val_pow_eq_pow_val, ← Units.val_mul]; congr 1; mono
    have u3 : IsUnit (1 - (z3 : R)) := by rw [← q3]; exact Units.isUnit _
    have hu : IsUnit ((z0 : R) * z3 - z1 * z2) := by
      have : (z0 : R) * z3 - z1 * z2 = -((1 - z3) * ((1 - (x : R) ^ 2) * (1 - (y : R) ^ 2))) := by
        rw [← h0, ← h1, ← h2, q0, q1, q2]; ring
      rw [this]; exact (u3.mul (hx.mul hy)).neg
    refine Units.ext ?_
    have e := congrArg Units.val e
    push_cast at e ⊢
    have : (z0 : R) * z3 + z1 * z2 = 0 := hu.mul_left_cancel (by linear_combination e)
    linear_combination this
  · have k : (-((x : R) ^ 2)) ^ n * br (z / x) ^ 4 = br (x * y / z) ^ 4 := by
      apply ((b x hx hx').mul ((isUnit_br hx).pow 4)).mul_left_cancel
      rw [Units.val_pow_eq_pow_val] at e2
      linear_combination e2
    rw [p1, p3] at k
    have k' : (-(x ^ 2)) ^ n * (-((z / x)⁻¹ * z1)) ^ 4 = (x * y / z * z3) ^ 4 := Units.ext (by push_cast at k ⊢; exact k)
    have e : (-(x ^ 2)) ^ n * z1 ^ 4 * (x / z) ^ 4 = (y ^ 2) ^ 2 * z3 ^ 4 * (x / z) ^ 4 := by
      rw [show (y ^ 2) ^ 2 * z3 ^ 4 * (x / z) ^ 4 = (x * y / z * z3) ^ 4 by mono, ← k', Even.neg_pow (show Even 4 by decide)]; mono
    exact mul_right_cancel e
  · have k : (br (z / y) : R) ^ 4 = (-((y : R) ^ 2)) ^ m * br (x * y / z) ^ 4 := by
      apply ((b y hy hy').mul ((isUnit_br hy).pow 4)).mul_left_cancel
      rw [Units.val_pow_eq_pow_val] at e3
      linear_combination e3
    rw [p2, p3] at k
    have k' : (-((z / y)⁻¹ * z2)) ^ 4 = (-(y ^ 2)) ^ m * (x * y / z * z3) ^ 4 := Units.ext (by push_cast at k ⊢; exact k)
    have e : z2 ^ 4 * (y / z) ^ 4 = (-(y ^ 2)) ^ m * (x ^ 2) ^ 2 * z3 ^ 4 * (y / z) ^ 4 := by
      rw [show (-(y ^ 2)) ^ m * (x ^ 2) ^ 2 * z3 ^ 4 * (y / z) ^ 4 = (-(y ^ 2)) ^ m * (x * y / z * z3) ^ 4 by mono, ← k',
        Even.neg_pow (show Even 4 by decide)]; mono
    exact mul_right_cancel e

end Saddle

end BraidKnotOctonion.OpenBraidTrace
