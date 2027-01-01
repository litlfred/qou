import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.RotationDegree
import QOU.Core.HalfTwistPositions

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A half-twist has discriminant degree one

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`halfTwist i i'` is the loop in `UConf n ℂ`, based at the configuration `0, 1, …, n − 1`
(`stdConf`), along which the points `i` and `i' = i + 1` turn counterclockwise by half a turn
about their midpoint and so exchange places, while the other points stay. It is the loop of the
Artin generator `σᵢ`. Its positions are `j + sⱼ u(t)` with `u(t) = (1 − e^{iπt})/2`
(`QOU.Core.HalfTwistPositions`).

**`halfTwist_degree`:** its discriminant phase loop (`RotationDegree`) has degree one.

Why. The discriminant is the product of the differences `c_{jk}(t)` over ordered pairs `j ≠ k`.
A continuous lift of its phase is the sum of lifts of the phases of the factors:

* for the swapped pair, `c(t) = c(0) e^{iπt}` (`twistPos_swap`), whose phase turns by `π`;
  there are two such ordered pairs;
* every other difference stays in the open half plane of its starting value
  (`twistPos_re_mul_pos`), so `arg(c(t)/c(0))` is a continuous lift; it starts at `0` and ends at
  `0`, because at `t = 1` the configuration is real again.

So the phase of the discriminant turns by `2π` in total: degree one. Together with
`rotation_degree` (the full rotation has degree `n(n − 1)`, the length of `Δ²`) this is the
abelian half of "the rotation loop is `Δ²`": the discriminant degree is a homomorphism on
`π₁(UConf n ℂ)` sending each half-twist to `1`.

Archimedean step: T3 halfTwist_degree (the winding number of the discriminant along a
half-twist).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real unitInterval QOU.Core.ConfigurationDiscriminant QOU.Core.HalfTwistPositions

