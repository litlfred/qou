import QOU.Transcendental.QCalculus.FigureEightResurgence.SecJump
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateJump
import QOU.Transcendental.QCalculus.FigureEightResurgence.QuadrantBound
import QOU.Transcendental.MathlibExt.CauchyHeine.Defs

/-!
# The three functions on their sectors

One step of the chain in `FigureEightResurgence.lean`.

Collect the bounds and the jumps.

Archimedean step: T3 state_sectors
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The three functions satisfy the hypotheses of the general theorem**, with `a = V/π` and `A = 3`. -/
theorem state_sectors {G : ℂ → ℂ → ℂ} (hG : IsState G) :
    Complex.CauchyHeine.Sectors (1 / 4) 3 (2 * volR) (secL G) (secU G) (secD G) := by
  obtain ⟨v0, -⟩ := volR_bounds
  obtain ⟨C, hC⟩ := quadrant_bound hG
  obtain ⟨J, J0', hJ⟩ := state_jump hG
  have pi := Real.pi_gt_three
  have dU : ∀ τ : ℂ, τ ≠ 0 → 0 ≤ τ.re → DifferentiableAt ℂ (secU G) τ := by
    intro τ h0 hr
    obtain ⟨-, -, p, -, -, an, -⟩ := csq_spec h0 hr
    have a := state_analytic hG p
    have h1 : DifferentiableAt ℂ (fun τ => J0 G (csq τ) + Jm G (csq τ)) τ :=
      ((a.1.add a.2.1).fun_comp an).differentiableAt
    have h2 : DifferentiableAt ℂ (fun σ : ℂ => (volR : ℂ) / σ) τ := (differentiableAt_const _).div differentiableAt_id h0
    exact (h1.const_mul I).mul h2.neg.cexp
  have bL : ∀ σ : ℂ, σ ≠ 0 → ‖σ‖ ≤ 1 / 4 → 0 ≤ σ.re → 0 ≤ σ.im → ‖σ ^ 2‖ * ‖secL G (-σ)‖ ≤ C := by
    intro σ h0 hn hr hi
    rw [(secL_eq hG h0 hr).1, ← norm_mul]; exact (hC σ h0 hr hi hn).1
  have bU : ∀ σ : ℂ, σ ≠ 0 → ‖σ‖ ≤ 1 / 4 → 0 ≤ σ.re → 0 ≤ σ.im → ‖σ ^ 2‖ * ‖secU G σ‖ ≤ C := by
    intro σ h0 hn hr hi
    have := (hC σ h0 hr hi hn).2
    rwa [secU, mul_assoc I, norm_mul I, norm_I, one_mul, ← norm_mul]
  have cz : ∀ σ : ℂ, σ ≠ 0 → (starRingEnd ℂ) σ ≠ 0 := fun σ h => (map_ne_zero _).2 h
  have tI : ∀ t : ℝ, 0 < t → (t * I : ℂ) ≠ 0 := fun t ht => mul_ne_zero (by exact_mod_cast ht.ne') I_ne_zero
  have cI : ∀ t : ℝ, (starRingEnd ℂ) (t * I : ℂ) = -(t * I) := fun t => by rw [map_mul, conj_ofReal, conj_I]; ring
  have LI : ∀ t : ℝ, 0 < t → secL G (t * I) = (starRingEnd ℂ) (secL G (-(t * I))) := fun t ht => by
    have := (secL_eq hG (tI t ht) (by simp)).2
    rwa [cI, neg_neg] at this
  have jI : ∀ t ∈ Ioc (0 : ℝ) (1 / 4), ‖secL G (t * I) - secU G (t * I)‖ ≤ 2 * J * Real.exp (-(3 / t)) := by
    rintro t ⟨t0, t1⟩
    obtain ⟨-, s, p, -, q, -⟩ := csq_spec (tI t t0) (by simp)
    have q' := q (by simpa using t0)
    have m0 : -(t * I : ℂ) ≠ 0 := neg_ne_zero.2 (tI t t0)
    obtain ⟨-, -, -, -, -, -, -, -, u⟩ := csq_spec m0 (by simp)
    have h := hJ t _ t0 (by linarith) p q' s
    have cs : csq (-(t * I)) = -(I * csq (t * I)) := u _ (by simpa using q') (by
      linear_combination csq (t * I) ^ 2 * I_sq - s)
    rw [secL, secU, cs, ← sub_mul, norm_mul, norm_exp, show (-(volR / (t * I)) : ℂ).re = 0 by
      rw [show (-(volR / (t * I)) : ℂ) = ((volR / t : ℝ) : ℂ) * I by
        push_cast; field_simp; rw [I_sq]; ring, re_ofReal_mul, I_re, mul_zero], Real.exp_zero, mul_one]
    refine h.trans ?_
    have t2 : 1 / t ^ 2 ≤ 2 * Real.exp (1 / t) := by
      have := Real.pow_div_factorial_le_exp (1 / t) (by positivity) 2
      norm_num [Nat.factorial] at this ⊢
      linarith
    calc J / t ^ 2 * Real.exp (-(2 * Real.pi / t)) = J * (1 / t ^ 2) * Real.exp (-(2 * Real.pi / t)) := by ring
      _ ≤ J * (2 * Real.exp (1 / t)) * Real.exp (-(4 / t)) := by gcongr; linarith
      _ = 2 * J * (Real.exp (1 / t) * Real.exp (-(4 / t))) := by ring
      _ = _ := by rw [← Real.exp_add]; ring_nf
  refine
    { r_pos := by norm_num
      A_pos := by norm_num
      a_pos := by linarith
      diffL := fun τ h0 _ hr => by
        obtain ⟨-, -, p, -, -, an, -⟩ := csq_spec (neg_ne_zero.2 h0) (by rw [neg_re]; linarith)
        have h1 : DifferentiableAt ℂ (fun τ => J0 G (csq (-τ))) τ :=
          (((state_analytic hG p).1.fun_comp an).differentiableAt).comp τ (f := fun τ : ℂ => -τ) differentiableAt_id.neg
        have h2 : DifferentiableAt ℂ (fun σ : ℂ => (volR : ℂ) / σ) τ :=
          (differentiableAt_const _).div differentiableAt_id h0
        exact h1.mul h2.neg.cexp
      diffU := fun τ h0 _ hr _ => dU τ h0 hr
      diffD := fun τ h0 _ hr _ => by
        have := (dU _ (cz τ h0) (by rwa [conj_re])).conj_conj
        rw [conj_conj] at this
        exact this
      tempered := ⟨2, C, fun τ h0 hn => ⟨fun hr => ?_, fun hr hi => ?_, fun hr hi => ?_⟩⟩
      bounded := ⟨60, fun t ht => (sec_jump hG ht.1 (by linarith [ht.2])).2.2⟩
      jumpI := ⟨2 * J, jI⟩
      jumpNegI := ⟨2 * J, fun t ht => ?_⟩
      jumpPos := ⟨180, fun t ht => ?_⟩ }
  · rw [norm_mul]
    rcases le_total 0 τ.im with hi | hi
    · have s0 : -(starRingEnd ℂ) τ ≠ 0 := neg_ne_zero.2 (cz τ h0)
      have sr : 0 ≤ (-(starRingEnd ℂ) τ).re := by rw [neg_re, conj_re]; linarith
      have := bL _ s0 (by rwa [norm_neg, norm_conj]) sr (by rw [neg_im, conj_im, neg_neg]; exact hi)
      have e := (secL_eq hG s0 sr).2
      rw [map_neg, conj_conj, neg_neg] at e
      rw [e, norm_conj]
      rwa [neg_sq, ← map_pow, norm_conj] at this
    · have := bL (-τ) (neg_ne_zero.2 h0) (by rwa [norm_neg]) (by rw [neg_re]; linarith) (by rw [neg_im]; linarith)
      rwa [neg_sq, neg_neg] at this
  · rw [norm_mul]; exact bU τ h0 hn hr hi
  · have := bU _ (cz τ h0) (by rwa [norm_conj]) (by rwa [conj_re]) (by rw [conj_im]; linarith)
    rw [norm_mul, secD, norm_conj]
    rwa [← map_pow, norm_conj] at this
  · have := jI t ht
    rw [secD, map_neg, cI, neg_neg]
    rw [LI t ht.1] at this
    rw [← norm_conj, map_sub, conj_conj, norm_sub_rev]; exact this
  · obtain ⟨j, -, b⟩ := sec_jump hG ht.1 (by linarith [ht.2])
    rw [j, norm_mul, norm_mul, norm_mul, norm_I, Complex.norm_ofNat, norm_exp,
      show (-((2 * volR : ℝ) / t : ℂ)) = ((-(2 * volR / t) : ℝ) : ℂ) by push_cast; ring, ofReal_re]
    have := Real.exp_pos (-(2 * volR / t))
    nlinarith

end QOU.QCalculus.FigureEightResurgence
