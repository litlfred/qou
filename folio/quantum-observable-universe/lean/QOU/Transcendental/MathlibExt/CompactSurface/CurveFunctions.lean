import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve
import QOU.MathlibExt.RiemannHurwitz.SeparatingSubfield

/-!
# Ratios of the coordinates of a projective curve

For a map of `X` to projective space with holomorphic homogeneous coordinates, `ratio` is the
quotient of two coordinates as a meromorphic function. `aeval_merFun`: the homogeneous equations
of the curve hold for the coordinates.

Archimedean step: T3 aeval_merFun
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

/-- A limit is a value. -/
theorem val_of_tendsto {f : merFun X.X} {x : X.X} {c : ℂ}
    (h : Tendsto (f : X.X → ℂ) (𝓝[≠] x) (𝓝 c)) : Val x (mk f) c := by
  have h1 : Tendsto (rep (mk f) : X.X → ℂ) (𝓝[≠] x) (𝓝 c) :=
    h.congr' ((mk_eq.1 (mk_rep (mk f)) x).mono fun y hy => hy.symm)
  obtain ⟨h2, h3⟩ := regular_of_tendsto h1
  rw [← h3]
  exact val_regular h2

/-- A simple zero has order 1. -/
theorem order_eq_one {g : ℂ → ℂ} {w₀ : ℂ} (hg : AnalyticAt ℂ g w₀) (h0 : g w₀ = 0)
    (hd : deriv g w₀ ≠ 0) : meromorphicOrderAt g w₀ = (1 : ℤ) := by
  have h1 : 0 < meromorphicOrderAt g w₀ := by
    refine (tendsto_zero_iff_meromorphicOrderAt_pos hg.meromorphicAt).1 ?_
    have := hg.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {w₀}ᶜ))
    rwa [h0] at this
  have h2 : meromorphicOrderAt (deriv g) w₀ = 0 := by
    rw [← tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero hg.deriv.meromorphicAt]
    exact ⟨_, hd, hg.deriv.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {w₀}ᶜ))⟩
  rcases h3 : meromorphicOrderAt g w₀ with _ | m
  · exfalso
    have h4 : ∀ᶠ w in 𝓝[≠] w₀, g w = 0 := meromorphicOrderAt_eq_top_iff.1 h3
    have h5 : g =ᶠ[𝓝 w₀] fun _ => 0 := by
      filter_upwards [eventually_nhdsWithin_iff.1 h4] with w hw
      by_cases hww : w = w₀
      · rw [hww, h0]
      · exact hw hww
    apply hd
    rw [h5.deriv_eq, deriv_const]
  · have h3' : meromorphicOrderAt g w₀ = (m : ℤ) := h3
    rw [h3'] at h1
    have hm : 0 < m := by exact_mod_cast h1
    have h5 := order_deriv hg.meromorphicAt hm.ne' h3'
    rw [h2] at h5
    have h6 : (0 : ℤ) = m - 1 := by exact_mod_cast h5
    have : m = 1 := by omega
    exact congrArg _ this

section curve

variable {F : X.X → X.X → Fin (n + 1) → ℂ}
  (h1 : ∀ x₀, ∀ᶠ x in 𝓝 x₀, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (F x₀) x ∧
    ∃ c : ℂ, c ≠ 0 ∧ F x₀ x = c • F x x)
include h1

theorem coordinate_mdifferentiable (x₀ : X.X) (i : Fin (n + 1)) :
    ∀ᶠ x in 𝓝 x₀, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun y => F x₀ y i) x := by
  filter_upwards [h1 x₀] with x hx
  exact ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (n + 1) => ℂ) i).mdifferentiableAt
    (x := F x₀ x)).comp x hx.1

theorem coordinate_analytic (x₀ : X.X) (i : Fin (n + 1)) :
    AnalyticAt ℂ (fun w => F x₀ ((chartAt ℂ x₀).symm w) i) (chartAt ℂ x₀ x₀) :=
  merAt_of_holomorphic (coordinate_mdifferentiable h1 x₀ i)

/-- The ratio of two coordinates near `x₀`. -/
theorem ratio_eq (x₀ : X.X) (i l : Fin (n + 1)) :
    ∀ᶠ y in nhds x₀, F y y i / F y y l = F x₀ y i / F x₀ y l := by
  filter_upwards [h1 x₀] with y hy
  obtain ⟨-, c, hc, hy⟩ := hy
  rw [hy, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, mul_div_mul_left _ _ hc]

