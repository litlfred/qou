import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.Algebra.Rat

/-!
# The logarithm of a unipotent element

For `u` with `(u - 1) ^ n = 0` the logarithm is the finite sum
`∑_{j < n} (-1)^j / (j + 1) (u - 1)^(j + 1)`. It commutes with intertwiners, and the logarithm of a
product of two commuting unipotent elements is the sum of the logarithms.
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset Polynomial

section Defs

variable {A : Type*} [Ring A] [Algebra ℚ A]

/-- The first `n` terms of the logarithm series at `u`. -/
def logU (n : ℕ) (u : A) : A :=
  ∑ j ∈ range n, ((-1 : ℚ) ^ j / (j + 1)) • (u - 1) ^ (j + 1)

/-- The sum does not change after the first vanishing power. -/
theorem logU_eq_of_le {m n : ℕ} {u : A} (hu : (u - 1) ^ m = 0) (hmn : m ≤ n) :
    logU n u = logU m u := by
  refine (sum_subset (range_mono hmn) fun j _ hj => ?_).symm
  rw [mem_range, not_lt] at hj
  rw [pow_eq_zero_of_le (hj.trans j.le_succ) hu, smul_zero]

theorem logU_one (n : ℕ) : logU n (1 : A) = 0 :=
  sum_eq_zero fun j _ => by rw [sub_self, zero_pow j.succ_ne_zero, smul_zero]

theorem map_logU {B : Type*} [Ring B] [Algebra ℚ B] (f : A →ₐ[ℚ] B) (n : ℕ) (u : A) :
    f (logU n u) = logU n (f u) := by
  simp only [logU, map_sum, map_smul, map_pow, map_sub, map_one]

end Defs

section Comm

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- The derivative of the logarithm series. -/
theorem derivative_logU (n : ℕ) (u : R[X]) :
    derivative (logU n u) = (∑ j ∈ range n, (-1) ^ j * (u - 1) ^ j) * derivative u := by
  rw [logU, derivative_sum, sum_mul]
  refine sum_congr rfl fun j _ => ?_
  have h : ((j : ℚ) + 1) ≠ 0 := by positivity
  rw [derivative_smul, derivative_pow_succ, derivative_sub, derivative_one, sub_zero]
  have h2 : (C ((j : R) + 1) : R[X]) = ((j : ℚ) + 1) • (1 : R[X]) := by
    rw [Algebra.smul_def, mul_one, map_add, map_one, map_natCast,
      map_add, map_one, map_natCast]
  rw [h2, smul_mul_assoc, smul_mul_assoc, smul_smul, div_mul_cancel₀ _ h, one_mul,
    Algebra.smul_def, map_pow, map_neg, map_one, mul_assoc]

omit [Algebra ℚ R] in
/-- The alternating geometric series inverts a unipotent element. -/
theorem geom_mul {n : ℕ} {u : R} (hu : (u - 1) ^ n = 0) :
    (∑ j ∈ range n, (-1) ^ j * (u - 1) ^ j) * u = 1 := by
  have h := geom_sum_mul (-(u - 1)) n
  rw [neg_pow, hu, mul_zero] at h
  simp only [neg_pow (u - 1)] at h
  linear_combination -h

