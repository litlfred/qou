import CompactQuantumMetrics.OqSLAntisymmetriser
import CompactQuantumMetrics.OqSLStrand
import MathlibExt.DualQuasiBialgebra.DegreeAlong
import MathlibExt.DualQuasiBialgebra.FactorFunctor
import MathlibExt.StrandAntisymmetriser
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# The number of strands modulo the degree, for `O_q(SL_k)`

* `centreHom`: the map of bialgebras from `O_q(SL_k)` to the group algebra of `ℤ/k` that sends the diagonal letters to the
  generator. It counts strands modulo `k`.
* `degree_strand`: the strand has degree one.
* `exists_det_retract`: if the `q`-integers up to `k` are units, the unit object is a summand of the `k`-th tensor power.
-/

set_option autoImplicit false
set_option backward.isDefEq.respectTransparency false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra DualQuasiBialgebra.Comod

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.CriticalPoint QOU.AlgebraicSubstrate.OqMat.WordTower

universe u

variable (R : Type u) [CommRing R] (q : Rˣ) (k : ℕ)

/-- The generator of `ℤ/k` in its group algebra. -/
noncomputable def centreGen : MonoidAlgebra R (Multiplicative (ZMod k)) := δ R (Multiplicative.ofAdd 1)

theorem centreGen_prod : ∏ _i : Fin k, centreGen R k = 1 := by
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, centreGen, δ, MonoidAlgebra.single_pow, one_pow, ← ofAdd_nsmul,
    nsmul_eq_mul, ZMod.natCast_self, zero_mul]
  rfl

/-- The map of algebras that sends the diagonal letters to the generator. -/
noncomputable def centreAlg : OqSL R q k →ₐ[R] MonoidAlgebra R (Multiplicative (ZMod k)) :=
  torusHom (fun _ => centreGen R k) (centreGen_prod R k)

theorem centreAlg_slx (i j : Fin k) : centreAlg R q k (slx R q k i j) = if i = j then centreGen R k else 0 :=
  torusHom_slx _ _ i j

/-- **The number of strands modulo `k`**, as a map to the group algebra of `ℤ/k`. -/
noncomputable def centreHom : OqSL R q k →ₐc[R] MonoidAlgebra R (Multiplicative (ZMod k)) :=
  BialgHom.ofAlgHom (centreAlg R q k)
    (slHom_ext fun i j => by
      change Coalgebra.counit (R := R) (centreAlg R q k (slx R q k i j)) = Coalgebra.counit (R := R) (slx R q k i j)
      rw [centreAlg_slx, sl_counit_x]
      split_ifs
      · exact (groupLike_δ _).2
      · exact map_zero _)
    (slHom_ext fun i j => by
      change TensorProduct.map (centreAlg R q k).toLinearMap (centreAlg R q k).toLinearMap
        (Coalgebra.comul (R := R) (slx R q k i j)) = Coalgebra.comul (R := R) (centreAlg R q k (slx R q k i j))
      rw [sl_comul_x, map_sum, Finset.sum_eq_single i]
      · rw [TensorProduct.map_tmul, AlgHom.toLinearMap_apply, AlgHom.toLinearMap_apply, centreAlg_slx, centreAlg_slx, ite_eq_left rfl]
        split_ifs
        · exact (groupLike_δ _).1.symm
        · rw [TensorProduct.tmul_zero, map_zero]
      · intro l _ hl
        rw [TensorProduct.map_tmul, AlgHom.toLinearMap_apply, centreAlg_slx, ite_eq_right hl.symm, TensorProduct.zero_tmul]
      · exact fun h => absurd (Finset.mem_univ i) h)

theorem centreHom_slx (i j : Fin k) : centreHom R q k (slx R q k i j) = if i = j then centreGen R k else 0 :=
  centreAlg_slx R q k i j

