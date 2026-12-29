import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight

/-!
# The Garoufalidis–Wheeler `½`-q-Borel series `B(ξ) = Σ_k B_k(τ) ξ^k` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `s = ‖e(τ/4)‖ < 1`, so that `q = e(τ)` has `r = ‖q‖ < 1`. Each summand of
`B_k(τ) = Σ_{ℓ ≤ k} (−1)^k e(τ(k(k+1)/4 + ℓ² − ℓk))/((q;q)_ℓ (q;q)_{k−ℓ})` has an exponent
whose real part satisfies `4(k(k+1)/4 + ℓ² − ℓk) = (k − 2ℓ)² + k ≥ k`. So
`‖e(τ(…))‖ ≤ s^k`.

The uniform lower bound `‖(q;q)_ℓ‖ ≥ c = (1−r)^I/2` comes from the Weierstrass product
inequality past an explicit `I`. It gives `‖B_k ξ^k‖ ≤ (k+1)/c² · a^k` with `a = s‖ξ‖ < 1`.
Finally, `(k+1)x^k ≤ 1/(1−x)` for `x = a/b` and `b = (1+a)/2`, which yields the geometric
majorant `C·b^k`. `ComplexGeometricMajorantLocatedCut` then makes the real and imaginary
parts located cuts on the whole disc `‖ξ‖ < s⁻¹ = |q|^{−1/4}`.

Archimedean step: T2 Bser_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWBserLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.ComplexGeometricMajorantLocatedCut
  QOU.QCalculus.GaroufalidisWheelerFigureEight QOU.QCalculus.GaroufalidisWheelerSlash

