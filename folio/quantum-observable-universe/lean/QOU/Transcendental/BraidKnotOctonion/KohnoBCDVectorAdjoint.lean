import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorAnalytic
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# At real parameters the image of the `R`-matrix representation is closed under adjoints

For real `q`, `q'` and real weights with `d_i d_{i'} = ε`, the generators `t_i`, `e_i` act on
`(ℂ^N)^{⊗(n+2)}` by Hermitian matrices (`star_repr_strand`). So the image of `vecRep` is closed
under adjoints. The case needed for the KZ monodromy is `q = q' = 1`, `d_i = ±1`.

Archimedean step: T1 `exists_adjoint_vecRep`
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

/-- **The image is closed under adjoints.** -/
theorem exists_adjoint_vecRep {N : ℕ} {q q' : ℂ} {d : Fin N → ℂˣ} {ε : ℂˣ}
    (hq : starRingEnd ℂ q = q) (hq' : starRingEnd ℂ q' = q')
    (hd : ∀ i, starRingEnd ℂ (d i) = d i) (hε : ∀ i, d i * d i.rev = ε) (n : ℕ)
    (x : FreeAlgebra ℂ (Fin (n + 1) ⊕ Fin (n + 1))) :
    ∃ y, opE N (n + 2) (vecRep q q' d n y) =
      ContinuousLinearMap.adjoint (opE N (n + 2) (vecRep q q' d n x)) := by
  -- a Hermitian matrix gives a self-adjoint operator
  have herm {a : Module.End ℂ (TPow ℂ (Fin N → ℂ) (n + 2))}
      (ha : ∀ x y, star ((powBasis ℂ N (n + 2)).repr (a (powBasis ℂ N (n + 2) x)) y) =
        (powBasis ℂ N (n + 2)).repr (a (powBasis ℂ N (n + 2) y)) x) :
      ContinuousLinearMap.adjoint (opE N (n + 2) a) = opE N (n + 2) a := by
    let b := EuclideanSpace.basisFun (Idx N (n + 2)) ℂ
    have hb (i) : (euclid N (n + 2)).symm (b i) = powBasis ℂ N (n + 2) i := by
      rw [LinearEquiv.symm_apply_eq]
      ext j
      change _ = (powBasis ℂ N (n + 2)).repr (powBasis ℂ N (n + 2) i) j
      rw [Module.Basis.repr_self, EuclideanSpace.basisFun_apply, EuclideanSpace.single_apply,
        Finsupp.single_apply]
      exact if_congr eq_comm rfl rfl
    have hab (i j) : opE N (n + 2) a (b i) j =
        (powBasis ℂ N (n + 2)).repr (a (powBasis ℂ N (n + 2) i)) j := by
      rw [← hb]; rfl
    have h1 := (LinearMap.eq_adjoint_iff_basis b.toBasis b.toBasis
      (opE N (n + 2) a : _ →ₗ[ℂ] _) (opE N (n + 2) a : _ →ₗ[ℂ] _)).2 fun i j => by
        rw [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe,
          EuclideanSpace.basisFun_apply, EuclideanSpace.basisFun_apply,
          EuclideanSpace.inner_single_right, EuclideanSpace.inner_single_left,
          ← EuclideanSpace.basisFun_apply, ← EuclideanSpace.basisFun_apply, map_one, one_mul,
          one_mul, hab, hab]
        exact ha i j
    exact ((ContinuousLinearMap.eq_adjoint_iff _ _).2
      ((LinearMap.eq_adjoint_iff _ _).1 h1)).symm
  induction x using FreeAlgebra.induction with
  | grade0 r =>
    refine ⟨algebraMap ℂ _ (star r), ?_⟩
    rw [AlgHom.commutes, AlgHom.commutes, AlgEquiv.commutes, AlgEquiv.commutes,
      Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, map_smulₛₗ,
      ContinuousLinearMap.one_def, ContinuousLinearMap.adjoint_id]
    rfl
  | add x y hx hy =>
    obtain ⟨u, hu⟩ := hx
    obtain ⟨v, hv⟩ := hy
    exact ⟨u + v, by simp only [map_add, hu, hv]⟩
  | mul x y hx hy =>
    obtain ⟨u, hu⟩ := hx
    obtain ⟨v, hv⟩ := hy
    refine ⟨v * u, ?_⟩
    rw [map_mul, map_mul, hu, hv, map_mul, map_mul]
    exact (ContinuousLinearMap.adjoint_comp _ _).symm
  | grade1 i =>
    refine ⟨FreeAlgebra.ι ℂ i, (herm ?_).symm⟩
    rcases i with i | i
    · rw [vecRep_t]
      refine star_repr_strand (adj_rMat q q' hε) (fun p => ?_) n i
      simpa only [hq, hq'] using rMat_map (σ := starRingEnd ℂ) (fun i => (hd i).symm) q q' p
    · rw [vecRep_e]
      exact star_repr_strand (adj_capCup hε) (capCup_map fun i => (hd i).symm) n i

end QOU.KohnoBCD.BMWTensor
