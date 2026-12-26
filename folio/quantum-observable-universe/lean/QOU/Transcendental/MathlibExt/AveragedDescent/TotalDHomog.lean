import QOU.Transcendental.MathlibExt.AveragedDescent.ProdApplyEqZero

/-!
# A limit of exact invariant forms is exact, step 11 of 15: `totalD_homog`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.totalD_homog`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology

variable {Γ E F P : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]

namespace AveragedCones

variable {A : SmoothAction Γ U} {μ : Measure P} [IsFiniteMeasureOnCompacts μ]
  (B : AveragedCones A μ) (σ : Γ →* (F →L[ℝ] F))

/-- The constant family with the mean value of a family. -/
noncomputable def totalMean (γ : Γ) : TotalForms F U →ₗ[ℝ] TotalForms F U :=
  constTotal U ∘ₗ B.mean (μ := μ) γ ∘ₗ LinearMap.proj 0

omit [CompleteSpace F] in
theorem totalD_homog (q : ℕ) (φ : smoothForms F U q) :
    totalD (homog U q φ) = homog U (q + 1) (d φ) := by
  funext n
  by_cases h : n = q + 1
  · subst h
    refine (congrArg d (Pi.single_eq_same (M := fun n => smoothForms F U n) q φ)).trans ?_
    exact (Pi.single_eq_same (M := fun n => smoothForms F U n) (q + 1) (d φ)).symm
  · refine Eq.trans ?_ (Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h (d φ)).symm
    match n with
    | 0 => rfl
    | n + 1 =>
      exact (congrArg d (Pi.single_eq_of_ne (M := fun n => smoothForms F U n)
        (fun h' => h (congrArg (· + 1) h')) φ)).trans (map_zero _)

end AveragedCones

end MathlibExt.SmoothForms
