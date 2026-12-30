import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# A push off the boundary in the half-space model

Toward the collar push assumed in `InwardDeformation` and `InteriorLinkPushOff` (bean
`qou-uw6b`). In the model space `ℝ³` with boundary `{x₂ = 0}`, the map
`push ε c x = x + ψ(x₂)·e₂`, with `ψ(s) = c·(max(ε − s, 0))²`, is

* `C¹` (`contDiff_push`);
* the identity at height `ε` and above (`push_of_le`);
* into the open half-space from the closed one (`push_pos`), when `0 < ε` and `0 < c`;
* injective on the closed half-space (`push_injOn`), when `2cε < 1`. For `0 ≤ s < t`,
  `(t + ψ t) − (s + ψ s) ≥ (t − s)(1 − 2cε) > 0`.

This is one chart. Gluing such pushes across the boundary charts of a manifold into one map on
`M` is not done here.
-/

set_option autoImplicit false
open Set Filter Topology Asymptotics

namespace MathlibExt.KhesinClosed.HalfSpacePush

/-- `u ↦ (max u 0)²`, the square of the positive part. -/
noncomputable def sqPos (u : ℝ) : ℝ := (max u 0) ^ 2

lemma hasDerivAt_sqPos (u : ℝ) : HasDerivAt sqPos (2 * max u 0) u := by
  rcases lt_trichotomy u 0 with hu | rfl | hu
  · have h : sqPos =ᶠ[𝓝 u] fun _ => (0 : ℝ) :=
      (eventually_lt_nhds hu).mono fun v hv => by simp [sqPos, max_eq_right hv.le]
    rw [max_eq_right hu.le, mul_zero]
    exact (hasDerivAt_const u (0 : ℝ)).congr_of_eventuallyEq h
  · rw [max_self, mul_zero, hasDerivAt_iff_isLittleO_nhds_zero]
    have hb : (fun h : ℝ => sqPos (0 + h) - sqPos 0 - h * 0) =O[𝓝 0] fun h => h ^ 2 :=
      IsBigO.of_bound 1 (Eventually.of_forall fun h => by
        simp only [sqPos, zero_add, max_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
          zero_pow, sub_zero, mul_zero, one_mul, norm_pow, Real.norm_eq_abs]
        rcases le_total h 0 with hh | hh
        · rw [max_eq_right hh]; simp; positivity
        · rw [max_eq_left hh, abs_of_nonneg hh])
    exact hb.trans_isLittleO (isLittleO_pow_id (by norm_num))
  · have h : sqPos =ᶠ[𝓝 u] fun v => v ^ 2 :=
      (eventually_gt_nhds hu).mono fun v hv => by simp [sqPos, max_eq_left hv.le]
    rw [max_eq_left hu.le]
    simpa using (hasDerivAt_pow 2 u).congr_of_eventuallyEq h

/-- The cut-off `ψ(s) = c·(max(ε − s, 0))²`. -/
noncomputable def ψ (ε c s : ℝ) : ℝ := c * sqPos (ε - s)

lemma hasDerivAt_ψ (ε c s : ℝ) : HasDerivAt (ψ ε c) (-(c * (2 * max (ε - s) 0))) s := by
  have h := ((hasDerivAt_sqPos (ε - s)).comp s ((hasDerivAt_id s).const_sub ε)).const_mul c
  exact h.congr_deriv (by ring)

lemma contDiff_ψ (ε c : ℝ) : ContDiff ℝ 1 (ψ ε c) := by
  rw [contDiff_one_iff_deriv]
  refine ⟨fun s => (hasDerivAt_ψ ε c s).differentiableAt, ?_⟩
  have : deriv (ψ ε c) = fun s => -(c * (2 * max (ε - s) 0)) :=
    funext fun s => (hasDerivAt_ψ ε c s).deriv
  rw [this]; fun_prop

lemma ψ_of_le {ε c s : ℝ} (h : ε ≤ s) : ψ ε c s = 0 := by
  simp [ψ, sqPos, max_eq_right (sub_nonpos.2 h)]

