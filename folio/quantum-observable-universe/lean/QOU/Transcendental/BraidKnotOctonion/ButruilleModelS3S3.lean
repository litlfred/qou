import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.FderivΘ

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`

The group `SU(2) × SU(2)` acts on itself by left multiplication. This file proves that it carries an
invariant strict nearly Kähler structure (`modelS3S3`). The space is connected and Hausdorff, the
action is transitive, and the stabiliser of a point is trivial.

At the unit element the metric and the almost complex structure on `𝔰𝔲(2) ⊕ 𝔰𝔲(2) = ℝ³ ⊕ ℝ³` are

  `g ((x, y), (x', y')) = 2 x·x' − x·y' − y·x' + 2 y·y'`, `J (x, y) = (x − 2 y, 2 x − y)/√3`.

`MathlibExt.SquareNK` proves the identities of these tensors for each Lie algebra with an invariant
form, and `InvariantNK.model` gives the manifold.

This is the first of the four models in Theorem 1 of Butruille. `ButruilleUniqueS3S3` proves that the
invariant structure is unique up to homothety.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §2.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.exists_modelS3S3`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- The invariant strict nearly Kähler data of `S³ × S³`. -/
noncomputable def invariantNK {t : ℝ} (ht : 3 * t ^ 2 = 1) : InvariantNK charted where
  g₀ := g₀
  symm v w := met_symm form_symm _ _
  pos v hv := by
    rw [g₀_apply]
    exact met_pos (fun _ => dot_pos) fun h => hv (blocks.map_eq_zero_iff.1 h)
  J₀ := J₀ t
  sq v := by rw [J₀_apply, J₀_apply, blocks.apply_symm_apply, cpx_sq ht, map_neg,
    blocks.symm_apply_apply]
  orth v w := by
    rw [g₀_apply, J₀_apply, J₀_apply, blocks.apply_symm_apply, blocks.apply_symm_apply, met_cpx ht]
    rfl
  g_inv h hh v w := by rw [stabiliser_eq hh, fderiv_move_one]; rfl
  J_inv h hh v := by rw [stabiliser_eq hh, fderiv_move_one]; rfl
  σ u := charted.φ.symm u
  hσ u _ := mul_one _
  Θ := Θ
  hΘ u _ := hasFDerivAt_Θ u
  Θ_smooth := contDiff_Θ.contDiffAt
  Θ_zero := Θ_zero
  nJ := nJ₀ t
  hnJ X v w := by
    have h := koszul ht form_symm cross_skew form_cyclic (blocks X) (blocks v) (blocks w)
    simp only [metricDeriv, map_sub, ContinuousLinearMap.sub_apply, fderiv_Θ, J₀_apply, nJ₀_apply,
      g₀_apply, blocks.apply_symm_apply]
    simp only [dmet, met_sub] at h
    linear_combination h / 2
  nearly X := by rw [nJ₀_apply, nab_self t cross_self, map_zero]
  anti X v := by
    rw [nJ₀_apply, J₀_apply, J₀_apply, blocks.apply_symm_apply, nJ₀_apply, blocks.apply_symm_apply,
      nab_cpx, map_neg]
  strict h := by
    have h1 : nJ₀ t (blocks.symm (![1, 0, 0], 0)) (blocks.symm (![0, 1, 0], 0)) = 0 := by
      rw [h]; rfl
    rw [nJ₀_apply, blocks.apply_symm_apply, blocks.apply_symm_apply,
      blocks.symm.map_eq_zero_iff] at h1
    have h2 := congrFun (congrArg Prod.fst h1) 2
    have h3 : t ≠ 0 := fun h => by rw [h] at ht; norm_num at ht
    simp [nab, cross_apply, h3] at h2

/-- **The model `S³ × S³`**: `SU(2) × SU(2)` acts simply transitively by automorphisms on a
connected strict nearly Kähler 6-manifold. -/
noncomputable def modelS3S3 {t : ℝ} (ht : 3 * t ^ 2 = 1) :
    HomogeneousModel (SU 2 × SU 2) ⊥ :=
  (invariantNK ht).model ⊥ fun g => by
    rw [Subgroup.mem_bot]
    exact ⟨stabiliser_eq, fun h => by rw [h, one_smul]⟩

/-- `S³ × S³` is a homogeneous strict nearly Kähler 6-manifold of `SU(2) × SU(2)`, with trivial
stabiliser. -/
theorem exists_modelS3S3 : ∃ P : HomogeneousModel (SU 2 × SU 2) ⊥,
    Nonempty (P.X.M ≃ₜ SU 2 × SU 2) := by
  obtain ⟨s, hs⟩ := MathlibExt.ThreeSymmetric.exists_sq_eq_three
  exact ⟨modelS3S3 (t := s / 3) (by linear_combination hs / 3), ⟨Homeomorph.refl (SU 2 × SU 2)⟩⟩

end QOU.Eightfold.ButruilleNK.SU2
