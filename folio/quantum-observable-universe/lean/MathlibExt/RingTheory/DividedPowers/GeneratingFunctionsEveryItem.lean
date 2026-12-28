import MathlibExt.RingTheory.DividedPowers.ExpLog
import MathlibExt.FormalGaussian.Logarithm

/-!
# Divided-power generating functions: every item in one theorem

`generating_functions_every_item` states items (1)–(4) over a commutative ring with divided powers, and
the readings over a `ℚ`-algebra: a series `F` with `F' = G' F` and constant terms `1`, `0` is `exp G`
(`eq_exp_of_ode`), and the numbers `B'ₙ` solve the Todd recursion (`bernoulli'_recursion`).
-/

set_option autoImplicit false

open PowerSeries Nat DividedPowers MathlibExt.FormalGaussian

namespace MathlibExt.DividedPowerSeries

variable {A : Type*} [CommRing A]

/-- **A linear differential equation of the first order.** Over a `ℚ`-algebra, `F' = G' F` with
`F(0) = 1` and `G(0) = 0` gives `F = exp G`. -/
theorem eq_exp_of_ode [Algebra ℚ A] {F G : A⟦X⟧} (hF : constantCoeff F = 1) (hG : constantCoeff G = 0)
    (h : d⁄dX A F = d⁄dX A G * F) : F = (exp A).subst G := by
  obtain ⟨S, ⟨h0, hS⟩, -⟩ := existsUnique_log hF
  have hu : IsUnit F := isUnit_iff_constantCoeff.2 (by rw [hF]; exact isUnit_one)
  have hd := derivative_exp_subst h0
  rw [hS, h, mul_comm] at hd
  have hd' := hu.mul_left_cancel hd
  suffices G = S by rw [this, hS]
  ext n
  rcases n with _ | m
  · rw [coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply, h0, hG]
  · have := congrArg (coeff m) hd'
    rw [coeff_derivative, coeff_derivative] at this
    exact natCast_mul_cancel m (by push_cast; linear_combination this)