theorem ratio_mem (i l : Fin (n + 1)) : (fun y => F y y i / F y y l) ∈ merFun X.X := fun x => by
  have h2 := ((coordinate_analytic h1 x i).meromorphicAt.div
    (coordinate_analytic h1 x l).meromorphicAt)
  exact h2.congr ((eventually_coordinate (mem_chart_source ℂ x)
    (p := fun y => F x y i / F x y l = F y y i / F y y l)).2
      (((ratio_eq h1 x i l).filter_mono nhdsWithin_le_nhds).mono fun y hy => hy.symm))

/-- The ratio of two coordinates, as a meromorphic function. -/
noncomputable def ratio (i l : Fin (n + 1)) : Mero X.X := mk ⟨_, ratio_mem h1 i l⟩

theorem coordinate_ne_zero {x : X.X} {l : Fin (n + 1)} (hl : F x x l ≠ 0) :
    ∀ᶠ y in nhds x, F y y l ≠ 0 := by
  have hc : ContinuousAt (fun y => F x y l) x :=
    (coordinate_mdifferentiable h1 x l).self_of_nhds.continuousAt
  filter_upwards [hc.eventually_ne hl, h1 x] with y hy hy' h0
  obtain ⟨-, c, -, hy'⟩ := hy'
  rw [hy', Pi.smul_apply, h0, smul_zero] at hy
  exact hy rfl

/-- The value of a ratio. -/
theorem val_ratio {x : X.X} {l : Fin (n + 1)} (hl : F x x l ≠ 0) (i : Fin (n + 1)) :
    Val x (ratio h1 i l) (F x x i / F x x l) := by
  refine val_of_tendsto ?_
  have h2 : ContinuousAt (fun y => F x y i / F x y l) x :=
    (coordinate_mdifferentiable h1 x i).self_of_nhds.continuousAt.div
      (coordinate_mdifferentiable h1 x l).self_of_nhds.continuousAt hl
  exact (h2.tendsto.mono_left nhdsWithin_le_nhds).congr'
    (((ratio_eq h1 x i l).filter_mono nhdsWithin_le_nhds).mono fun y hy => hy.symm)

/-- `(i / m) (m / l) = i / l`, when the coordinate `m` is not zero at some point. -/
theorem ratio_mul {x : X.X} {m : Fin (n + 1)} (hm : F x x m ≠ 0) (i l : Fin (n + 1)) :
    ratio h1 i m * ratio h1 m l = ratio h1 i l := by
  rw [ratio, ratio, ratio, ← map_mul, ← sub_eq_zero, ← map_sub, mk_eq_zero]
  refine mem_nullIdeal (x₀ := x) ?_
  filter_upwards [(coordinate_ne_zero h1 hm).filter_mono nhdsWithin_le_nhds] with y hy
  change F y y i / F y y m * (F y y m / F y y l) - F y y i / F y y l = 0
  rw [div_mul_div_cancel₀ hy, sub_self]

theorem ratio_self {x : X.X} {m : Fin (n + 1)} (hm : F x x m ≠ 0) : ratio h1 m m = 1 := by
  rw [ratio, ← map_one mk, ← sub_eq_zero, ← map_sub, mk_eq_zero]
  refine mem_nullIdeal (x₀ := x) ?_
  filter_upwards [(coordinate_ne_zero h1 hm).filter_mono nhdsWithin_le_nhds] with y hy
  change F y y m / F y y m - 1 = 0
  rw [div_self hy, sub_self]

theorem ratio_div {x x' : X.X} {l m : Fin (n + 1)} (hl : F x x l ≠ 0) (hm : F x' x' m ≠ 0)
    (i : Fin (n + 1)) : ratio h1 i l / ratio h1 m l = ratio h1 i m := by
  have h3 : ratio h1 m l ≠ 0 := left_ne_zero_of_mul
    (b := ratio h1 l m) (by rw [ratio_mul h1 hl, ratio_self h1 hm]; exact one_ne_zero)
  rw [div_eq_iff h3, ratio_mul h1 hm]

end curve

open MvPolynomial in
/-- The value of a polynomial in meromorphic functions, at a point. -/
theorem aeval_merFun (f : Fin (n + 1) → merFun X.X) (p : MvPolynomial (Fin (n + 1)) ℂ) (y : X.X) :
    ((MvPolynomial.aeval f p : merFun X.X) : X.X → ℂ) y =
      eval (fun i => (f i : X.X → ℂ) y) p := by
  induction p using MvPolynomial.induction_on with
  | C a => rw [MvPolynomial.aeval_C, eval_C]; rfl
  | add p q hp hq => rw [map_add, map_add, ← hp, ← hq]; rfl
  | mul_X p i hp => rw [map_mul, map_mul, MvPolynomial.aeval_X, eval_X, ← hp]; rfl

end CompactSurface
