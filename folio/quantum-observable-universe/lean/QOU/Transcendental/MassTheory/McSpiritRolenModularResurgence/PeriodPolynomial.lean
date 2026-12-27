import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.PeriodPolynomial.IntegralCuspFormHasDerivAtBig

/-!
# McSpirit–Rolen, Theorem 1.5: the period polynomial of an Eichler integral of integral weight

A step of `Theorem15`.

Archimedean step: T2 IntegralCuspForm.exists_periodPolynomial
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- **The obstruction of the Eichler integral is a polynomial** of degree at most `k - 2`. -/
theorem IntegralCuspForm.exists_periodPolynomial {n : ℕ} (hk : k = n + 2) {γ : SL2Z}
    (hγ : γ ∈ Gamma0 N) : ∃ P : Polynomial ℂ, P.natDegree ≤ n ∧ ∀ z ∈ upperHalf,
      F.eichler z - ((γ.c : ℂ) * z + γ.d) ^ n * F.eichler (moebius γ z) = P.eval z := by
  subst hk
  set z₀ : ℂ := I
  have hI : I ∈ upperHalf := by show 0 < I.im; simp
  set ζ := moebius γ z₀
  let P : Polynomial ℂ := ∑ j ∈ Finset.range (n + 1), Polynomial.C (n.descFactorial j : ℂ) *
    (Polynomial.C (F.prim (j + 1) z₀) * (Polynomial.X - Polynomial.C z₀) ^ (n - j) -
      Polynomial.C (F.prim (j + 1) ζ) *
        ((Polynomial.C (γ.c : ℂ) * Polynomial.X + Polynomial.C (γ.d : ℂ)) ^ j *
        (Polynomial.C ((γ.a : ℂ) - ζ * γ.c) * Polynomial.X +
          Polynomial.C ((γ.b : ℂ) - ζ * γ.d)) ^ (n - j)))
  have hP : ∀ X : ℂ, (γ.c : ℂ) * X + γ.d ≠ 0 → P.eval X =
      F.big n X z₀ - ((γ.c : ℂ) * X + γ.d) ^ n * F.big n (moebius γ X) ζ := fun X hX => by
    simp only [P, big, Polynomial.eval_finset_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj : j ≤ n := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
    have e : ((γ.a : ℂ) - ζ * γ.c) * X + (γ.b - ζ * γ.d) =
        (γ.c * X + γ.d) * (moebius γ X - ζ) := by
      rw [moebius]; field_simp; ring
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_add,
      Polynomial.eval_C, Polynomial.eval_X]
    rw [e, mul_pow, ← mul_assoc (((γ.c : ℂ) * X + γ.d) ^ j), ← pow_add, Nat.add_sub_cancel' hj]
    ring
  have hdeg : P.natDegree ≤ n := by
    refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun j hj => ?_
    have hj : j ≤ n := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
    refine (Polynomial.natDegree_C_mul_le _ _).trans ?_
    refine (Polynomial.natDegree_sub_le _ _).trans (max_le ?_ ?_) <;>
      refine (Polynomial.natDegree_C_mul_le _ _).trans ?_
    · refine Polynomial.natDegree_pow_le.trans ?_
      rw [Polynomial.natDegree_X_sub_C]; omega
    · refine Polynomial.natDegree_mul_le.trans ?_
      have l1 := Polynomial.natDegree_pow_le (p := Polynomial.C (γ.c : ℂ) * Polynomial.X +
        Polynomial.C (γ.d : ℂ)) (n := j)
      have l2 := Polynomial.natDegree_pow_le (p := Polynomial.C ((γ.a : ℂ) - ζ * γ.c) *
        Polynomial.X + Polynomial.C ((γ.b : ℂ) - ζ * γ.d)) (n := n - j)
      have l3 := Polynomial.natDegree_linear_le (a := (γ.c : ℂ)) (b := (γ.d : ℂ))
      have l4 := Polynomial.natDegree_linear_le (a := (γ.a : ℂ) - ζ * γ.c)
        (b := (γ.b : ℂ) - ζ * γ.d)
      have l5 := Nat.mul_le_mul_left j l3
      have l6 := Nat.mul_le_mul_left (n - j) l4
      omega
  -- the difference does not depend on the base point
  have hconst : ∀ X ∈ upperHalf, ∀ z ∈ upperHalf,
      F.big n X z - ((γ.c : ℂ) * X + γ.d) ^ n * F.big n (moebius γ X) (moebius γ z) =
        P.eval X := fun X hX z hz => by
    rw [hP X (hasDerivAt_moebius hX).1]
    have hop : IsOpen upperHalf := isOpen_lt continuous_const continuous_im
    have hconv : IsPreconnected upperHalf := (convex_halfSpace_im_gt 0).isPreconnected
    have hdv : ∀ z ∈ upperHalf, HasDerivAt (fun z => F.big n X z -
        ((γ.c : ℂ) * X + γ.d) ^ n * F.big n (moebius γ X) (moebius γ z)) 0 z := fun z hz => by
      have hm := (hasDerivAt_moebius (γ := γ) hz).2.1
      have h1 := (F.hasDerivAt_big n (moebius γ X) hm).comp z (hasDerivAt_moebius hz).2.2
      refine ((F.hasDerivAt_big n X hz).sub (h1.const_mul _)).congr_deriv ?_
      have hx := (hasDerivAt_moebius (γ := γ) hX).1
      have hz' := (hasDerivAt_moebius (γ := γ) hz).1
      have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by
        exact_mod_cast MathlibExt.SLTwoEntries.det_eq γ
      have e : moebius γ X - moebius γ z =
          (X - z) * (((γ.c : ℂ) * X + γ.d)⁻¹ * ((γ.c : ℂ) * z + γ.d)⁻¹) := by
        rw [moebius, moebius, div_sub_div _ _ hx hz', ← mul_inv, ← div_eq_mul_inv]
        congr 1; linear_combination (X - z) * h
      rw [F.modular γ hγ z hz, e, mul_pow, mul_pow, inv_pow, inv_pow, pow_add]
      have hA := pow_ne_zero n hx
      have hB := pow_ne_zero n hz'
      generalize ((γ.c : ℂ) * X + γ.d) ^ n = A at hA ⊢
      generalize ((γ.c : ℂ) * z + γ.d) ^ n = B at hB ⊢
      generalize (γ.c : ℂ) * z + γ.d = D at hz' ⊢
      field_simp; ring
    exact hop.is_const_of_deriv_eq_zero hconv
      (fun z hz => (hdv z hz).differentiableAt.differentiableWithinAt)
      (fun z hz => (hdv z hz).deriv) hz hI
  have hbig : ∀ z, F.big n z z = n.factorial * F.prim (n + 1) z := fun z => by
    rw [big, Finset.sum_eq_single n]
    · simp [Nat.descFactorial_self]
    · intro j hj hjn
      have : n - j ≠ 0 := by have := Finset.mem_range.1 hj; omega
      rw [sub_self, zero_pow this, mul_zero, zero_mul]
    · simp
  have he : ∀ z, F.eichler z = (2 * π * I) ^ (n + 1) * F.prim (n + 1) z := fun z => by
    rw [IntegralCuspForm.eichler, prim, mul_inv_cancel_left₀ (pow_ne_zero _ two_pi_I_ne_zero)]
    congr 1; push_cast; ring
  have hf : (n.factorial : ℂ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
  refine ⟨Polynomial.C ((2 * π * I) ^ (n + 1) / n.factorial) * P,
    (Polynomial.natDegree_C_mul_le _ _).trans hdeg, fun z hz => ?_⟩
  rw [Polynomial.eval_mul, Polynomial.eval_C, ← hconst z hz z hz, hbig, hbig, he, he]
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
