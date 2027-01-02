import BraidKnotOctonion.TorusKnotColouredJones.RossoJones
import QCalculus.HabiroTrefoilUniversal

/-!
# Torus knots on two strands, and the trefoil

For the braid `σ^t` on two strands the sum of Rosso-Jones folds: the weights `y` and `1 - y'` give opposite terms, and what remains is an
alternating sum over `j ≤ d`.

* **`jonesPoly_two`**: for odd `t`, `(T^{2N} - T^{-2N}) J_N(σ^t) =
  T^{-2t C(d)} ∑_{j ≤ d} (-1)^{d-j} T^{2 t j (j+1)} (T^{2(2j+1)} - T^{-2(2j+1)})`,
  with `N = d + 1` and `C(d) = d (d + 2)`.
* **`colouredJones_trefoil`**: for `t = 3` the value at a unit `u` of a commutative ring is Habiro's cyclotomic sum of the trefoil,
  and `[N]`
  times it is the Rosso-Jones sum `rjNumer` of `QCalculus.HabiroTrefoilUniversal`.

-- Ref: [rosso-jones1993]; [habiro2008].
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Finset LaurentPolynomial QOU.MathlibExt.Braid MathlibExt.KashaevJones

/-- The term of the weight `y`. -/
noncomputable def g2 (t : ℕ) (y : ℤ) : ℤ[T;T⁻¹] := T (t * (y * (2 * y - 2))) * (T (2 - 4 * y) - T (4 * y - 2))

theorem g2_one_sub (t : ℕ) (y : ℤ) : g2 t (1 - y) = -g2 t y := by
  rw [g2, g2, show (t : ℤ) * ((1 - y) * (2 * (1 - y) - 2)) = t * (y * (2 * y - 2)) by ring, show 2 - 4 * (1 - y) = 4 * y - 2 by ring,
    show 4 * (1 - y) - 2 = 2 - 4 * y by ring]
  ring

theorem sum_g2 (t : ℕ) : ∀ d : ℕ, ∑ x ∈ range (d + 1), g2 t (d - 2 * x) = ∑ j ∈ range (d + 1), (-1) ^ (d - j) * g2 t (-j)
  | 0 => by simp
  | d + 1 => by
    have h1 : ∑ x ∈ range (d + 1), g2 t ((d + 1 : ℕ) - 2 * x) = -∑ x ∈ range (d + 1), g2 t (d - 2 * x) := by
      rw [← sum_range_reflect, ← sum_neg_distrib]
      refine sum_congr rfl fun x hx => ?_
      have := mem_range.1 hx
      rw [← g2_one_sub]
      congr 1
      omega
    have h2 : ∑ j ∈ range (d + 1), (-1 : ℤ[T;T⁻¹]) ^ (d + 1 - j) * g2 t (-j) = -∑ j ∈ range (d + 1), (-1) ^ (d - j) * g2 t (-j) := by
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun j hj => ?_
      have := mem_range.1 hj
      rw [show d + 1 - j = d - j + 1 by omega, pow_succ]; ring
    rw [sum_range_succ, h1, sum_g2 t d, sum_range_succ (fun j : ℕ => (-1 : ℤ[T;T⁻¹]) ^ (d + 1 - j) * g2 t (-j)), h2, Nat.sub_self,
      pow_zero, one_mul, show (((d + 1 : ℕ) : ℤ) - 2 * ((d + 1 : ℕ) : ℤ)) = -((d + 1 : ℕ) : ℤ) by ring]

/-- **The coloured Jones polynomial of the torus knot `T(2,t)`.** -/
theorem jonesPoly_two {d t : ℕ} (ht : Odd t) :
    jonesPoly (d + 1) ⟨1, torusBraid 1 t⟩ * (T (2 * ((d + 1 : ℕ) : ℤ)) - T (-(2 * ((d + 1 : ℕ) : ℤ)))) =
      T (-(2 * t * cas d)) * ∑ j ∈ range (d + 1), (-1) ^ (d - j) * (T (2 * t * (j * (j + 1))) *
        (T (2 * (2 * j + 1)) - T (-(2 * (2 * j + 1))))) := by
  rw [jonesPoly_torus le_rfl (Nat.coprime_two_right.2 ht)]
  have h1 : ∀ x : Fin (d + 1), rj d 1 t (lw d x) = T (-(t * cas d)) * g2 t (d - 2 * (x : ℕ)) := fun x => by
    rw [rj, g2, ex, lw, ← mul_assoc, ← T_add]
    refine congr_arg₂ _ (congr_arg T ?_) (congr_arg₂ _ (congr_arg T ?_) (congr_arg T ?_)) <;> push_cast <;> ring
  rw [sum_congr rfl fun x _ => h1 x, ← mul_sum, ← mul_assoc, ← T_add, Fin.sum_univ_eq_sum_range (fun x : ℕ => g2 t (d - 2 * x)), sum_g2]
  congr 1
  · congr 1; push_cast; ring
  · refine sum_congr rfl fun j _ => ?_
    rw [g2]
    refine congr_arg₂ _ rfl (congr_arg₂ _ (congr_arg T ?_) (congr_arg₂ _ (congr_arg T ?_) (congr_arg T ?_))) <;> ring

