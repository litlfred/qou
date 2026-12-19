import QOU.Transcendental.Core.ComplexRatioMajorantLocatedCut
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight

/-!
# The Garoufalidis–Wheeler `t = 0` solution `f^{(−1)}` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
Write `q = e(τ)` with `r = ‖q‖ < 1` and `t = e(z)`.

* **A uniform lower bound for `(q; q)_l`.** Take `I` with `r^I ≤ (1−r)/2`. The first `I`
  factors each have norm at least `1 − r`. The rest satisfy the Weierstrass product
  inequality `Π(1 − x_j) ≥ 1 − Σ x_j` and `Σ_{j ≥ I} r^{j+1} ≤ r^{I+1}/(1−r) ≤ 1/2`. So
  `‖(q; q)_l‖ ≥ c := (1−r)^I/2` for every `l`.
* **The coefficient bound.** Hence `‖c_k(q)‖ ≤ (k+1)/c²`. The series
  `Σ (−1)^{k+1} q^{k(k+1)/2} c_k(q) t^k` then has the majorant
  `(k+1)/c² · r^{k(k+1)/2}‖t‖^k`, which halves once `r^{k+1}‖t‖ ≤ 1/4`.
* **The prefactor.** `ComplexRatioMajorantLocatedCut` gives the series as located cuts with
  an `ε`–`N` complex error, and the constant prefactor `(q;q)²_∞/θ(q⁻¹t; q)` scales that error.

Archimedean step: T2 fMinus1_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWFMinusOneLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.ComplexRatioMajorantLocatedCut
  QOU.QCalculus.GaroufalidisWheelerFigureEight QOU.QCalculus.GaroufalidisWheelerSlash
  MathlibExt.QPochhammerTheta

