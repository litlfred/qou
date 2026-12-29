import QOU.Transcendental.MathlibExt.CauchyHeine.Pieces
import QOU.Transcendental.MathlibExt.CauchyHeine.PolyEqZero
import QOU.Transcendental.MathlibExt.CauchyHeine.ThreeSectors
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorsEqBdry
import QOU.Transcendental.MathlibExt.CauchyHeine.MomentExpansion

/-!
# The Cauchy–Heine formula

One step of the chain in `CauchyHeine.lean`.

For three sectorial functions with exponentially small differences, and `0 < t ≤ r/2`,

`2πi L(−t) = ∑ᵢ ∫ wᵢ vᵢ/(1 + t vᵢ)`, `vᵢ = 1/pᵢ`.

*Why.* Multiply by `τᴷ` to make the three functions bounded, and use Cauchy's formula. The factor `τᴷ`
comes out of the integral up to a polynomial in `t` of degree `< K`. This polynomial is `O(tᴷ)`,
because `L` is bounded on the negative axis, so it is zero.

Archimedean step: T3 cauchy_formula
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Cauchy–Heine formula.** -/
theorem cauchy_formula {r A a : ℝ} {L U D : ℂ → ℂ} (S : Sectors r A a L U D) {t : ℝ}
    (ht : t ∈ Ioc 0 (r / 2)) :
    2 * Real.pi * I * L (-(t : ℂ)) = ∑ i, ∫ x in dom r i,
      wt r L U D i x * ((node r i x)⁻¹ / (1 + t * (node r i x)⁻¹)) := by
  have hr := S.r_pos
  obtain ⟨K, C, hC⟩ := S.tempered
  -- positivity of the rates, and integrable moments
  have hrate : ∀ i, 0 < rate A a i := fun i => by
    have := S.A_pos; have := S.a_pos
    fin_cases i <;> assumption
  have node0 : ∀ i, ∀ᵐ x ∂volume.restrict (dom r i), node r i x ≠ 0 ∧ ‖node r i x‖ ≤ r := fun i => by
    have arc : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) ≠ 0 ∧ ‖(r : ℂ) * exp (θ * I)‖ ≤ r := fun θ => by
      have : ‖(r : ℂ) * exp (θ * I)‖ = r := by
        rw [norm_mul, norm_exp_ofReal_mul_I, norm_real, Real.norm_of_nonneg hr.le, mul_one]
      exact ⟨norm_pos_iff.1 (by rw [this]; exact hr), this.le⟩
    have ray : ∀ x ∈ Ioc 0 r, (x : ℂ) ≠ 0 ∧ ‖(x : ℂ)‖ ≤ r := fun x hx =>
      ⟨by exact_mod_cast hx.1.ne', by rw [norm_real, Real.norm_of_nonneg hx.1.le]; exact hx.2⟩
    fin_cases i
    · exact Eventually.of_forall arc
    · exact Eventually.of_forall arc
    · exact Eventually.of_forall arc
    · refine (ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun x hx => ?_)
      exact ⟨mul_ne_zero (ray x hx).1 I_ne_zero, by
        change ‖(x : ℂ) * I‖ ≤ r; rw [norm_mul, norm_I, mul_one]; exact (ray x hx).2⟩
    · refine (ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun x hx => ?_)
      exact ⟨neg_ne_zero.2 (mul_ne_zero (ray x hx).1 I_ne_zero), by
        change ‖-((x : ℂ) * I)‖ ≤ r; rw [norm_neg, norm_mul, norm_I, mul_one]; exact (ray x hx).2⟩
    · exact (ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall ray)
  have iw : ∀ i, Integrable (wt r L U D i) (volume.restrict (dom r i)) := fun i => by
    obtain ⟨m1, -, m3, -⟩ := pieces S i
    refine m3.mono' m1 (Eventually.of_forall fun x => ?_)
    have : 1 ≤ Real.exp (rate A a i * ‖(node r i x)⁻¹‖) :=
      Real.one_le_exp (mul_nonneg (hrate i).le (norm_nonneg _))
    exact le_mul_of_one_le_right (norm_nonneg _) this
  have mn : ∀ i, AEStronglyMeasurable (node r i) (volume.restrict (dom r i)) := fun i => by
    have := (pieces S i).2.1.aemeasurable.inv.aestronglyMeasurable
    simpa only [Pi.inv_def, inv_inv] using this
  have ip : ∀ (j : ℕ) i, Integrable (fun x => wt r L U D i x * node r i x ^ j)
      (volume.restrict (dom r i)) := fun j i => by
    refine ((iw i).norm.const_mul (r ^ j)).mono' ((iw i).aestronglyMeasurable.mul ((mn i).pow j)) ?_
    filter_upwards [node0 i] with x hx
    rw [norm_mul, norm_pow, mul_comm]
    gcongr; exact hx.2
  -- the claim, for every small `t`, up to a polynomial of degree `< K`
  let R : ℝ → ℂ := fun s => 2 * Real.pi * I * L (-(s : ℂ)) - ∑ i, ∫ x in dom r i,
      wt r L U D i x * ((node r i x)⁻¹ / (1 + s * (node r i x)⁻¹))
  let p : ℕ → ℂ := fun j => ∑ i, ∫ x in dom r i, wt r L U D i x * node r i x ^ j
  have main : ∀ s ∈ Ioc 0 (r / 2), (-(s : ℂ)) ^ K * R s =
      ∑ j ∈ Finset.range K, (-(s : ℂ)) ^ (K - 1 - j) * p j := by
    intro s hs
    have hs0 : 0 < s := hs.1
    have hsr : s < r := by linarith [hs.2]
    have cp : ∀ {f : ℂ → ℂ} {τ : ℂ}, DifferentiableAt ℂ f τ →
        DifferentiableAt ℂ (fun τ => τ ^ K * f τ) τ := fun h => (differentiableAt_id.pow K).mul h
    have dL := fun τ h0 h1 h2 => cp (S.diffL τ h0 h1 h2)
    have dU := fun τ h0 h1 h2 h3 => cp (S.diffU τ h0 h1 h2 h3)
    have dD := fun τ h0 h1 h2 h3 => cp (S.diffD τ h0 h1 h2 h3)
    have h0 := sectors_eq_bdry (φ := fun τ => (τ + s)⁻¹) hr dL dU dD hC (fun u _ hu => by
      refine Continuous.inv₀ (by fun_prop) fun ρ h => ?_
      have := congrArg re h
      simp only [add_re, re_ofReal_mul, ofReal_re, zero_re] at this
      have := mul_nonneg (abs_nonneg ρ) hu
      linarith)
    have h1 := three_sectors hs0 hsr dL dU dD hC
    simp only [← div_eq_mul_inv] at h0
    rw [h0] at h1
    have h2 : bdry r (fun τ => τ ^ K * L τ) (fun τ => τ ^ K * U τ) (fun τ => τ ^ K * D τ)
        (fun τ => (τ + s)⁻¹) = ∑ i, ∫ x in dom r i,
          wt r L U D i x * (node r i x ^ K * (node r i x + s)⁻¹) := by
      refine Finset.sum_congr rfl fun i _ => integral_congr_ae (Eventually.of_forall fun x => ?_)
      fin_cases i <;> simp [wt, node] <;> ring
    have h3 : ∀ i, ∫ x in dom r i, wt r L U D i x * (node r i x ^ K * (node r i x + s)⁻¹) =
        (-(s : ℂ)) ^ K * (∫ x in dom r i,
          wt r L U D i x * ((node r i x)⁻¹ / (1 + s * (node r i x)⁻¹))) +
          ∑ j ∈ Finset.range K, (-(s : ℂ)) ^ (K - 1 - j) *
            ∫ x in dom r i, wt r L U D i x * node r i x ^ j := by
      intro i
      obtain ⟨m1, m2, m3, m4⟩ := pieces S i
      have q : ∀ᵐ x ∂volume.restrict (dom r i),
          wt r L U D i x * (node r i x ^ K * (node r i x + s)⁻¹) =
          (-(s : ℂ)) ^ K * (wt r L U D i x * ((node r i x)⁻¹ / (1 + s * (node r i x)⁻¹))) +
          ∑ j ∈ Finset.range K, (-(s : ℂ)) ^ (K - 1 - j) * (wt r L U D i x * node r i x ^ j) := by
        filter_upwards [node0 i, m4 s hs] with x hx hx4
        have n0 := hx.1
        have n1 : node r i x + s ≠ 0 := by
          have : 1 + (s : ℂ) * (node r i x)⁻¹ ≠ 0 := norm_pos_iff.1 (by linarith)
          intro h; apply this
          rw [← mul_inv_cancel₀ n0, ← add_mul, h, zero_mul]
        have e1 : (node r i x)⁻¹ / (1 + s * (node r i x)⁻¹) = (node r i x + s)⁻¹ := by
          have : 1 + (s : ℂ) * (node r i x)⁻¹ = (node r i x + s) * (node r i x)⁻¹ := by
            rw [add_mul, mul_inv_cancel₀ n0]
          rw [this, div_mul_eq_div_div, div_right_comm, div_self (inv_ne_zero n0), one_div]
        have g := (Commute.all (node r i x) (-(s : ℂ))).geom_sum₂_mul K
        rw [sub_neg_eq_add] at g
        have g' : node r i x ^ K * (node r i x + s)⁻¹ = (-(s : ℂ)) ^ K * (node r i x + s)⁻¹ +
            ∑ j ∈ Finset.range K, node r i x ^ j * (-(s : ℂ)) ^ (K - 1 - j) := by
          rw [← sub_eq_iff_eq_add', ← sub_mul, ← g, mul_assoc, mul_inv_cancel₀ n1, mul_one]
        rw [e1, g', mul_add, Finset.mul_sum]
        congr 1
        · ring
        · exact Finset.sum_congr rfl fun j _ => by ring
      have d1 : Integrable (fun x => wt r L U D i x * ((node r i x)⁻¹ / (1 + s * (node r i x)⁻¹)))
          (volume.restrict (dom r i)) := by
        have b := integrable_moment m1 m2 m3 (hrate i) 1
        refine (b.const_mul 2).mono' (m1.mul (m2.aemeasurable.div
          ((m2.aemeasurable.const_mul _).const_add _)).aestronglyMeasurable) ?_
        filter_upwards [m4 s hs] with x hx
        rw [norm_mul, norm_div, zero_mul, Real.exp_zero, mul_one, pow_one]
        have : ‖(node r i x)⁻¹‖ / ‖1 + s * (node r i x)⁻¹‖ ≤ 2 * ‖(node r i x)⁻¹‖ := by
          rw [div_le_iff₀ (by linarith)]
          nlinarith [norm_nonneg (node r i x)⁻¹]
        calc _ ≤ ‖wt r L U D i x‖ * (2 * ‖(node r i x)⁻¹‖) := by gcongr
          _ = _ := by ring
      rw [integral_congr_ae q, integral_add (d1.const_mul _)
        (integrable_finset_sum _ fun j _ => (ip j i).const_mul _), integral_const_mul,
        integral_finset_sum _ fun j _ => (ip j i).const_mul _]
      simp only [integral_const_mul]
    rw [h2, Finset.sum_congr rfl fun i _ => h3 i, Finset.sum_add_distrib, ← Finset.mul_sum,
      Finset.sum_comm] at h1
    simp only [← Finset.mul_sum] at h1
    simp only [R, p]
    linear_combination -h1
  -- `R` is bounded, so the polynomial vanishes
  obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ s ∈ Ioc 0 (r / 2), ‖R s‖ ≤ M := by
    obtain ⟨B, hB⟩ := S.bounded
    have h := fun i => norm_cauchy_sub_le (pieces S i).1 (pieces S i).2.1 (hrate i)
      (by norm_num : (0 : ℝ) < 1 / 2) (pieces S i).2.2.1 (pieces S i).2.2.2 0
    choose c hc using h
    refine ⟨‖(2 * Real.pi * I : ℂ)‖ * B + ∑ i, c i, fun s hs => ?_⟩
    refine (norm_sub_le _ _).trans (add_le_add ?_ ((norm_sum_le _ _).trans
      (Finset.sum_le_sum fun i _ => ?_)))
    · rw [norm_mul]; gcongr; exact hB s ⟨hs.1, by linarith [hs.2]⟩
    · simpa using hc i s hs
  have zero : ∑ j ∈ Finset.range K, (-(t : ℂ)) ^ (K - 1 - j) * p j = 0 := by
    have co := coeff_eq_zero (δ := r / 2) (C := M) (by linarith) K
      (fun j => (-1) ^ j * p (K - 1 - j)) (fun s hs => ?_)
    · rw [← Finset.sum_range_reflect]
      refine Finset.sum_eq_zero fun j hj => ?_
      have hj := Finset.mem_range.1 hj
      have h1 := co j hj
      have h2 : p (K - 1 - j) = 0 := by
        rcases mul_eq_zero.1 h1 with h | h
        · exact absurd h (pow_ne_zero _ (by norm_num))
        · exact h
      rw [h2, mul_zero]
    · have h1 := main s hs
      rw [← Finset.sum_range_reflect] at h1
      have h2 : ∑ j ∈ Finset.range K, (-1) ^ j * p (K - 1 - j) * (s : ℂ) ^ j = (-(s : ℂ)) ^ K * R s := by
        rw [h1]
        refine Finset.sum_congr rfl fun j hj => ?_
        have hj := Finset.mem_range.1 hj
        rw [show K - 1 - (K - 1 - j) = j by omega, neg_pow (s : ℂ) j]; ring
      rw [h2, norm_mul, norm_pow, norm_neg, norm_real, Real.norm_of_nonneg hs.1.le, mul_comm]
      exact mul_le_mul_of_nonneg_right (hM s hs) (pow_nonneg hs.1.le _)
  have h := main t ht
  rw [zero] at h
  rcases mul_eq_zero.1 h with h | h
  · exact absurd h (pow_ne_zero _ (neg_ne_zero.2 (by exact_mod_cast ht.1.ne')))
  · exact sub_eq_zero.1 h

end Complex.CauchyHeine