/-- The numbers `B'ₙ` solve the Todd recursion `Σ_{i+j=n, j≥1} (−1)^{j+1} C(n,i) B'ᵢ = [n = 1]`. -/
theorem bernoulli'_recursion [Algebra ℚ A] (n : ℕ) :
    binConv (fun i => algebraMap ℚ A (bernoulli' i)) (fun j => if j = 0 then 0 else (-1) ^ (j + 1)) n =
      if n = 1 then 1 else 0 := by
  have key : bernoulli'PowerSeries ℚ * (1 - evalNegHom (PowerSeries.exp ℚ)) = X := by
    have h1 := bernoulli'PowerSeries_mul_exp_sub_one ℚ
    have h2 := exp_mul_exp_neg_eq_one (A := ℚ)
    linear_combination (evalNegHom (PowerSeries.exp ℚ)) * h1 + (X - bernoulli'PowerSeries ℚ) * h2
  have hc : (n ! : ℚ) * coeff n (bernoulli'PowerSeries ℚ * (1 - evalNegHom (PowerSeries.exp ℚ))) =
      (n ! : ℚ) * coeff n (X : ℚ⟦X⟧) := by rw [key]
  have hq : binConv (fun i => bernoulli' i) (fun j => if j = 0 then (0 : ℚ) else (-1) ^ (j + 1)) n =
      if n = 1 then 1 else 0 := by
    have e1 : (n ! : ℚ) * coeff n (X : ℚ⟦X⟧) = if n = 1 then 1 else 0 := by
      rw [coeff_X]; split_ifs with h
      · subst h; simp
      · rw [mul_zero]
    rw [← e1, ← hc]
    simp only [binConv, coeff_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun p hp => ?_
    obtain rfl := Finset.mem_antidiagonal.1 hp
    have hf : ((p.1 + p.2)! : ℚ) = ((p.1 + p.2).choose p.1 : ℚ) * p.1 ! * p.2 ! := by
      rw [Nat.choose_symm_add]
      exact_mod_cast (Nat.add_choose_mul_factorial_mul_factorial p.1 p.2).symm
    have h1 : (p.1 ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
    have h2 : (p.2 ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
    have e2 : (p.1 ! : ℚ) * coeff p.1 (bernoulli'PowerSeries ℚ) = bernoulli' p.1 := by
      simp only [bernoulli'PowerSeries, coeff_mk, Algebra.algebraMap_self, RingHom.id_apply]
      exact mul_div_cancel₀ _ h1
    have e3 : (p.2 ! : ℚ) * coeff p.2 (1 - evalNegHom (PowerSeries.exp ℚ)) =
        if p.2 = 0 then (0 : ℚ) else (-1) ^ (p.2 + 1) := by
      rw [map_sub, coeff_one, evalNegHom, coeff_rescale, coeff_exp]
      simp only [Algebra.algebraMap_self, RingHom.id_apply]
      split_ifs with h
      · rw [h]; simp
      · rw [zero_sub, one_div, mul_neg, mul_left_comm, mul_inv_cancel₀ h2, mul_one, pow_succ]; ring
    rw [hf, ← e2, ← e3]; ring
  have := congrArg (algebraMap ℚ A) hq
  simp only [binConv, map_sum, map_mul, map_natCast] at this ⊢
  rw [apply_ite (algebraMap ℚ A), map_one, map_zero] at this
  rw [← this]
  refine Finset.sum_congr rfl fun p _ => ?_
  split_ifs <;> simp

variable {I : Ideal A} (hI : DividedPowers I)

theorem constantCoeff_dpSeries {a : A} (ha : a ∈ I) (b : ℕ → A) :
    constantCoeff (dpSeries hI b a) = b 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, dpSeries, coeff_mk, hI.dpow_zero ha, mul_one]

/-- **Every item of the theorem on divided-power generating functions.** For `a ∈ I` write
`F_b = Σ bₙ γₙ(a) Xⁿ`. Over a commutative ring: (1) `F_b F_c = F_{b ⋆ c}` and `F_b' = a F_{b(·+1)}`; (2) the
moment–cumulant recursion gives `F_μ' = F_κ' F_μ`; (3) the involution numbers give `F' = (a + a² X) F`;
(4) the Todd recursion gives `F_b (1 − exp(−aX)) = aX`. Over a `ℚ`-algebra: `n! · [Xⁿ] F_b = bₙ aⁿ` and
`exp_γ(aX) = e^{aX}`; (2) with `μ₀ = 1`, `κ₀ = 0` is `F_μ = exp F_κ`; (3) is `F = exp(aX + (aX)²/2)`; and (4)
the numbers `B'ₙ` solve the recursion, so `(Σ B'ₙ γₙ(a) Xⁿ)(1 − e^{−aX}) = aX`. -/
theorem generating_functions_every_item {a : A} (ha : a ∈ I) :
    ((∀ b c : ℕ → A, dpSeries hI b a * dpSeries hI c a = dpSeries hI (binConv b c) a) ∧
     (∀ b : ℕ → A, d⁄dX A (dpSeries hI b a) = C a * dpSeries hI (fun n => b (n + 1)) a)) ∧
    (∀ μ κ : ℕ → A, (∀ n, μ (n + 1) = binConv (fun i => κ (i + 1)) μ n) →
      d⁄dX A (dpSeries hI μ a) = d⁄dX A (dpSeries hI κ a) * dpSeries hI μ a) ∧
    (d⁄dX A (dpSeries hI (fun n => (involution n : A)) a) =
      (C a + C (a ^ 2) * X) * dpSeries hI (fun n => (involution n : A)) a) ∧
    (∀ b : ℕ → A, (∀ n, binConv b (fun j => if j = 0 then 0 else (-1) ^ (j + 1)) n =
        if n = 1 then 1 else 0) → dpSeries hI b a * (1 - hI.exp (-a)) = C a * X) ∧
    ∀ [Algebra ℚ A],
      ((∀ (b : ℕ → A) (n : ℕ), (n ! : A) * coeff n (dpSeries hI b a) = b n * a ^ n) ∧
        hI.exp a = rescale a (exp A) ∧ hI.exp (-a) = rescale (-a) (exp A)) ∧
      (∀ μ κ : ℕ → A, μ 0 = 1 → κ 0 = 0 → (∀ n, μ (n + 1) = binConv (fun i => κ (i + 1)) μ n) →
        dpSeries hI μ a = (exp A).subst (dpSeries hI κ a)) ∧
      dpSeries hI (fun n => (involution n : A)) a =
        (exp A).subst (C a * X + C (algebraMap ℚ A (1 / 2)) * (C a * X) ^ 2 : A⟦X⟧) ∧
      (∀ n, binConv (fun i => algebraMap ℚ A (bernoulli' i))
        (fun j => if j = 0 then 0 else (-1) ^ (j + 1)) n = if n = 1 then 1 else 0) ∧
      dpSeries hI (fun n => algebraMap ℚ A (bernoulli' n)) a * (1 - rescale (-a) (exp A)) = C a * X := by
  refine ⟨⟨fun b c => dpSeries_mul hI ha b c, fun b => derivative_dpSeries hI ha b⟩,
    fun μ κ h => moment_cumulant_ode hI ha μ κ h, involution_ode hI ha,
    fun b hb => todd_mul_oneSubExpNeg hI ha b hb, ?_⟩
  intro _
  have hn := exp_eq_rescale_exp hI (I.neg_mem ha)
  refine ⟨⟨fun b n => ?_, exp_eq_rescale_exp hI ha, hn⟩, fun μ κ h0 k0 h => ?_, ?_, bernoulli'_recursion, ?_⟩
  · rw [dpSeries, coeff_mk, mul_left_comm, hI.factorial_mul_dpow_eq_pow ha]
  · exact eq_exp_of_ode (by rw [constantCoeff_dpSeries hI ha, h0]) (by rw [constantCoeff_dpSeries hI ha, k0])
      (moment_cumulant_ode hI ha μ κ h)
  · refine eq_exp_of_ode (by rw [constantCoeff_dpSeries hI ha]; simp [involution]) (by simp) ?_
    rw [involution_ode hI ha]
    congr 1
    have h2 : (C (algebraMap ℚ A (1 / 2)) : A⟦X⟧) * 2 = 1 := by
      rw [← map_ofNat (C (R := A)) 2, ← map_ofNat (algebraMap ℚ A) 2, ← map_mul, ← map_mul]; norm_num
    simp only [map_add, Derivation.leibniz, Derivation.leibniz_pow, derivative_C, derivative_X, smul_eq_mul,
      nsmul_eq_mul, map_pow]
    push_cast
    linear_combination (-(C a) ^ 2 * X) * h2
  · rw [← hn]; exact todd_bernoulli'_mul_oneSubExpNeg hI ha

end MathlibExt.DividedPowerSeries
