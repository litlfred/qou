import QOU.Transcendental.Observations.ConjecturesReal
import QOU.Transcendental.Observations.ConjecturesReal.KashaevSubleadingRemainderDivergenceReal
import QOU.Core.CutLimit

/-!
# The punctured-neighbourhood limit `classicalLimit` as a located cut along `x + 1/(n+1)`

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit sampling sequence) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
`classicalLimit f x` selects the punctured-neighbourhood limit of `f` at `x` whenever that limit
exists. Under the existence hypothesis `∃ L, Tendsto f (nhdsWithin x {x}ᶜ) (nhds L)` that every
consumer in `QOU.AppendixSurreals` assumes, sampling at `x_n = x + 1/(n+1) → x` inside `{x}ᶜ`
makes `f x_n` converge to `classicalLimit f x` as a located sequence cut (`ConvergesTo`).

Archimedean step: T2 classicalLimit_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.ClassicalLimitLocatedCut

open QOU.Core.CutLimit QOU.AppendixSurreals Filter Topology

/-- **The punctured-neighbourhood limit `classicalLimit f x` is the located cut of the sampled
values `f (x + 1/(n+1))`**, whenever the punctured-neighbourhood limit exists. -/
theorem classicalLimit_convergesTo (f : ℝ → ℝ) (x : ℝ)
    (h : ∃ L, Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L)) :
    ConvergesTo (fun n : ℕ => f (x + 1 / ((n : ℝ) + 1))) (classicalLimit f x) := by
  obtain ⟨L, hL⟩ := h
  rw [classicalLimit_of_tendsto hL]
  have hadd : Tendsto (fun n : ℕ => x + 1 / ((n : ℝ) + 1)) atTop (𝓝 x) := by
    simpa using (tendsto_const_nhds (x := x)).add tendsto_one_div_add_atTop_nhds_zero_nat
  have hseq : Tendsto (fun n : ℕ => x + 1 / ((n : ℝ) + 1)) atTop (nhdsWithin x {x}ᶜ) :=
    tendsto_nhdsWithin_iff.mpr ⟨hadd, Eventually.of_forall fun n => by
      show x + 1 / ((n : ℝ) + 1) ≠ x
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith⟩
  have hT := hL.comp hseq
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hT ε hε
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rwa [Real.dist_eq] at this

end QOU.Transcendental.ClassicalLimitLocatedCut
