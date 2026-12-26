import QOU.Core.SlTwoEntries
import QOU.Core.PoincareOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff

/-!
# The link of a special singular frame field has volume zero

The lift of the link is a countable union of smooth curves in `ℝ³`.

Archimedean step: T3 FrameField.volume_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

theorem smul_origin (g : SL2C) : g • origin = (rowNorm g)⁻¹ • originNum g :=
  (mobiusSMul_of_mem (show origin ∈ upperHalfSpace by simp [origin, upperHalfSpace])).trans (poincareExt_origin g)

variable {Γ : Subgroup SL2C}

/-- **The link has volume zero.** -/
theorem FrameField.volume_link [Countable Γ] (S : FrameField Γ) : volume S.link = 0 := by
  have h : S.link = ⋃ (j : Fin S.r) (γ : Γ), range fun x => ((γ : SL2C) * (S.curve j).frame x) • origin := by
    ext p
    simp only [mem_iUnion, mem_range, S.mem_link, ClosedCurve.point, mul_smul]
    exact ⟨fun ⟨j, x, γ, hγ, e⟩ => ⟨j, ⟨γ, hγ⟩, x, e.symm⟩, fun ⟨j, γ, x, e⟩ => ⟨j, x, γ, γ.2, e.symm⟩⟩
  rw [h]
  refine measure_iUnion_null fun j => measure_iUnion_null fun γ => ?_
  have hs : ∀ i k, ContDiff ℝ 1 fun x => ((γ : SL2C) * (S.curve j).frame x) i k := fun i k => by
    have h1 := fun i k => ((S.curve j).smooth i k).of_le (show (1 : WithTop ℕ∞) ≤ ((⊤ : ℕ∞) : WithTop ℕ∞) by exact_mod_cast le_top)
    have e : (fun x => ((γ : SL2C) * (S.curve j).frame x) i k) = fun x => (γ : SL2C) i 0 * (S.curve j).frame x 0 k +
        (γ : SL2C) i 1 * (S.curve j).frame x 1 k := by
      funext x; simp [mul_entry]
    rw [e]
    exact (contDiff_const.mul (h1 0 k)).add (contDiff_const.mul (h1 1 k))
  have hr : ∀ i k, ContDiff ℝ 1 fun x => (((γ : SL2C) * (S.curve j).frame x) i k).re := fun i k => Complex.reCLM.contDiff.comp (hs i k)
  have hi : ∀ i k, ContDiff ℝ 1 fun x => (((γ : SL2C) * (S.curve j).frame x) i k).im := fun i k => Complex.imCLM.contDiff.comp (hs i k)
  have hc : ContDiff ℝ 1 fun x => ((γ : SL2C) * (S.curve j).frame x) • origin := by
    simp only [smul_origin]
    refine ContDiff.smul (ContDiff.inv ?_ fun x => (rowNorm_pos _).ne') (contDiff_pi.2 fun m => ?_)
    · exact ((((hr 1 0).pow 2).add ((hi 1 0).pow 2)).add ((hr 1 1).pow 2)).add ((hi 1 1).pow 2)
    · fin_cases m
      · exact ((((hr 0 0).mul (hr 1 0)).add ((hi 0 0).mul (hi 1 0))).add ((hr 0 1).mul (hr 1 1))).add ((hi 0 1).mul (hi 1 1))
      · exact ((((hi 0 0).mul (hr 1 0)).sub ((hr 0 0).mul (hi 1 0))).add ((hi 0 1).mul (hr 1 1))).sub ((hr 0 1).mul (hi 1 1))
      · exact contDiff_const
  have hd : dimH (range fun x => ((γ : SL2C) * (S.curve j).frame x) • origin) < (3 : NNReal) :=
    (hc.dimH_range_le).trans_lt (by simp)
  have := measure_zero_of_dimH_lt (μ := volume) (d := 3) ?_ hd
  · exact this
  · have e := hausdorffMeasure_pi_real (ι := Fin 3)
    rw [Fintype.card_fin] at e
    rw [← e]
    exact_mod_cast Measure.AbsolutelyContinuous.rfl

end QOU.HyperbolicVolume.Neumann
