import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.DenseComplPrefactorBinv

/-!
# `FaddeevRatioPeriodic`, step 8 of 9: `periodic_b_of_continuous`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 periodic_b_of_continuous
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- **Given that the ratio is entire, `ib`-periodicity holds EVERYWHERE.**

The algebra gives it off the prefactor zeros; those are nowhere dense; a
continuous function is determined by its values on a dense set. So the open input
`hibinv` (bean qou-rp5f) is not independent of `hratio` (bean qou-cons) — it
follows from it. -/
theorem periodic_b_of_continuous (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ)
    (hcont : Continuous (fun z => Ψ z / Φ z)) (w : ℂ) :
    Ψ (w - I * b) / Φ (w - I * b) = Ψ w / Φ w := by
  have hdense : Dense {x : ℂ |
      1 + Complex.exp (2 * (Real.pi : ℂ) * b * (x - I * (b / 2))) = 0}ᶜ := by
    refine dense_compl_zeros
      (g := fun x => 1 + Complex.exp (2 * (Real.pi : ℂ) * b * (x - I * (b / 2))))
      ((differentiable_const 1).add (Complex.differentiable_exp.comp (by fun_prop)))
      (z₀ := I * (b / 2)) ?_
    simp
  have hshift : Continuous (fun z => Ψ (z - I * b) / Φ (z - I * b)) :=
    hcont.comp (by fun_prop)
  have heq : Set.EqOn (fun z => Ψ (z - I * b) / Φ (z - I * b)) (fun z => Ψ z / Φ z)
      {x : ℂ | 1 + Complex.exp (2 * (Real.pi : ℂ) * b * (x - I * (b / 2))) = 0}ᶜ :=
    fun x hx => ratio_periodic_b hΦ hΨ x hx
  exact congrFun (Continuous.ext_on hdense hshift hcont heq) w

end QOU.Mathlib.FaddeevRatioPeriodic
