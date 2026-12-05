import Mathlib.Analysis.Complex.PhragmenLindelof
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Complex.Convex

/-!
# Carlson's theorem

**Theorem** (Carlson 1914; Boas, *Entire functions*, Thm 9.2.1; Titchmarsh, *Theory of
functions*, §5.81). Let `F` be holomorphic on `Re z > 0`, continuous on `Re z ≥ 0`, with
`‖F z‖ ≤ C e^{τ‖z‖}` there for some `τ < π`, and `F n = 0` for every `n ∈ ℕ`. Then `F = 0` on
`Re z ≥ 0` (`carlson`).

Proof, from Mathlib's Phragmén–Lindelöf principle (`PhragmenLindelof.eq_zero_on_right_half_plane_of_superexponential_decay`):

1. Shift: `f w = F (w + 1)` is holomorphic on `Re w > −1`, so on a neighbourhood of the closed
   half-plane, and vanishes on `ℕ`.
2. Divide by `sin (π w)`: `quot f` is `f / sin (π ·)` with its removable values at the
   integers filled in (`differentiableAt_quot`, via `dslope`). From
   `‖sin z‖² = sin² (re z) + sinh² (im z)` (`norm_sin_sq`): for `|im w| ≥ 1`,
   `‖quot f w‖ ≤ 4C e^{τ‖w‖} e^{−π|im w|}` (`norm_quot_far`); near the real axis the maximum
   modulus principle on the rectangles `[n − ½, n + ½] × [−1, 1]`, whose boundary has
   `‖sin (π w)‖ ≥ 1`, gives `‖quot f w‖ ≤ C e^{τ(‖w‖+2)}` (`norm_quot_near`).
3. Multiply by `exp (−κ (1 + w) log (1 + w))`, `κ = 2(π − τ)/π`. On the closed half-plane its
   modulus is at most `e^{(π − τ)|im w|}` (`norm_M_le`), which cancels the decay
   `e^{−(π−τ)|y|}` of `quot f` on the imaginary axis and keeps exponential type, while on the
   positive real axis it decays like `e^{−κ x log x}`, faster than every exponential.
4. Phragmén–Lindelöf then gives zero; divide back, and pass from `Re ≥ 1` to `Re ≥ 0` by the
   identity theorem and continuity.

Archimedean step: T1 QOU.Transcendental.Zeta.CarlsonTheorem.carlson
(uniqueness of a type-`< π` interpolation from its values on `ℕ`; proved here from
Phragmén–Lindelöf, not assumed).

Sorry-free, axiom-free.
-/

open Complex Filter Topology Set Asymptotics Bornology

namespace QOU.Transcendental.Zeta.CarlsonTheorem


theorem norm_sin_sq (z : ℂ) : ‖sin z‖ ^ 2 = Real.sin z.re ^ 2 + Real.sinh z.im ^ 2 := by
  have h : sin z = ((Real.sin z.re * Real.cosh z.im : ℝ) : ℂ) +
      ((Real.cos z.re * Real.sinh z.im : ℝ) : ℂ) * I := by
    conv_lhs => rw [← re_add_im z]
    rw [sin_add_mul_I]
    push_cast
    ring
  rw [h, Complex.sq_norm, normSq_add_mul_I]
  have h1 := Real.cosh_sq z.im
  have h2 := Real.sin_sq_add_cos_sq z.re
  linear_combination (Real.sin z.re ^ 2) * h1 + (Real.sinh z.im ^ 2) * h2

theorem abs_sinh_im_le (z : ℂ) : |Real.sinh z.im| ≤ ‖sin z‖ := by
  refine (sq_le_sq₀ (abs_nonneg _) (norm_nonneg _)).1 ?_
  rw [sq_abs, norm_sin_sq]
  nlinarith [sq_nonneg (Real.sin z.re)]

theorem one_le_norm_sin_of_re {z : ℂ} (h : Real.sin z.re ^ 2 = 1) : 1 ≤ ‖sin z‖ := by
  refine (sq_le_sq₀ zero_le_one (norm_nonneg _)).1 ?_
  rw [norm_sin_sq, h, one_pow]
  nlinarith [sq_nonneg (Real.sinh z.im)]

theorem one_le_norm_sin_of_im {z : ℂ} (h : 1 ≤ |z.im|) : 1 ≤ ‖sin z‖ := by
  refine le_trans ?_ (abs_sinh_im_le z)
  rw [Real.abs_sinh]
  have := Real.self_le_sinh_iff.2 (abs_nonneg z.im)
  linarith