lemma ψ_nonneg {ε c : ℝ} (hc : 0 ≤ c) (s : ℝ) : 0 ≤ ψ ε c s :=
  mul_nonneg hc (sq_nonneg _)

/-- `s ↦ s + ψ(s)` is strictly increasing on `[0, ∞)` when `2cε < 1`. -/
lemma add_ψ_strictMonoOn {ε c : ℝ} (hε : 0 ≤ ε) (hc : 0 ≤ c) (hcε : 2 * c * ε < 1) :
    StrictMonoOn (fun s => s + ψ ε c s) (Ici 0) := by
  intro s hs t _ hst
  simp only [mem_Ici] at hs
  set a := max (ε - s) 0
  set b := max (ε - t) 0
  have hb0 : 0 ≤ b := le_max_right _ _
  have hba : b ≤ a := max_le_max (by linarith) le_rfl
  have hab : a - b ≤ t - s := by
    have : a ≤ max (ε - t) 0 + (t - s) := max_le (by
      have := le_max_left (ε - t) 0; linarith) (by
      have := le_max_right (ε - t) 0; linarith)
    linarith
  have haε : a ≤ ε := max_le (by linarith) hε
  have hsum : a + b ≤ 2 * ε := by linarith
  have key : (a - b) * (a + b) ≤ (t - s) * (2 * ε) :=
    mul_le_mul hab hsum (by linarith) (by linarith)
  show s + c * a ^ 2 < t + c * b ^ 2
  have h1 : c * ((a - b) * (a + b)) ≤ c * ((t - s) * (2 * ε)) := mul_le_mul_of_nonneg_left key hc
  have h2 : c * ((t - s) * (2 * ε)) < t - s := by nlinarith
  nlinarith

local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- **The push**: move a point along the last coordinate by `ψ` of that coordinate. -/
noncomputable def push (ε c : ℝ) (x : E3) : E3 := x + ψ ε c (x 2) • EuclideanSpace.single 2 1

lemma push_apply (ε c : ℝ) (x : E3) (i : Fin 3) :
    push ε c x i = x i + (if i = 2 then ψ ε c (x 2) else 0) := by
  simp [push, PiLp.single_apply]

lemma contDiff_push (ε c : ℝ) : ContDiff ℝ 1 (push ε c) := by
  have hp : ContDiff ℝ 1 fun x : E3 => x 2 := by
    have := (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 3) 2).contDiff (n := 1)
    exact this
  exact contDiff_id.add (((contDiff_ψ ε c).comp hp).smul contDiff_const)

/-- The push is the identity at height `ε` and above. -/
lemma push_of_le {ε c : ℝ} {x : E3} (h : ε ≤ x 2) : push ε c x = x := by
  simp [push, ψ_of_le h]

/-- The push maps the closed half-space into the open half-space. -/
lemma push_pos {ε c : ℝ} (hε : 0 < ε) (hc : 0 < c) {x : E3} (hx : 0 ≤ x 2) :
    0 < push ε c x 2 := by
  rw [push_apply, ite_eq_left_iff.2 (fun h => (h rfl).elim)]
  rcases hx.lt_or_eq with hx | hx
  · linarith [ψ_nonneg (ε := ε) hc.le (x 2)]
  · rw [← hx]
    have : ψ ε c 0 = c * ε ^ 2 := by simp [ψ, sqPos, max_eq_left hε.le]
    rw [this]; positivity

/-- The push is injective on the closed half-space when `2cε < 1`. -/
lemma push_injOn {ε c : ℝ} (hε : 0 ≤ ε) (hc : 0 ≤ c) (hcε : 2 * c * ε < 1) :
    InjOn (push ε c) {x : E3 | 0 ≤ x 2} := by
  intro x hx y hy hxy
  have h2 : x 2 = y 2 := by
    have := congrArg (fun z : E3 => z 2) hxy
    simp only [push_apply] at this
    exact (add_ψ_strictMonoOn hε hc hcε).injOn hx hy this
  have := hxy
  simp only [push, h2] at this
  exact add_right_cancel this

end MathlibExt.KhesinClosed.HalfSpacePush
