import BraidKnotOctonion.OneLoop.Independence
import MathlibExt.FormalGaussian.Average

/-!
# Determinants of square arrays: products and inverses

For the volume form `vol` of `OneLoop.Invariant`: it is multiplicative (`vol_mul`), it takes values
in a subring that contains the entries (`vol_mem`), and an array with an invertible determinant
has an inverse, with the determinant as a common denominator (`exists_inverse`).

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, §1.3.
-/

set_option autoImplicit false

open Finset MathlibExt.FormalGaussian

namespace OneLoop

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The determinant of an array with entries in a subring is in the subring. -/
theorem vol_mem (P : Subring R) {v : Fin n → Fin n → R} (h : ∀ I i, v I i ∈ P) : vol v ∈ P := by
  have h1 : v = fun I => ∑ i, v I i • Pi.basisFun R (Fin n) i := by
    funext I
    exact ((Pi.basisFun R (Fin n)).sum_repr (v I)).symm
  rw [h1, vol]
  change (Pi.basisFun R (Fin n)).det.toMultilinearMap _ ∈ P
  rw [MultilinearMap.map_sum]
  refine P.sum_mem fun r _ => ?_
  rw [MultilinearMap.map_smul_univ, smul_eq_mul]
  refine P.mul_mem (P.prod_mem fun I _ => h _ _) ?_
  change (Pi.basisFun R (Fin n)).det (fun I => Pi.basisFun R (Fin n) (r I)) ∈ P
  by_cases hr : Function.Injective r
  · let σ : Equiv.Perm (Fin n) := Equiv.ofBijective r (Finite.injective_iff_bijective.1 hr)
    have h2 := (Pi.basisFun R (Fin n)).det.map_perm (Pi.basisFun R (Fin n)) σ
    rw [Module.Basis.det_self] at h2
    have h3 : (Pi.basisFun R (Fin n)).det (fun I => Pi.basisFun R (Fin n) (r I)) =
        σ.sign • (1 : R) := h2
    rw [h3, Units.smul_def, zsmul_eq_mul, mul_one]
    exact intCast_mem P _
  · rw [Function.Injective] at hr
    push_neg at hr
    obtain ⟨a, b, hab, hne⟩ := hr
    rw [(Pi.basisFun R (Fin n)).det.map_eq_zero_of_eq _ (by rw [hab]) hne]
    exact P.zero_mem

/-- The determinant of a product. -/
theorem vol_mul (B H : Fin n → Fin n → R) :
    vol (fun I i => ∑ k, B I k * H k i) = vol B * vol H := by
  let φ : (Fin n → R) →ₗ[R] Fin n → R := (Pi.basisFun R (Fin n)).constr R H
  have h1 : ∀ w : Fin n → R, φ w = fun i => ∑ k, w k * H k i := fun w => by
    funext i
    rw [Module.Basis.constr_apply_fintype, Finset.sum_apply]
    rfl
  have h := DFunLike.congr_fun
    (((Pi.basisFun R (Fin n)).det.compLinearMap φ).eq_smul_basis_det (Pi.basisFun R (Fin n))) B
  have h2 : ((Pi.basisFun R (Fin n)).det.compLinearMap φ) (Pi.basisFun R (Fin n)) = vol H := by
    rw [AlternatingMap.compLinearMap_apply]
    exact congrArg _ (funext fun k => (Pi.basisFun R (Fin n)).constr_basis R H k)
  rw [h2, AlternatingMap.smul_apply, smul_eq_mul, mul_comm] at h
  refine Eq.trans ?_ h
  rw [AlternatingMap.compLinearMap_apply]
  exact congrArg _ (funext fun I => (h1 (B I)).symm)

/-- **Cramer's rule**: an array with an invertible determinant has an inverse, and the determinant
is a common denominator of its entries. -/
theorem exists_inverse {H : Fin n → Fin n → R} (h : IsUnit (vol H)) : ∃ G, IsInverse H G ∧
    ∀ P : Subring R, (∀ i j, H i j ∈ P) → ∀ i j, vol H * G i j ∈ P := by
  obtain ⟨hli, hsp⟩ := (Module.Basis.is_basis_iff_det (Pi.basisFun R (Fin n))).2 h
  let b := Module.Basis.mk hli hsp.ge
  have hb : ∀ j, b j = H j := fun j => Module.Basis.mk_apply _ _ j
  let G : Fin n → Fin n → R := fun k j => b.repr (Pi.basisFun R (Fin n) k) j
  have h1 : ∀ k, ∑ j, G k j • H j = Pi.basisFun R (Fin n) k := fun k => by
    simp_rw [← hb]
    exact b.sum_repr _
  have h2 : ∀ k i, ∑ j, G k j * H j i = if k = i then 1 else 0 := fun k i => by
    have := congrFun (h1 k) i
    rw [Finset.sum_apply, Pi.basisFun_apply, Pi.single_apply] at this
    simpa [eq_comm] using this
  refine ⟨G, ⟨h2, fun i j => ?_⟩, fun P hP k j => ?_⟩
  · have h3 : H i = ∑ j, (∑ k, H i k * G k j) • H j := by
      funext l
      simp_rw [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, sum_mul, mul_assoc]
      rw [sum_comm]
      simp_rw [← mul_sum, h2]
      simp
    have h4 := congrArg (fun v => b.repr v j) h3
    simp only [← hb, map_sum, map_smul, Module.Basis.repr_self, Finsupp.coe_finset_sum,
      Finset.sum_apply, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one,
      mul_zero, sum_ite_eq', mem_univ, if_true] at h4
    rw [h4]
    simp_rw [hb]
  · have h3 : vol H * G k j = vol (Function.update H j (Pi.basisFun R (Fin n) k)) := by
      rw [← h1 k, vol_update_sum]
      simp_rw [vol_update_smul]
      rw [sum_eq_single j, Function.update_eq_self, mul_comm]
      · intro l _ hl
        rw [vol_eq_zero (I := j) (J := l) (by simp [Function.update_of_ne hl]) (Ne.symm hl),
          mul_zero]
      · simp
    rw [h3]
    refine vol_mem P fun I i => ?_
    rcases eq_or_ne I j with rfl | hI
    · rw [Function.update_self, Pi.basisFun_apply, Pi.single_apply]
      split_ifs
      exacts [P.one_mem, P.zero_mem]
    · rw [Function.update_of_ne hI]
      exact hP _ _

end OneLoop
