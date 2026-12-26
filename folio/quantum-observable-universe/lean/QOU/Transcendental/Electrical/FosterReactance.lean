import MathlibExt.Electrical.ReactanceNetwork
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# Foster's reactance theorem

The impedance between two vertices of a connected finite network of inductances and capacitances is
`i X(ω)`, where `X` is a real rational function. It increases strictly wherever it is finite, its
poles and zeros are simple, and they alternate along `ω ≥ 0`, beginning with a pole or a zero at
`ω = 0`.

The rational function, its canonical form `A ω - B/ω + ∑ ρ_p ω/(p² - ω²)`, and the exact difference
quotient are in `MathlibExt/Electrical/Reactance.lean` over any ordered field; the reduction of the
network to it is in `MathlibExt/Electrical/ReactanceNetwork.lean`. This file adds what needs the real
line: the derivative, the limits at the poles, and the zero between two poles.

Archimedean step: T3 `foster_reactance`

## References

* R. M. Foster, *A reactance theorem*, Bell System Tech. J. 3 (1924) 259–267. [foster1924]
-/

set_option autoImplicit false

namespace QOU.Transcendental.Electrical

open MathlibExt.Electrical Finset Filter Topology

/-- **Foster's reactance theorem.** Let a finite network of capacitances `Cap.c` and reciprocal
inductances `Ind.c` be connected, and let `a ≠ b`. There is a reactance function `D`, that is
`D.X ω = A ω - B/ω + ∑_{p ∈ P} ρ_p ω/(p² - ω²)` with `A, B ≥ 0` and `ρ_p > 0`, such that:

1. for `ω ≠ 0`, a unit current from `a` to `b` can be driven exactly when `ω` is not a pole, and the
   voltage is then `i · D.X ω`, so the impedance is purely reactive;
2. `D.X` has a positive derivative at every `ω` that is not a pole, so its zeros are simple;
3. at every pole `p`, `(ω - p) D.X ω` has a negative limit, so the poles are simple;
4. between two consecutive poles in `ω ≥ 0` there is exactly one zero;
5. between two zeros there is a pole;
6. `0` is a pole or a zero.

