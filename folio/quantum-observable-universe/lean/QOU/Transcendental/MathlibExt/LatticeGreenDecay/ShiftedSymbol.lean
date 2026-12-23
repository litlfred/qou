import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# The symbol and its quadratic part at a complex frequency

`latticeSym` is the symbol `∑ w e (1 - e^{2π i e·(k + i η)})`, `gaussSym` its quadratic part
`2π² ∑ w e (e·(k + i η))²`.  For a symmetric walk they differ by the fourth power of the frequency, and
the real part of each is the value at `k` up to a multiple of `|η|²`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 sym_sub_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

/-- `2π e·(k + i η)`. -/
noncomputable def freq (e : ι → ℤ) (k η : ι → ℝ) : ℂ :=
  ((2 * π * dot e k : ℝ) : ℂ) + ((2 * π * dot e η : ℝ) : ℂ) * Complex.I

/-- The symbol at the frequency `k + i η`. -/
noncomputable def latticeSym (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) : ℂ :=
  ∑ e ∈ S, (w e : ℂ) * (1 - Complex.exp (freq e k η * Complex.I))

/-- The quadratic part of the symbol at the frequency `k + i η`. -/
noncomputable def gaussSym (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) : ℂ :=
  ∑ e ∈ S, (w e : ℂ) * (freq e k η ^ 2 / 2)

theorem freq_neg (e : ι → ℤ) (k η : ι → ℝ) : freq (-e) k η = -freq e k η := by
  simp only [freq, dot_neg]; push_cast; ring

omit [Fintype ι] in
theorem sum_symm {M : Type*} [AddCommMonoid M] {S : Finset (ι → ℤ)}
    (hS : ∀ e ∈ S, -e ∈ S) (f : (ι → ℤ) → M) : ∑ e ∈ S, f (-e) = ∑ e ∈ S, f e :=
  Finset.sum_nbij' (fun e => -e) (fun e => -e) hS hS (by simp) (by simp) fun _ _ => rfl

