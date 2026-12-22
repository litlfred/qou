import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import QOU.Transcendental.MathlibExt.QEulerSeries

/-!
# MathlibExt.QGamma — the `q`-Gamma function and the `q`-Wielandt theorem

`Γ_q(s) = (1 − q)^{1−s} (q;q)_∞/(q^s;q)_∞` for real `0 < q < 1` and `0 < re s`.

* `q_wielandt`: a function holomorphic on `0 < re s`, with `f 1 = 1` and
  `f (s+1) = (1 − q^s)/(1 − q) · f s`, bounded on `1 ≤ re s < 2`, equals `Γ_q` (place 2 of the
  `q`-Gamma plan, issue #11976).
* `qGamma_one`, `qGamma_add_one`, `differentiableOn_qGamma`, `exists_bound_qGamma`: `Γ_q` itself
  satisfies all four hypotheses, so the theorem characterises it.

The proof is Wielandt's. `1/Γ_q` is entire and bounded for `1 ≤ re s`, so `f/Γ_q` is 1-periodic and
bounded; it extends to a bounded entire function (`eq_const_of_periodic`), hence is constant.

Archimedean step: T1 q_wielandt

-- Ref: [askey1978] R. Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2)
--   (1978), 125–141, for the `q`-Gamma function and its real (log-convex) characterisation;
--   R. Remmert, *Wielandt's theorem about the Γ-function*, Amer. Math. Monthly 103 (1996),
--   214–220, for the classical argument.
-/

set_option autoImplicit false
namespace MathlibExt.QGamma
open Filter Topology Complex MathlibExt.QEulerSeries

