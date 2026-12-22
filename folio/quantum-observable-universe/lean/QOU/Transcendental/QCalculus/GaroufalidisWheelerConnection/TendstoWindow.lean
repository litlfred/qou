import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TendstoInvQPoch

/-!
# `GaroufalidisWheelerConnection`, step 48 of 109: `tendsto_window`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tendsto_window
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- `Σ_k (q;q)_k⁻² e(k - a) → (q;q)_∞⁻² Σ_i e(i)` -/
theorem tendsto_window (hq : ‖q‖ < 1) {u : ℤ → ℂ} (hu : Summable fun i => ‖u i‖) :
    Tendsto (fun a : ℕ => ∑' k : ℕ, u ((k : ℤ) - a) * ((qPoch q k)⁻¹) ^ 2) atTop
      (𝓝 ((∑' i, u i) * ((pochInf q q)⁻¹) ^ 2)) := by
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  set h : ℕ → ℤ → ℂ := fun a i => if 0 ≤ i + a then u i * ((qPoch q (i + a).toNat)⁻¹) ^ 2 else 0
  have e : ∀ a : ℕ, ∑' k : ℕ, u ((k : ℤ) - a) * ((qPoch q k)⁻¹) ^ 2 = ∑' i, h a i := by
    intro a
    have hinj : Function.Injective fun k : ℕ => (k : ℤ) - a := fun x y h => by simpa using h
    rw [← hinj.tsum_eq (f := h a)]
    · exact tsum_congr fun k => by simp [h]
    · intro i hi
      by_cases h0 : 0 ≤ i + a
      · exact ⟨(i + a).toNat, by simp [Int.toNat_of_nonneg h0]⟩
      · exact absurd (by simp [h, h0]) hi
  simp only [e]
  rw [← tsum_mul_right]
  refine tendsto_tsum_of_dominated_convergence (bound := fun i => ‖u i‖ * K ^ 2) (hu.mul_right _)
    (fun i => ?_) (Eventually.of_forall fun a i => ?_)
  · have ht : Tendsto (fun a : ℕ => (i + a).toNat) atTop atTop := by
      refine tendsto_atTop.2 fun b => ?_
      filter_upwards [eventually_ge_atTop (b + i.natAbs)] with a ha
      omega
    refine (((tendsto_inv_qPoch hq).comp ht).pow 2 |>.const_mul (u i)).congr' ?_
    filter_upwards [eventually_ge_atTop i.natAbs] with a ha
    have : 0 ≤ i + a := by omega
    simp [h, this]
  · simp only [h]
    split_ifs
    · rw [norm_mul, norm_pow]; gcongr; exact hK _
    · rw [norm_zero]; positivity

end QOU.QCalculus.GaroufalidisWheelerConnection