theorem latticeSym_eq_cos {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (k η : ι → ℝ) :
    latticeSym S w k η = ∑ e ∈ S, (w e : ℂ) * (1 - Complex.cos (freq e k η)) := by
  have h : latticeSym S w k η
      = ∑ e ∈ S, (w e : ℂ) * (1 - Complex.exp (-freq e k η * Complex.I)) := by
    rw [latticeSym, ← sum_symm fun e he => (hS e he).1]
    exact Finset.sum_congr rfl fun e he => by rw [(hS e he).2, freq_neg]
  have h2 : latticeSym S w k η + latticeSym S w k η
      = 2 * ∑ e ∈ S, (w e : ℂ) * (1 - Complex.cos (freq e k η)) := by
    conv_lhs => rw [h]; arg 1; rw [← h, latticeSym]
    rw [← Finset.sum_add_distrib, Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by rw [Complex.cos]; ring
  linear_combination h2 / 2

theorem cos_taylor (z : ℂ) : ‖1 - Complex.cos z - z ^ 2 / 2‖ ≤ ‖z‖ ^ 4 * exp ‖z‖ := by
  have h1 := Complex.norm_exp_sub_sum_le_norm_mul_exp (z * Complex.I) 4
  have h2 := Complex.norm_exp_sub_sum_le_norm_mul_exp (-z * Complex.I) 4
  simp only [norm_mul, norm_neg, Complex.norm_I, mul_one] at h1 h2
  have e : 1 - Complex.cos z - z ^ 2 / 2
      = -((Complex.exp (z * Complex.I) - ∑ m ∈ Finset.range 4, (z * Complex.I) ^ m / m.factorial)
        + (Complex.exp (-z * Complex.I)
          - ∑ m ∈ Finset.range 4, (-z * Complex.I) ^ m / m.factorial)) / 2 := by
    rw [Complex.cos]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    push_cast
    linear_combination (-(z ^ 2 / 2)) * Complex.I_sq
  rw [e, norm_div, norm_neg]
  have := norm_add_le (Complex.exp (z * Complex.I)
      - ∑ m ∈ Finset.range 4, (z * Complex.I) ^ m / m.factorial)
    (Complex.exp (-z * Complex.I) - ∑ m ∈ Finset.range 4, (-z * Complex.I) ^ m / m.factorial)
  rw [Complex.norm_ofNat]
  linarith

theorem cosh_sub_one_le (x : ℝ) : cosh x - 1 ≤ x ^ 2 * exp |x| := by
  have h1 := Complex.norm_exp_sub_sum_le_norm_mul_exp (x : ℂ) 2
  have h2 := Complex.norm_exp_sub_sum_le_norm_mul_exp (-x : ℂ) 2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, norm_neg, Complex.norm_real,
    Real.norm_eq_abs, sq_abs] at h1 h2
  have e1 : Complex.exp x - (0 + (x : ℂ) ^ 0 / (Nat.factorial 0) + (x : ℂ) ^ 1 / (Nat.factorial 1))
      = ((exp x - 1 - x : ℝ) : ℂ) := by push_cast; simp; ring
  have e2 : Complex.exp (-x) - (0 + (-x : ℂ) ^ 0 / (Nat.factorial 0)
      + (-x : ℂ) ^ 1 / (Nat.factorial 1)) = ((exp (-x) - 1 + x : ℝ) : ℂ) := by
    push_cast; simp; ring
  rw [e1, Complex.norm_real, Real.norm_eq_abs] at h1
  rw [e2, Complex.norm_real, Real.norm_eq_abs] at h2
  rw [cosh_eq]
  linarith [le_abs_self (exp x - 1 - x), le_abs_self (exp (-x) - 1 + x)]

theorem norm_freq_sq (e : ι → ℤ) (k η : ι → ℝ) :
    ‖freq e k η‖ ^ 2 = 4 * π ^ 2 * (dot e k ^ 2 + dot e η ^ 2) := by
  rw [Complex.sq_norm, freq, Complex.normSq_add_mul_I]; ring

/-- The square of the frequency of a step is at most `R (|k|² + |η|²)`, for one `R`. -/
theorem freq_le (S : Finset (ι → ℤ)) : ∃ R, 0 < R ∧ ∀ e ∈ S, ∀ k η : ι → ℝ,
    ‖freq e k η‖ ^ 2 ≤ R * (sq k + sq η) := by
  refine ⟨4 * π ^ 2 * (1 + ∑ e ∈ S, sq fun i => (e i : ℝ)), ?_, fun e he k η => ?_⟩
  · have h0 : ∀ e ∈ S, 0 ≤ sq fun i => (e i : ℝ) := fun e _ => sq_nonneg' _
    have := Finset.sum_nonneg h0
    positivity
  · have h1 := Finset.single_le_sum (f := fun e : ι → ℤ => sq fun i => (e i : ℝ))
      (fun e _ => sq_nonneg' fun i => (e i : ℝ)) he
    have h2 := dot_sq_le e k
    have h3 := dot_sq_le e η
    have hk := sq_nonneg' k
    have hη := sq_nonneg' η
    simp only at h1
    have h4 : dot e k ^ 2 + dot e η ^ 2
        ≤ (1 + ∑ e ∈ S, sq fun i => (e i : ℝ)) * (sq k + sq η) := by nlinarith
    calc ‖freq e k η‖ ^ 2 = 4 * π ^ 2 * (dot e k ^ 2 + dot e η ^ 2) := norm_freq_sq e k η
      _ ≤ 4 * π ^ 2 * ((1 + ∑ e ∈ S, sq fun i => (e i : ℝ)) * (sq k + sq η)) :=
          mul_le_mul_of_nonneg_left h4 (by positivity)
      _ = _ := by ring

/-- **The symbol minus its quadratic part is of fourth order**, uniformly for `|k|² + |η|² ≤ r`. -/
theorem sym_sub_le {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (r : ℝ) :
    ∃ C, 0 < C ∧ ∀ k η : ι → ℝ, sq k + sq η ≤ r →
      ‖latticeSym S w k η - gaussSym S w k η‖ ≤ C * (sq k + sq η) ^ 2 := by
  obtain ⟨R, hR, hf⟩ := freq_le S
  have hW : 0 ≤ ∑ e ∈ S, w e := Finset.sum_nonneg hw
  refine ⟨(∑ e ∈ S, w e) * (R ^ 2 * exp √(R * r)) + 1, by positivity, fun k η h => ?_⟩
  rw [latticeSym_eq_cos hS, gaussSym, ← Finset.sum_sub_distrib]
  have hE : 0 ≤ sq k + sq η := add_nonneg (sq_nonneg' k) (sq_nonneg' η)
  calc _ ≤ ∑ e ∈ S, w e * (R ^ 2 * exp √(R * r) * (sq k + sq η) ^ 2) := by
        refine norm_sum_le_of_le _ fun e he => ?_
        rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hw e he)]
        refine mul_le_mul_of_nonneg_left ((cos_taylor _).trans ?_) (hw e he)
        have h1 := hf e he k η
        have h2 : ‖freq e k η‖ ≤ √(R * r) := Real.le_sqrt_of_sq_le (h1.trans (by gcongr))
        calc ‖freq e k η‖ ^ 4 * exp ‖freq e k η‖
            = (‖freq e k η‖ ^ 2) ^ 2 * exp ‖freq e k η‖ := by ring
          _ ≤ (R * (sq k + sq η)) ^ 2 * exp √(R * r) := by gcongr
          _ = _ := by ring
    _ = (∑ e ∈ S, w e) * (R ^ 2 * exp √(R * r)) * (sq k + sq η) ^ 2 := by
        rw [← Finset.sum_mul]; ring
    _ ≤ _ := by nlinarith [_root_.sq_nonneg (sq k + sq η)]

/-- The real part of the quadratic part. -/
theorem gaussSym_re (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) :
    (gaussSym S w k η).re = 2 * π ^ 2 * (∑ e ∈ S, w e * dot e k ^ 2 - ∑ e ∈ S, w e * dot e η ^ 2) := by
  rw [gaussSym, Complex.re_sum, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  have : freq e k η ^ 2 / 2 = ((2 * π ^ 2 * (dot e k ^ 2 - dot e η ^ 2) : ℝ) : ℂ)
      + ((4 * π ^ 2 * (dot e k * dot e η) : ℝ) : ℂ) * Complex.I := by
    rw [freq]; push_cast
    linear_combination (2 * (π : ℂ) ^ 2 * (dot e η : ℂ) ^ 2) * Complex.I_sq
  rw [this, Complex.re_ofReal_mul, Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul,
    Complex.I_re]
  ring

/-- The real part of the symbol drops by at most a multiple of `|η|²`. -/
theorem latticeSym_re_ge {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) :
    ∃ C, 0 < C ∧ ∀ k η : ι → ℝ, sq η ≤ 1 →
      ∑ e ∈ S, w e * (1 - cos (2 * π * dot e k)) - C * sq η ≤ (latticeSym S w k η).re := by
  obtain ⟨R, hR, hf⟩ := freq_le S
  have hW : 0 ≤ ∑ e ∈ S, w e := Finset.sum_nonneg hw
  refine ⟨(∑ e ∈ S, w e) * (R * exp √R) + 1, by positivity, fun k η h => ?_⟩
  have hη := sq_nonneg' η
  rw [latticeSym_eq_cos hS, Complex.re_sum]
  have key : ∀ e ∈ S, w e * (1 - cos (2 * π * dot e k)) - w e * (R * exp √R * sq η)
      ≤ ((w e : ℂ) * (1 - Complex.cos (freq e k η))).re := by
    intro e he
    have h1 : (Complex.cos (freq e k η)).re = cos (2 * π * dot e k) * cosh (2 * π * dot e η) := by
      rw [freq, Complex.cos_add_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_cosh,
        ← Complex.ofReal_sin, ← Complex.ofReal_sinh, ← Complex.ofReal_mul, ← Complex.ofReal_mul,
        Complex.sub_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re]
      ring
    rw [Complex.re_ofReal_mul, Complex.sub_re, Complex.one_re, h1, ← mul_sub]
    refine mul_le_mul_of_nonneg_left ?_ (hw e he)
    have h2 := hf e he 0 η
    rw [norm_freq_sq] at h2
    have h3 : (2 * π * dot e η) ^ 2 ≤ R * sq η := by
      have h0 : sq (0 : ι → ℝ) = 0 := by simp [sq]
      rw [dot_zero_right, h0] at h2
      nlinarith
    have h4 : |2 * π * dot e η| ≤ √R := Real.abs_le_sqrt (h3.trans (by nlinarith))
    have h5 : cosh (2 * π * dot e η) - 1 ≤ R * exp √R * sq η := by
      calc _ ≤ (2 * π * dot e η) ^ 2 * exp |2 * π * dot e η| := cosh_sub_one_le _
        _ ≤ (R * sq η) * exp √R := by gcongr
        _ = _ := by ring
    have h6 := one_le_cosh (2 * π * dot e η)
    nlinarith [cos_le_one (2 * π * dot e k)]
  have := Finset.sum_le_sum key
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul] at this
  nlinarith

end LatticeGreenDecay