open QCalculus.HabiroTrefoilUniversal

theorem bal_tU (k : ℕ) : bal (tU ^ 2) k = (T (2 * k) - T (-(2 * k)) : ℤ[T;T⁻¹]) := by
  rw [bal, ← pow_mul, ← zpow_natCast, ← zpow_neg]
  congr 1
  · refine (tU_zpow _).trans ?_; push_cast; rfl
  · refine (tU_zpow _).trans ?_; push_cast; rfl

/-- **The coloured Jones polynomial of the closure of `σ³`, the trefoil**, at a unit `u` of a commutative ring, is Habiro's sum
`∑_{m<N} q^{-m(m+2)} (q^{1+N};q)_m (q^{1-N};q)_m`, `q = u^4`; and `[N]` times it is the sum of Rosso and Jones. -/
theorem colouredJones_trefoil {A : Type*} [CommRing A] (d : ℕ) (u : Aˣ) :
    colouredJones (d + 1) u ⟨1, torusBraid 1 3⟩ = habiroSum u (d + 1) ∧
      qIntU (u ^ 2) (d + 1) * colouredJones (d + 1) u ⟨1, torusBraid 1 3⟩ = rjNumer u (d + 1) := by
  have h0 : univT = tU := Units.ext rfl
  have key : jonesPoly (d + 1) ⟨1, torusBraid 1 3⟩ = habiroSum tU (d + 1) := by
    have h1 := jonesPoly_two (d := d) (t := 3) (by decide)
    have h2 : numer tU (d + 1) = T (-(2 * (3 : ℕ) * cas d)) * ∑ j ∈ range (d + 1), (-1) ^ (d - j) * (T (2 * (3 : ℕ) * (j * (j + 1))) *
        (T (2 * (2 * j + 1)) - T (-(2 * (2 * j + 1)))) : ℤ[T;T⁻¹]) := by
      rw [numer, Nat.add_sub_cancel, mul_sum, mul_sum]
      refine sum_congr rfl fun j _ => ?_
      have e : ((-1 : ℤ[T;T⁻¹]) ^ (d - j)) ^ 3 = (-1) ^ (d - j) := by
        rcases neg_one_pow_eq_or ℤ[T;T⁻¹] (d - j) with h | h <;> rw [h] <;> ring
      rw [mul_pow, e, bal_tU, show ∀ k : ℤ, ((tU ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T k from tU_zpow,
        show ∀ k : ℤ, ((tU ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T k from tU_zpow, T_pow]
      have e2 : (T (-3 * ((d * (d + 2) : ℕ) : ℤ)) : ℤ[T;T⁻¹]) * T ((3 : ℕ) * (((2 * j * (j + 1) : ℕ) : ℤ) - ((d * (d + 2) : ℕ) : ℤ))) =
          T (-(2 * (3 : ℕ) * cas d)) * T (2 * (3 : ℕ) * (j * (j + 1))) := by
        rw [← T_add, ← T_add, cas]; congr 1; push_cast; ring
      push_cast at e2 ⊢
      linear_combination ((-1) ^ (d - j) * (T (2 * (2 * j + 1)) - T (-(2 * (2 * j + 1))))) * e2
    have h3 := cleared_universal (N := d + 1) d.succ_pos
    rw [h0, h2, ← h1, rhs, bal_tU] at h3
    have h6 : (T (2 * ((d + 1 : ℕ) : ℤ)) : ℤ[T;T⁻¹]) - T (-(2 * ((d + 1 : ℕ) : ℤ))) ≠ 0 := fun h => by
      have := Finsupp.single_left_injective (one_ne_zero (α := ℤ)) (congrArg AddMonoidAlgebra.coeff (sub_eq_zero.1 h))
      omega
    exact mul_right_cancel₀ h6 (h3.trans (mul_comm _ _))
  have h4 : colouredJones (d + 1) u ⟨1, torusBraid 1 3⟩ = habiroSum u (d + 1) := by
    rw [colouredJones, key, habiroSum_map]
    congr 1; exact spec_tU u
  exact ⟨h4, by rw [h4, rjNumer_eq u d.succ_pos]⟩

end QOU.Mass.QuantumSl2.Alg