theorem exp_div_four_le_sinh {t : ℝ} (ht : 1 ≤ t) : Real.exp t / 4 ≤ Real.sinh t := by
  rw [Real.sinh_eq]
  have h1 : 2 ≤ Real.exp t := by linarith [Real.add_one_le_exp t]
  have h2 : Real.exp (-t) * Real.exp t = 1 := by rw [← Real.exp_add]; simp
  nlinarith [Real.exp_pos (-t)]

/-- `S w = sin (π w)`. -/
noncomputable def S (w : ℂ) : ℂ := sin (↑Real.pi * w)

theorem S_im (w : ℂ) : (↑Real.pi * w).im = Real.pi * w.im := by simp
theorem S_re (w : ℂ) : (↑Real.pi * w).re = Real.pi * w.re := by simp

theorem norm_S_ge {w : ℂ} (h : 1 ≤ |w.im|) : Real.exp (Real.pi * |w.im|) / 4 ≤ ‖S w‖ := by
  refine le_trans ?_ (abs_sinh_im_le _)
  rw [S_im, Real.abs_sinh, abs_mul, abs_of_pos Real.pi_pos]
  apply exp_div_four_le_sinh
  nlinarith [Real.two_le_pi]

theorem S_eq_zero_iff {w : ℂ} : S w = 0 ↔ ∃ k : ℤ, w = k := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := Complex.sin_eq_zero_iff.1 h
    refine ⟨k, ?_⟩
    have hpi : (↑Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    apply mul_left_cancel₀ hpi
    rw [hk]; ring
  · rintro ⟨k, rfl⟩
    rw [S, mul_comm]; exact Complex.sin_int_mul_pi k

theorem eventually_S_ne (k : ℤ) : ∀ᶠ z in 𝓝 (k : ℂ), z ≠ (k : ℂ) → S z ≠ 0 := by
  filter_upwards [Metric.ball_mem_nhds (k : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)] with z hz hzk hS
  obtain ⟨m, rfl⟩ := S_eq_zero_iff.1 hS
  rw [Metric.mem_ball, Complex.dist_eq, ← Int.cast_sub, Complex.norm_intCast] at hz
  have hmk : m - k ≠ 0 := fun h => hzk (by rw [sub_eq_zero.1 h])
  have : (1 : ℝ) ≤ |((m - k : ℤ) : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hmk
  linarith

theorem hasDerivAt_S (w : ℂ) : HasDerivAt S (cos (↑Real.pi * w) * (↑Real.pi * 1)) w :=
  ((hasDerivAt_id w).const_mul (↑Real.pi : ℂ)).csin

theorem differentiable_S : Differentiable ℂ S := fun w => (hasDerivAt_S w).differentiableAt

/-- `f / sin(πz)`, with the removable values at the integers filled in. -/
noncomputable def quot (f : ℂ → ℂ) (w : ℂ) : ℂ :=
  if S w = 0 then deriv f w / (cos (↑Real.pi * w) * (↑Real.pi * 1)) else f w / S w

theorem differentiableAt_quot {f : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (hf : DifferentiableOn ℂ f U) (h0 : ∀ k : ℤ, (k : ℂ) ∈ U → f k = 0) {w : ℂ} (hw : w ∈ U) :
    DifferentiableAt ℂ (quot f) w := by
  by_cases hs : S w = 0
  · obtain ⟨k, rfl⟩ := S_eq_zero_iff.1 hs
    have hk : f k = 0 := h0 k hw
    have hd1 : DifferentiableAt ℂ (dslope f (k : ℂ)) k :=
      ((differentiableOn_dslope (hU.mem_nhds hw)).2 hf).differentiableAt (hU.mem_nhds hw)
    have hd2 : DifferentiableAt ℂ (dslope S (k : ℂ)) k :=
      ((differentiableOn_dslope univ_mem).2 differentiable_S.differentiableOn).differentiableAt
        univ_mem
    have hg2k : dslope S (k : ℂ) k = cos (↑Real.pi * k) * (↑Real.pi * 1) := by
      rw [dslope_same, (hasDerivAt_S _).deriv]
    have hcos : cos (↑Real.pi * (k : ℂ)) ≠ 0 := by
      intro hc
      have := sin_sq_add_cos_sq (↑Real.pi * (k : ℂ))
      rw [show sin (↑Real.pi * (k : ℂ)) = S k from rfl, hs, hc] at this
      norm_num at this
    have hne : dslope S (k : ℂ) k ≠ 0 := by
      rw [hg2k]; exact mul_ne_zero hcos (by simp [Real.pi_ne_zero])
    have heq : quot f =ᶠ[𝓝 (k : ℂ)] fun z => dslope f k z / dslope S k z := by
      filter_upwards [eventually_S_ne k] with z hz
      by_cases hzk : z = k
      · subst hzk
        simp only [quot, hs, if_true, dslope_same, (hasDerivAt_S _).deriv]
      · have hsz := hz hzk
        have hsub : z - k ≠ 0 := sub_ne_zero.2 hzk
        simp only [quot, hsz, if_false, dslope_of_ne _ hzk, slope_def_field, hk, hs, sub_zero]
        field_simp
    exact (hd1.div hd2 hne).congr_of_eventuallyEq heq
  · have hfw : DifferentiableAt ℂ f w := hf.differentiableAt (hU.mem_nhds hw)
    have heq : quot f =ᶠ[𝓝 w] fun z => f z / S z := by
      filter_upwards [(differentiable_S w).continuousAt.eventually_ne hs] with z hz
      simp [quot, hz]
    exact (hfw.div (differentiable_S w) hs).congr_of_eventuallyEq heq


section Bounds
variable {f : ℂ → ℂ} {C τ : ℝ}

theorem quot_eq_of_ne {w : ℂ} (h : S w ≠ 0) : quot f w = f w / S w := by simp [quot, h]

theorem norm_quot_far (hb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C * Real.exp (τ * ‖w‖)) (hC : 0 ≤ C)
    {w : ℂ} (hre : -1 ≤ w.re) (him : 1 ≤ |w.im|) :
    ‖quot f w‖ ≤ 4 * C * Real.exp (τ * ‖w‖) * Real.exp (-(Real.pi * |w.im|)) := by
  have hS := norm_S_ge him
  have hpos : 0 < ‖S w‖ := lt_of_lt_of_le (by positivity) hS
  rw [quot_eq_of_ne (norm_pos_iff.1 hpos), norm_div, div_le_iff₀ hpos]
  calc ‖f w‖ ≤ C * Real.exp (τ * ‖w‖) := hb w hre
    _ = 4 * C * Real.exp (τ * ‖w‖) * Real.exp (-(Real.pi * |w.im|)) *
          (Real.exp (Real.pi * |w.im|) / 4) := by
        rw [Real.exp_neg]; field_simp
    _ ≤ _ := by gcongr

theorem sin_sq_half (n : ℤ) (s : ℝ) (hs : s = 1 / 2 ∨ s = -1 / 2) :
    Real.sin (Real.pi * (n + s)) ^ 2 = 1 := by
  have hc : Real.cos (Real.pi * (n + s)) = 0 := by
    rcases hs with rfl | rfl
    · rw [show Real.pi * (n + 1 / 2) = n * Real.pi + Real.pi / 2 by ring, Real.cos_add_pi_div_two,
        Real.sin_int_mul_pi, neg_zero]
    · rw [show Real.pi * (n + -1 / 2) = n * Real.pi - Real.pi / 2 by ring,
        Real.cos_sub_pi_div_two, Real.sin_int_mul_pi]
  have := Real.sin_sq_add_cos_sq (Real.pi * (n + s))
  rw [hc] at this; linarith

theorem norm_quot_near (hb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C * Real.exp (τ * ‖w‖))
    (hC : 0 ≤ C) (hτ : 0 ≤ τ) (hf : DifferentiableOn ℂ (quot f) {w : ℂ | -1 < w.re})
    {z : ℂ} (hre : 0 ≤ z.re) (him : |z.im| ≤ 1) :
    ‖quot f z‖ ≤ C * Real.exp (τ * (‖z‖ + 2)) := by
  set n : ℤ := round z.re with hn
  have hround : |z.re - n| ≤ 1 / 2 := abs_sub_round z.re
  have hr1 := abs_le.1 hround
  have hn0 : (0 : ℝ) ≤ n := by
    have h1 : (-1 : ℝ) < n := by linarith
    have h2 : (-1 : ℤ) < n := by exact_mod_cast h1
    exact_mod_cast (show (0 : ℤ) ≤ n by omega)
  have hab : (n : ℝ) - 1 / 2 < n + 1 / 2 := by linarith
  have h11 : (-1 : ℝ) < 1 := by norm_num
  have hcl : closure (Ioo ((n : ℝ) - 1 / 2) (n + 1 / 2) ×ℂ Ioo (-1 : ℝ) 1) ⊆
      {w : ℂ | -1 < w.re} := by
    rw [closure_reProdIm, closure_Ioo hab.ne, closure_Ioo h11.ne]
    intro w hw
    simp only [mem_reProdIm, mem_Icc] at hw
    show -1 < w.re
    linarith [hw.1.1]
  have hd : DiffContOnCl ℂ (quot f) (Ioo ((n : ℝ) - 1 / 2) (n + 1 / 2) ×ℂ Ioo (-1 : ℝ) 1) :=
    (hf.mono hcl).diffContOnCl
  refine norm_le_of_forall_mem_frontier_norm_le ((Metric.isBounded_Ioo _ _).reProdIm (Metric.isBounded_Ioo _ _))
    hd (fun w hw => ?_) ?_
  · rw [frontier_reProdIm, closure_Ioo hab.ne, frontier_Ioo h11, closure_Ioo h11.ne,
      frontier_Ioo hab] at hw
    have key : (n : ℝ) - 1 / 2 ≤ w.re ∧ w.re ≤ n + 1 / 2 ∧ |w.im| ≤ 1 ∧ 1 ≤ ‖S w‖ := by
      rcases hw with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · simp only [mem_preimage, mem_Icc, mem_insert_iff, mem_singleton_iff] at h1 h2
        have him1 : |w.im| = 1 := by rcases h2 with h | h <;> simp [h]
        refine ⟨h1.1, h1.2, him1.le, ?_⟩
        apply one_le_norm_sin_of_im
        rw [S_im, abs_mul, abs_of_pos Real.pi_pos, him1]
        linarith [Real.two_le_pi]
      · simp only [mem_preimage, mem_Icc, mem_insert_iff, mem_singleton_iff] at h1 h2
        refine ⟨by rcases h1 with h | h <;> linarith, by rcases h1 with h | h <;> linarith,
          abs_le.2 ⟨h2.1, h2.2⟩, ?_⟩
        apply one_le_norm_sin_of_re
        rw [S_re]
        rcases h1 with h | h
        · rw [h, show (n : ℝ) - 1 / 2 = n + (-1 / 2) by ring]
          exact sin_sq_half n _ (Or.inr rfl)
        · rw [h]; exact sin_sq_half n _ (Or.inl rfl)
    obtain ⟨k1, k2, k3, k4⟩ := key
    have hS0 : S w ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le one_pos k4)
    have hwre : -1 ≤ w.re := by linarith
    have hwn : ‖w‖ ≤ ‖z‖ + 2 := by
      have := norm_le_abs_re_add_abs_im w
      have h1 : |w.re| ≤ n + 1 / 2 := abs_le.2 ⟨by linarith, k2⟩
      have h2 : (n : ℝ) ≤ ‖z‖ + 1 / 2 := by linarith [re_le_norm z]
      linarith
    rw [quot_eq_of_ne hS0, norm_div]
    calc ‖f w‖ / ‖S w‖ ≤ ‖f w‖ := div_le_self (norm_nonneg _) k4
      _ ≤ C * Real.exp (τ * ‖w‖) := hb w hwre
      _ ≤ C * Real.exp (τ * (‖z‖ + 2)) := by gcongr
  · rw [closure_reProdIm, closure_Ioo hab.ne, closure_Ioo h11.ne]
    exact ⟨⟨by linarith, by linarith⟩, abs_le.1 him⟩

end Bounds


section Main

/-- `X w = (1 + w) log (1 + w)`. -/
noncomputable def X (w : ℂ) : ℂ := (1 + w) * log (1 + w)

theorem X_re (w : ℂ) :
    (X w).re = (1 + w.re) * Real.log ‖1 + w‖ - w.im * arg (1 + w) := by
  simp [X, mul_re, log_re, log_im]

theorem neg_X_re_le {w : ℂ} (hw : 0 ≤ w.re) : -(X w).re ≤ Real.pi / 2 * |w.im| := by
  rw [X_re]
  have hre : 0 < (1 + w).re := by simp; linarith
  have h1 : 0 ≤ (1 + w.re) * Real.log ‖1 + w‖ := by
    apply mul_nonneg (by linarith)
    apply Real.log_nonneg
    calc (1 : ℝ) ≤ |(1 + w).re| := by
          rw [abs_of_pos hre]; simp; linarith
      _ ≤ ‖1 + w‖ := abs_re_le_norm _
  have h2 : |arg (1 + w)| ≤ Real.pi / 2 := (abs_arg_lt_pi_div_two_iff.2 (Or.inl hre)).le
  have h3 : w.im * arg (1 + w) ≤ |w.im| * (Real.pi / 2) := by
    calc w.im * arg (1 + w) ≤ |w.im * arg (1 + w)| := le_abs_self _
      _ = |w.im| * |arg (1 + w)| := abs_mul _ _
      _ ≤ |w.im| * (Real.pi / 2) := by gcongr
  linarith

theorem norm_M (κ : ℝ) (w : ℂ) : ‖exp (-(κ : ℂ) * X w)‖ = Real.exp (-(κ * (X w).re)) := by
  rw [norm_exp]; simp [mul_re]

theorem norm_M_le {κ : ℝ} (hκ : 0 ≤ κ) {w : ℂ} (hw : 0 ≤ w.re) :
    ‖exp (-(κ : ℂ) * X w)‖ ≤ Real.exp (κ * (Real.pi / 2) * |w.im|) := by
  rw [norm_M]
  apply Real.exp_le_exp.2
  have := neg_X_re_le hw
  nlinarith

theorem X_re_ofReal {x : ℝ} (hx : 0 ≤ x) : (X x).re = (1 + x) * Real.log (1 + x) := by
  rw [X_re]
  simp only [ofReal_re, ofReal_im, zero_mul, sub_zero]
  rw [show (1 : ℂ) + x = ((1 + x : ℝ) : ℂ) by push_cast; ring, Complex.norm_of_nonneg (by linarith)]

theorem differentiableAt_M (κ : ℝ) {w : ℂ} (hw : -1 < w.re) :
    DifferentiableAt ℂ (fun w => exp (-(κ : ℂ) * X w)) w := by
  have hslit : 1 + w ∈ slitPlane := by
    rw [mem_slitPlane_iff]; left; simp; linarith
  have h1 : DifferentiableAt ℂ (fun w : ℂ => 1 + w) w :=
    (differentiableAt_const _).add differentiableAt_id
  exact ((differentiableAt_const _).mul (h1.mul (h1.clog hslit))).cexp

theorem carlson_shifted {f : ℂ → ℂ} {C τ : ℝ} (hC : 0 ≤ C) (hτ0 : 0 ≤ τ) (hτ : τ < Real.pi)
    (hf : DifferentiableOn ℂ f {w | -1 < w.re})
    (hb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C * Real.exp (τ * ‖w‖))
    (h0 : ∀ n : ℕ, f n = 0) : ∀ w : ℂ, 0 ≤ w.re → f w = 0 := by
  set a := Real.pi - τ with ha
  have ha0 : 0 < a := by linarith
  set κ := 2 * a / Real.pi with hκ
  have hκ0 : 0 < κ := by positivity
  have hκa : κ * (Real.pi / 2) = a := by rw [hκ]; field_simp
  have hopen : IsOpen {w : ℂ | -1 < w.re} := isOpen_lt continuous_const continuous_re
  have h0' : ∀ k : ℤ, (k : ℂ) ∈ {w : ℂ | -1 < w.re} → f k = 0 := by
    intro k hk
    simp only [mem_setOf_eq, intCast_re] at hk
    have hk0 : (0 : ℤ) ≤ k := by
      have : (-1 : ℤ) < k := by exact_mod_cast hk
      omega
    have := h0 k.toNat
    rwa [show ((k.toNat : ℕ) : ℂ) = (k : ℂ) by exact_mod_cast Int.toNat_of_nonneg hk0] at this
  have hq : DifferentiableOn ℂ (quot f) {w | -1 < w.re} := fun w hw =>
    (differentiableAt_quot hopen hf h0' hw).differentiableWithinAt
  set ψ : ℂ → ℂ := fun w => quot f w * exp (-(κ : ℂ) * X w) with hψ
  have hψd : DifferentiableOn ℂ ψ {w | -1 < w.re} := fun w hw =>
    (hq w hw).mul (differentiableAt_M κ hw).differentiableWithinAt
  have hcl : closure {z : ℂ | 0 < z.re} ⊆ {w : ℂ | -1 < w.re} := by
    rw [closure_setOf_lt_re]
    intro w hw
    simp only [mem_setOf_eq] at hw ⊢
    linarith
  have hd : DiffContOnCl ℂ ψ {z | 0 < z.re} := (hψd.mono hcl).diffContOnCl
  set A := 4 * C + C * Real.exp (2 * τ) with hA
  have hA0 : 0 ≤ A := by have := Real.exp_pos (2 * τ); rw [hA]; positivity
  have hqb : ∀ z : ℂ, 0 ≤ z.re → ‖quot f z‖ ≤ A * Real.exp (τ * ‖z‖) := by
    intro z hz
    rcases le_or_gt 1 |z.im| with h | h
    · have h1 := norm_quot_far hb hC (by linarith : -1 ≤ z.re) h
      have e : Real.exp (-(Real.pi * |z.im|)) ≤ 1 :=
        Real.exp_le_one_iff.2 (by have := abs_nonneg z.im; nlinarith [Real.pi_pos])
      calc ‖quot f z‖ ≤ 4 * C * Real.exp (τ * ‖z‖) * Real.exp (-(Real.pi * |z.im|)) := h1
        _ ≤ 4 * C * Real.exp (τ * ‖z‖) * 1 := by gcongr
        _ ≤ A * Real.exp (τ * ‖z‖) := by
          rw [mul_one]
          apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
          rw [hA]; have := Real.exp_pos (2 * τ); nlinarith
    · have h1 := norm_quot_near hb hC hτ0 hq hz h.le
      calc ‖quot f z‖ ≤ C * Real.exp (τ * (‖z‖ + 2)) := h1
        _ = C * Real.exp (2 * τ) * Real.exp (τ * ‖z‖) := by
          rw [show τ * (‖z‖ + 2) = τ * ‖z‖ + 2 * τ by ring, Real.exp_add]; ring
        _ ≤ A * Real.exp (τ * ‖z‖) := by
          apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
          rw [hA]; linarith
  have hexp : ∃ c < (2 : ℝ), ∃ B,
      ψ =O[cobounded ℂ ⊓ 𝓟 {z | 0 < z.re}] fun z => Real.exp (B * ‖z‖ ^ c) := by
    refine ⟨1, one_lt_two, Real.pi, IsBigO.of_bound A ?_⟩
    refine eventually_inf_principal.2 (Eventually.of_forall fun z hz => ?_)
    have hz' : 0 ≤ z.re := le_of_lt hz
    rw [Real.rpow_one, Real.norm_of_nonneg (Real.exp_pos _).le]
    simp only [hψ, norm_mul]
    have h1 := hqb z hz'
    have h2 := norm_M_le hκ0.le hz'
    have h3 : Real.exp (κ * (Real.pi / 2) * |z.im|) ≤ Real.exp (a * ‖z‖) := by
      rw [hκa]; gcongr; exact abs_im_le_norm z
    calc ‖quot f z‖ * ‖exp (-(κ : ℂ) * X z)‖
        ≤ (A * Real.exp (τ * ‖z‖)) * Real.exp (a * ‖z‖) :=
          mul_le_mul h1 (h2.trans h3) (norm_nonneg _) (mul_nonneg hA0 (Real.exp_pos _).le)
      _ = A * Real.exp (Real.pi * ‖z‖) := by
          rw [mul_assoc, ← Real.exp_add, ha]; ring_nf
  have hre : SuperpolynomialDecay atTop Real.exp (fun x : ℝ => ‖ψ x‖) := by
    intro n
    have hlim : Tendsto (fun x : ℝ => A * Real.exp (-x)) atTop (𝓝 0) := by
      simpa using (Real.tendsto_exp_neg_atTop_nhds_zero).const_mul A
    refine squeeze_zero' (Eventually.of_forall fun x => by positivity) ?_ hlim
    set X0 := Real.exp ((n + τ + 1) / κ)
    filter_upwards [eventually_ge_atTop (max X0 1)] with x hx
    have hx1 : 1 ≤ x := le_trans (le_max_right _ _) hx
    have hx0 : 0 ≤ x := by linarith
    have hlog : (n + τ + 1) / κ ≤ Real.log (1 + x) := by
      rw [Real.le_log_iff_exp_le (by linarith)]
      linarith [le_max_left X0 1]
    have hlog' : n + τ + 1 ≤ κ * Real.log (1 + x) := (div_le_iff₀' hκ0).1 hlog
    have hL0 : 0 ≤ Real.log (1 + x) := Real.log_nonneg (by linarith)
    have hq' := hqb x (by simp [hx0])
    rw [Complex.norm_of_nonneg hx0] at hq'
    have hM : ‖exp (-(κ : ℂ) * X x)‖ = Real.exp (-(κ * ((1 + x) * Real.log (1 + x)))) := by
      rw [norm_M, X_re_ofReal hx0]
    simp only [hψ, norm_mul]
    rw [hM]
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    calc Real.exp x ^ n * (‖quot f x‖ * Real.exp (-(κ * ((1 + x) * Real.log (1 + x)))))
        ≤ Real.exp x ^ n * (A * Real.exp (τ * x) *
            Real.exp (-(κ * ((1 + x) * Real.log (1 + x))))) := by gcongr
      _ = A * Real.exp (n * x + τ * x - κ * ((1 + x) * Real.log (1 + x))) := by
          rw [← Real.exp_nat_mul, sub_eq_add_neg, Real.exp_add, Real.exp_add]; ring
      _ ≤ A * Real.exp (-x) := by
          gcongr
          nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ 1 + x) (sub_nonneg.2 hlog')]
  have him : ∃ D, ∀ y : ℝ, ‖ψ (y * I)‖ ≤ D := by
    refine ⟨4 * C + C * Real.exp (3 * τ + a), fun y => ?_⟩
    have hre0 : (0 : ℝ) ≤ ((y : ℂ) * I).re := by simp
    have hyim : ((y : ℂ) * I).im = y := by simp
    have hyn : ‖(y : ℂ) * I‖ = |y| := by simp
    simp only [hψ, norm_mul]
    have hM := norm_M_le hκ0.le hre0
    rw [hyim, hκa] at hM
    have hCe : 0 ≤ C * Real.exp (3 * τ + a) := mul_nonneg hC (Real.exp_pos _).le
    rcases le_or_gt 1 |y| with h | h
    · have hq1 := norm_quot_far hb hC (by linarith : -1 ≤ ((y : ℂ) * I).re) (by rwa [hyim])
      rw [hyim, hyn] at hq1
      have e1 : Real.exp (τ * |y|) * Real.exp (-(Real.pi * |y|)) * Real.exp (a * |y|) = 1 := by
        rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_zero]; congr 1; rw [ha]; ring
      calc ‖quot f (↑y * I)‖ * ‖exp (-(κ : ℂ) * X (↑y * I))‖
          ≤ (4 * C * Real.exp (τ * |y|) * Real.exp (-(Real.pi * |y|))) * Real.exp (a * |y|) :=
            mul_le_mul hq1 hM (norm_nonneg _) (by
              have := Real.exp_pos (τ * |y|); have := Real.exp_pos (-(Real.pi * |y|)); positivity)
        _ = 4 * C * (Real.exp (τ * |y|) * Real.exp (-(Real.pi * |y|)) * Real.exp (a * |y|)) := by
            ring
        _ = 4 * C := by rw [e1, mul_one]
        _ ≤ _ := by linarith
    · have hq2 := norm_quot_near hb hC hτ0 hq hre0 (by rw [hyim]; exact h.le)
      rw [hyn] at hq2
      have hy0 := abs_nonneg y
      calc ‖quot f (↑y * I)‖ * ‖exp (-(κ : ℂ) * X (↑y * I))‖
          ≤ C * Real.exp (τ * (|y| + 2)) * Real.exp (a * |y|) :=
            mul_le_mul hq2 hM (norm_nonneg _) (mul_nonneg hC (Real.exp_pos _).le)
        _ ≤ C * Real.exp (3 * τ) * Real.exp a := by
            have e1 : Real.exp (τ * (|y| + 2)) ≤ Real.exp (3 * τ) := Real.exp_le_exp.2 (by nlinarith)
            have e2 : Real.exp (a * |y|) ≤ Real.exp a := Real.exp_le_exp.2 (by nlinarith)
            exact mul_le_mul (mul_le_mul_of_nonneg_left e1 hC) e2 (Real.exp_pos _).le
              (mul_nonneg hC (Real.exp_pos _).le)
        _ = C * Real.exp (3 * τ + a) := by rw [Real.exp_add]; ring
        _ ≤ _ := by linarith
  have hzero :=
    PhragmenLindelof.eq_zero_on_right_half_plane_of_superexponential_decay hd hexp hre him
  intro w hw
  have hψw : ψ w = 0 := hzero hw
  have hqw : quot f w = 0 := by
    simp only [hψ] at hψw
    exact (mul_eq_zero.1 hψw).resolve_right (exp_ne_zero _)
  by_cases hS : S w = 0
  · obtain ⟨k, rfl⟩ := S_eq_zero_iff.1 hS
    exact h0' k (by simp only [mem_setOf_eq] at hw ⊢; linarith)
  · rw [quot_eq_of_ne hS, div_eq_zero_iff] at hqw
    exact hqw.resolve_right hS

theorem carlson (F : ℂ → ℂ) (τ : ℝ) (hτ : τ < Real.pi)
    (hd : DifferentiableOn ℂ F {z | 0 < z.re}) (hc : ContinuousOn F {z | 0 ≤ z.re})
    (ht : ∃ C : ℝ, ∀ z : ℂ, 0 ≤ z.re → ‖F z‖ ≤ C * Real.exp (τ * ‖z‖))
    (h0 : ∀ n : ℕ, F n = 0) : ∀ z : ℂ, 0 ≤ z.re → F z = 0 := by
  obtain ⟨C, hC⟩ := ht
  set τ' := max τ 0
  have hτ'0 : 0 ≤ τ' := le_max_right _ _
  have hτ' : τ' < Real.pi := max_lt hτ Real.pi_pos
  set C' := |C| * Real.exp τ'
  have hC'0 : 0 ≤ C' := by positivity
  have hopen0 : IsOpen {z : ℂ | 0 < z.re} := isOpen_lt continuous_const continuous_re
  set f : ℂ → ℂ := fun w => F (w + 1) with hfdef
  have hfd : DifferentiableOn ℂ f {w | -1 < w.re} := by
    intro w hw
    have hw' : w + 1 ∈ {z : ℂ | 0 < z.re} := by
      simp only [mem_setOf_eq, add_re, one_re] at hw ⊢; linarith
    exact ((hd.differentiableAt (hopen0.mem_nhds hw')).comp w
      (differentiableAt_id.add_const 1)).differentiableWithinAt
  have hfb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C' * Real.exp (τ' * ‖w‖) := by
    intro w hw
    have h1 := hC (w + 1) (by simp only [add_re, one_re]; linarith)
    have h2 : ‖w + 1‖ ≤ ‖w‖ + 1 := by simpa using norm_add_le w 1
    calc ‖f w‖ = ‖F (w + 1)‖ := rfl
      _ ≤ C * Real.exp (τ * ‖w + 1‖) := h1
      _ ≤ |C| * Real.exp (τ * ‖w + 1‖) :=
          mul_le_mul_of_nonneg_right (le_abs_self C) (Real.exp_pos _).le
      _ ≤ |C| * Real.exp (τ' * (‖w‖ + 1)) := by
          refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (abs_nonneg C)
          calc τ * ‖w + 1‖ ≤ τ' * ‖w + 1‖ :=
                mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _)
            _ ≤ τ' * (‖w‖ + 1) := mul_le_mul_of_nonneg_left h2 hτ'0
      _ = C' * Real.exp (τ' * ‖w‖) := by rw [mul_add, mul_one, Real.exp_add]; ring
  have hf0 : ∀ n : ℕ, f n = 0 := fun n => by
    have := h0 (n + 1); push_cast at this; exact this
  have hz := carlson_shifted hC'0 hτ'0 hτ' hfd hfb hf0
  have han : AnalyticOnNhd ℂ F {z : ℂ | 0 < z.re} := hd.analyticOnNhd hopen0
  have hev : F =ᶠ[𝓝 (2 : ℂ)] 0 := by
    have hopen : IsOpen {z : ℂ | 1 < z.re} := isOpen_lt continuous_const continuous_re
    filter_upwards [hopen.mem_nhds (by simp : (2 : ℂ) ∈ {z : ℂ | 1 < z.re})] with z hz1
    have := hz (z - 1) (by
      show 0 ≤ (z - 1).re
      rw [sub_re, one_re]; linarith [show 1 < z.re from hz1])
    simpa [hfdef] using this
  have hpre : IsPreconnected {z : ℂ | 0 < z.re} := (convex_halfSpace_re_gt 0).isPreconnected
  have hEq := han.eqOn_zero_of_preconnected_of_eventuallyEq_zero hpre
    (by simp : (2 : ℂ) ∈ {z : ℂ | 0 < z.re}) hev
  have hEq' : EqOn F 0 {z : ℂ | 0 ≤ z.re} := by
    refine EqOn.of_subset_closure hEq hc continuousOn_const (fun z (hz : 0 < z.re) => (le_of_lt hz : 0 ≤ z.re)) ?_
    rw [closure_setOf_lt_re]
  intro z hz
  exact hEq' hz

end Main

end QOU.Transcendental.Zeta.CarlsonTheorem
