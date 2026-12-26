/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Exact Non-Truncated Two-Loop QCD RGE Potential Derivative (`Φ'(u) = u / (u + r)`)

Proves the single Archimedean calculus step behind `prop:exact-two-loop-qcd-upward-compression`
(`qou-w6s2`): for the inverse-coupling potential `Φ(u) = u − r ln(1 + u / r)` (`u = 1 / α_s > 0`,
`r = β₁ / β₀ > 0`), the derivative with respect to `u` is identically `u / (u + r)`, so
`Φ(u₂) − Φ(u₁) = 2 β₀ ln(μ₂ / μ₁)` solves the exact non-truncated two-loop renormalization-group
equation `dα_s / d(ln μ²) = −β₀ α_s² − β₁ α_s³` to all orders without asymptotic `ln(t) / t`
truncation. All algebraic beta-cascade, threshold-suppression, and error-compression theorems live
in Stage-`T2` `QOU.StandardModel.StrongCouplingBetaCascade`.

Archimedean step: T3 qcdTwoLoopExactPotential_hasDerivAt

The integrated identity and the Lambert-`W₋₁` inversion (both cited to
Gardi–Grunberg–Karliner 1998 in the block) are proved below (bean `qou-nm1o`):

* `qcdTwoLoopExactPotential_integrated`: if `u(t)` solves the two-loop equation
  `du/dt = β₀ (u + r)/u` in `t = ln μ²`, then `Φ(u(t₂)) − Φ(u(t₁)) = β₀ (t₂ − t₁)`;
  `qcdTwoLoopExactPotential_integrated_mu` restates it as `2 β₀ ln(μ₂/μ₁)`.
* `qcdTwoLoop_lambert`: `Φ(u) = C` with `y = 1 + u/r` is the equation
  `y − ln y = 1 + C/r`, equivalently `w e^w = −e^(−1−C/r)` for `w = −y`, with
  `u = −r(1 + w)`; `u > 0` gives `w < −1`, the `W₋₁` branch.
* `qcdTwoLoop_branch_unique`: `y ↦ y − ln y` is strictly increasing on `[1, ∞)`, so
  that branch has at most one solution. Mathlib has no Lambert `W`, so the inversion
  is stated as the implicit equation plus the branch condition.

The `MS`-bar decoupling coefficient `11/72` (item 2, cited to
Chetyrkin–Kniehl–Steinhauser 1997) is a three-loop matching computation and stays a
cited hypothesis.
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- Exact derivative of the two-loop inverse-coupling potential `Φ(u) = u − r ln(1 + u / r)`:
for `0 < r` and `0 < u`, `HasDerivAt (fun x => x − r * Real.log (1 + x / r)) (u / (u + r)) u`. -/
theorem qcdTwoLoopExactPotential_hasDerivAt {r u : ℝ} (hr : 0 < r) (hu : 0 < u) :
    HasDerivAt (fun x : ℝ => x - r * Real.log (1 + x / r)) (u / (u + r)) u := by
  have hdiv : HasDerivAt (fun x : ℝ => x / r) (1 / r) u := by
    simpa using (hasDerivAt_id u).div_const r
  have hinner : HasDerivAt (fun x : ℝ => 1 + x / r) (1 / r) u := by
    simpa using hdiv.const_add (1 : ℝ)
  have hpos : 0 < 1 + u / r := by positivity
  have hlog : HasDerivAt (fun x : ℝ => Real.log (1 + x / r)) ((1 + u / r)⁻¹ * (1 / r)) u := by
    simpa [Function.comp_def] using (Real.hasDerivAt_log (ne_of_gt hpos)).comp u hinner
  have hphi :
      HasDerivAt (fun x : ℝ => x - r * Real.log (1 + x / r))
        (1 - r * ((1 + u / r)⁻¹ * (1 / r))) u := by
    exact (hasDerivAt_id u).sub (hlog.const_mul r)
  convert hphi using 1
  have hr_ne : r ≠ 0 := ne_of_gt hr
  have hur_ne : u + r ≠ 0 := ne_of_gt (add_pos hu hr)
  have h1_ne : 1 + u / r ≠ 0 := ne_of_gt hpos
  field_simp
  ring

/-- The two-loop inverse-coupling potential `Φ(u) = u − r ln(1 + u/r)`. -/
noncomputable def qcdTwoLoopPotential (r u : ℝ) : ℝ := u - r * Real.log (1 + u / r)

/-- **Integrated two-loop identity.** Let `u(t) > 0` solve the exact two-loop equation
`du/dt = β₀ (u + r)/u` in `t = ln μ²` (this is `dα/dt = −β₀α² − β₁α³` for `u = 1/α`,
`r = β₁/β₀`). Then `Φ(u(t₂)) − Φ(u(t₁)) = β₀ (t₂ − t₁)`. -/
theorem qcdTwoLoopExactPotential_integrated {r β₀ : ℝ} (hr : 0 < r) (u : ℝ → ℝ)
    (hu : ∀ t, 0 < u t) (hode : ∀ t, HasDerivAt u (β₀ * (u t + r) / u t) t) (t₁ t₂ : ℝ) :
    qcdTwoLoopPotential r (u t₂) - qcdTwoLoopPotential r (u t₁) = β₀ * (t₂ - t₁) := by
  have hd : ∀ t, HasDerivAt (fun s => qcdTwoLoopPotential r (u s) - β₀ * s) 0 t := by
    intro t
    have h1 := (qcdTwoLoopExactPotential_hasDerivAt hr (hu t)).comp t (hode t)
    have h2 := h1.sub ((hasDerivAt_id t).const_mul β₀)
    convert h2 using 1
    all_goals try (funext s; simp [Function.comp_def])
    have hut : u t ≠ 0 := (hu t).ne'
    have hur : u t + r ≠ 0 := (add_pos (hu t) hr).ne'
    field_simp
    ring
  have hdiff : Differentiable ℝ (fun s => qcdTwoLoopPotential r (u s) - β₀ * s) :=
    fun t => (hd t).differentiableAt
  have hconst := is_const_of_deriv_eq_zero hdiff (fun t => (hd t).deriv) t₂ t₁
  (try simp only at hconst)
  linarith

