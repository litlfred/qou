import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight
import QOU.Core.CutLimit

/-!
# The Garoufalidis–Wheeler `q`-Laplace solution `f⁽¹⁾(t, λ; q)` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit exhausting sequence) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
On the validity locus `Valid z u τ` of Theorem 1.7(a), the bilateral Laplace series
`∑' n : ℤ, laplaceTerm z u τ n` in `f1 z u τ` (eq. (205)) is summable. Because the symmetric
integer intervals `Icc (-n) n` exhaust `ℤ` (`k ∈ s → |k| ≤ ∑_{j ∈ s} |j|`), the symmetric partial
sums `P · ∑_{k = -n}^n laplaceTerm z u τ k` converge to `f1 z u τ`: the norm error is a located
sequence cut converging to `0`, and the real and imaginary parts are located sequence cuts
converging to `(f1 z u τ).re` and `(f1 z u τ).im`.

Archimedean step: T2 f1_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GWFOneLocatedCut

open QOU.Core.CutLimit MathlibExt.QPochhammerTheta
  QOU.QCalculus.GaroufalidisWheelerFigureEight
  QOU.QCalculus.GaroufalidisWheelerSlash Filter Topology

/-- **`f1 z u τ` is located via its symmetric bilateral Laplace partial sums** wherever the
Laplace series is summable (in particular throughout `Valid z u τ`). -/
theorem f1_convergesTo {z u τ : ℂ} (hsum : Summable (laplaceTerm z u τ)) :
    ConvergesTo (fun n : ℕ => ‖jacobiTheta (e z) (e τ) /
        (qPochInf (e τ) (e τ) ^ 2 * jacobiTheta (e u) (e (τ / 2))) *
        (∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k) - f1 z u τ‖) 0 ∧
    ConvergesTo (fun n : ℕ => (jacobiTheta (e z) (e τ) /
        (qPochInf (e τ) (e τ) ^ 2 * jacobiTheta (e u) (e (τ / 2))) *
        (∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k)).re) (f1 z u τ).re ∧
    ConvergesTo (fun n : ℕ => (jacobiTheta (e z) (e τ) /
        (qPochInf (e τ) (e τ) ^ 2 * jacobiTheta (e u) (e (τ / 2))) *
        (∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k)).im) (f1 z u τ).im := by
  set P : ℂ := jacobiTheta (e z) (e τ) /
    (qPochInf (e τ) (e τ) ^ 2 * jacobiTheta (e u) (e (τ / 2)))
  have hI : Tendsto (fun n : ℕ => Finset.Icc (-(n : ℤ)) (n : ℤ)) atTop atTop :=
    tendsto_atTop_atTop.mpr fun s => ⟨∑ k ∈ s, k.natAbs, fun n hn k hk => by
      have hle : k.natAbs ≤ n :=
        (Finset.single_le_sum (fun _ _ => Nat.zero_le _) hk).trans hn
      exact Finset.mem_Icc.mpr ⟨by omega, by omega⟩⟩
  have hS : Tendsto (fun n : ℕ => ∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k)
      atTop (𝓝 (∑' k : ℤ, laplaceTerm z u τ k)) :=
    hsum.hasSum.comp hI
  have hP : Tendsto (fun n : ℕ => P * ∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k)
      atTop (𝓝 (f1 z u τ)) := by
    simpa [f1, P] using (tendsto_const_nhds (x := P)).mul hS
  refine ⟨?_, ?_, ?_⟩
  · have hnorm : Tendsto (fun n : ℕ =>
        ‖P * (∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k) - f1 z u τ‖)
        atTop (𝓝 0) := by
      simpa using (hP.sub (tendsto_const_nhds (x := f1 z u τ))).norm
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hnorm ε hε
    refine ⟨N, fun n hn => ?_⟩
    have := hN n hn
    rwa [Real.dist_eq] at this
  · have hre : Tendsto (fun n : ℕ =>
        (P * ∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k).re)
        atTop (𝓝 (f1 z u τ).re) :=
      (Complex.continuous_re.tendsto _).comp hP
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hre ε hε
    refine ⟨N, fun n hn => ?_⟩
    have := hN n hn
    rwa [Real.dist_eq] at this
  · have him : Tendsto (fun n : ℕ =>
        (P * ∑ k ∈ Finset.Icc (-(n : ℤ)) (n : ℤ), laplaceTerm z u τ k).im)
        atTop (𝓝 (f1 z u τ).im) :=
      (Complex.continuous_im.tendsto _).comp hP
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp him ε hε
    refine ⟨N, fun n hn => ?_⟩
    have := hN n hn
    rwa [Real.dist_eq] at this

end QOU.Transcendental.GWFOneLocatedCut
