import QOU.Transcendental.MathlibExt.AveragedDescent.FillTotalAvgSmul

/-!
# A limit of exact invariant forms is exact, step 13 of 15: `exists_eq_totalD`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.exists_eq_totalD`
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

/-- The descent for the averaged cone operators, without equivariance. -/
theorem exists_eq_totalD (c : Cutoff A) (q : ℕ) (t : TotalForms F U)
    (hs : ∀ n, n ≠ q + 1 → t n = 0) (ht : totalD t = 0) (b : (Fin (q + 1) → Γ) → F)
    (hb : B.cochain (μ := μ) (q + 1) t = cobd (R := ℝ) (q + 1) b)
    (S : ∀ k, Set ((Fin k → Γ) → TotalForms F U))
    (hS : ∀ k, ∀ w ∈ S (k + 1), (fun γ : Fin k → Γ => HomotopyDescent.sign k •
      B.coneProd (μ := μ) F k γ t - totalD (fill (c.totalAvg σ) k w γ)) ∈ S k)
    (hS' : (fun γ : Fin (q + 1) → Γ => HomotopyDescent.sign (q + 1) •
      (B.coneProd (μ := μ) F (q + 1) γ t - (-1 : ℤ) ^ (q + 1) • constTotal U (b γ))) ∈ S (q + 1)) :
    ∃ w ∈ S 1, t = totalD (fill (c.totalAvg σ) 0 w Fin.elim0) := by
  have hbt (γ : Fin (q + 2) → Γ) : B.totalMean (μ := μ) (γ (Fin.last (q + 1)))
      (B.coneProd (μ := μ) F (q + 1) (Fin.init γ) t) =
        cobd (R := ℝ) (q + 1) (fun γ => constTotal U (b γ)) γ := by
    refine (congrArg (constTotal U) (congrFun hb γ)).trans ?_
    exact (cobd_linearMap_comp (q + 1) (constTotal U) b γ).symm
  have hD (γ : Γ) (t : TotalForms F U) : totalD (B.cone (μ := μ) F γ t) =
      t - B.cone (μ := μ) F γ (totalD t) - B.totalMean (μ := μ) γ t := B.totalD_cone γ t
  have hD₀ (γ δ : Γ) (t : TotalForms F U) :
      B.cone (μ := μ) F γ (B.totalMean (μ := μ) δ t) = 0 := B.cone_constTotal γ _
  have hε (k : ℕ) (hk : k ≤ q) (γ : Γ) (δ : Fin k → Γ) :
      B.totalMean (μ := μ) γ (B.coneProd (μ := μ) F k δ t) = 0 := by
    change constTotal U (B.mean (μ := μ) γ (B.coneProd (μ := μ) F k δ t 0)) = 0
    rw [B.prod_apply_eq_zero k δ 0 t (hs _ (by omega)), map_zero, map_zero]
  have hq (γ : Fin (q + 2) → Γ) : B.coneProd (μ := μ) F (q + 2) γ t = 0 :=
    funext fun n => B.prod_apply_eq_zero _ γ n t (hs _ (by omega))
  have havg (t : TotalForms F U) : c.totalAvg σ (fun _ => t) = t :=
    funext fun n => (c.averaging σ n).avg_const (t n)
  exact exists_eq_D (D := totalD) (P := B.cone (μ := μ) F)
    (ε := B.totalMean (μ := μ)) (avg := c.totalAvg σ) havg totalD_totalD hD hD₀ ht q hε hq
    (fun γ => constTotal U (b γ)) (fun γ => totalD_constTotal _) hbt S hS hS'

end AveragedCones

end MathlibExt.SmoothForms
