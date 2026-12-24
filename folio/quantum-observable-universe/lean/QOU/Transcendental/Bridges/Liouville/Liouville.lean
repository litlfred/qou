import QOU.Core.LiouvilleStep
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.Topology.Algebra.Polynomial

/-!
# QOU.Transcendental.Bridges.Liouville.Liouville — the Liouville cut is transcendental in ℝ

Owner, 2026-12-04 (Carl, family split 20:50Z and thread "Build transcendental
naming bridges" 21:10Z): the **Liouville** family (`Bridges/Liouville/`) has no
governing conjecture; transcendence comes from approximation speed alone.

The proof is on cuts (`QOU.Core.LiouvilleStep.liouvilleStep_not_root`, all over
`ℚ`). This bridge only transports it: if an integer polynomial vanished at the
real value, it would vanish on the cut, by continuity of the polynomial
(`agree_of_aeval_eq_zero`). Hence the real value of `Σ 10^{−(k+1)!}` is
transcendental over `ℤ` in Mathlib's sense (`transcendental_value`).

Archimedean step: T2 transcendental_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Liouville

open QOU.Core.LiouvilleStep QOU.Core.ArchimedeanStep QOU.Core.Atlas
open QOU.Transcendental.Realisation.CutRealisation Filter Polynomial

/-- If an integer polynomial vanishes at the real value of an adelic step over
`ℚ`, it vanishes on the cut. -/
theorem agree_of_aeval_eq_zero {R : Type*} [CommRing R] (S : AdelicStep R ℚ) (P : ℤ[X])
    (hP : aeval (value S) P = 0) :
    Agree (fun n => (P.map (Int.castRingHom ℚ)).eval (S.realStage n)) (fun _ => 0) := by
  have hlim : Tendsto (fun n => aeval ((S.realStage n : ℚ) : ℝ) P) atTop (nhds 0) := by
    rw [← hP]
    exact ((Polynomial.continuous_aeval P).tendsto _).comp (tendsto_realise S)
  intro ε hε
  rw [Metric.tendsto_atTop] at hlim
  obtain ⟨N, hN⟩ := hlim ε (by exact_mod_cast hε)
  refine ⟨N, fun n hn => ?_⟩
  have h := hN n hn
  rw [Real.dist_eq, sub_zero] at h
  have hc : aeval ((S.realStage n : ℚ) : ℝ) P =
      (((P.map (Int.castRingHom ℚ)).eval (S.realStage n) : ℚ) : ℝ) := by
    rw [eval_map, aeval_def,
      show algebraMap ℤ ℝ = (Rat.castHom ℝ).comp (Int.castRingHom ℚ) from RingHom.ext_int _ _]
    have h2 := Polynomial.hom_eval₂ P (Int.castRingHom ℚ) (Rat.castHom ℝ) (S.realStage n)
    simpa using h2.symm
  rw [hc] at h
  rw [sub_zero]
  exact_mod_cast h.le

/-- **Bridge.** The real value of the Liouville cut `Σ 10^{−(k+1)!}` is
transcendental over `ℤ`. -/
theorem transcendental_value : Transcendental ℤ (value liouvilleStep) := by
  rintro ⟨P, hP0, hP⟩
  exact liouvilleStep_not_root P hP0 (agree_of_aeval_eq_zero liouvilleStep P hP)

end QOU.Transcendental.Bridges.Liouville
