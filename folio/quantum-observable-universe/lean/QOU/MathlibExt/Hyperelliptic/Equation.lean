import QOU.MathlibExt.Hyperelliptic.Mobius

/-!
# Hyperelliptic function fields: the equation `y² = f(x)`

Let `F / k(x)` have degree 2, with `2 ≠ 0` in `k`.

* `exists_sq_mul_squarefree`: every nonzero polynomial is `a² f` with `f` squarefree.
* `exists_hyperelliptic_eq`: `F = k(x)(y)` with `y² = f(x)`, `f ∈ k[x]` squarefree.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial

namespace RiemannRoch

theorem exists_sq_mul_squarefree {k : Type*} [Field k] :
    ∀ (n : ℕ) (s : k[X]), s.natDegree = n → s ≠ 0 →
      ∃ a f : k[X], a ≠ 0 ∧ s = a ^ 2 * f ∧ Squarefree f := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro s hn hs
    by_cases hsq : Squarefree s
    · exact ⟨1, s, one_ne_zero, by ring, hsq⟩
    · simp only [Squarefree, not_forall] at hsq
      obtain ⟨x, ⟨t, ht⟩, hx⟩ := hsq
      have hx0 : x ≠ 0 := by rintro rfl; simp at ht; exact hs ht
      have ht0 : t ≠ 0 := by rintro rfl; simp at ht; exact hs ht
      have hdx : 0 < x.natDegree := by
        by_contra h0
        exact hx (isUnit_iff_degree_eq_zero.2 (by
          rw [degree_eq_natDegree hx0]; push_neg at h0; simp [Nat.le_zero.1 h0]))
      have hdt : t.natDegree < n := by
        rw [← hn, ht, natDegree_mul (mul_ne_zero hx0 hx0) ht0, natDegree_mul hx0 hx0]; omega
      obtain ⟨a, f, ha, hf, hsf⟩ := ih _ hdt t rfl ht0
      exact ⟨x * a, f, mul_ne_zero hx0 ha, by rw [ht, hf]; ring, hsf⟩

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]