/-- **The strand has degree one.** -/
theorem degree_strand : DegreeAlong (centreHom R q k) (centreGen R k) (strand R q k) := fun v => by
  have key : TensorProduct.map .id (centreHom R q k : OqSL R q k →ₗ[R] _) ∘ₗ strandρ R q k =
      (TensorProduct.mk R (Fin k → R) _).flip (centreGen R k) := (Pi.basisFun R (Fin k)).ext fun j => ?_
  · exact LinearMap.congr_fun key v
  rw [LinearMap.comp_apply, strandρ_basis, map_sum, Finset.sum_eq_single j]
  · exact congrArg (Pi.basisFun R (Fin k) j ⊗ₜ[R] ·) ((centreHom_slx R q k j j).trans (ite_eq_left rfl))
  · intro l _ hl
    exact (congrArg (Pi.basisFun R (Fin k) l ⊗ₜ[R] ·) ((centreHom_slx R q k l j).trans (ite_eq_right hl))).trans
      (TensorProduct.tmul_zero _ _)
  · exact fun h => absurd (Finset.mem_univ j) h

variable {R q}

/-- Units among the quantum integers give units among the sums of powers of `q²`. -/
theorem qUnits_of_qnum {N : ℕ} (h : ∀ i, 2 ≤ i → i ≤ N + 1 → IsUnit (MathlibExt.ForceOfAStrand.qnum (q : R) ((q⁻¹ : Rˣ) : R) i)) :
    QUnits q N := fun k hk hk' => by
  have key : ∀ m : ℕ, ∑ i ∈ Finset.range (m + 1), ((q : R) ^ 2) ^ i =
      (q : R) ^ m * MathlibExt.ForceOfAStrand.qnum (q : R) ((q⁻¹ : Rˣ) : R) (m + 1) := by
    intro m
    induction m with
    | zero => simp [MathlibExt.ForceOfAStrand.qnum]
    | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      conv_rhs => rw [MathlibExt.ForceOfAStrand.qnum]
      have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
      linear_combination -((q : R) ^ m * MathlibExt.ForceOfAStrand.qnum (q : R) ((q⁻¹ : Rˣ) : R) (m + 1)) * h1
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  rw [key]
  exact (q.isUnit.pow m).mul (h _ hk hk')

/-- **The determinant splits off**: the unit object is a summand of the `k`-th tensor power of the strand. -/
theorem exists_det_retract {k : ℕ} (hk : 2 ≤ k) (h : QUnits q (k - 1)) :
    ∃ (a : 𝟙_ (SLCat R q k) ⟶ pow (strand R q k) (k - 1)) (b : pow (strand R q k) (k - 1) ⟶ 𝟙_ (SLCat R q k)), a ≫ b = 𝟙 _ := by
  obtain ⟨i, rfl⟩ : ∃ i, k = i + 2 := ⟨k - 2, by omega⟩
  obtain ⟨u, hu⟩ := isUnit_sum_vol_sq h
  refine ⟨formC R q i, ((u⁻¹ : Rˣ) : R) • formP R q i, Hom.ext (LinearMap.ext_ring ?_)⟩
  change ((u⁻¹ : Rˣ) : R) • (formP R q i).lin ((1 : R) • formTensor R q i) = 1
  rw [one_smul, formTensor, map_sum]
  have h1 : ∀ w : Fin (i + 2) → Fin (i + 2), (formP R q i).lin (MathlibExt.RegularRank.quantumForm (K := R) (fun _ _ => q)
      (List.ofFn w) • words R q (i + 2) (i + 1) w) = vol (R := R) q w * vol q w := fun w => by
    rw [map_smul, formP_words, smul_eq_mul]
    have h2 : MathlibExt.RegularRank.quantumForm (K := R) (fun _ _ => q) (List.ofFn w) = vol (R := R) q w := by
      rw [MathlibExt.RegularRank.quantumForm_ofFn, vol]; rfl
    rw [h2]
  refine (congrArg (((u⁻¹ : Rˣ) : R) • ·) (Finset.sum_congr rfl fun w _ => h1 w)).trans ?_
  exact (congrArg (((u⁻¹ : Rˣ) : R) * ·) hu.symm).trans (Units.inv_mul u)

end QOU.AlgebraicSubstrate.OqMat