/-- A holomorphic function on `0 < re s`, 1-periodic there and bounded on `1 ≤ re s < 2`, is
constant: it extends periodically to a bounded entire function, and Liouville applies. -/
theorem eq_const_of_periodic {h : ℂ → ℂ} (hd : DifferentiableOn ℂ h {s | 0 < s.re})
    (hp : ∀ s : ℂ, 0 < s.re → h (s + 1) = h s) {M : ℝ}
    (hb : ∀ s : ℂ, 1 ≤ s.re → s.re < 2 → ‖h s‖ ≤ M) {s : ℂ} (hs : 0 < s.re) : h s = h 1 := by
  have hpn : ∀ (n : ℕ) (s : ℂ), 0 < s.re → h (s + n) = h s := by
    intro n s hs
    induction n with
    | zero => simp
    | succ n ih =>
      have : 0 < (s + n).re := by simp; positivity
      rw [Nat.cast_succ, ← add_assoc, hp _ this, ih]
  let H : ℂ → ℂ := fun s => h (s + (⌈-s.re⌉₊ + 1 : ℕ))
  have hH : ∀ (s : ℂ) (m : ℕ), 0 < (s + m).re → H s = h (s + m) := by
    intro s m hm
    have h0 : 0 < (s + (⌈-s.re⌉₊ + 1 : ℕ)).re := by
      have := Nat.le_ceil (-s.re)
      simp; linarith
    have e1 := hpn m _ h0
    have e2 := hpn (⌈-s.re⌉₊ + 1) _ hm
    simp only [H]
    rw [← e1, ← e2]; congr 1; ring
  have hHd : Differentiable ℂ H := by
    intro s
    obtain ⟨m, hm⟩ := exists_nat_gt (-s.re)
    have hm' : 0 < (s + m).re := by simp; linarith
    have hopen : IsOpen {w : ℂ | 0 < w.re} := isOpen_lt continuous_const continuous_re
    have h1 : DifferentiableAt ℂ (fun w => h (w + m)) s :=
      DifferentiableAt.comp s (hd.differentiableAt (hopen.mem_nhds hm'))
        (differentiableAt_id.add_const _)
    refine h1.congr_of_eventuallyEq ?_
    have : ∀ᶠ w : ℂ in 𝓝 s, 0 < (w + m).re :=
      (hopen.preimage (continuous_id.add continuous_const)).mem_nhds hm'
    filter_upwards [this] with w hw using hH w m hw
  have hHp : ∀ s, H (s + 1) = H s := by
    intro s
    obtain ⟨m, hm⟩ := exists_nat_gt (-s.re)
    have hm' : 0 < (s + (m + 1 : ℕ)).re := by simp; linarith
    rw [hH s (m + 1) hm', hH (s + 1) m (by simp at hm' ⊢; linarith)]
    congr 1; push_cast; ring
  have hHb : ∀ s, ‖H s‖ ≤ M := by
    intro s
    have hz : ∀ (k : ℤ), H (s + k) = H s := fun k => by
      simpa using (show Function.Periodic H 1 from hHp).int_mul k s
    have h1 : 1 ≤ (s + ((1 - ⌊s.re⌋ : ℤ) : ℂ)).re := by
      have := Int.floor_le s.re
      simp; linarith
    have h2 : (s + ((1 - ⌊s.re⌋ : ℤ) : ℂ)).re < 2 := by
      have := Int.lt_floor_add_one s.re
      simp; linarith
    rw [← hz (1 - ⌊s.re⌋), hH _ 0 (by simpa using lt_of_lt_of_le one_pos h1)]
    simpa using hb _ h1 h2
  have hbd : Bornology.IsBounded (Set.range H) :=
    isBounded_iff_forall_norm_le.mpr ⟨M, by rintro _ ⟨s, rfl⟩; exact hHb s⟩
  have := hHd.apply_eq_apply_of_bounded hbd s 1
  rw [hH s 0 (by simpa using hs), hH 1 0 (by simp)] at this
  simpa using this

/-- `z ↦ (z;q)_∞` is entire for `‖q‖ < 1`. -/
theorem differentiable_pochInf {q : ℂ} (hq : ‖q‖ < 1) : Differentiable ℂ (pochInf q) := by
  intro z
  have e : pochInf q = fun z => ∑' n, eulerTerm q z n :=
    funext fun z => pochInf_eq_tsum_eulerTerm hq z
  rw [e]
  have hopen := Metric.isOpen_ball (x := (0 : ℂ)) (ε := ‖z‖ + 1)
  have hsum := summable_eulerTerm hq ((‖z‖ + 1 : ℝ) : ℂ)
  refine (differentiableOn_tsum_of_summable_norm hsum (fun n => ?_) hopen ?_).differentiableAt
    (hopen.mem_nhds (by simp))
  · unfold eulerTerm; fun_prop
  · intro n w hw
    have hw' : ‖w‖ ≤ ‖z‖ + 1 := by simpa using (mem_ball_zero_iff.mp hw).le
    have hpos : (0 : ℝ) ≤ ‖z‖ + 1 := by positivity
    simp only [eulerTerm, norm_div, norm_mul, norm_pow, norm_real, Real.norm_of_nonneg hpos]
    gcongr

variable {q : ℝ}

/-- The complex `q`-Gamma function `Γ_q(s) = (1 − q)^{1−s} (q;q)_∞ / (q^s;q)_∞`, `0 < q < 1`. -/
noncomputable def qGamma (q : ℝ) (s : ℂ) : ℂ :=
  ((1 - q : ℝ) : ℂ) ^ (1 - s) * (pochInf (q : ℂ) q / pochInf (q : ℂ) ((q : ℂ) ^ s))

/-- `1/Γ_q`, an entire function: `(1 − q)^{s−1} (q^s;q)_∞ / (q;q)_∞`. -/
noncomputable def qGammaInv (q : ℝ) (s : ℂ) : ℂ :=
  ((1 - q : ℝ) : ℂ) ^ (s - 1) * pochInf (q : ℂ) ((q : ℂ) ^ s) / pochInf (q : ℂ) q

theorem norm_q_lt (h0 : 0 < q) (h1 : q < 1) : ‖(q : ℂ)‖ < 1 := by
  rwa [norm_real, Real.norm_of_nonneg h0.le]

theorem norm_cpow_q (h0 : 0 < q) (s : ℂ) : ‖(q : ℂ) ^ s‖ = q ^ s.re :=
  norm_cpow_eq_rpow_re_of_pos h0 s

theorem norm_cpow_q_lt (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    ‖(q : ℂ) ^ s‖ < 1 := by
  rw [norm_cpow_q h0]; exact Real.rpow_lt_one h0.le h1 hs

theorem qGamma_mul_inv (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    qGamma q s * qGammaInv q s = 1 := by
  have a := pochInf_ne_zero (norm_q_lt h0 h1) (norm_q_lt h0 h1)
  have b := pochInf_ne_zero (norm_q_lt h0 h1) (norm_cpow_q_lt h0 h1 hs)
  have c : ((1 - q : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith)
  have d : ((1 - q : ℝ) : ℂ) ^ (1 - s) * ((1 - q : ℝ) : ℂ) ^ (s - 1) = 1 := by
    rw [← cpow_add _ _ c]; simp
  rw [qGamma, qGammaInv]
  field_simp
  linear_combination d

theorem qGammaInv_one (h0 : 0 < q) (h1 : q < 1) : qGammaInv q 1 = 1 := by
  have a := pochInf_ne_zero (norm_q_lt h0 h1) (norm_q_lt h0 h1)
  simp [qGammaInv, a]

/-- `1/Γ_q(s) = [s]_q · 1/Γ_q(s+1)`, `[s]_q = (1 − q^s)/(1 − q)`. -/
theorem qGammaInv_shift (h0 : 0 < q) (h1 : q < 1) (s : ℂ) :
    qGammaInv q s = (1 - (q : ℂ) ^ s) / (1 - q) * qGammaInv q (s + 1) := by
  have c : (1 - (q : ℂ)) ≠ 0 := by
    have : ((1 - q : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith)
    simpa using this
  have hq0 : (q : ℂ) ≠ 0 := ofReal_ne_zero.mpr h0.ne'
  have a := pochInf_ne_zero (norm_q_lt h0 h1) (norm_q_lt h0 h1)
  have e : ((1 - q : ℝ) : ℂ) ^ (s + 1 - 1) = ((1 - q : ℝ) : ℂ) ^ (s - 1) * (1 - q) := by
    rw [show s + 1 - 1 = (s - 1) + 1 by ring, cpow_add _ _ (by simpa using c), cpow_one]; simp
  rw [qGammaInv, qGammaInv, e, pochInf_shift (norm_q_lt h0 h1), cpow_add _ _ hq0, cpow_one]
  field_simp

theorem differentiable_qGammaInv (h0 : 0 < q) (h1 : q < 1) : Differentiable ℂ (qGammaInv q) := by
  have hq0 : (q : ℂ) ≠ 0 := ofReal_ne_zero.mpr h0.ne'
  have c : ((1 - q : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith)
  have d1 : Differentiable ℂ fun s : ℂ => ((1 - q : ℝ) : ℂ) ^ (s - 1) := fun s =>
    (differentiableAt_id.sub_const 1).const_cpow (Or.inl c)
  have d2 : Differentiable ℂ fun s : ℂ => (q : ℂ) ^ s := fun s =>
    differentiableAt_id.const_cpow (Or.inl hq0)
  exact (d1.mul ((differentiable_pochInf (norm_q_lt h0 h1)).comp d2)).div_const _

/-- `1/Γ_q` is bounded on `1 ≤ re s`, by its values in modulus on the closed unit disc. -/
theorem exists_bound_qGammaInv (h0 : 0 < q) (h1 : q < 1) :
    ∃ C : ℝ, ∀ s : ℂ, 1 ≤ s.re → ‖qGammaInv q s‖ ≤ C := by
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : ℂ) 1).exists_bound_of_continuousOn
    (differentiable_pochInf (norm_q_lt h0 h1)).continuous.continuousOn
  refine ⟨B / ‖pochInf (q : ℂ) q‖, fun s hs => ?_⟩
  have h2 : ‖((1 - q : ℝ) : ℂ) ^ (s - 1)‖ ≤ 1 := by
    rw [norm_cpow_eq_rpow_re_of_pos (by linarith)]
    exact Real.rpow_le_one (by linarith) (by linarith) (by simpa using hs)
  have h3 := hB ((q : ℂ) ^ s)
    (by simpa using (norm_cpow_q_lt h0 h1 (lt_of_lt_of_le one_pos hs)).le)
  rw [qGammaInv, norm_div, norm_mul]
  gcongr
  exact (mul_le_of_le_one_left (norm_nonneg _) h2).trans h3

/-- **The `q`-Wielandt theorem.** For `0 < q < 1`, a function holomorphic on `0 < re s` with
`f 1 = 1` and `f (s+1) = [s]_q f s`, bounded on the strip `1 ≤ re s < 2`, is `Γ_q`. -/
theorem q_wielandt (h0 : 0 < q) (h1 : q < 1) {f : ℂ → ℂ}
    (hd : DifferentiableOn ℂ f {s | 0 < s.re}) (hf1 : f 1 = 1)
    (hfe : ∀ s : ℂ, 0 < s.re → f (s + 1) = (1 - (q : ℂ) ^ s) / (1 - q) * f s) {M : ℝ}
    (hb : ∀ s : ℂ, 1 ≤ s.re → s.re < 2 → ‖f s‖ ≤ M) {s : ℂ} (hs : 0 < s.re) :
    f s = qGamma q s := by
  obtain ⟨C, hC⟩ := exists_bound_qGammaInv h0 h1
  have key := eq_const_of_periodic (h := fun s => f s * qGammaInv q s)
    (hd.mul (differentiable_qGammaInv h0 h1).differentiableOn)
    (fun s hs => by
      simp only
      rw [hfe s hs, qGammaInv_shift h0 h1 s]; ring)
    (M := M * C)
    (fun s h2 h3 => by
      rw [norm_mul]
      exact mul_le_mul (hb s h2 h3) (hC s h2) (norm_nonneg _)
        ((norm_nonneg _).trans (hb s h2 h3))) hs
  simp only [hf1, qGammaInv_one h0 h1, mul_one] at key
  have h4 := qGamma_mul_inv h0 h1 hs
  linear_combination qGamma q s * key - f s * h4

theorem qGamma_one (h0 : 0 < q) (h1 : q < 1) : qGamma q 1 = 1 := by
  have h := qGamma_mul_inv h0 h1 (s := 1) (by simp)
  rwa [qGammaInv_one h0 h1, mul_one] at h

theorem qGamma_eq_inv (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    qGamma q s = (qGammaInv q s)⁻¹ := eq_inv_of_mul_eq_one_left (qGamma_mul_inv h0 h1 hs)

theorem qGamma_add_one (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    qGamma q (s + 1) = (1 - (q : ℂ) ^ s) / (1 - q) * qGamma q s := by
  have h2 := qGamma_mul_inv h0 h1 hs
  have h3 := qGamma_mul_inv h0 h1 (s := s + 1) (by simp; linarith)
  rw [qGammaInv_shift h0 h1 s] at h2
  linear_combination (-(qGamma q (s + 1))) * h2 +
    (1 - (q : ℂ) ^ s) / (1 - q) * qGamma q s * h3

theorem differentiableOn_qGamma (h0 : 0 < q) (h1 : q < 1) :
    DifferentiableOn ℂ (qGamma q) {s | 0 < s.re} := by
  refine DifferentiableOn.congr (f := fun s => (qGammaInv q s)⁻¹) ?_
    fun s hs => qGamma_eq_inv h0 h1 hs
  exact (differentiable_qGammaInv h0 h1).differentiableOn.inv
    fun s hs => right_ne_zero_of_mul_eq_one (qGamma_mul_inv h0 h1 hs)

/-- `Γ_q` satisfies the boundedness hypothesis of `q_wielandt`. -/
theorem exists_bound_qGamma (h0 : 0 < q) (h1 : q < 1) :
    ∃ M : ℝ, ∀ s : ℂ, 1 ≤ s.re → s.re < 2 → ‖qGamma q s‖ ≤ M := by
  have hq := norm_q_lt h0 h1
  refine ⟨(1 - q) ^ (-1 : ℝ) * (‖pochInf (q : ℂ) q‖ * ∑' n, ‖recTerm (q : ℂ) q n‖),
    fun s hs hs2 => ?_⟩
  have hle : ‖(q : ℂ) ^ s‖ ≤ ‖(q : ℂ)‖ := by
    rw [norm_cpow_q h0, norm_real, Real.norm_of_nonneg h0.le]
    simpa using Real.rpow_le_rpow_of_exponent_ge h0 h1.le hs
  have h4 : (1 - q) ^ (1 - s).re ≤ (1 - q) ^ (-1 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_ge (by linarith) (by linarith) (by simp; linarith)
  rw [qGamma, norm_mul, norm_cpow_eq_rpow_re_of_pos (by linarith), div_eq_mul_inv, norm_mul]
  exact mul_le_mul h4 (mul_le_mul_of_nonneg_left (norm_inv_pochInf_le hq hq hle) (norm_nonneg _))
    (by positivity) (Real.rpow_nonneg (by linarith) _)

end MathlibExt.QGamma
