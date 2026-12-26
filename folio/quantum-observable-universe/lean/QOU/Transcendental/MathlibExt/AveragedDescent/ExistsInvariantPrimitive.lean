import QOU.Transcendental.MathlibExt.AveragedDescent.ExistsEqTotalD

/-!
# A limit of exact invariant forms is exact, step 14 of 15: `exists_invariant_primitive`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.exists_invariant_primitive`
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

/-- A closed invariant form whose cochain is the coboundary of an equivariant cochain is the
derivative of an invariant form. -/
theorem exists_invariant_primitive (c : Cutoff A) (q : ℕ) (η : smoothForms F U (q + 1))
    (hη : d η = 0) (hηΓ : η ∈ (A.formsρ σ (q + 1)).invariants) (b : (Fin (q + 1) → Γ) → F)
    (hbΓ : ∀ g γ, b (fun i => g * γ i) = σ g (b γ))
    (hb : B.cochain (μ := μ) (q + 1) (homog U (q + 1) η) = cobd (R := ℝ) (q + 1) b) :
    ∃ ξ ∈ (A.formsρ σ q).invariants, η = d ξ := by
  have hp (k : ℕ) (g : Γ) (γ : Fin k → Γ) :
      B.coneProd (μ := μ) F k (fun i => g * γ i) (homog U (q + 1) η) =
        A.totalRho σ g (B.coneProd (μ := μ) F k γ (homog U (q + 1) η)) := by
    refine Eq.trans ?_ (B.totalRho_prod σ k g γ _).symm
    rw [A.totalRho_homog, hηΓ g]
  obtain ⟨w, hw, hw'⟩ := B.exists_eq_totalD σ c q (homog U (q + 1) η)
    (fun n h => Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h η)
    (by rw [totalD_homog, hη, map_zero]) b hb
    (fun k => {w | ∀ g γ, w (fun i => g * γ i) = A.totalRho σ g (w γ)})
    (fun k w hw g γ => by
      refine (congrArg₂ (fun x y => HomotopyDescent.sign k • x - totalD y) (hp k g γ)
        (fill_totalAvg_smul σ c k w hw g γ)).trans ?_
      rw [map_sub, map_zsmul, A.totalRho_totalD])
    (fun g γ => by
      refine (congrArg₂ (fun x y => HomotopyDescent.sign (q + 1) •
        (x - (-1 : ℤ) ^ (q + 1) • constTotal U y)) (hp (q + 1) g γ) (hbΓ g γ)).trans ?_
      rw [map_zsmul, map_sub, map_zsmul, A.totalRho_constTotal])
  refine ⟨fill (c.totalAvg σ) 0 w Fin.elim0 q, fun g => ?_,
    (Pi.single_eq_same (M := fun n => smoothForms F U n) (q + 1) η).symm.trans
      (congrFun hw' (q + 1))⟩
  refine (congrFun (fill_totalAvg_smul σ c 0 w hw g Fin.elim0) q).symm.trans ?_
  exact congrArg (fun y => fill (c.totalAvg σ) 0 w y q) (Subsingleton.elim _ _)

end AveragedCones

end MathlibExt.SmoothForms
