import MathlibExt.CrossingSinglet
import QOU.Nuclear.NoGluonLeastAction

/-!
# A strand that goes once round an inactive pair activates it

The crossing `x` of a passing strand with one strand of a pair, and the projector `E` on the pair's singlet, are those of
`MathlibExt.CrossingSinglet`, on `V ⊗ V ⊗ V*` with `V` of rank `N`.

* `pair_activation`: `(1 - E) x² E = h (1 - E) x E`, and `E x² (1 - E) x² E = h² ([N-1] [N+1] / [N]²) E`.
* `pair_activation_all`: the same with the relations for `x` and `E`, for `prop:pair-activation`.

No measured value is used.
-/

namespace QOU.PairActivation

open MathlibExt.CrossingSinglet QOU.NoGluonLeastAction

variable {R : Type*} [CommRing R]

/-- **Activation of a pair.** One loop round an inactive pair's strand activates the pair with amplitude `h`. One loop that
activates it, followed by one that returns it to the singlet, has strength `h² [N-1] [N+1] / [N]²`. -/
theorem pair_activation {q p e : R} (h : q * p = 1) (N : ℕ) (he : e * qn q p (N + 1) = 1) :
    let x := cross q p (N + 1); let E := sing q p e (N + 1)
    (1 - E) * (x * x) * E = (q - p) • ((1 - E) * x * E) ∧
      E * (x * x) * (1 - E) * (x * x) * E = ((q - p) ^ 2 * (qn q p N * qn q p (N + 2) * e ^ 2)) • E := by
  intro x E
  have hx : x * x = (q - p) • x + 1 := cross_sq h _
  have hE : E * E = E := sing_sq he
  have h1 := loop_activates hx hE
  refine ⟨h1, ?_⟩
  have h2 : E * (x * x) * (1 - E) = (q - p) • (E * x * (1 - E)) := by
    have h0 : E * (1 - E) = 0 := by rw [mul_sub, mul_one, hE, sub_self]
    rw [hx, mul_add, mul_one, add_mul, h0, add_zero, mul_smul_comm, smul_mul_assoc]
  have h3 : (1 - E) * (1 - E) = 1 - E := by
    rw [mul_sub, mul_one, sub_mul, one_mul, hE, sub_self, sub_zero]
  have h4 : E * (x * x) * (1 - E) * (x * x) * E = (E * (x * x) * (1 - E)) * ((1 - E) * (x * x) * E) := by
    calc _ = E * (x * x) * ((1 - E) * (1 - E)) * (x * x) * E := by rw [h3]
      _ = _ := by simp only [mul_assoc]
  have h5 : (E * x * (1 - E)) * ((1 - E) * x * E) = E * x * (1 - E) * x * E := by
    calc _ = E * x * ((1 - E) * (1 - E)) * x * E := by simp only [mul_assoc]
      _ = _ := by rw [h3]
  rw [h4, h2, h1, smul_mul_smul_comm, h5, activation_strength hx hE (sing_cross_sing h _), smul_smul]
  congr 1
  have a1 := step_mul_qn q p (N + 1)
  have a2 : q ^ (N + 1) * p ^ (N + 1) = 1 := by rw [← mul_pow, h, one_pow]
  have a3 := qn_sq_sub_one h N
  have a4 : 1 + (q - p) * (e * q ^ (N + 1)) - (e * q ^ (N + 1)) ^ 2 = qn q p N * qn q p (N + 2) * e ^ 2 := by
    rw [← a3]
    generalize qn q p (N + 1) = n at *
    generalize q ^ (N + 1) = Q at *
    generalize p ^ (N + 1) = P at *
    linear_combination (-(e * Q * (q - p)) - e * n - 1 ) * he + (e ^ 2 * Q) * a1 - e ^ 2 * a2
  rw [a4]; ring

/-- **Activation of a pair, all parts.** -/
theorem pair_activation_all {q p e : R} (h : q * p = 1) (N : ℕ) (he : e * qn q p (N + 1) = 1) :
    let x := cross q p (N + 1); let E := sing q p e (N + 1)
    (x * x = (q - p) • x + 1 ∧ E * E = E ∧ ∀ a, ∑ b, ∑ c, E (tab a b c) a b c = 1) ∧
      E * x * E = (e * q ^ (N + 1)) • E ∧
      (1 - E) * (x * x) * E = (q - p) • ((1 - E) * x * E) ∧
      E * (x * x) * (1 - E) * (x * x) * E = ((q - p) ^ 2 * (qn q p N * qn q p (N + 2) * e ^ 2)) • E :=
  ⟨⟨cross_sq h _, sing_sq he, trace_sing he⟩, sing_cross_sing h _, pair_activation h N he⟩

end QOU.PairActivation
