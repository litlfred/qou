import QOU.Transcendental.MathlibExt.AveragedDescent.CochainTotalRho

/-!
# A limit of exact invariant forms is exact, step 9 of 15: `cochain_totalD`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.cochain_totalD`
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

/-- **Stokes' formula** for the mean over the vertices. -/
theorem cochain_totalD (k : ℕ) (t : TotalForms F U) :
    B.cochain (μ := μ) (k + 1) (totalD t) = cobd (R := ℝ) (k + 1) (B.cochain (μ := μ) k t) := by
  funext γ
  let u (δ : Fin k → Γ) : TotalForms F U := B.coneProd (μ := μ) F k δ t
  let m := B.mean (F := F) (μ := μ) (γ (Fin.last (k + 1)))
  have h : (0 : smoothForms F U 0) = (-1 : ℤ) ^ k • (cobd (R := ℝ) k u (Fin.init γ) 0 -
      B.coneProd (μ := μ) F (k + 1) (Fin.init γ) (totalD t) 0) -
        constForm (B.cochain (μ := μ) k t (Fin.init γ)) :=
    congrFun (D_prod_succ (D := totalD) (P := B.cone (μ := μ) F)
      (ε := fun γ => constTotal U ∘ₗ B.mean (μ := μ) γ ∘ₗ LinearMap.proj 0) (B.totalD_cone)
      (fun γ _ t => B.cone_constTotal γ _) k (Fin.init γ) t) 0
  have h₁ := congrArg m h
  have h₂ : m (cobd (R := ℝ) k u (Fin.init γ) 0) =
      ∑ i : Fin (k + 1), (-1 : ℤ) ^ (i : ℕ) • B.cochain (μ := μ) k t (i.castSucc.removeNth γ) := by
    rw [cobd_apply, Finset.sum_apply, map_sum]
    refine Finset.sum_congr rfl fun i _ => (map_zsmul m _ (u (i.removeNth (Fin.init γ)) 0)).trans ?_
    have e₁ : (i.castSucc.removeNth γ : Fin (k + 1) → Γ) (Fin.last k) = γ (Fin.last (k + 1)) :=
      congrArg γ (by rw [Fin.succAbove_of_le_castSucc _ _ (Fin.castSucc_le_castSucc_iff.2
        (Fin.le_last i)), Fin.succ_last])
    have e₂ : Fin.init (i.castSucc.removeNth γ : Fin (k + 1) → Γ) = i.removeNth (Fin.init γ) :=
      funext fun j => congrArg γ (Fin.castSucc_succAbove_castSucc)
    rw [cochain, e₁, e₂]
  have h₃ : m (constForm (B.cochain (μ := μ) k t (Fin.init γ))) =
      B.cochain (μ := μ) k t (Fin.init γ) := B.mean_constForm _ _
  rw [map_zero, map_sub, map_zsmul, map_sub, h₂, h₃, eq_comm, sub_eq_zero] at h₁
  have h₄ : (-1 : ℤ) ^ k • (-1 : ℤ) ^ k • (∑ i : Fin (k + 1), (-1 : ℤ) ^ (i : ℕ) •
      B.cochain (μ := μ) k t (i.castSucc.removeNth γ) -
        m (B.coneProd (μ := μ) F (k + 1) (Fin.init γ) (totalD t) 0)) =
          (-1 : ℤ) ^ k • B.cochain (μ := μ) k t (Fin.init γ) := congrArg ((-1 : ℤ) ^ k • ·) h₁
  rw [smul_smul, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_smul, sub_eq_iff_eq_add] at h₄
  have h₅ : (Fin.last (k + 1)).removeNth γ = Fin.init γ := Fin.removeNth_last γ
  change m (B.coneProd (μ := μ) F (k + 1) (Fin.init γ) (totalD t) 0) = _
  rw [cobd_apply, Fin.sum_univ_castSucc, h₅, Fin.val_last, pow_succ, mul_neg_one, neg_smul]
  simp only [Fin.coe_castSucc]
  rw [h₄]
  abel

end AveragedCones

end MathlibExt.SmoothForms
