import QOU.Transcendental.MassTheory.MobiusRegulator
import QOU.Transcendental.MassTheory.MobiusRegulator.RegulatorShift
import QOU.Core.CutLimit

/-!
# The regularised Möbius energy `regEnergy` as a located cut along `ε = 1/(n+1)`

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
`regEnergy A L R γ` is defined as `limUnder (𝓝[>] 0)` of `A γ ε − R ε (L γ)`. Every result
about it in `QOU.MobiusRegulator` assumes that this regularised limit exists. Under that
hypothesis the `limUnder` is the limit, and sampling along `ε_n = 1/(n+1) → 0⁺` gives a
sequence converging to `regEnergy A L R γ`. So the energy is the located cut of the
regularised values `A γ ε_n − R ε_n (L γ)`. No new hypothesis is introduced, and the
`limUnder` is replaced by an explicit sampling sequence.

Archimedean step: T2 regEnergy_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.RegEnergyLocatedCut

open QOU.Core.CutLimit QOU.MobiusRegulator Filter Topology

/-- **The regularised energy is the located cut of its regularised values at
`ε = 1/(n+1)`**, whenever the regularised limit exists. -/
theorem regEnergy_convergesTo {Γ : Type*} (A : Γ → ℝ → ℝ) (L : Γ → ℝ) (R : ℝ → ℝ → ℝ)
    (γ : Γ) (h : ∃ E, Tendsto (fun ε => A γ ε - R ε (L γ)) (𝓝[>] 0) (𝓝 E)) :
    ConvergesTo (fun n : ℕ => A γ (1 / ((n : ℝ) + 1)) - R (1 / ((n : ℝ) + 1)) (L γ))
      (regEnergy A L R γ) := by
  obtain ⟨E, hE⟩ := h
  have hlim : regEnergy A L R γ = E := by unfold regEnergy; exact hE.limUnder_eq
  rw [hlim]
  have hseq : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_one_div_add_atTop_nhds_zero_nat,
      Eventually.of_forall fun n => show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity⟩
  have hT := hE.comp hseq
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hT ε hε
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rwa [Real.dist_eq] at this

end QOU.Transcendental.RegEnergyLocatedCut
