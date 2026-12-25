import QOU.MathlibExt.RiemannRoch.InftyRing

/-!
# Polynomial parts and degree bounds in `k(X)`

Every rational function is a polynomial plus a function vanishing at infinity, and a
polynomial `p` lies in `X ^ N · inftyRing` exactly when `deg p ≤ N`.
-/

set_option autoImplicit false

open Polynomial

namespace RatFunc

variable {k : Type*} [Field k]

theorem intDegree_algebraMap {p : k[X]} :
    (algebraMap k[X] (RatFunc k) p).intDegree = p.natDegree := by
  rw [intDegree_polynomial]

/-- Every rational function is a polynomial plus a function of negative degree. -/
theorem exists_poly_add (f : RatFunc k) :
    ∃ p : k[X], f - algebraMap k[X] (RatFunc k) p = 0 ∨
      (f - algebraMap k[X] (RatFunc k) p).intDegree < 0 := by
  refine ⟨f.num / f.denom, ?_⟩
  have hden := f.denom_ne_zero
  have hf : f - algebraMap k[X] (RatFunc k) (f.num / f.denom) =
      algebraMap k[X] (RatFunc k) (f.num % f.denom) / algebraMap k[X] (RatFunc k) f.denom := by
    have e : algebraMap k[X] (RatFunc k) f.num = algebraMap k[X] (RatFunc k) f.denom *
        algebraMap k[X] (RatFunc k) (f.num / f.denom) +
          algebraMap k[X] (RatFunc k) (f.num % f.denom) := by
      rw [← map_mul, ← map_add, EuclideanDomain.div_add_mod]
    nth_rewrite 1 [← num_div_denom f]
    rw [e, add_div, mul_div_cancel_left₀ _ (by simpa using hden)]
    ring
  by_cases hr : f.num % f.denom = 0
  · left; rw [hf, hr, map_zero, zero_div]
  right
  rw [hf, intDegree_div_poly hr hden]
  have : (f.num % f.denom).degree < f.denom.degree := EuclideanDomain.mod_lt f.num hden
  have h2 : (f.num % f.denom).natDegree < f.denom.natDegree :=
    natDegree_lt_natDegree hr this
  omega

/-- `f / X ^ N` is regular at infinity. -/
def DegLE (N : ℕ) (f : RatFunc k) : Prop := f / X ^ N ∈ inftyRing k

theorem degLE_poly {p : k[X]} {N : ℕ} :
    DegLE N (algebraMap k[X] (RatFunc k) p) ↔ p.natDegree ≤ N ∨ p = 0 := by
  unfold DegLE
  rw [mem_inftyRing]
  by_cases hp : p = 0
  · simp [hp, intDegree_zero]
  rw [div_eq_mul_inv, intDegree_mul (by simpa using hp) (inv_ne_zero (pow_ne_zero _ X_ne_zero)),
    intDegree_inv, intDegree_X_pow, intDegree_polynomial]
  simp only [hp, or_false]
  omega

end RatFunc
