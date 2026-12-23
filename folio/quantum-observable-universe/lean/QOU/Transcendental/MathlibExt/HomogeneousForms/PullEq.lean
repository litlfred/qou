import QOU.Transcendental.MathlibExt.HomogeneousForms.MemInvariantsOneIff

/-!
# Invariant forms on a homogeneous open set, step 13 of 14: `pull_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.PointSymmetry.pull_eq`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

variable {A σ}

namespace PointSymmetry

variable (S : A.PointSymmetry p)

include S in
theorem pull_eq (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x) {η : smoothForms F U n}
    (hη : η ∈ (A.formsρ (1 : G →* (F →L[ℝ] F)) n).invariants) :
    pull S.s S.contDiffOn S.mapsTo η = (-1 : ℝ) ^ n • η := by
  refine A.eq_of_apply_eq 1 hp ht ((mem_invariants_one_iff _).2 fun g => ?_)
    (Submodule.smul_mem _ _ hη) ?_
  · have hθ : ContDiffOn ℝ ∞ (fun x => S.s (A.act g x)) U :=
      S.contDiffOn.comp (A.contDiffOn g) (A.mapsTo g)
    have hθ' : MapsTo (fun x => S.s (A.act g x)) U U := S.mapsTo.comp (A.mapsTo g)
    refine (pull_pull (A.contDiffOn g) (A.mapsTo g) S.contDiffOn S.mapsTo hθ hθ'
      (fun _ _ => rfl) η).trans ?_
    refine (pull_pull S.contDiffOn S.mapsTo (A.contDiffOn (S.τ g)) (A.mapsTo (S.τ g)) hθ hθ'
      (S.s_act g) η).symm.trans ?_
    rw [(mem_invariants_one_iff η).1 hη]
  · rw [pull_apply _ _ _ hp, S.s_p, S.fderiv_s]
    ext v
    have h := (η.1 p).toMultilinearMap.map_smul_univ (fun _ => (-1 : ℝ)) v
    simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, neg_one_smul] at h
    exact h

end PointSymmetry

end SmoothAction

end MathlibExt.SmoothForms
