import QOU.Transcendental.MathlibExt.GaussLinking.CurveInteger
import QOU.Transcendental.MathlibExt.GaussLinking.WindingJump

/-!
# The transition function at a crossing

If `x - y` lies on the ray `-ℝ≥0 N`, the transition function vanishes there (`trans_eq_zero`).
For two curves `γ`, `η`, differentiable at `s₀`, `t₀`, with `γ s₀ - η t₀` on that ray, the
transition function of `γ s - η t` is `α (t - t₀) + β (s - s₀)` up to a small error
(`trans_expand`), and `Im (β / α)` has the sign of `N · (γ' × η')` (`sign_ratio`).

Archimedean step: T2 linear expansion at a crossing
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- `|r + |r| N|² = 2 |r| (|r| + N · r)`. -/
lemma nrm_add_sq {N : E3} (hN : N ⬝ᵥ N = 1) (r : E3) :
    nrm (r + nrm r • N) ^ 2 = 2 * nrm r * (nrm r + N ⬝ᵥ r) := by
  rw [nrm_sq, add_dotProduct, dotProduct_add, dotProduct_add, smul_dotProduct, dotProduct_smul,
    smul_dotProduct, dotProduct_smul, hN, ← nrm_sq, dotProduct_comm r N]
  simp only [smul_eq_mul]
  ring

/-- A point off the domain `U N` lies on the ray `-ℝ≥0 N`. -/
lemma eq_ray_of_notMem {N r : E3} (hN : N ⬝ᵥ N = 1) (h : r ∉ U N) : r = -(nrm r • N) := by
  have h1 : nrm r + N ⬝ᵥ r ≤ 0 := not_lt.1 h
  by_contra hne
  have h2 := pow_pos (nrm_pos_of_ne (fun e => hne (eq_neg_of_add_eq_zero_left e) :
    r + nrm r • N ≠ 0)) 2
  rw [nrm_add_sq hN] at h2
  nlinarith [nrm_nonneg r]

lemma trans_eq_zero {N M r : E3} (hN : N ⬝ᵥ N = 1) (h : r ∉ U N) : trans N M r = 0 := by
  have h1 := eq_ray_of_notMem hN h
  have h2 : N ⬝ᵥ r = -nrm r := by
    conv_lhs => rw [h1]
    rw [dotProduct_neg, dotProduct_smul, hN, smul_eq_mul, mul_one]
  have h3 : M ⬝ᵥ r = -(nrm r * N ⬝ᵥ M) := by
    conv_lhs => rw [h1]
    rw [dotProduct_neg, dotProduct_smul, smul_eq_mul, dotProduct_comm]
  have h4 : (N ⨯₃ M) ⬝ᵥ r = 0 := by
    conv_lhs => rw [h1]
    rw [dotProduct_neg, dotProduct_smul, dotProduct_comm, dot_self_cross, smul_zero, neg_zero]
  apply Complex.ext
  · change nrm r * (1 + N ⬝ᵥ M) + N ⬝ᵥ r + M ⬝ᵥ r = 0
    rw [h2, h3]; ring
  · exact h4

