import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth.Expansion

/-!
# The Kashaev invariants of a torus knot grow at most like `n^{3/2}`

Let `J_n` be the coloured Jones polynomial of the torus knot `T(s,t)`, `1 < s < t` coprime, and `ζ_n = e^{2πi/n}`. For some `C` and all
large `n`, `1/2 ≤ |J_n(ζ_n)| ≤ C n^{3/2}`; so `(2π/n) log |J_n(ζ_n)|` has the limit `0`, which is the volume of the complement.

*Proof.* `e^{2πi c/n} J_n(ζ_n) = R_n + √(2st) n^{3/2} e^{-3πi/4} F_n` with `R_n → 1` (`kashaev_expansion`), and `F_n` depends only on `n`
modulo `4st`, so it takes finitely many values. This gives the upper bound. If `F_n = 0`, the absolute value is `|R_n|`, which is near
`1`; otherwise `|F_n|` is at least the smallest positive value, and the second term dominates. ∎

Archimedean step: T2 kashaev_growth
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones
open Complex Filter Topology
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- **The Kashaev invariants of a torus knot grow at most like `n^{3/2}` and do not tend to `0`; their exponential growth rate is `0`.**

Cited result: kashaev-tirkkonen2014 -/
theorem kashaev_growth (h : Good s t) {z : ℕ → ℂˣ} (hz : ∀ n, 0 < n → (z n : ℂ) = exp (2 * π * I / n)) :
    (∃ C : ℝ, ∀ᶠ n : ℕ in atTop, 1 / 2 ≤ ‖lev (z n) (torusJones s t n)‖ ∧ ‖lev (z n) (torusJones s t n)‖ ≤ C * (n : ℝ) ^ (3 / 2 : ℝ)) ∧
    Tendsto (fun n : ℕ => 2 * π / n * Real.log ‖lev (z n) (torusJones s t n)‖) atTop (𝓝 0) := by
  obtain ⟨R, hR, hE⟩ := kashaev_expansion h
  have hst : (0 : ℝ) < 2 * s * t := by
    have := h.one_lt; have := h.lt
    have : (0 : ℝ) < s := by exact_mod_cast (show 0 < s by omega)
    have : (0 : ℝ) < t := by exact_mod_cast (show 0 < t by omega)
    positivity
  have hP : 0 < 4 * s * t := by exact_mod_cast h.st_pos
  -- the finite sum depends only on `n` modulo `4st`
  have hmod : ∀ n, flatSum s t (n % (4 * s * t)) = flatSum s t n := fun n => by
    have hs : (s : ℂ) ≠ 0 := by have := h.one_lt; exact_mod_cast (show s ≠ 0 by omega)
    have ht : (t : ℂ) ≠ 0 := by have := h.lt; exact_mod_cast (show t ≠ 0 by omega)
    refine sum_congr rfl fun k _ => ?_
    congr 1
    refine exp_eq_exp_iff_exists_int.2 ⟨((n / (4 * s * t) : ℕ) * k ^ 2 : ℤ), ?_⟩
    have hn : (n : ℂ) = (n % (4 * s * t) : ℕ) + 4 * s * t * (n / (4 * s * t) : ℕ) := by exact_mod_cast (Nat.mod_add_div n (4 * s * t)).symm
    generalize n % (4 * s * t) = a at *
    generalize n / (4 * s * t) = b at *
    rw [hn]; push_cast; field_simp; ring
  set b := Real.sqrt (2 * s * t) with hb
  have hb0 : 0 < b := Real.sqrt_pos.2 hst
  -- the finitely many values of the finite sum
  set V : Finset ℝ := (range (4 * s * t)).image fun a => ‖flatSum s t a‖ with hV
  have hmem : ∀ n, ‖flatSum s t n‖ ∈ V := fun n => by
    rw [← hmod]; exact mem_image_of_mem _ (mem_range.2 (Nat.mod_lt _ hP))
  obtain ⟨v, hv0, hv⟩ : ∃ v : ℝ, 0 < v ∧ ∀ x ∈ V, 0 < x → v ≤ x := by
    rcases (V.filter (0 < ·)).eq_empty_or_nonempty with h1 | h1
    · exact ⟨1, one_pos, fun x hx hx0 => absurd (mem_filter.2 ⟨hx, hx0⟩) (by rw [h1]; exact notMem_empty x)⟩
    · exact ⟨_, (mem_filter.1 (min'_mem _ h1)).2, fun x hx hx0 => min'_le _ _ (mem_filter.2 ⟨hx, hx0⟩)⟩
  have hsum : ∀ n, ‖flatSum s t n‖ ≤ ∑ x ∈ V, x := fun n =>
    single_le_sum (f := fun x : ℝ => x) (fun x hx => by obtain ⟨a, -, rfl⟩ := mem_image.1 hx; exact norm_nonneg _) (hmem n)
  -- the absolute value of the second term
  have hph : ∀ x : ℝ, ‖exp (x * I)‖ = 1 := norm_exp_ofReal_mul_I
  have hn2 : ∀ n : ℕ, ‖(b : ℂ) * ((n : ℝ) ^ (3 / 2 : ℝ) : ℝ) * exp (-(3 * π / 4) * I) * flatSum s t n‖ =
      b * (n : ℝ) ^ (3 / 2 : ℝ) * ‖flatSum s t n‖ := fun n => by
    have h1 := hph (-(3 * π / 4))
    push_cast at h1
    rw [norm_mul, norm_mul, norm_mul, h1, mul_one, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg hb0.le,
      Real.norm_of_nonneg (by positivity)]
  have hn1 : ∀ n : ℕ, 0 < n → ‖lev (z n) (torusJones s t n)‖ =
      ‖R n + (b : ℂ) * ((n : ℝ) ^ (3 / 2 : ℝ) : ℝ) * exp (-(3 * π / 4) * I) * flatSum s t n‖ := fun n hn => by
    rw [← hE n hn (z n) (hz n hn), norm_mul]
    have h1 := hph (2 * π / n * (preExp s t 0 : ℚ))
    push_cast at h1
    rw [show (2 * π * I / n * ((preExp s t 0 : ℚ) : ℂ) : ℂ) = 2 * π / n * ((preExp s t 0 : ℚ) : ℂ) * I by ring, h1, one_mul]
  have hpow : Tendsto (fun n : ℕ => (n : ℝ) ^ (3 / 2 : ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop
  have hRn := hR.norm
  rw [norm_one] at hRn
  have key : ∀ᶠ n : ℕ in atTop, 1 / 2 ≤ ‖lev (z n) (torusJones s t n)‖ ∧
      ‖lev (z n) (torusJones s t n)‖ ≤ (2 + b * ∑ x ∈ V, x) * (n : ℝ) ^ (3 / 2 : ℝ) := by
    filter_upwards [eventually_gt_atTop 0, hRn.eventually (Icc_mem_nhds (show (1 / 2 : ℝ) < 1 by norm_num) one_lt_two),
      hpow.eventually (eventually_ge_atTop (3 / (b * v))), hpow.eventually (eventually_ge_atTop 1)] with n hn h1 h2 h3
    rw [hn1 n hn]
    have h4 := hn2 n
    set X := (b : ℂ) * ((n : ℝ) ^ (3 / 2 : ℝ) : ℝ) * exp (-(3 * π / 4) * I) * flatSum s t n with hX
    set p := (n : ℝ) ^ (3 / 2 : ℝ) with hp
    constructor
    · rcases (norm_nonneg (flatSum s t n)).eq_or_lt with h5 | h5
      · have : X = 0 := by rw [← norm_eq_zero, h4, ← h5, mul_zero]
        rw [this, add_zero]; exact h1.1
      · have h6 := hv _ (hmem n) h5
        have h7 : 3 ≤ ‖X‖ := by
          rw [h4]
          calc (3 : ℝ) = b * (3 / (b * v)) * v := by field_simp
            _ ≤ b * p * ‖flatSum s t n‖ := by gcongr
        have h8 := norm_sub_norm_le X (-R n)
        rw [norm_neg, sub_neg_eq_add, add_comm X] at h8
        linarith [h1.2]
    · refine (norm_add_le _ _).trans ?_
      rw [h4]
      have h5 : b * p * ‖flatSum s t n‖ ≤ b * p * ∑ x ∈ V, x := by gcongr; exact hsum n
      have h6 := h1.2
      nlinarith
  refine ⟨⟨_, key⟩, ?_⟩
  set C := 2 + b * ∑ x ∈ V, x with hC
  -- the logarithm
  have h1 : Tendsto (fun n : ℕ => 2 * π / (n : ℝ)) atTop (𝓝 0) := tendsto_const_div_atTop_nhds_zero_nat _
  have h2 : Tendsto (fun n : ℕ => Real.log n / (n : ℝ)) atTop (𝓝 0) := by
    have := (Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp tendsto_natCast_atTop_atTop
    exact this
  have h3 : Tendsto (fun n : ℕ => 2 * π / n * Real.log (1 / 2)) atTop (𝓝 0) := by simpa using h1.mul_const (Real.log (1 / 2))
  have h4 : Tendsto (fun n : ℕ => 2 * π / n * Real.log C + 3 * π * (Real.log n / n)) atTop (𝓝 0) := by
    simpa using (h1.mul_const (Real.log C)).add (h2.const_mul (3 * π))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h3 h4 ?_ ?_
  · filter_upwards [key] with n hn
    exact mul_le_mul_of_nonneg_left (Real.log_le_log (by norm_num) hn.1) (by positivity)
  · filter_upwards [key, eventually_gt_atTop 0] with n hn hn0
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn0
    have hp : 0 < (n : ℝ) ^ (3 / 2 : ℝ) := by positivity
    have hCp : 0 < C := by
      by_contra h5
      have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 h5) hp.le
      linarith [hn.1, hn.2]
    calc 2 * π / n * Real.log ‖lev (z n) (torusJones s t n)‖ ≤ 2 * π / n * Real.log (C * (n : ℝ) ^ (3 / 2 : ℝ)) :=
          mul_le_mul_of_nonneg_left (Real.log_le_log (by linarith [hn.1]) hn.2) (by positivity)
      _ = 2 * π / n * Real.log C + 3 * π * (Real.log n / n) := by
          rw [Real.log_mul hCp.ne' hp.ne', Real.log_rpow hn']; field_simp

end QOU.MassTheory.CrewPartialTheta