theorem adjoin_eq_top_of_finrank_two (hd : Module.finrank (RatFunc k) F = 2) {y : F}
    (hy : y ∉ Set.range (algebraMap (RatFunc k) F)) :
    IntermediateField.adjoin (RatFunc k) {y} = ⊤ := by
  have h1 := IntermediateField.finrank_dvd_of_le_right (K := RatFunc k)
    (le_top : IntermediateField.adjoin (RatFunc k) {y} ≤ ⊤)
  rw [IntermediateField.finrank_top', hd] at h1
  have hne : Module.finrank (RatFunc k) (IntermediateField.adjoin (RatFunc k) {y}) ≠ 1 := by
    rw [Ne, IntermediateField.finrank_eq_one_iff, IntermediateField.adjoin_simple_eq_bot_iff,
      IntermediateField.mem_bot]
    exact hy
  have h2 : Module.finrank (RatFunc k) (IntermediateField.adjoin (RatFunc k) {y}) = 2 := by
    rcases (Nat.dvd_prime Nat.prime_two).1 h1 with h | h
    · exact absurd h hne
    · exact h
  exact IntermediateField.eq_of_le_of_finrank_eq le_top
    (by rw [h2, IntermediateField.finrank_top', hd])

theorem exists_powerBasis_of_finrank_two (hd : Module.finrank (RatFunc k) F = 2) {y : F}
    (hy : y ∉ Set.range (algebraMap (RatFunc k) F)) :
    ∃ pb : PowerBasis (RatFunc k) F, pb.gen = y ∧ pb.dim = 2 := by
  have htop := adjoin_eq_top_of_finrank_two hd hy
  have hint : IsIntegral (RatFunc k) y := Algebra.IsIntegral.isIntegral y
  let e : IntermediateField.adjoin (RatFunc k) {y} ≃ₐ[RatFunc k] F :=
    (IntermediateField.equivOfEq htop).trans IntermediateField.topEquiv
  refine ⟨(IntermediateField.adjoin.powerBasis hint).map e, rfl, ?_⟩
  change (minpoly (RatFunc k) y).natDegree = 2
  rw [← IntermediateField.adjoin.finrank hint, htop, IntermediateField.finrank_top', hd]

/-- **A double cover of the line is `y² = f(x)`**, `f` squarefree. -/
theorem exists_hyperelliptic_eq (h2 : (2 : k) ≠ 0) (hd : Module.finrank (RatFunc k) F = 2) :
    ∃ (y : F) (f : k[X]), f ≠ 0 ∧ Squarefree f ∧ y ^ 2 = algebraMap k[X] F f ∧
      y ∉ Set.range (algebraMap (RatFunc k) F) := by
  have h2R : (2 : RatFunc k) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k (RatFunc k))).2 h2; rwa [map_ofNat] at this
  obtain ⟨y₀, hy₀⟩ : ∃ y₀ : F, y₀ ∉ Set.range (algebraMap (RatFunc k) F) := by
    by_contra hc
    push_neg at hc
    have : Module.finrank (RatFunc k) F = 1 :=
      ((LinearEquiv.ofBijective (Algebra.linearMap (RatFunc k) F)
        ⟨(algebraMap (RatFunc k) F).injective, fun f => hc f⟩).finrank_eq).symm.trans
        (Module.finrank_self _)
    omega
  have hint : IsIntegral (RatFunc k) y₀ := Algebra.IsIntegral.isIntegral y₀
  have hdeg : (minpoly (RatFunc k) y₀).natDegree = 2 := by
    rw [← IntermediateField.adjoin.finrank hint, adjoin_eq_top_of_finrank_two hd hy₀,
      IntermediateField.finrank_top', hd]
  have hm := minpoly.monic hint
  have hroot := minpoly.aeval (RatFunc k) y₀
  set m := minpoly (RatFunc k) y₀
  have em : m = X ^ 2 + C (m.coeff 1) * X + C (m.coeff 0) := by
    conv_lhs => rw [as_sum_range' m 3 (by omega)]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one]
    rw [show m.coeff 2 = 1 by rw [← hdeg]; exact hm.leadingCoeff]
    simp only [← C_mul_X_pow_eq_monomial, C_1, one_mul, pow_one, pow_zero, mul_one]; ring
  rw [em] at hroot
  simp only [map_add, map_mul, map_pow, aeval_X, aeval_C] at hroot
  set b := m.coeff 1
  set c := m.coeff 0
  set y₁ := y₀ + algebraMap (RatFunc k) F (b / 2)
  have hy₁ : y₁ ^ 2 = algebraMap (RatFunc k) F (b ^ 2 / 4 - c) := by
    simp only [y₁, map_sub, map_div₀, map_pow, map_ofNat] at *
    have h4 : (4 : F) = 2 * 2 := by norm_num
    have h2F : (2 : F) ≠ 0 := by
      have := (_root_.map_ne_zero (algebraMap k F)).2 h2; rwa [map_ofNat] at this
    rw [h4]; simp only [div_eq_mul_inv, mul_inv]
    have e2 := mul_inv_cancel₀ h2F
    linear_combination hroot + algebraMap (RatFunc k) F b * y₀ * e2
  set r := b ^ 2 / 4 - c
  have hr : r ≠ 0 := by
    intro h0
    rw [h0, map_zero, pow_eq_zero_iff two_ne_zero] at hy₁
    simp only [y₁] at hy₁
    exact hy₀ ⟨-(b / 2), by rw [map_neg]; linear_combination -hy₁⟩
  set s := r.num * r.denom
  have hs : s ≠ 0 := mul_ne_zero (RatFunc.num_ne_zero hr) r.denom_ne_zero
  obtain ⟨a, f, ha, hsf, hfs⟩ := exists_sq_mul_squarefree _ s rfl hs
  have hden : algebraMap k[X] (RatFunc k) r.denom ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))]; exact r.denom_ne_zero
  have ha' : algebraMap k[X] (RatFunc k) a ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))]; exact ha
  set t : RatFunc k := algebraMap k[X] (RatFunc k) r.denom / algebraMap k[X] (RatFunc k) a
  have ht : t ≠ 0 := div_ne_zero hden ha'
  refine ⟨y₁ * algebraMap (RatFunc k) F t, f, fun h0 => hs (by rw [hsf, h0, mul_zero]), hfs,
    ?_, ?_⟩
  · rw [mul_pow, hy₁, ← map_pow, ← map_mul, IsScalarTower.algebraMap_apply k[X] (RatFunc k) F]
    congr 1
    have hr' : r = algebraMap k[X] (RatFunc k) r.num / algebraMap k[X] (RatFunc k) r.denom :=
      (RatFunc.num_div_denom r).symm
    have hsa : algebraMap k[X] (RatFunc k) r.num * algebraMap k[X] (RatFunc k) r.denom =
        algebraMap k[X] (RatFunc k) a ^ 2 * algebraMap k[X] (RatFunc k) f := by
      rw [← map_mul, ← map_pow, ← map_mul, ← hsf]
    rw [hr']
    simp only [t, div_eq_mul_inv, mul_pow, ← inv_pow]
    have eD := mul_inv_cancel₀ hden
    have eA := mul_inv_cancel₀ ha'
    linear_combination (algebraMap k[X] (RatFunc k) a)⁻¹ ^ 2 * hsa
      + algebraMap k[X] (RatFunc k) r.num * algebraMap k[X] (RatFunc k) r.denom
        * (algebraMap k[X] (RatFunc k) a)⁻¹ ^ 2 * eD
      + algebraMap k[X] (RatFunc k) f
        * (algebraMap k[X] (RatFunc k) a * (algebraMap k[X] (RatFunc k) a)⁻¹ + 1) * eA
  · rintro ⟨w, hw⟩
    apply hy₀
    refine ⟨w / t - b / 2, ?_⟩
    rw [map_sub, map_div₀, hw, mul_div_cancel_right₀ _ ((_root_.map_ne_zero _).2 ht)]
    simp only [y₁]; ring

end RiemannRoch
