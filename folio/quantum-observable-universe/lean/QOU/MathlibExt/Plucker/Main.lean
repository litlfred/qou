import QOU.MathlibExt.Plucker.Weight
import QOU.MathlibExt.Plucker.DivDx

/-!
# The Plücker formula: the Weierstrass weights add up to `(g - 1) g (g + 1)`

Let `k` be algebraically closed of characteristic `0` and `F / k(x)` a function field of genus
`g`. Then the Weierstrass weights `weight(p) = Σ_{gaps n} n - g(g+1)/2` of the places of `F` are
the coefficients of a divisor of degree `(g - 1) g (g + 1)` (`weierstrassWeight_sum`). In
particular only finitely many places have nonzero weight, and there are at most `g³ - g` of them.

The divisor is `-(W_D(b)) + g W + (g choose 2) δ`, for `b` a basis of `L(W)`, `W_D` its Wronskian
for `D = d/dx` and `δ` the divisor of `dx`; it has degree
`0 + g (2g - 2) + (g choose 2)(2g - 2) = (g - 1) g (g + 1)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain

namespace RiemannRoch

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem deg_nsmul' (D : Divisor (chart₁ k F) (chart₂ k F)) (n : ℕ) :
    deg k (n • D) = n * deg k D := by
  induction n with
  | zero => rw [zero_nsmul]; simp [deg]
  | succ n ih => rw [succ_nsmul, deg_add, ih]; push_cast; ring

theorem dcoeff_nsmul (D : Divisor (chart₁ k F) (chart₂ k F)) (n : ℕ)
    (q : Place (chart₁ k F) (chart₂ k F)) : dcoeff (n • D) q = n * dcoeff D q := by
  rcases q with v | v
  · change (n • D.1) v = _; rw [Finsupp.smul_apply, nsmul_eq_mul]; rfl
  · change (n • D.2) v = _; rw [Finsupp.smul_apply, nsmul_eq_mul]; rfl

theorem Plucker.dcoeff_pdiv (f : F) (q : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (pdiv (chart₁ k F) (chart₂ k F) f) q = -pord q f := by
  rcases q with v | v <;> rfl

variable [IsAlgClosed k] [CharZero k]

/-- **The Plücker formula.** The Weierstrass weights of the places of `F` are the coefficients of
a divisor of degree `(g - 1) g (g + 1)`. -/
theorem weierstrassWeight_sum :
    ∃ Δ : Divisor (chart₁ k F) (chart₂ k F),
      (∀ p, dcoeff Δ p = weierstrassWeight k F p) ∧
        deg k Δ = ((genus k F : ℤ) - 1) * genus k F * (genus k F + 1) := by
  have hk := closed_of_isAlgClosed' (k := k) (F := F)
  obtain ⟨W, hRR, hW, hWg⟩ := riemannRoch k F hk
  obtain ⟨D, hD⟩ := exists_dx k F
  obtain ⟨δ, hδdeg, hδ⟩ := exists_divDx hD
  haveI : FiniteDimensional k (L k F W) := (riemann k F W).1
  set B := Module.finBasisOfFinrankEq k (L k F W) hWg
  set Wr := wronskian D (fun j => (B j : F))
  set c := (genus k F).choose 2
  obtain ⟨P₀⟩ := nonempty_place₁ k F
  obtain ⟨π₀, -, hπ₀⟩ := (isNormVal_pord (Sum.inl P₀ : Place (chart₁ k F) (chart₂ k F))).surj
  have hWr : Wr ≠ 0 :=
    (weight_eq hk hRR (Plucker.placeDeg_eq_one _) hD hW hWg B hπ₀).1
  refine ⟨-pdiv (chart₁ k F) (chart₂ k F) Wr + genus k F • W + c • δ, fun p => ?_, ?_⟩
  · obtain ⟨π, -, hπ⟩ := (isNormVal_pord p).surj
    rw [(weight_eq hk hRR (Plucker.placeDeg_eq_one p) hD hW hWg B hπ).2, hδ p π hπ, dcoeff_add',
      dcoeff_add', dcoeff_neg', Plucker.dcoeff_pdiv, dcoeff_nsmul, dcoeff_nsmul]
    ring
  · rw [deg_add, deg_add, deg_neg, deg_pdiv' _ (riemann k F) hWr, deg_nsmul', deg_nsmul', hW,
      hδdeg]
    have h2 : (c : ℤ) * 2 = genus k F * ((genus k F : ℤ) - 1) := by
      have := Nat.div_mul_cancel (Nat.even_mul_pred_self (genus k F)).two_dvd
      rw [← Nat.choose_two_right] at this
      rcases Nat.eq_zero_or_pos (genus k F) with h0 | hpos
      · simp [c, h0]
      · have h' : ((c * 2 : ℕ) : ℤ) = ((genus k F * (genus k F - 1) : ℕ) : ℤ) := by
          rw [this]
        push_cast [Nat.cast_sub hpos] at h'
        exact h'
    linear_combination ((genus k F : ℤ) - 1) * h2

end RiemannRoch
