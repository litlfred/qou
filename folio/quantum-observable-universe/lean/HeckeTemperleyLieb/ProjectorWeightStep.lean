import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate

/-!
# The weight of the Jones–Wenzl step

The projector on `n + 2` strands is the one on `n + 1` strands minus `[n+1]/[n+2]` times the cup and cap between two of them
(`jw_succ_inverse`). `stepWeight δ n = [n]/[n+1]` is this weight.

* `qint_cross`: `[n+m][n+1] - [n][n+m+1] = [m]`, for every loop value `δ` in every commutative ring.
* `stepWeight_sub`: so the weight changes by `[m]/([n+1][n+m+1])` when `m` strands are added, and by `1/([n+1][n+2])` for one strand.
* `jw_succ_stepWeight`: the recursion of the projectors with this weight.
-/

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb

variable {K : Type*} [CommRing K] (δ : K)

theorem qint_cross (n m : ℕ) : qint δ (n + m) * qint δ (n + 1) - qint δ n * qint δ (n + m + 1) = qint δ m := by
  induction n generalizing m with
  | zero => simp
  | succ n ih =>
    have h1 := ih m
    have e1 : qint δ (n + 1 + m + 1) = δ * qint δ (n + m + 1) - qint δ (n + m) := by
      rw [show n + 1 + m + 1 = (n + m) + 2 by omega]; rfl
    have e2 : qint δ (n + 1 + 1) = δ * qint δ (n + 1) - qint δ n := rfl
    rw [e1, e2, show n + 1 + m = n + m + 1 by omega]
    linear_combination h1

/-- The weight `[n]/[n+1]` of the cup and cap in the projector on `n + 1` strands. -/
noncomputable def stepWeight (n : ℕ) : K := qint δ n * Ring.inverse (qint δ (n + 1))

theorem qint_mul_stepWeight {n : ℕ} (h : IsUnit (qint δ (n + 1))) : qint δ (n + 1) * stepWeight δ n = qint δ n := by
  rw [stepWeight, mul_left_comm, Ring.mul_inverse_cancel _ h, mul_one]

theorem stepWeight_sub {n m : ℕ} (h : IsUnit (qint δ (n + 1))) (h' : IsUnit (qint δ (n + m + 1))) :
    stepWeight δ (n + m) - stepWeight δ n = qint δ m * (Ring.inverse (qint δ (n + 1)) * Ring.inverse (qint δ (n + m + 1))) := by
  have a := Ring.mul_inverse_cancel _ h
  have b := Ring.mul_inverse_cancel _ h'
  rw [stepWeight, stepWeight]
  linear_combination (Ring.inverse (qint δ (n + 1)) * Ring.inverse (qint δ (n + m + 1))) * qint_cross δ n m
    - (qint δ (n + m) * Ring.inverse (qint δ (n + m + 1))) * a + (qint δ n * Ring.inverse (qint δ (n + 1))) * b

theorem jw_succ_stepWeight (n : ℕ) : jw δ (n + 1) = incl δ n (jw δ n) -
    stepWeight δ (n + 1) • (incl δ n (jw δ n) * e K δ adjFin (Fin.last n) * incl δ n (jw δ n)) := rfl

end QOU.MathlibExt.TemperleyLiebMarkov
