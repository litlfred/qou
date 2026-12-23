import BraidKnotOctonion.BMWBaseChange
import BraidKnotOctonion.BMWCoordinates
import Mathlib.Algebra.Star.Basic

/-!
# The vector representation on free generators, and its transposes

For the comparison with the KZ monodromy the `R`-matrix representation is read on the free algebra
with generators `t_i`, `e_i`, because there one algebra acts for all parameters.

* `vecRep q q' d n`: the action on `(K^N)^{⊗(n+2)}`, with `t_i` the matrix `Ř` and `e_i` the
  contraction, on the strands `i`, `i+1`. The representations `soRep`, `spRep` are its quotients
  (`vecRep_eq_tensorRep`).
* `rMat_one`: for `q = q' = 1` the matrix `Ř` is the flip, for all weights `d`.
* `star_repr_strand`: over a ring with an involution, an operator on two strands that is
  self-adjoint for the standard form and has real coefficients gives a Hermitian matrix on `n + 2`
  strands.
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid
open LinearMap (BilinForm)

universe u v

variable {K : Type u} [CommRing K] {N : ℕ}

/-- The generators `t_i`, `e_i` on `(K^N)^{⊗(n+2)}`. -/
noncomputable def vecRep (q q' : K) (d : Fin N → Kˣ) (n : ℕ) :
    FreeAlgebra K (Fin (n + 1) ⊕ Fin (n + 1)) →ₐ[K] Module.End K (TPow K (Fin N → K) (n + 2)) :=
  FreeAlgebra.lift K (Sum.elim (fun i => strand (rMat q q' d) n i)
    fun i => strand (capCup (cupT d) (capT d)) n i)

@[simp] lemma vecRep_t (q q' : K) (d : Fin N → Kˣ) (n : ℕ) (i : Fin (n + 1)) :
    vecRep q q' d n (FreeAlgebra.ι K (Sum.inl i)) = strand (rMat q q' d) n i :=
  FreeAlgebra.lift_ι_apply _ _

@[simp] lemma vecRep_e (q q' : K) (d : Fin N → Kˣ) (n : ℕ) (i : Fin (n + 1)) :
    vecRep q q' d n (FreeAlgebra.ι K (Sum.inr i)) = strand (capCup (cupT d) (capT d)) n i :=
  FreeAlgebra.lift_ι_apply _ _

/-- `vecRep` factors through the BMW algebra. -/
lemma vecRep_eq_tensorRep {q q' r r' : K} {d : Fin N → Kˣ}
    (h : IsBMW q q' r r' (rMat q q' d) (cupT d) (capT d)) (n : ℕ) :
    vecRep q q' d n = (tensorRep h n).comp (FreeAlgebra.lift K (Sum.elim BMW.T BMW.E)) := by
  refine FreeAlgebra.hom_ext (funext fun i => ?_)
  rcases i with i | i
  · change vecRep q q' d n (FreeAlgebra.ι K _) = tensorRep h n (FreeAlgebra.lift K _ _)
    rw [vecRep_t, FreeAlgebra.lift_ι_apply, Sum.elim_inl, tensorRep_T]
  · change vecRep q q' d n (FreeAlgebra.ι K _) = tensorRep h n (FreeAlgebra.lift K _ _)
    rw [vecRep_e, FreeAlgebra.lift_ι_apply, Sum.elim_inr, tensorRep_E]

/-- **At `q = 1` the matrix `Ř` is the flip.** -/
theorem rMat_one (d : Fin N → Kˣ) :
    rMat 1 1 d = (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap := by
  refine tensor_ext fun a b => ?_
  rw [rMat_apply, rVal]
  change _ = e b ⊗ₜ[K] e a
  simp only [sub_self, ite_self, zero_smul, add_zero, sub_zero, one_smul]

/-- The weights of `so(N)` are powers of `s`. -/
lemma soWeight_eq (i : Fin N) : ∃ (u : ℤˣ) (k : ℤ), ∀ s : Kˣ,
    soWeight s i = Units.map (Int.castRingHom K).toMonoidHom u * s ^ k := by
  unfold soWeight
  split_ifs
  · exact ⟨1, _, fun s => by rw [map_one, one_mul]⟩
  · exact ⟨1, 0, fun s => by rw [map_one, one_mul, zpow_zero]⟩
  · exact ⟨1, _, fun s => by rw [map_one, one_mul]⟩

/-- The weights of `sp(N)` are powers of `s`, up to sign. -/
lemma spWeight_eq (i : Fin N) : ∃ (u : ℤˣ) (k : ℤ), ∀ s : Kˣ,
    spWeight s i = Units.map (Int.castRingHom K).toMonoidHom u * s ^ k := by
  have h : Units.map (Int.castRingHom K).toMonoidHom (-1) = -1 := Units.ext (by simp)
  unfold spWeight
  split_ifs
  · exact ⟨1, _, fun s => by rw [map_one, one_mul]⟩
  · exact ⟨-1, _, fun s => by rw [h, neg_mul, one_mul]⟩

/-! ### Real coefficients -/

section Star

variable {L : Type v} [CommRing L] (σ : K →+* L)

lemma baseMap_powBasis : ∀ n (i : Idx N n),
    baseMap (vecMap σ N) n (powBasis K N n i) = powBasis L N n i
  | 0, i => by
    refine (congrArg σ (Module.Basis.singleton_apply Unit K i)).trans ?_
    exact (map_one σ).trans (Module.Basis.singleton_apply Unit L i).symm
  | n + 1, (i, i') => by
    have e1 : powBasis K N (n + 1) (i, i') = powBasis K N n i ⊗ₜ e i' :=
      Module.Basis.tensorProduct_apply _ _ _ _
    have e2 : powBasis L N (n + 1) (i, i') = powBasis L N n i ⊗ₜ e i' :=
      Module.Basis.tensorProduct_apply _ _ _ _
    rw [e1, e2, ← baseMap_powBasis n, ← vecMap_e (σ := σ)]
    rfl

lemma repr_baseMap (n : ℕ) (u : TPow K (Fin N → K) n) (j : Idx N n) :
    (powBasis L N n).repr (baseMap (vecMap σ N) n u) j = σ ((powBasis K N n).repr u j) := by
  conv_lhs => rw [← (powBasis K N n).sum_repr u]
  simp only [map_sum, map_smulₛₗ, baseMap_powBasis, Module.Basis.repr_self, Finsupp.coe_finset_sum,
    Finset.sum_apply, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one,
    mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true, RingHom.id_apply]

variable [StarRing K]

/-- **A real self-adjoint operator on two strands gives Hermitian matrices.** -/
theorem star_repr_strand {c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))}
    (hc : Adj (tf (stdForm K N) (stdForm K N)) c c)
    (hr : ∀ p, c (TensorProduct.map (vecMap (starRingEnd K) N) (vecMap (starRingEnd K) N) p) =
      TensorProduct.map (vecMap (starRingEnd K) N) (vecMap (starRingEnd K) N) (c p))
    (n i : ℕ) (x y : Idx N (n + 2)) :
    star ((powBasis K N (n + 2)).repr (strand c n i (powBasis K N (n + 2) x)) y) =
      (powBasis K N (n + 2)).repr (strand c n i (powBasis K N (n + 2) y)) x := by
  change starRingEnd K _ = _
  rw [← repr_baseMap, ← strand_baseMap hr, baseMap_powBasis]
  exact repr_symm (adj_strand hc n i) x y

end Star

end QOU.KohnoBCD.BMWTensor
