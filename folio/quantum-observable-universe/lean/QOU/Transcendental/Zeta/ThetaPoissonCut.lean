import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable
import QOU.Core.CutLimit

/-!
# Poisson summation for the Gaussian, as located cuts

The theta series `θ(b) = Σ_{n ∈ ℤ} exp(−π b n²)` on `b > 0` is a located cut through its symmetric
partial sums `S_N(b) = Σ_{|n| ≤ N} exp(−π b n²)`, and the Poisson identity
`θ(a) = a^{−1/2} θ(1/a)` is an equality between the points of two such cuts. This is the Gaussian
Poisson input behind the functional equation of `ζ` (Riemann's theta proof; Tate's Poisson step at
the archimedean place).

Not claimed: Poisson summation is not re-derived here from cuts. The identity itself is Mathlib's
`Real.tsum_exp_neg_mul_int_sq`; the new content is that both sides are located cuts, so the
statement has the corpus form `ConvergesTo _ _`.

Literature: Riemann (1859); Edwards §1.6; Mathlib `Analysis/SpecialFunctions/Gaussian/PoissonSummation`.
Archimedean step: T2 `theta_functional_equation_cut`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.ThetaPoissonCut

open Filter Topology QOU.Core.CutLimit

/-- Symmetric partial sums of the theta series. -/
noncomputable def thetaPartial (b : ℝ) (N : ℕ) : ℝ :=
  ∑ n ∈ Finset.Icc (-(N : ℤ)) N, Real.exp (-Real.pi * b * (n : ℝ) ^ 2)

/-- **Poisson summation for the Gaussian as located cuts**: both theta series are cuts (through
their symmetric partial sums), and the points satisfy `θ(a) = a^{−1/2} θ(1/a)`. -/
theorem theta_functional_equation_cut {a : ℝ} (ha : 0 < a) :
    ∃ T U : ℝ, ConvergesTo (thetaPartial a) T ∧ ConvergesTo (thetaPartial (1 / a)) U ∧
      T = 1 / a ^ (1 / 2 : ℝ) * U := by
  have key : ∀ {b : ℝ}, 0 < b →
      ConvergesTo (thetaPartial b) (∑' n : ℤ, Real.exp (-Real.pi * b * (n : ℝ) ^ 2)) := by
    intro b hb
    have hsum : Summable (fun n : ℤ => Real.exp (-Real.pi * b * (n : ℝ) ^ 2)) := by
      have h := (summable_jacobiTheta₂_term_iff 0 (Complex.I * b)).2 (by simpa using hb)
      have h2 := summable_norm_iff.2 h
      have h3 : (fun n : ℤ => ‖jacobiTheta₂_term n 0 (Complex.I * b)‖) =
          fun n : ℤ => Real.exp (-Real.pi * b * (n : ℝ) ^ 2) := by
        funext n
        rw [norm_jacobiTheta₂_term]; simp; ring_nf
      rwa [h3] at h2
    have hs := hsum.hasSum
    have hmono : Monotone (fun N : ℕ => Finset.Icc (-(N : ℤ)) N) := by
      intro m n hmn k hk
      simp only [Finset.mem_Icc] at hk ⊢
      have : (m : ℤ) ≤ n := by exact_mod_cast hmn
      omega
    have hcof : Tendsto (fun N : ℕ => Finset.Icc (-(N : ℤ)) N) atTop atTop :=
      tendsto_atTop_finset_of_monotone hmono fun k =>
        ⟨k.natAbs, by simp only [Finset.mem_Icc]; omega⟩
    have h := hs.comp hcof
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h ε hε
    exact ⟨N, fun n hn => by have := hN n hn; rw [Real.dist_eq] at this; exact this⟩
  refine ⟨_, _, key ha, key (one_div_pos.2 ha), ?_⟩
  rw [Real.tsum_exp_neg_mul_int_sq ha]
  congr 2
  funext n
  congr 1
  ring

end QOU.Transcendental.Zeta.ThetaPoissonCut