Cited result: foster1924#theorem:1 -/
theorem foster_reactance {V : Type*} [Fintype V] [DecidableEq V] (Cap Ind : Network V ℝ)
    (hN : (Cap.superpose Ind).Connected) {a b : V} (hab : a ≠ b) :
    ∃ D : Reactance ℝ,
      (∀ ω : ℝ, ω ≠ 0 →
        ((∃ φ : V → ℂ, ∀ x, admittance Cap Ind ω φ x = ((unitSrc a b x : ℝ) : ℂ)) ↔
          ¬ D.IsPole ω) ∧
        ∀ φ : V → ℂ, (∀ x, admittance Cap Ind ω φ x = ((unitSrc a b x : ℝ) : ℂ)) →
          φ a - φ b = Complex.I * (D.X ω : ℂ)) ∧
      (∀ ω, ¬ D.IsPole ω → ∃ d, 0 < d ∧ HasDerivAt D.X d ω) ∧
      (∀ p, D.IsPole p → ∃ r, r < 0 ∧ Tendsto (fun ω => (ω - p) * D.X ω) (𝓝[≠] p) (𝓝 r)) ∧
      (∀ u v, 0 ≤ u → u < v → D.IsPole u → D.IsPole v → (∀ x, u < x → x < v → ¬ D.IsPole x) →
        ∃! z, u < z ∧ z < v ∧ D.X z = 0) ∧
      (∀ u v, u < v → ¬ D.IsPole u → ¬ D.IsPole v → D.X u = 0 → D.X v = 0 →
        ∃ p, u < p ∧ p < v ∧ D.IsPole p) ∧
      (D.IsPole 0 ∨ D.X 0 = 0) := by
  obtain ⟨D, hD⟩ := exists_reactance_network Cap Ind hN hab
  refine ⟨D, hD, fun ω hω => ⟨D.S ω ω, Reactance.slope_pos hω, ?_⟩, ?_, ?_, ?_,
    .inr Reactance.X_zero⟩
  · -- the derivative of the canonical form
    have h1 : HasDerivAt (fun x => D.B / x) (-(D.B / (ω * ω))) ω := by
      by_cases hB : D.B = 0
      · simpa [hB] using hasDerivAt_const ω (0 : ℝ)
      · have h0 : ω ≠ 0 := fun h0 => hω (.inr ⟨h0, hB⟩)
        have h := (hasDerivAt_inv h0).const_mul D.B
        simp only [div_eq_mul_inv]
        convert h using 1
        rw [sq]; ring
    have h2 : ∀ p ∈ D.P, HasDerivAt (fun x => D.ρ p * x / (p ^ 2 - x ^ 2))
        (D.ρ p * (p ^ 2 + ω * ω) / ((p ^ 2 - ω ^ 2) * (p ^ 2 - ω ^ 2))) ω := by
      intro p hp
      have h := ((hasDerivAt_id ω).const_mul (D.ρ p)).div
        (HasDerivAt.const_sub (p ^ 2) (hasDerivAt_pow 2 ω)) (Reactance.sq_sub_ne hω hp)
      convert h using 1
      · funext x; simp only [Pi.div_apply, id]
      rw [sq (p ^ 2 - ω ^ 2)]
      congr 1
      simp only [id]
      push_cast
      ring
    have h3 := (((hasDerivAt_id ω).const_mul D.A).sub h1).add (HasDerivAt.fun_sum h2)
    convert h3 using 1
    · funext x; exact rfl
    simp only [Reactance.S]; ring
  · -- simple poles
    have hpos : ∀ p ∈ D.P, Tendsto (fun ω => (ω - p) * D.X ω) (𝓝[≠] p) (𝓝 (-(D.ρ p / 2))) := by
      intro p hp
      have hp0 := D.P_pos p hp
      set G : ℝ → ℝ := fun ω => (ω - p) * (D.A * ω - D.B / ω
        + ∑ q ∈ D.P.erase p, D.ρ q * ω / (q ^ 2 - ω ^ 2)) - D.ρ p * ω / (p + ω) with hG
      have hcont : ContinuousAt G p := by
        have hq : ∀ q ∈ D.P.erase p, ContinuousAt (fun ω => D.ρ q * ω / (q ^ 2 - ω ^ 2)) p := by
          intro q hq
          obtain ⟨hqp, hq⟩ := mem_erase.1 hq
          refine ContinuousAt.div (by fun_prop) (by fun_prop) fun h => hqp ?_
          exact (sq_eq_sq₀ (D.P_pos q hq).le hp0.le).1 (sub_eq_zero.1 h)
        refine ContinuousAt.sub (ContinuousAt.mul (by fun_prop) (ContinuousAt.add
          (ContinuousAt.sub (by fun_prop) (ContinuousAt.div (by fun_prop) (by fun_prop) hp0.ne'))
          (tendsto_finset_sum _ hq))) (ContinuousAt.div (by fun_prop) (by fun_prop) (by linarith))
      have hval : G p = -(D.ρ p / 2) := by
        simp only [hG, sub_self, zero_mul, zero_sub]
        rw [← two_mul, mul_div_mul_right _ _ hp0.ne']
      rw [← hval]
      refine (hcont.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_
      have hnear : ∀ᶠ ω in 𝓝[≠] p, 0 < ω :=
        nhdsWithin_le_nhds (lt_mem_nhds hp0)
      filter_upwards [hnear, self_mem_nhdsWithin] with ω h0 hne
      have hne' : ω - p ≠ 0 := sub_ne_zero.2 hne
      have h2 : p + ω ≠ 0 := by linarith
      have h3 : (ω - p) * (D.ρ p * ω / (p ^ 2 - ω ^ 2)) = - (D.ρ p * ω / (p + ω)) := by
        rw [show p ^ 2 - ω ^ 2 = -(p + ω) * (ω - p) by ring, mul_div_assoc',
          mul_comm (ω - p), mul_div_mul_right _ _ hne', div_neg]
      simp only [hG, Reactance.X]
      rw [← add_sum_erase D.P _ hp]
      linear_combination -h3
    intro p hp
    rcases hp with hp | ⟨rfl, hB⟩
    · refine ⟨-(D.ρ |p| / 2), neg_neg_of_pos (half_pos (D.ρ_pos _ hp)), ?_⟩
      have h := hpos _ hp
      rcases abs_choice p with hq | hq
      · rwa [hq] at h ⊢
      · rw [hq] at h ⊢
        have hneg : Tendsto (fun ω : ℝ => -ω) (𝓝[≠] p) (𝓝[≠] (-p)) := by
          refine tendsto_nhdsWithin_iff.2 ⟨(continuous_neg.tendsto p).mono_left
            nhdsWithin_le_nhds, ?_⟩
          filter_upwards [self_mem_nhdsWithin] with ω hω h
          exact hω (neg_injective h)
        refine (h.comp hneg).congr fun ω => ?_
        simp only [Function.comp, D.X_neg]; ring
    · refine ⟨-D.B, neg_neg_of_pos (lt_of_le_of_ne D.B_nonneg (Ne.symm hB)), ?_⟩
      set G : ℝ → ℝ := fun ω => D.A * ω ^ 2 - D.B + ω * ∑ q ∈ D.P, D.ρ q * ω / (q ^ 2 - ω ^ 2)
        with hG
      have hcont : ContinuousAt G 0 := by
        have hq : ∀ q ∈ D.P, ContinuousAt (fun ω => D.ρ q * ω / (q ^ 2 - ω ^ 2)) 0 := by
          intro q hq
          refine ContinuousAt.div (by fun_prop) (by fun_prop) ?_
          simpa using (D.P_pos q hq).ne'
        exact ContinuousAt.add (by fun_prop) (ContinuousAt.mul (by fun_prop)
          (tendsto_finset_sum _ hq))
      have hval : G 0 = -D.B := by simp [hG]
      rw [← hval]
      refine (hcont.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with ω hω
      have h0 : D.B / ω * ω = D.B := div_mul_cancel₀ _ hω
      simp only [hG, Reactance.X]
      linear_combination h0
  · -- exactly one zero between consecutive poles
    intro u v hu huv hpu hpv hgap
    have hc : ContinuousOn D.num (Set.Icc u v) := by
      unfold Reactance.num; fun_prop
    have hs := Reactance.num_mul_num_neg hu huv hpu hpv hgap
    obtain ⟨z, hz, hz0⟩ : ∃ z ∈ Set.Icc u v, D.num z = 0 := by
      rcases mul_neg_iff.1 hs with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact intermediate_value_Icc' huv.le hc ⟨h2.le, h1.le⟩
      · exact intermediate_value_Icc huv.le hc ⟨h1.le, h2.le⟩
    have hzu : u < z := lt_of_le_of_ne hz.1 fun h => by rw [h, hz0, zero_mul] at hs; exact hs.ne rfl
    have hzv : z < v := lt_of_le_of_ne hz.2 fun h => by rw [← h, hz0, mul_zero] at hs; exact hs.ne rfl
    have hreg := hgap z hzu hzv
    have hz1 : z ≠ 0 := (hu.trans_lt hzu).ne'
    have hX : D.X z = 0 := by
      rw [Reactance.num_eq hz1 hreg] at hz0
      exact (mul_eq_zero.1 hz0).resolve_right (mul_ne_zero hz1
        (prod_ne_zero_iff.2 fun p hp => Reactance.sq_sub_ne hreg hp))
    refine ⟨z, ⟨hzu, hzv, hX⟩, ?_⟩
    rintro y ⟨hy1, hy2, hy3⟩
    rcases lt_trichotomy y z with h | h | h
    · have := Reactance.X_lt h fun x h1 h2 => hgap x (hy1.trans_le h1) (h2.trans_lt hzv)
      rw [hy3, hX] at this; exact absurd this (lt_irrefl _)
    · exact h
    · have := Reactance.X_lt h fun x h1 h2 => hgap x (hzu.trans_le h1) (h2.trans_lt hy2)
      rw [hy3, hX] at this; exact absurd this (lt_irrefl _)
  · -- a pole between two zeros
    intro u v huv hu hv h1 h2
    by_contra h
    push_neg at h
    have := Reactance.X_lt huv fun x hx1 hx2 => by
      rcases hx1.eq_or_lt with rfl | hx1
      · exact hu
      · rcases hx2.eq_or_lt with rfl | hx2
        · exact hv
        · exact h x hx1 hx2
    rw [h1, h2] at this
    exact lt_irrefl _ this

end QOU.Transcendental.Electrical
