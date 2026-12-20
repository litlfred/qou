import Mathlib.RingTheory.AlgebraicIndependent.Basic
import Mathlib.Tactic

/-!
# The `f`-alphabet bookkeeping lemma: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). The declaration keeps its old
name and namespace.
-/

namespace QOU.Archimedean.Fig8WeightTwoPrimitive

/-- **The `f`-alphabet bookkeeping.** If `x, y` are algebraically independent over `ℚ`,
then `c·y + r·x` is transcendental over `ℚ` for every rational `c ≠ 0`.

Proof: a nonzero `p` with `p(c·y + r·x) = 0` gives `P = p(c·X₁ + r·X₀)` killed by the
injective evaluation at `(x, y)`; but `X₀ ↦ 0`, `X₁ ↦ X/c` sends `P` back to `p ≠ 0`. -/
theorem transcendental_linear_shift {K : Type*} [CommRing K] [Algebra ℚ K] {x y : K}
    (h : AlgebraicIndependent ℚ ![x, y]) {c r : ℚ} (hc : c ≠ 0) :
    Transcendental ℚ (algebraMap ℚ K c * y + algebraMap ℚ K r * x) := by
  rintro ⟨p, hp0, hp⟩
  set L : MvPolynomial (Fin 2) ℚ :=
    MvPolynomial.C c * MvPolynomial.X 1 + MvPolynomial.C r * MvPolynomial.X 0 with hL
  have hev : MvPolynomial.aeval ![x, y] L
      = algebraMap ℚ K c * y + algebraMap ℚ K r * x := by
    simp [hL]
  have hP : MvPolynomial.aeval ![x, y] (Polynomial.aeval L p) = 0 := by
    rw [← Polynomial.aeval_algHom_apply, hev, hp]
  have hP0 : Polynomial.aeval L p = 0 := by
    apply h
    rw [hP, map_zero]
  set φ : MvPolynomial (Fin 2) ℚ →ₐ[ℚ] Polynomial ℚ :=
    MvPolynomial.aeval (fun i : Fin 2 => if i = 0 then 0 else Polynomial.C c⁻¹ * Polynomial.X)
    with hφ
  have hφL : φ L = Polynomial.X := by
    simp only [hφ, hL, map_add, map_mul, MvPolynomial.aeval_C, MvPolynomial.aeval_X,
      Fin.isValue, one_ne_zero, ↓reduceIte, mul_zero, add_zero,
      Polynomial.algebraMap_eq]
    rw [← mul_assoc, ← Polynomial.C_mul, mul_inv_cancel₀ hc, Polynomial.C_1, one_mul]
  have : φ (Polynomial.aeval L p) = p := by
    rw [← Polynomial.aeval_algHom_apply, hφL, Polynomial.aeval_X_left_apply]
  rw [hP0, map_zero] at this
  exact hp0 this.symm

end QOU.Archimedean.Fig8WeightTwoPrimitive