variable {n : ℕ} (i i' : Fin n)

/-- `u(t) = (1 − e^{iπt})/2`. -/
noncomputable def twistU (t : ℝ) : ℂ := (1 - (Circle.exp (π * t) : ℂ)) / 2

/-- The configuration at time `t` of the half-twist exchanging `i` and `i' = i + 1`. -/
noncomputable def twistConf (hi : (i' : ℕ) = i + 1) (t : ℝ) : Conf n ℂ :=
  ⟨twistPos i i' (twistU t), twistPos_injective i i' hi _ (by
    have h : (twistU t).re = (1 - Real.cos (π * t)) / 2 := by
      simp only [twistU, Circle.coe_exp, Complex.div_ofNat_re, Complex.sub_re, Complex.one_re]
      rw [Complex.exp_ofReal_mul_I_re]
    rw [h]; constructor <;> nlinarith [Real.cos_le_one (π * t), Real.neg_one_le_cos (π * t)])
    (by
      have : 1 - 2 * twistU t = (Circle.exp (π * t) : ℂ) := by unfold twistU; ring
      rw [this]; exact Circle.coe_ne_zero _)⟩

/-- The standard configuration `0, 1, …, n − 1`. -/
def stdConf (n : ℕ) : Conf n ℂ :=
  ⟨fun j => ((j : ℕ) : ℂ), fun a b h => Fin.ext (by simpa using h)⟩

/-- The half-twist exchanging the points `i` and `i' = i + 1` of the standard configuration
counterclockwise: a loop in `UConf n ℂ`. -/
noncomputable def halfTwist (hi : (i' : ℕ) = i + 1) :
    Path (UConf.mk (stdConf n)) (UConf.mk (stdConf n)) where
  toFun t := UConf.mk (twistConf i i' hi t)
  continuous_toFun := continuous_quot_mk.comp (continuous_induced_rng.2
    (continuous_pi fun j => by
      show Continuous fun t : I => ((j : ℕ) : ℂ) + (twistSign i i' j : ℂ) * twistU t
      unfold twistU; fun_prop))
  source' := congrArg UConf.mk (Subtype.ext (funext fun j => by
    simp [twistConf, twistPos, twistU, stdConf]))
  target' := by
    have hii : i ≠ i' := by intro h; rw [h] at hi; omega
    have hu1 : twistU 1 = 1 := by
      simp only [twistU, mul_one, Circle.coe_exp]
      rw [Complex.exp_pi_mul_I]; norm_num
    refine Quotient.sound ⟨Equiv.swap i i', Subtype.ext (funext fun j => ?_)⟩
    show ((((Equiv.swap i i')⁻¹ j : Fin n) : ℕ) : ℂ) = twistPos i i' (twistU 1) j
    rw [Equiv.swap_inv, hu1]
    simp only [twistPos, mul_one, twistSign]
    by_cases h1 : j = i
    · subst h1; rw [Equiv.swap_apply_left, hi]; simp
    · by_cases h2 : j = i'
      · subst h2; rw [Equiv.swap_apply_right, if_neg (Ne.symm hii), if_pos rfl, hi]; push_cast; ring
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2, if_neg h1, if_neg h2]; simp

/-- **A half-twist has discriminant degree one.** -/
theorem halfTwist_degree (hi : (i' : ℕ) = i + 1) :
    degree (phaseLoop (UConf.mk (stdConf n)) (halfTwist i i' hi)) = 1 := by
  have hii : i ≠ i' := by intro h; rw [h] at hi; omega
  have hu0 : twistU 0 = 0 := by simp [twistU]
  have hu1 : twistU 1 = 1 := by
    simp only [twistU, mul_one, Circle.coe_exp]
    rw [Complex.exp_pi_mul_I]; norm_num
  have hure : ∀ t, 0 ≤ (twistU t).re ∧ (twistU t).re ≤ 1 := by
    intro t
    have h : (twistU t).re = (1 - Real.cos (π * t)) / 2 := by
      simp only [twistU, Circle.coe_exp, Complex.div_ofNat_re, Complex.sub_re, Complex.one_re]
      rw [Complex.exp_ofReal_mul_I_re]
    rw [h]; constructor <;> nlinarith [Real.cos_le_one (π * t), Real.neg_one_le_cos (π * t)]
  have hw2 : ∀ t, 1 - 2 * twistU t = (Circle.exp (π * t) : ℂ) := fun t => by unfold twistU; ring
  let P : ℝ → Fin n → ℂ := fun t => (twistConf i i' hi t).1
  have hP : ∀ t, P t = twistPos i i' (twistU t) := fun t => rfl
  let c : Fin n × Fin n → ℝ → ℂ := fun p t => P t p.1 - P t p.2
  let sp : Fin n × Fin n → Prop := fun p => (p.1 = i ∧ p.2 = i') ∨ (p.1 = i' ∧ p.2 = i)
  let S := (Finset.univ : Finset (Fin n)).offDiag
  have hS : ∀ p ∈ S, p.1 ≠ p.2 := fun p hp => (Finset.mem_offDiag.1 hp).2.2
  have hc0z : ∀ p : Fin n × Fin n, c p 0 = ((((p.1 : ℤ) - p.2 : ℤ) : ℝ) : ℂ) := by
    intro p
    simp only [c, hP, hu0, twistPos_sub, mul_zero, add_zero]; push_cast; rfl
  -- the non-swapped pairs stay in the open half plane of their start
  have hre : ∀ p ∈ S, ¬ sp p → ∀ t, 0 < (c p t / c p 0).re := by
    intro p hp hs t
    have h := twistPos_re_mul_pos i i' hi (hS p hp) hs (twistU t) (hure t)
    have hz : ((((p.1 : ℤ) - p.2 : ℤ) : ℝ)) ≠ 0 := by
      intro h0; rw [h0, zero_mul] at h; exact lt_irrefl _ h
    rw [hc0z, Complex.div_ofReal_re]
    have : (c p t).re / (((p.1 : ℤ) - p.2 : ℤ) : ℝ) =
        ((((p.1 : ℤ) - p.2 : ℤ) : ℝ) * (c p t).re) / ((((p.1 : ℤ) - p.2 : ℤ) : ℝ) ^ 2) := by
      field_simp
    rw [this]
    exact div_pos h (by positivity)
  have hw : ∀ t : ℝ, (Circle.exp (π * t) : ℂ) = Complex.exp ((π * t : ℝ) * Complex.I) :=
    fun t => Circle.coe_exp _
  have hspc : ∀ p, sp p → ∀ t, c p t = c p 0 * (Circle.exp (π * t) : ℂ) := by
    rintro p (⟨h1, h2⟩ | ⟨h1, h2⟩) t <;> simp only [c, hP, h1, h2]
    · rw [(twistPos_swap i i' hi _).1, (twistPos_swap i i' hi _).1, hw2, hu0]; simp
    · rw [(twistPos_swap i i' hi _).2, (twistPos_swap i i' hi _).2, hw2, hu0]; simp
  have hc0 : ∀ p ∈ S, ∀ t, c p t ≠ 0 := fun p hp t h =>
    hS p hp ((twistConf i i' hi t).2 (sub_eq_zero.mp h))
  have hE : ∀ z : ℂ, z ≠ 0 → Complex.exp (Complex.arg z * Complex.I) = z / (‖z‖ : ℂ) := by
    intro z hz
    have h := Complex.norm_mul_exp_arg_mul_I z
    have hn : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 hz
    rw [eq_div_iff hn, mul_comm]; exact h
  let Γp : Fin n × Fin n → ℝ → ℝ := fun p t =>
    Complex.arg (c p 0) + if sp p then π * t else Complex.arg (c p t / c p 0)
  have hΓp : ∀ p ∈ S, ∀ t, Complex.exp (Γp p t * Complex.I) = c p t / (‖c p t‖ : ℂ) := by
    intro p hp t
    simp only [Γp]
    split_ifs with hs
    · rw [Complex.ofReal_add, add_mul, Complex.exp_add, hE _ (hc0 p hp 0), hspc p hs t,
        ← hw t, norm_mul, Circle.norm_coe, mul_one]
      ring
    · have hr : c p t / c p 0 ≠ 0 := div_ne_zero (hc0 p hp t) (hc0 p hp 0)
      rw [Complex.ofReal_add, add_mul, Complex.exp_add, hE _ (hc0 p hp 0), hE _ hr, norm_div]
      have h0 : (‖c p 0‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (hc0 p hp 0)
      have h0' : c p 0 ≠ 0 := hc0 p hp 0
      push_cast
      field_simp
  have hcont : ∀ p ∈ S, Continuous (Γp p) := by
    intro p hp
    have hcp : ∀ q : Fin n × Fin n, Continuous (c q) := fun q => by
      simp only [c, hP, twistPos, twistU]; fun_prop
    refine continuous_const.add ?_
    by_cases hs : sp p
    · simp only [hs, if_true]; fun_prop
    · simp only [hs, if_false]
      rw [continuous_iff_continuousAt]; intro t
      exact ContinuousAt.comp (g := Complex.arg) (f := fun t => c p t / c p 0)
        (Complex.continuousAt_arg (Complex.mem_slitPlane_iff.2 (Or.inl (hre p hp hs t))))
        ((hcp p).div_const _).continuousAt
  let Γ : ℝ → ℝ := fun t => ∑ p ∈ S, Γp p t
  have hΓc : Continuous Γ := continuous_finset_sum _ hcont
  let Λ : C(I, ℝ) := ⟨fun t => Γ t - Γ 0, (hΓc.comp continuous_subtype_val).sub continuous_const⟩
  have hD : ∀ t, ∏ p ∈ S, c p t = offDiagDisc (P t) := fun t => rfl
  have hDne : ∀ t, offDiagDisc (P t) ≠ 0 := fun t =>
    (offDiagDisc_ne_zero_iff _).2 (twistConf i i' hi t).2
  have hΓexp : ∀ t, Complex.exp (Γ t * Complex.I) =
      offDiagDisc (P t) / (‖offDiagDisc (P t)‖ : ℂ) := by
    intro t
    simp only [Γ]
    rw [Complex.ofReal_sum, Finset.sum_mul, Complex.exp_sum,
      Finset.prod_congr rfl (fun p hp => hΓp p hp t), Finset.prod_div_distrib, hD, ← hD t,
      norm_prod]
    push_cast; rfl
  have h0 : P 0 = (stdConf n).1 := funext fun j => by
    simp [hP, twistPos, hu0, stdConf]
  have hΛ : Λ = loopLift (phaseLoop _ (halfTwist i i' hi)) := by
    refine (isCoveringMap_circleExp.eq_liftPath_iff' _).2 ⟨?_, by simp [Λ]⟩
    funext t
    apply Subtype.ext
    show (Circle.exp (Γ t - Γ 0) : ℂ) =
      (phase (offDiagDisc (P t) / offDiagDisc (stdConf n).1) : ℂ)
    rw [← h0, Circle.coe_exp, Complex.ofReal_sub, sub_mul, Complex.exp_sub, hΓexp, hΓexp]
    have hq := div_ne_zero (hDne t) (hDne 0)
    simp only [phase, hq, dite_false]
    have a1 : (‖offDiagDisc (P t)‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (hDne t)
    have a2 : (‖offDiagDisc (P 0)‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 (hDne 0)
    have a3 := hDne 0
    rw [norm_div]; push_cast
    field_simp
  have hend : ∀ p ∈ S, Γp p 1 - Γp p 0 = if sp p then π else 0 := by
    intro p hp
    simp only [Γp]
    split_ifs with hs
    · ring
    · rw [div_self (hc0 p hp 0), Complex.arg_one]
      have him : (c p 1 / c p 0).im = 0 := by
        rw [hc0z]
        simp only [c, hP, twistPos_sub, hu1, mul_one]
        simp [Complex.div_im]
      rw [(Complex.arg_eq_zero_iff).2 ⟨(hre p hp hs 1).le, him⟩]; ring
  have hfilter : S.filter sp = {(i, i'), (i', i)} := by
    ext ⟨a, b⟩
    simp only [S, Finset.mem_filter, Finset.mem_offDiag, Finset.mem_univ, true_and, sp,
      Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]
    constructor
    · exact fun h => h.2
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact ⟨hii, Or.inl ⟨rfl, rfl⟩⟩
      · exact ⟨hii.symm, Or.inr ⟨rfl, rfl⟩⟩
  have hsum : Γ 1 - Γ 0 = 2 * π := by
    simp only [Γ]
    rw [← Finset.sum_sub_distrib, Finset.sum_congr rfl hend, Finset.sum_ite, Finset.sum_const_zero,
      add_zero, Finset.sum_const, hfilter, Finset.card_pair (by simp [hii]), nsmul_eq_mul]
    norm_num
  unfold degree
  rw [← hΛ]
  show round ((Γ 1 - Γ 0) / (2 * π)) = 1
  rw [hsum, div_self (by positivity)]
  simp

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