/-- **`B(ξ) = Bser τ ξ` is a pair of located cuts** for `s = ‖e(τ/4)‖ < 1` and `‖ξ‖ s < 1`:
the real and imaginary parts of the partial sums converge with geometric rate
`(1 + s‖ξ‖)/2`. -/
theorem Bser_convergesTo {τ ξ : ℂ} (hs : ‖e (τ / 4)‖ < 1) (hξ : ‖ξ‖ * ‖e (τ / 4)‖ < 1) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, Bcoef τ k * ξ ^ k).re) (Bser τ ξ).re ∧
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, Bcoef τ k * ξ ^ k).im) (Bser τ ξ).im := by
  have hne : ∀ w : ℂ, ‖e w‖ = Real.exp (-(2 * Real.pi * w.im)) := fun w => by
    simp [e, Complex.norm_exp, Complex.mul_re, Complex.mul_im]
  obtain ⟨s, hsdef⟩ : ∃ s, s = ‖e (τ / 4)‖ := ⟨_, rfl⟩
  rw [← hsdef] at hs hξ
  have hs0 : 0 ≤ s := hsdef ▸ norm_nonneg _
  have hsexp : s = Real.exp (-(2 * Real.pi * (τ.im / 4))) := by
    rw [hsdef, hne]; congr 2; simp
  have him : 0 < τ.im := by
    have h := hs
    rw [hsexp, ← Real.exp_zero, Real.exp_lt_exp] at h
    nlinarith [Real.pi_pos]
  -- `q = e τ` has norm `< 1`
  obtain ⟨q, hqdef⟩ : ∃ q, q = e τ := ⟨_, rfl⟩
  have hq : ‖q‖ < 1 := by
    rw [hqdef, hne, ← Real.exp_zero, Real.exp_lt_exp]; nlinarith [Real.pi_pos]
  set r : ℝ := ‖q‖ with hr
  have hr0 : 0 ≤ r := norm_nonneg _
  have h1r : 0 < 1 - r := by linarith
  -- uniform lower bound for `(q; q)_l` (Weierstrass product inequality)
  obtain ⟨I, hI⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < (1 - r) / 2 by positivity) hq
  set c : ℝ := (1 - r) ^ I / 2 with hc
  have hc0 : 0 < c := by positivity
  have hfac : ∀ i : ℕ, 1 - r ^ (i + 1) ≤ ‖1 - q * q ^ i‖ := fun i => by
    have h := norm_sub_norm_le (1 : ℂ) (q ^ (i + 1))
    rw [norm_one, norm_pow, ← hr] at h
    rw [← pow_succ']
    linarith
  have hfac1 : ∀ i : ℕ, 1 - r ≤ ‖1 - q * q ^ i‖ := fun i => by
    have : r ^ (i + 1) ≤ r := by
      calc r ^ (i + 1) ≤ r ^ 1 := pow_le_pow_of_le_one hr0 hq.le (by omega)
        _ = r := pow_one r
    linarith [hfac i]
  have hweier : ∀ n : ℕ, 1 - ∑ j ∈ Finset.range n, r ^ (I + j + 1) ≤
      ∏ j ∈ Finset.range n, ‖1 - q * q ^ (I + j)‖ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, Finset.prod_range_succ]
      have hx := hfac (I + n)
      have hx0 : 0 ≤ 1 - r ^ (I + n + 1) := by
        have : r ^ (I + n + 1) ≤ 1 := pow_le_one₀ hr0 hq.le
        linarith
      have hS : 0 ≤ ∑ j ∈ Finset.range n, r ^ (I + j + 1) :=
        Finset.sum_nonneg fun j _ => pow_nonneg hr0 _
      have hP0 : 0 ≤ ∏ j ∈ Finset.range n, ‖1 - q * q ^ (I + j)‖ :=
        Finset.prod_nonneg fun j _ => norm_nonneg _
      calc 1 - (∑ j ∈ Finset.range n, r ^ (I + j + 1) + r ^ (I + n + 1))
          ≤ (1 - ∑ j ∈ Finset.range n, r ^ (I + j + 1)) * (1 - r ^ (I + n + 1)) := by
            nlinarith [pow_nonneg hr0 (I + n + 1)]
        _ ≤ (∏ j ∈ Finset.range n, ‖1 - q * q ^ (I + j)‖) * (1 - r ^ (I + n + 1)) :=
            mul_le_mul_of_nonneg_right ih hx0
        _ ≤ (∏ j ∈ Finset.range n, ‖1 - q * q ^ (I + j)‖) * ‖1 - q * q ^ (I + n)‖ :=
            mul_le_mul_of_nonneg_left (by simpa [Nat.add_assoc] using hx) hP0
  have hgeo : ∀ n : ℕ, ∑ j ∈ Finset.range n, r ^ j ≤ 1 / (1 - r) := by
    intro n
    have := (summable_geometric_of_lt_one hr0 hq).sum_le_tsum (Finset.range n)
      (fun j _ => pow_nonneg hr0 j)
    rw [tsum_geometric_of_lt_one hr0 hq] at this
    rwa [one_div]
  have htail : ∀ n : ℕ, ∑ j ∈ Finset.range n, r ^ (I + j + 1) ≤ 1 / 2 := by
    intro n
    have hg : ∑ j ∈ Finset.range n, r ^ (I + j + 1) =
        r ^ (I + 1) * ∑ j ∈ Finset.range n, r ^ j := by
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => ?_; ring
    rw [hg]
    have hrI : r ^ (I + 1) ≤ r ^ I := pow_le_pow_of_le_one hr0 hq.le (by omega)
    calc r ^ (I + 1) * ∑ j ∈ Finset.range n, r ^ j ≤ r ^ I * (1 / (1 - r)) :=
          mul_le_mul hrI (hgeo n) (Finset.sum_nonneg fun j _ => pow_nonneg hr0 j)
            (pow_nonneg hr0 I)
      _ ≤ (1 - r) / 2 * (1 / (1 - r)) := by gcongr
      _ = 1 / 2 := by field_simp
  have hpoch : ∀ l : ℕ, c ≤ ‖qPochFin q q l‖ := by
    intro l
    rw [qPochFin, norm_prod]
    have hconst : ∀ m : ℕ, (1 - r) ^ m ≤ ∏ i ∈ Finset.range m, ‖1 - q * q ^ i‖ := by
      intro m
      calc (1 - r) ^ m = ∏ _i ∈ Finset.range m, (1 - r) := by simp
        _ ≤ _ := Finset.prod_le_prod₀ (fun i _ => h1r.le) (fun i _ => hfac1 i)
    have hcI : c ≤ (1 - r) ^ I := by
      rw [hc]; linarith [pow_nonneg h1r.le I]
    rcases le_or_gt l I with hl | hl
    · calc c ≤ (1 - r) ^ I := hcI
        _ ≤ (1 - r) ^ l := pow_le_pow_of_le_one h1r.le (by linarith) hl
        _ ≤ _ := hconst l
    · obtain ⟨n, rfl⟩ : ∃ n, l = I + n := ⟨l - I, by omega⟩
      rw [Finset.prod_range_add]
      have h2 : 1 / 2 ≤ ∏ j ∈ Finset.range n, ‖1 - q * q ^ (I + j)‖ := by
        linarith [hweier n, htail n]
      calc c = (1 - r) ^ I * (1 / 2) := by rw [hc]; ring
        _ ≤ _ := mul_le_mul (hconst I) h2 (by norm_num)
            (Finset.prod_nonneg fun i _ => norm_nonneg _)
  -- the exponential factor
  have hexp : ∀ k l : ℕ,
      ‖e (τ * ((k : ℂ) * (k + 1) / 4 + (l : ℂ) ^ 2 - l * k))‖ ≤ s ^ k := by
    intro k l
    have him' : (τ * ((k : ℂ) * (k + 1) / 4 + (l : ℂ) ^ 2 - l * k)).im =
        τ.im * ((k : ℝ) * (k + 1) / 4 + (l : ℝ) ^ 2 - l * k) := by
      simp [Complex.mul_im, Complex.mul_re, pow_two]
    rw [hne, him', hsexp, ← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have := mul_nonneg (mul_nonneg Real.pi_pos.le him.le) (sq_nonneg ((k : ℝ) - 2 * l))
    nlinarith [this]
  -- the coefficient bound
  have hcoef : ∀ k : ℕ, ‖Bcoef τ k‖ ≤ ((k : ℝ) + 1) * (s ^ k / c ^ 2) := by
    intro k
    unfold Bcoef
    rw [← hqdef]
    calc ‖∑ l ∈ Finset.range (k + 1), (-1) ^ k *
            e (τ * ((k : ℂ) * (k + 1) / 4 + (l : ℂ) ^ 2 - l * k)) /
            (qPochFin q q l * qPochFin q q (k - l))‖
        ≤ ∑ l ∈ Finset.range (k + 1), ‖(-1) ^ k *
            e (τ * ((k : ℂ) * (k + 1) / 4 + (l : ℂ) ^ 2 - l * k)) /
            (qPochFin q q l * qPochFin q q (k - l))‖ := norm_sum_le _ _
      _ ≤ ∑ _l ∈ Finset.range (k + 1), s ^ k / c ^ 2 := by
          refine Finset.sum_le_sum fun l _ => ?_
          rw [norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_mul, sq c]
          exact div_le_div₀ (pow_nonneg hs0 k) (hexp k l) (mul_pos hc0 hc0)
            (mul_le_mul (hpoch l) (hpoch (k - l)) hc0.le (by linarith [hpoch l]))
      _ = ((k : ℝ) + 1) * (s ^ k / c ^ 2) := by simp
  -- the geometric majorant
  set a : ℝ := s * ‖ξ‖ with ha
  have ha0 : 0 ≤ a := by positivity
  have ha1 : a < 1 := by rw [ha, mul_comm]; exact hξ
  set b : ℝ := (1 + a) / 2 with hb
  have hb0 : 0 < b := by positivity
  have hb1 : b < 1 := by rw [hb]; linarith
  set x : ℝ := a / b with hx
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x < 1 := by rw [hx, div_lt_one hb0, hb]; linarith
  have hlin : ∀ k : ℕ, ((k : ℝ) + 1) * x ^ k ≤ 1 / (1 - x) := by
    intro k
    have h1 : ((k : ℝ) + 1) * x ^ k ≤ ∑ j ∈ Finset.range (k + 1), x ^ j := by
      calc ((k : ℝ) + 1) * x ^ k = ∑ _j ∈ Finset.range (k + 1), x ^ k := by simp
        _ ≤ ∑ j ∈ Finset.range (k + 1), x ^ j := Finset.sum_le_sum fun j hj =>
            pow_le_pow_of_le_one hx0 hx1.le (by simp at hj; omega)
    have h2 := (summable_geometric_of_lt_one hx0 hx1).sum_le_tsum (Finset.range (k + 1))
      (fun j _ => pow_nonneg hx0 j)
    rw [tsum_geometric_of_lt_one hx0 hx1, ← one_div] at h2
    linarith
  have hmaj : ∀ k, ‖Bcoef τ k * ξ ^ k‖ ≤ (1 / c ^ 2 * (1 / (1 - x))) * b ^ k := by
    intro k
    rw [norm_mul, norm_pow]
    have hab : a ^ k = x ^ k * b ^ k := by rw [← mul_pow, hx, div_mul_cancel₀ _ hb0.ne']
    have hck := hcoef k
    have hc2 : 0 < c ^ 2 := by positivity
    calc ‖Bcoef τ k‖ * ‖ξ‖ ^ k ≤ ((k : ℝ) + 1) * (s ^ k / c ^ 2) * ‖ξ‖ ^ k := by gcongr
      _ = 1 / c ^ 2 * (((k : ℝ) + 1) * x ^ k) * b ^ k := by
          rw [show ((k : ℝ) + 1) * (s ^ k / c ^ 2) * ‖ξ‖ ^ k =
              1 / c ^ 2 * (((k : ℝ) + 1) * a ^ k) by rw [ha, mul_pow]; ring, hab]; ring
      _ ≤ 1 / c ^ 2 * (1 / (1 - x)) * b ^ k := by gcongr; exact hlin k
  obtain ⟨h1, h2, -⟩ := convergesTo_re_im_tsum_of_geometric_majorant hb0.le hb1 hmaj
  exact ⟨h1, h2⟩

end QOU.Transcendental.GWBserLocatedCut