/-- **`f^{(−1)}(z, τ)` is a pair of located cuts** for `‖e(τ)‖ < 1`: the real and imaginary
parts of the prefactor times the partial sums converge with an explicit geometric rate. -/
theorem fMinus1_convergesTo {z τ : ℂ} (hq : ‖e τ‖ < 1) :
    ConvergesTo (fun n => (qPochInf (e τ) (e τ) ^ 2 / jacobiTheta ((e τ)⁻¹ * e z) (e τ) *
        ∑ k ∈ Finset.range n, ((-1) ^ (k + 1) * e τ ^ (k * (k + 1) / 2) * cCoef (e τ) k *
          e z ^ k)).re) (fMinus1 z τ).re ∧
    ConvergesTo (fun n => (qPochInf (e τ) (e τ) ^ 2 / jacobiTheta ((e τ)⁻¹ * e z) (e τ) *
        ∑ k ∈ Finset.range n, ((-1) ^ (k + 1) * e τ ^ (k * (k + 1) / 2) * cCoef (e τ) k *
          e z ^ k)).im) (fMinus1 z τ).im := by
  obtain ⟨q, hqdef⟩ : ∃ q, q = e τ := ⟨_, rfl⟩
  obtain ⟨t, htdef⟩ : ∃ t, t = e z := ⟨_, rfl⟩
  obtain ⟨P, hPdef⟩ : ∃ P, P = qPochInf (e τ) (e τ) ^ 2 / jacobiTheta ((e τ)⁻¹ * e z) (e τ) :=
    ⟨_, rfl⟩
  rw [← hPdef]
  have hF : fMinus1 z τ = P * ∑' k : ℕ, (-1) ^ (k + 1) * q ^ (k * (k + 1) / 2) * cCoef q k *
      t ^ k := by rw [fMinus1, hPdef, hqdef, htdef]
  rw [hF, ← hqdef, ← htdef]
  rw [← hqdef] at hq
  set r : ℝ := ‖q‖ with hr
  have hr0 : 0 ≤ r := norm_nonneg _
  have h1r : 0 < 1 - r := by linarith
  -- uniform lower bound for `(q; q)_l`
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
  -- the coefficient bound
  have hcoef : ∀ k : ℕ, ‖cCoef q k‖ ≤ ((k : ℝ) + 1) / c ^ 2 := by
    intro k
    unfold cCoef
    calc ‖∑ l ∈ Finset.range (k + 1), 1 / (qPochFin q q l * qPochFin q q (k - l))‖
        ≤ ∑ l ∈ Finset.range (k + 1), ‖1 / (qPochFin q q l * qPochFin q q (k - l))‖ :=
          norm_sum_le _ _
      _ ≤ ∑ _l ∈ Finset.range (k + 1), 1 / c ^ 2 := by
          refine Finset.sum_le_sum fun l _ => ?_
          rw [norm_div, norm_one, norm_mul]
          have h1 := hpoch l
          have h2 := hpoch (k - l)
          rw [sq]
          exact one_div_le_one_div_of_le (mul_pos hc0 hc0) (mul_le_mul h1 h2 hc0.le (by linarith))
      _ = ((k : ℝ) + 1) / c ^ 2 := by simp; ring
  -- the halving majorant
  set f : ℕ → ℂ := fun k => (-1) ^ (k + 1) * q ^ (k * (k + 1) / 2) * cCoef q k * t ^ k with hf
  set g : ℕ → ℝ := fun k => ((k : ℝ) + 1) / c ^ 2 * r ^ (k * (k + 1) / 2) * ‖t‖ ^ k with hg
  have hfg : ∀ k, ‖f k‖ ≤ g k := fun k => by
    simp only [hf, hg, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]
    have := hcoef k
    have h0 : 0 ≤ r ^ (k * (k + 1) / 2) := pow_nonneg hr0 _
    have h1 : 0 ≤ ‖t‖ ^ k := pow_nonneg (norm_nonneg _) _
    calc r ^ (k * (k + 1) / 2) * ‖cCoef q k‖ * ‖t‖ ^ k
        ≤ r ^ (k * (k + 1) / 2) * (((k : ℝ) + 1) / c ^ 2) * ‖t‖ ^ k := by gcongr
      _ = ((k : ℝ) + 1) / c ^ 2 * r ^ (k * (k + 1) / 2) * ‖t‖ ^ k := by ring
  have htri : ∀ k : ℕ, (k + 1) * (k + 1 + 1) / 2 = k * (k + 1) / 2 + (k + 1) := by
    intro k
    rw [show (k + 1) * (k + 1 + 1) = k * (k + 1) + (k + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by norm_num : 0 < 2)]
  obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one
    (show (0 : ℝ) < 1 / (4 * (‖t‖ + 1)) by positivity) hq
  have hhalf : ∀ k, K₀ ≤ k → g (k + 1) ≤ g k / 2 := by
    intro k hk
    have hp : r ^ (k + 1) ≤ r ^ K₀ := pow_le_pow_of_le_one hr0 hq.le (by omega)
    have hK : r ^ K₀ * (4 * (‖t‖ + 1)) < 1 := by rwa [lt_div_iff₀ (by positivity)] at hK₀
    have hsmall : r ^ (k + 1) * ‖t‖ ≤ 1 / 4 := by
      nlinarith [norm_nonneg t, pow_nonneg hr0 (k + 1), pow_nonneg hr0 K₀]
    have hgk : 0 ≤ g k := by simp only [hg]; positivity
    simp only [hg]
    rw [htri, pow_add, pow_succ ‖t‖ k]
    have hcoefk : ((k + 1 : ℕ) : ℝ) + 1 ≤ 2 * ((k : ℝ) + 1) := by push_cast; linarith
    have hA : 0 ≤ r ^ (k * (k + 1) / 2) * r ^ (k + 1) * (‖t‖ ^ k * ‖t‖) := by positivity
    calc (((k + 1 : ℕ) : ℝ) + 1) / c ^ 2 * (r ^ (k * (k + 1) / 2) * r ^ (k + 1)) *
          (‖t‖ ^ k * ‖t‖)
        ≤ (2 * ((k : ℝ) + 1)) / c ^ 2 * (r ^ (k * (k + 1) / 2) * r ^ (k + 1)) *
          (‖t‖ ^ k * ‖t‖) := by gcongr
      _ = 2 * (((k : ℝ) + 1) / c ^ 2 * r ^ (k * (k + 1) / 2) * ‖t‖ ^ k) *
          (r ^ (k + 1) * ‖t‖) := by ring
      _ ≤ 2 * (((k : ℝ) + 1) / c ^ 2 * r ^ (k * (k + 1) / 2) * ‖t‖ ^ k) * (1 / 4) := by
          gcongr
      _ = ((k : ℝ) + 1) / c ^ 2 * r ^ (k * (k + 1) / 2) * ‖t‖ ^ k / 2 := by ring
  obtain ⟨-, -, key, -⟩ := convergesTo_re_im_tsum_of_halving_majorant (f := f) (g := g)
    (K₀ := K₀) hfg hhalf
  -- scale by the prefactor
  have hscale : ∀ ε > 0, ∃ N, ∀ n ≥ N,
      ‖P * (∑ k ∈ Finset.range n, f k) - P * ∑' k, f k‖ < ε := by
    intro ε hε
    obtain ⟨N, hN⟩ := key (ε / (‖P‖ + 1)) (by positivity)
    refine ⟨N, fun n hn => ?_⟩
    rw [← mul_sub, norm_mul]
    have h := hN n hn
    have hP := norm_nonneg P
    calc ‖P‖ * ‖(∑ k ∈ Finset.range n, f k) - ∑' k, f k‖ ≤ ‖P‖ * (ε / (‖P‖ + 1)) := by
          gcongr
      _ < ε := by
          rw [mul_div_assoc', div_lt_iff₀ (by positivity)]; nlinarith
  constructor
  · refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := hscale ε hε
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩
    rw [← Complex.sub_re]; exact Complex.abs_re_le_norm _
  · refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := hscale ε hε
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩
    rw [← Complex.sub_im]; exact Complex.abs_im_le_norm _

end QOU.Transcendental.GWFMinusOneLocatedCut