/-- The integrated identity in terms of scales: with `t = ln μ² = 2 ln μ`,
`Φ(u(μ₂)) − Φ(u(μ₁)) = 2 β₀ ln(μ₂/μ₁)`. -/
theorem qcdTwoLoopExactPotential_integrated_mu {r β₀ : ℝ} (hr : 0 < r) (u : ℝ → ℝ)
    (hu : ∀ t, 0 < u t) (hode : ∀ t, HasDerivAt u (β₀ * (u t + r) / u t) t)
    {μ₁ μ₂ : ℝ} (h₁ : 0 < μ₁) (h₂ : 0 < μ₂) :
    qcdTwoLoopPotential r (u (2 * Real.log μ₂)) - qcdTwoLoopPotential r (u (2 * Real.log μ₁)) =
      2 * β₀ * Real.log (μ₂ / μ₁) := by
  rw [qcdTwoLoopExactPotential_integrated hr u hu hode, Real.log_div h₂.ne' h₁.ne']
  ring

/-- **Lambert form of the inversion.** For `r > 0` and `u > −r`, put `y = 1 + u/r`.
Then `Φ(u) = C` iff `y − ln y = 1 + C/r`. In that case `w = −y` solves
`w e^w = −e^(−1−C/r)`, `u = −r(1 + w)`, and `u > 0` forces `w < −1` (the `W₋₁`
branch). -/
theorem qcdTwoLoop_lambert {r u C : ℝ} (hr : 0 < r) (hu : -r < u) :
    (qcdTwoLoopPotential r u = C ↔ (1 + u / r) - Real.log (1 + u / r) = 1 + C / r) ∧
    (qcdTwoLoopPotential r u = C →
      (-(1 + u / r)) * Real.exp (-(1 + u / r)) = -Real.exp (-1 - C / r) ∧
      u = -r * (1 + -(1 + u / r)) ∧ (0 < u → -(1 + u / r) < -1)) := by
  have hr0 : r ≠ 0 := hr.ne'
  set y := 1 + u / r with hy
  have hypos : 0 < y := by
    rw [hy]
    have : -1 < u / r := by rw [lt_div_iff₀ hr]; linarith
    linarith
  have huy : u = r * (y - 1) := by rw [hy]; field_simp; ring
  have hiff : qcdTwoLoopPotential r u = C ↔ y - Real.log y = 1 + C / r := by
    rw [qcdTwoLoopPotential, ← hy]
    constructor
    · intro h
      rw [← h, huy]; field_simp; ring
    · intro h
      have : C = r * (y - Real.log y - 1) := by rw [h]; field_simp; ring
      rw [this, huy]; ring
  refine ⟨hiff, fun h => ⟨?_, ?_, ?_⟩⟩
  · have hl := hiff.mp h
    have hlog : Real.log y = y - 1 - C / r := by linarith
    have hey : Real.exp (Real.log y) = y := Real.exp_log hypos
    rw [hlog] at hey
    have : Real.exp (-y) * y = Real.exp (-1 - C / r) := by
      have he : Real.exp (-1 - C / r) = Real.exp (y - 1 - C / r) * Real.exp (-y) := by
        rw [← Real.exp_add]; congr 1; ring
      rw [he, hey]; ring
    linarith [this]
  · rw [huy]; ring
  · intro hu0
    have : 0 < u / r := div_pos hu0 hr
    linarith

/-- **Uniqueness of the `W₋₁` branch.** `y ↦ y − ln y` is strictly increasing on
`[1, ∞)`, so the equation `y − ln y = 1 + C/r` has at most one solution `y ≥ 1`. -/
theorem qcdTwoLoop_branch_unique :
    StrictMonoOn (fun y : ℝ => y - Real.log y) (Set.Ici 1) := by
  apply strictMonoOn_of_deriv_pos (convex_Ici 1)
  · intro y hy
    have : (0 : ℝ) < y := lt_of_lt_of_le one_pos hy
    exact (continuousAt_id.sub (Real.continuousAt_log this.ne')).continuousWithinAt
  · intro y hy
    rw [interior_Ici] at hy
    have hy1 : (1 : ℝ) < y := hy
    have hy0 : (0 : ℝ) < y := lt_trans one_pos hy1
    have hd : HasDerivAt (fun y : ℝ => y - Real.log y) (1 - y⁻¹) y :=
      (hasDerivAt_id y).sub (Real.hasDerivAt_log hy0.ne')
    rw [hd.deriv]
    have : y⁻¹ < 1 := inv_lt_one_of_one_lt₀ hy1
    linarith

end QOU.Transcendental.StandardModel