/-- The logarithm of a product of two unipotent elements of a commutative ring. -/
theorem logU_mul_comm {x y : R} (hn : IsNilpotent x) (hm : IsNilpotent y) :
    ∃ N, ∀ k, N ≤ k → logU k ((1 + x) * (1 + y)) = logU k (1 + x) + logU k (1 + y) := by
  let v : R[X] := 1 + X * C x
  let w : R[X] := 1 + X * C y
  have hv : IsNilpotent (v - 1) := by
    rw [show v - 1 = X * C x by simp [v]]
    exact (Commute.all _ _).isNilpotent_mul_left (hn.map C)
  have hw : IsNilpotent (w - 1) := by
    rw [show w - 1 = X * C y by simp [w]]
    exact (Commute.all _ _).isNilpotent_mul_left (hm.map C)
  have hvw : IsNilpotent (v * w - 1) := by
    rw [show v * w - 1 = (v - 1) * w + (w - 1) by ring]
    exact (Commute.all _ _).isNilpotent_add ((Commute.all _ _).isNilpotent_mul_right hv) hw
  obtain ⟨a, ha⟩ := hv
  obtain ⟨b, hb⟩ := hw
  obtain ⟨c, hc⟩ := hvw
  refine ⟨a + b + c, fun k hk => ?_⟩
  have ha' := geom_mul (pow_eq_zero_of_le (show a ≤ k by omega) ha)
  have hb' := geom_mul (pow_eq_zero_of_le (show b ≤ k by omega) hb)
  have hc' := geom_mul (pow_eq_zero_of_le (show c ≤ k by omega) hc)
  let L : R[X] := logU k (v * w) - logU k v - logU k w
  have hL : derivative L = 0 := by
    simp only [L, derivative_sub, derivative_logU, derivative_mul]
    generalize (∑ j ∈ range k, (-1) ^ j * (v * w - 1) ^ j) = g at *
    generalize (∑ j ∈ range k, (-1) ^ j * (v - 1) ^ j) = g₁ at *
    generalize (∑ j ∈ range k, (-1) ^ j * (w - 1) ^ j) = g₂ at *
    have h1 : g * w = g₁ := by linear_combination (-(g * w)) * ha' + g₁ * hc'
    have h2 : g * v = g₂ := by linear_combination (-(g * v)) * hb' + g₂ * hc'
    linear_combination derivative v * h1 + derivative w * h2
  have : HasUniqueDiv R := ⟨fun m hm a b h => by
    have h3 : (m : ℚ) • a = (m : ℚ) • b := by
      simpa only [Algebra.smul_def, map_natCast, ← nsmul_eq_mul] using h
    rw [← one_smul ℚ a, ← one_smul ℚ b, ← inv_mul_cancel₀ (Nat.cast_ne_zero.2 hm : (m : ℚ) ≠ 0),
      mul_smul, mul_smul, h3]⟩
  have hc0 := natDegree_eq_zero_of_derivative_eq_zero hL
  obtain ⟨r, hr⟩ := natDegree_eq_zero.1 hc0
  have e : ∀ t : R, eval t L = logU k ((1 + t * x) * (1 + t * y)) - logU k (1 + t * x) -
      logU k (1 + t * y) := fun t => by
    have := fun u : R[X] => map_logU ((aeval t : R[X] →ₐ[R] R).restrictScalars ℚ) k u
    simp only [AlgHom.restrictScalars_apply, coe_aeval_eq_eval] at this
    simp only [L, eval_sub, this, v, w, eval_mul, eval_add, eval_one, eval_X, eval_C]
  have h0 := e 0
  have h1 := e 1
  rw [← hr, eval_C] at h0 h1
  simp only [zero_mul, add_zero, mul_one, logU_one, sub_self, one_mul] at h0 h1
  rw [h0] at h1
  linear_combination -h1

end Comm

/-- **The logarithm of a product of commuting unipotent elements.** -/
theorem logU_mul {A : Type*} [Ring A] [Algebra ℚ A] {u v : A} (h : Commute u v)
    (hu : IsNilpotent (u - 1)) (hv : IsNilpotent (v - 1)) :
    ∃ N, ∀ k, N ≤ k → logU k (u * v) = logU k u + logU k v := by
  let S : Subalgebra ℚ A := Algebra.adjoin ℚ {u, v}
  have hS : IsMulCommutative S := Algebra.isMulCommutative_adjoin ℚ (by
    rintro a (rfl | rfl) b (rfl | rfl) _
    exacts [.refl _, h, h.symm, .refl _])
  let _ : CommRing S := { (inferInstance : Ring S) with mul_comm := hS.is_comm.comm }
  have hSu : u ∈ S := Algebra.subset_adjoin (Or.inl rfl)
  have hSv : v ∈ S := Algebra.subset_adjoin (Or.inr rfl)
  have nil : ∀ x : S, IsNilpotent (x : A) → IsNilpotent x := fun x ⟨n, hn⟩ =>
    ⟨n, Subtype.ext (by rw [SubmonoidClass.coe_pow, hn, ZeroMemClass.coe_zero])⟩
  obtain ⟨N, hN⟩ := logU_mul_comm (nil (⟨u, hSu⟩ - 1) hu) (nil (⟨v, hSv⟩ - 1) hv)
  refine ⟨N, fun k hk => ?_⟩
  have h := congrArg S.val (hN k hk)
  rw [add_sub_cancel, add_sub_cancel, map_add] at h
  exact ((map_logU S.val k _).symm.trans h).trans
    (congrArg₂ (· + ·) (map_logU S.val k _) (map_logU S.val k _))

end MathlibExt.QAlien