/-- The first-order expansion of the transition function of two curves at a crossing. -/
lemma trans_expand {N M : E3} (hN : N ⬝ᵥ N = 1) {γ η : ℝ → E3} {γ' η' : E3} {s₀ t₀ : ℝ}
    (hγ : HasDerivAt γ γ' s₀) (hη : HasDerivAt η η' t₀) (hne : γ s₀ ≠ η t₀)
    (hc : γ s₀ - η t₀ ∉ U N) :
    ∀ e > 0, ∃ ρ > 0, ∀ s t, |s - s₀| < ρ → |t - t₀| < ρ →
      ‖trans N M (γ s - η t) - (dtrans N M (γ s₀ - η t₀) (-η') * ((t - t₀ : ℝ) : ℂ) +
        dtrans N M (γ s₀ - η t₀) γ' * ((s - s₀ : ℝ) : ℂ))‖ ≤ e * (|t - t₀| + |s - s₀|) := by
  have hr : γ s₀ - η t₀ ≠ 0 := sub_ne_zero.2 hne
  have hd : DifferentiableAt ℝ (trans N M) (γ s₀ - η t₀) := by
    have h1 : DifferentiableAt ℝ (transRe N M) (γ s₀ - η t₀) := by
      have h2 := (contDiffAt_nrm hr).differentiableAt le_rfl
      have h3 : ∀ v : E3, Differentiable ℝ fun r : E3 => v ⬝ᵥ r := fun v => by
        simp only [dotProduct]; fun_prop
      exact ((h2.mul_const _).add (h3 N _)).add (h3 M _)
    have h2 : DifferentiableAt ℝ (transIm N M) (γ s₀ - η t₀) := by
      unfold transIm; simp only [dotProduct]; fun_prop
    exact (Complex.equivRealProdCLM.symm.differentiableAt).comp _ (h1.prodMk h2)
  have hD : ∀ v : E3, fderiv ℝ (trans N M) (γ s₀ - η t₀) v = dtrans N M (γ s₀ - η t₀) v := by
    intro v
    have h1 : HasDerivAt (fun u : ℝ => (γ s₀ - η t₀) + u • v) v 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add (γ s₀ - η t₀)
    have h2 := hasDerivAt_trans N M h1 (by simpa using hr)
    have h3 : HasFDerivAt (trans N M) (fderiv ℝ (trans N M) (γ s₀ - η t₀))
        ((γ s₀ - η t₀) + (0 : ℝ) • v) := by simpa using hd.hasFDerivAt
    have h5 : HasDerivAt (fun s : ℝ => trans N M (γ s₀ - η t₀ + s • v))
        (fderiv ℝ (trans N M) (γ s₀ - η t₀) v) 0 := HasFDerivAt.comp_hasDerivAt (l := trans N M)
        (f := fun u : ℝ => (γ s₀ - η t₀) + u • v) (0 : ℝ) h3 h1
    have h4 := h5.unique h2
    simpa using h4
  have hp : HasFDerivAt (fun p : ℝ × ℝ => γ p.1 - η p.2)
      ((ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight γ' - (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight η')
      (s₀, t₀) := by
    have h1 := hγ.hasFDerivAt.comp (s₀, t₀) (hasFDerivAt_fst (𝕜 := ℝ) (p := (s₀, t₀)))
    have h2 := hη.hasFDerivAt.comp (s₀, t₀) (hasFDerivAt_snd (𝕜 := ℝ) (p := (s₀, t₀)))
    refine (h1.sub h2).congr_fderiv ?_
    ext p <;> simp
  have hG := HasFDerivAt.comp (g := trans N M) (f := fun p : ℝ × ℝ => γ p.1 - η p.2) (s₀, t₀)
    hd.hasFDerivAt hp
  intro e he
  obtain ⟨ρ, hρ, hb⟩ := Metric.eventually_nhds_iff.1 (hG.isLittleO.def he)
  refine ⟨ρ, hρ, fun s t hs ht => ?_⟩
  have h1 := @hb (s, t) (by rw [Prod.dist_eq]; exact max_lt hs ht)
  have h2 : ‖((s, t) : ℝ × ℝ) - (s₀, t₀)‖ ≤ |t - t₀| + |s - s₀| := by
    rw [Prod.mk_sub_mk, Prod.norm_mk]
    exact max_le (le_add_of_nonneg_left (abs_nonneg _)) (le_add_of_nonneg_right (abs_nonneg _))
  refine le_trans (le_of_eq ?_) (h1.trans (mul_le_mul_of_nonneg_left h2 he.le))
  congr 1
  have h3 : trans N M (γ s₀ - η t₀) = 0 := trans_eq_zero hN hc
  have h4 : fderiv ℝ (trans N M) (γ s₀ - η t₀) ((s - s₀) • γ' - (t - t₀) • η') =
      dtrans N M (γ s₀ - η t₀) (-η') * ((t - t₀ : ℝ) : ℂ) +
        dtrans N M (γ s₀ - η t₀) γ' * ((s - s₀ : ℝ) : ℂ) := by
    rw [← hD, ← hD, map_sub, map_smul, map_smul, map_neg, Complex.real_smul, Complex.real_smul]
    ring
  change _ = trans N M (γ s - η t) - trans N M (γ s₀ - η t₀) -
    fderiv ℝ (trans N M) (γ s₀ - η t₀) ((s - s₀) • γ' - (t - t₀) • η')
  rw [h3, h4, sub_zero]

/-- Two different unit vectors have inner product less than `1`. -/
lemma dot_lt_one {N M : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h : M ≠ N) : N ⬝ᵥ M < 1 := by
  have h1 := pow_pos (nrm_pos_of_ne (sub_ne_zero.2 h)) 2
  rw [nrm_sq, sub_dotProduct, dotProduct_sub, dotProduct_sub, hN, hM, dotProduct_comm M N] at h1
  linarith

/-- The orientation of the crossing, read off from the expansion of the transition function. -/
lemma sign_ratio {N M r γ' η' : E3} (hN : N ⬝ᵥ N = 1) (hM : M ⬝ᵥ M = 1) (h1 : 0 < 1 + N ⬝ᵥ M)
    (h2 : N ⬝ᵥ M < 1) (hr : r ≠ 0) (hc : r ∉ U N) (hx : N ⬝ᵥ (γ' ⨯₃ η') ≠ 0) :
    dtrans N M r (-η') ≠ 0 ∧
      SignType.sign (dtrans N M r γ' / dtrans N M r (-η')).im = SignType.sign (N ⬝ᵥ (γ' ⨯₃ η')) := by
  have hp := nrm_pos_of_ne hr
  have hd : ∀ a : E3, r ⬝ᵥ a / nrm r = -(N ⬝ᵥ a) := fun a => by
    rw [div_eq_iff hp.ne']
    conv_lhs => rw [eq_ray_of_notMem hN hc]
    rw [neg_dotProduct, smul_dotProduct, smul_eq_mul]; ring
  have hre : ∀ a : E3, (dtrans N M r a).re = -(N ⬝ᵥ a) * (1 + N ⬝ᵥ M) + N ⬝ᵥ a + M ⬝ᵥ a :=
    fun a => by rw [← hd]; rfl
  have him : ∀ a : E3, (dtrans N M r a).im = (N ⨯₃ M) ⬝ᵥ a := fun _ => rfl
  have key : (dtrans N M r γ').im * (dtrans N M r (-η')).re -
      (dtrans N M r γ').re * (dtrans N M r (-η')).im =
      (1 - (N ⬝ᵥ M) ^ 2) * N ⬝ᵥ (γ' ⨯₃ η') := by
    rw [hre, hre, him, him]
    simp only [cross_apply, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Pi.neg_apply] at *
    generalize N 0 = n0 at *; generalize N 1 = n1 at *; generalize N 2 = n2 at *
    generalize M 0 = m0 at *; generalize M 1 = m1 at *; generalize M 2 = m2 at *
    generalize γ' 0 = g0 at *; generalize γ' 1 = g1 at *; generalize γ' 2 = g2 at *
    generalize η' 0 = e0 at *; generalize η' 1 = e1 at *; generalize η' 2 = e2 at *
    linear_combination (-(m0*n0 + m1*n1 + m2*n2)*(e0*g1*m2 - e0*g2*m1 - e1*g0*m2 + e1*g2*m0 +
      e2*g0*m1 - e2*g1*m0)) * hN + (-e0*g1*n2 + e0*g2*n1 + e1*g0*n2 - e1*g2*n0 - e2*g0*n1 +
      e2*g1*n0) * hM
  have hpos : 0 < 1 - (N ⬝ᵥ M) ^ 2 := by nlinarith
  have hne : dtrans N M r (-η') ≠ 0 := fun h0 => by
    rw [h0, Complex.zero_re, Complex.zero_im, mul_zero, mul_zero, sub_zero] at key
    exact mul_ne_zero hpos.ne' hx key.symm
  refine ⟨hne, ?_⟩
  have hq : 0 < Complex.normSq (dtrans N M r (-η')) := Complex.normSq_pos.2 hne
  have e : (dtrans N M r γ' / dtrans N M r (-η')).im =
      ((1 - (N ⬝ᵥ M) ^ 2) / Complex.normSq (dtrans N M r (-η'))) * N ⬝ᵥ (γ' ⨯₃ η') := by
    rw [Complex.div_im, ← sub_div, key]; ring
  rw [e, sign_mul, sign_pos (div_pos hpos hq), one_mul]

end MathlibExt.GaussLinking
