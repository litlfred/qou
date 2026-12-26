import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Integer

/-!
# Intertwiners over the fractions of power series

Let `k` be a commutative ring and `K` the field of fractions of `k⟦X⟧`. Arrays `x_i`, `A_n` with entries in `k` act on `K^ι`, and `y_i`, `B_n` on `K^{ι'}`.

`formal_natural`: suppose that every array over `k` that intertwines all `x_i`, `y_i` also intertwines `A_n`, `B_n` for all `n`. Then every array over `K` that
intertwines all `x_i`, `y_i` also intertwines `Σ A_n Xⁿ` and `Σ B_n Xⁿ`.

*Proof.* Multiply the array by a common denominator. Each of its coefficients is an array over `k` that intertwines `x_i`, `y_i`. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace PowerSeries

variable {k ι ι' I : Type*} [CommRing k] [Fintype ι] [Fintype ι']

theorem formal_natural {K : Type*} [CommRing K] [Algebra k⟦X⟧ K] [IsFractionRing k⟦X⟧ K] {x : I → ι → ι → k} {y : I → ι' → ι' → k} {A : ℕ → ι → ι → k}
    {B : ℕ → ι' → ι' → k}
    (h : ∀ G : ι' → ι → k, (∀ i a b, ∑ c, G a c * x i c b = ∑ c, y i a c * G c b) → ∀ n a b, ∑ c, G a c * A n c b = ∑ c, B n a c * G c b)
    {F : ι' → ι → K}
    (hF : ∀ i a b, ∑ c, F a c * algebraMap k⟦X⟧ K (C (x i c b)) = ∑ c, algebraMap k⟦X⟧ K (C (y i a c)) * F c b) (a : ι') (b : ι) :
    ∑ c, F a c * algebraMap k⟦X⟧ K (mk fun n => A n c b) = ∑ c, algebraMap k⟦X⟧ K (mk fun n => B n a c) * F c b := by
  obtain ⟨d, hd⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors k⟦X⟧) fun p : ι' × ι => F p.1 p.2
  choose g hg using hd
  have hg' : ∀ a b, algebraMap k⟦X⟧ K (g (a, b)) = algebraMap k⟦X⟧ K d * F a b := fun a b => (hg (a, b)).trans (Algebra.smul_def _ _)
  have hinj := IsFractionRing.injective k⟦X⟧ K
  -- the equations for `g`
  have move : ∀ (u : ι → k⟦X⟧) (v : ι' → k⟦X⟧) (a : ι') (b : ι), (∑ c, F a c * algebraMap k⟦X⟧ K (u c) = ∑ c, algebraMap k⟦X⟧ K (v c) * F c b ↔
      ∑ c, g (a, c) * u c = ∑ c, v c * g (c, b)) := fun u v a b => by
    have e1 : algebraMap k⟦X⟧ K (∑ c, g (a, c) * u c) = algebraMap k⟦X⟧ K d * ∑ c, F a c * algebraMap k⟦X⟧ K (u c) := by
      rw [map_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun c _ => by rw [map_mul, hg', mul_assoc]
    have e2 : algebraMap k⟦X⟧ K (∑ c, v c * g (c, b)) = algebraMap k⟦X⟧ K d * ∑ c, algebraMap k⟦X⟧ K (v c) * F c b := by
      rw [map_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun c _ => by rw [map_mul, hg', mul_left_comm]
    rw [← hinj.eq_iff (a := ∑ c, g (a, c) * u c), e1, e2]
    refine ⟨fun e => by rw [e], fun e => ?_⟩
    exact (IsLocalization.map_units K d).mul_left_cancel e
  have h1 : ∀ r i a b, ∑ c, coeff r (g (a, c)) * x i c b = ∑ c, y i a c * coeff r (g (c, b)) := fun r i a b => by
    have := congrArg (coeff r) ((move _ _ a b).1 (hF i a b))
    simpa only [map_sum, coeff_mul_C, coeff_C_mul] using this
  refine (move _ _ a b).2 (PowerSeries.ext fun r => ?_)
  rw [map_sum, map_sum]
  simp only [coeff_mul, coeff_mk]
  rw [Finset.sum_comm, Finset.sum_comm (s := Finset.univ (α := ι'))]
  refine (Finset.sum_congr rfl fun p _ => h _ (h1 p.1) p.2 a b).trans ?_
  exact Finset.sum_equiv (Equiv.prodComm ℕ ℕ) (fun p => by simp [add_comm]) fun p _ => rfl

end PowerSeries
