import QOU.Transcendental.MathlibExt.PerronSum.IntegralLineEq
import QOU.Transcendental.MathlibExt.PerronSum.SumEqIntegral
import QOU.Transcendental.MathlibExt.PerronSum.NormCpowSubDivLe

/-!
# Bounding a summatory function by the continuation of its Dirichlet series

If the Dirichlet series of `f` continues to `Re s > r ≥ 0` with growth `O(|t|^ε)` for every
`ε > 0`, then `∑_{k ≤ n} f(k) = O(n^σ)` for every `σ > r`. Nothing is asked of the size of `f`.

Bean qou-pddf.

Archimedean step: T2 isBigO_sum
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **Subpolynomial growth of the continuation bounds the summatory function.** Let the
Dirichlet series of `f` converge absolutely at `c`, and let it continue holomorphically to
`Re s > r ≥ 0` with `F(s) = O(|t|^ε)` on each closed half-plane inside, for every `ε > 0`. Then
`∑_{k ≤ n} f(k) = O(n^σ)` for every `σ > r`. -/
theorem isBigO_sum {f : ℕ → ℂ} {F : ℂ → ℂ} {r c : ℝ} (hr : 0 ≤ r) (hrc : r < c)
    (hf : LSeriesSummable f c) (hF : DifferentiableOn ℂ F {s | r < s.re})
    (hFf : ∀ s : ℂ, s.re = c → F s = LSeries f s)
    (hgrow : ∀ σ ε : ℝ, r < σ → 0 < ε →
      ∃ C : ℝ, ∀ s : ℂ, σ ≤ s.re → ‖F s‖ ≤ C * (1 + |s.im|) ^ ε) {σ : ℝ} (hσ : r < σ) :
    (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, f k) =O[atTop] fun n : ℕ => (n : ℝ) ^ σ := by
  set a := (r + min σ c) / 2
  have hmin : r < min σ c := lt_min hσ hrc
  have hra : r < a := by simp only [a]; linarith
  have ham : a < min σ c := by simp only [a]; linarith
  have ha : 0 < a := hr.trans_lt hra
  have hac : a ≤ c := ham.le.trans (min_le_right _ _)
  have hc : 0 < c := ha.trans_le hac
  set δ := min (σ - a) 1
  have hδ : 0 < δ := lt_min (by linarith [min_le_left σ c]) one_pos
  have hδ1 : δ ≤ 1 := min_le_right _ _
  have haδ : a + δ ≤ σ := by have := min_le_left (σ - a) 1; simp only [δ]; linarith
  obtain ⟨C, hC⟩ := hgrow a (δ / 2) hra (by linarith)
  have hC0 : 0 ≤ C := by
    have := (norm_nonneg _).trans (hC a (by simp))
    simpa using this
  set K := C * (2 * ((1 + a) / a) ^ (1 + δ))
  set J := ∫ t : ℝ, (1 + |t|) ^ (-(1 + δ / 2))
  refine IsBigO.of_bound (1 / (2 * Real.pi) * (K * 2 ^ σ * J)) ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hnC : (n : ℂ) ≠ 0 := by exact_mod_cast hn0.ne'
  have hnC1 : (n : ℂ) + 1 ≠ 0 := by exact_mod_cast (by positivity : (n : ℝ) + 1 ≠ 0)
  set H : ℂ → ℂ := fun s => F s *
    ((((n : ℂ) + 1) ^ (s + 1) - (n : ℂ) ^ (s + 1)) * (s * (s + 1))⁻¹)
  have hHd : DifferentiableOn ℂ H {s | a ≤ s.re ∧ s.re ≤ c} := by
    refine (hF.mono fun s hs => hra.trans_le hs.1).mul (DifferentiableOn.mul ?_ ?_)
    · refine DifferentiableOn.sub ?_ ?_
      · exact (differentiableOn_id.add_const _).const_cpow (Or.inl hnC1)
      · exact (differentiableOn_id.add_const _).const_cpow (Or.inl hnC)
    · refine DifferentiableOn.inv (by fun_prop) fun s hs => ?_
      have := ne_zero_of_re ha hs.1
      exact mul_ne_zero this.1 this.2
  have hshift : ∫ t : ℝ, H (a + t * I) = ∫ t : ℝ, H (c + t * I) := by
    refine integral_line_eq hac (p := 2 - δ / 2)
      (C := C * (2 * ((n : ℝ) + 1) ^ (c + 1) * ((1 + a) / a) ^ 2)) (by linarith) hHd
      fun s h1 h2 => ?_
    have hT : 0 < 1 + |s.im| := by positivity
    have b2 := (norm_cpow_sub_le hn0 (ha.le.trans h1)).2
    have b3 := norm_inv_le ha h1
    simp only [H, norm_mul]
    calc _ ≤ (C * (1 + |s.im|) ^ (δ / 2)) * ((2 * ((n : ℝ) + 1) ^ (c + 1)) *
          (((1 + a) / a) ^ 2 * (1 + |s.im|) ^ (-2 : ℝ))) := by
          refine mul_le_mul (hC s h1) (mul_le_mul ?_ (by simpa using b3) (norm_nonneg _)
            (by positivity)) (by positivity) (by positivity)
          refine (by simpa using b2 : _ ≤ _).trans ?_
          gcongr
          linarith
      _ = _ := by
          rw [show -(2 - δ / 2) = δ / 2 + (-2 : ℝ) by ring, Real.rpow_add hT]; ring
  have hsum := sum_eq_integral hc hf hn
  have hcongr : ∫ t : ℝ, H (c + t * I) = ∫ t : ℝ, LSeries f (c + t * I) *
      ((((n : ℂ) + 1) ^ ((c : ℂ) + t * I + 1) - (n : ℂ) ^ ((c : ℂ) + t * I + 1)) *
      (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹) :=
    integral_congr_ae (Eventually.of_forall fun t => by
      simp only [H]; rw [hFf _ (by simp)])
  rw [hsum, ← hcongr, ← hshift, norm_smul, Real.norm_of_nonneg (by positivity), mul_assoc]
  gcongr
  have hbd : ∀ t : ℝ, ‖H (a + t * I)‖ ≤
      K * ((n : ℝ) + 1) ^ (a + δ) * (1 + |t|) ^ (-(1 + δ / 2)) := fun t => by
    have hT : 0 < 1 + |t| := by positivity
    have b1 := hC (a + t * I) (by simp)
    have b2 := norm_cpow_sub_div_le ha hδ.le hδ1 hn0 (s := a + t * I) (by simp)
    have him : ((a : ℂ) + t * I).im = t := by simp
    rw [him] at b1 b2
    simp only [H]
    rw [norm_mul]
    refine (mul_le_mul b1 (by simpa using b2) (norm_nonneg _) (by positivity)).trans_eq ?_
    rw [show -(1 + δ / 2) = δ / 2 + (-1 - δ) by ring, Real.rpow_add hT]
    simp only [K]; ring
  refine (norm_integral_le_of_norm_le ((integrable_rpow (by linarith)).const_mul _)
    (Eventually.of_forall hbd)).trans ?_
  rw [integral_const_mul, Real.norm_of_nonneg (by positivity)]
  have hJ : 0 ≤ J := integral_nonneg fun t => by positivity
  have hK : 0 ≤ K := by positivity
  have hpow : ((n : ℝ) + 1) ^ (a + δ) ≤ 2 ^ σ * (n : ℝ) ^ σ := by
    rw [← Real.mul_rpow (by norm_num) hn0.le]
    calc ((n : ℝ) + 1) ^ (a + δ) ≤ ((n : ℝ) + 1) ^ σ :=
          Real.rpow_le_rpow_of_exponent_le (by linarith) haδ
      _ ≤ _ := by gcongr <;> linarith
  calc K * ((n : ℝ) + 1) ^ (a + δ) * J ≤ K * (2 ^ σ * (n : ℝ) ^ σ) * J := by gcongr
    _ = _ := by ring

end PerronSum
