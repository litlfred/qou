import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics.IntegralGaussEq

/-!
# Decay of the lattice Green function

The Green function is the time integral of the heat kernel (`green_eq`). In dimension `d ≥ 3` it
decays like `|x|^(2-d)`, with the exact constant (`Frame.tendsto_green`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- **Decay of the lattice Green function.** In dimension `d ≥ 3`, with `|x|` the length in the
inverse of the quadratic form of the walk,
`|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 π^(d/2) |det A|)`. -/
theorem tendsto_green [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => F.rad x ^ (Fintype.card ι - 2) * W.green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * π ^ ((Fintype.card ι : ℝ) / 2) *
        |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|))) := by
  rw [← F.integral_gauss_eq hd, ← zero_add (∫ s in Ioi (0 : ℝ), F.gauss s)]
  refine (F.tendsto_short.add (F.tendsto_long hd)).congr' ?_
  filter_upwards [F.tendsto_rad.eventually_gt_atTop 0] with x hx
  have hi := W.integrableOn_heat hd x
  have hsp := setIntegral_union (Ioc_disjoint_Ioi_same (a := 0) (b := F.rad x))
    measurableSet_Ioi (hi.mono_set Ioc_subset_Ioi_self) (hi.mono_set (Ioi_subset_Ioi hx.le))
  rw [Ioc_union_Ioi_eq_Ioi hx.le] at hsp
  rw [W.green_eq hd, hsp, mul_add]
  congr 1
  rw [setIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi, max_eq_right (by positivity),
    integral_const_mul, integral_comp_mul_right_Ioi (fun t => W.heat t x) _ (by positivity),
    show (F.rad x)⁻¹ * F.rad x ^ 2 = F.rad x by field_simp, smul_eq_mul, ← mul_assoc]
  congr 1
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show 2 ≤ Fintype.card ι by omega)
  rw [hk, Nat.add_sub_cancel_left, pow_add]
  field_simp

end Frame

/-- **Every walk has a frame.** -/
theorem exists_frame [DecidableEq ι] (W : Walk ℝ ι) : Nonempty W.Frame := by
  let D (y : ι → ℤ) : (ι → ℝ) →ₗ[ℝ] ℝ := pairL (castVec y)
  let Q : QuadraticForm ℝ (ι → ℝ) :=
    ∑ y ∈ W.w.support, W.w y • QuadraticMap.linMulLin (D y) (D y)
  have hQ (θ : ι → ℝ) : Q θ = W.quad θ := by
    simp only [Q, QuadraticMap.sum_apply, QuadraticMap.smul_apply, QuadraticMap.linMulLin_apply,
      quad, smul_eq_mul]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [pow_two]; rfl
  obtain ⟨c, ⟨e⟩⟩ := QuadraticForm.equivalent_weightedSumSquares Q
  have he (θ : ι → ℝ) : W.quad θ = ∑ i, c i * e θ i ^ 2 := by
    rw [← hQ, ← e.map_app θ, QuadraticMap.weightedSumSquares_apply]
    exact Finset.sum_congr rfl fun i _ => by rw [smul_eq_mul, pow_two]
  have hc (i) : 0 < c i := by
    have h1 := W.quad_pos (θ := e.toLinearEquiv.symm (Pi.single i 1)) (by simp)
    rw [he] at h1
    have h2 : e (e.toLinearEquiv.symm (Pi.single i 1)) = Pi.single i 1 :=
      e.toLinearEquiv.apply_symm_apply _
    simpa [h2, Pi.single_apply] using h1
  let r : ι ≃ Fin (Module.finrank ℝ (ι → ℝ)) :=
    Fintype.equivFinOfCardEq (Module.finrank_fintype_fun_eq_card ℝ).symm
  let A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ) := (e.toLinearEquiv.trans
    (LinearEquiv.piCongrRight fun i => LinearEquiv.smulOfNeZero ℝ ℝ (√(c i))
      (sqrt_pos.2 (hc i)).ne')).trans (LinearEquiv.funCongrLeft ℝ ℝ r)
  refine ⟨⟨A, dualEquiv A, fun θ => ?_, pair_dualEquiv A⟩⟩
  have hA (i : ι) : A θ i = √(c (r i)) * e θ (r i) := rfl
  rw [he, sq, ← r.sum_comp]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hA, mul_pow, sq_sqrt (hc _).le]

end Walk

end LatticeWalk.Decay
