import CompactQuantumMetrics.OqSLCrossingStrand
import MathlibExt.DualQuasiBialgebra.ExteriorPowers

/-!
# The exterior powers of the quantum `SU(k)` strand

`q` and `r` are units of a commutative ring `R` with `r ^ k * q = 1`, and `1 + q²` is a unit. `Y` is the strand of
`O_q(SL_k)`, and a map is antisymmetric if every crossing of neighbours multiplies it by `-(r q⁻¹)`.

* `strandExterior`: for every `j`, the universal antisymmetric quotient `Λʲ Y` is a comodule of rank `k` choose `j`.
* `strand_hasTrivialDet`: `Λᵏ Y` is the unit object and `Λᵏ⁺¹ Y` is zero, for every `k`.
* `strandForm_eq`: the volume form `strandForm` of the strand, whose top power is set to be the unit object, is this
  quotient map up to the bracketing of the copies of `Y`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt MathlibExt.CriticalPoint Module
open MathlibExt.KoszulPair MathlibExt.RegularRank MathlibExt.ForceOfAStrand

namespace QOU.AlgebraicSubstrate.OqMat

universe u
variable {R : Type u} [CommRing R] {n : ℕ} (q r : Rˣ)

/-- The letters, as a basis of the strand. -/
noncomputable def strandBasis (R : Type u) [CommRing R] (q : Rˣ) (n : ℕ) : Basis (Fin n) R (strand R q n).carrier := Pi.basisFun R (Fin n)

local notation "𝓵" => Comod.letterVec (strand R q n) (strandBasis R q n)

theorem letterVec_succ (k : ℕ) (f : Fin (k + 1) → Fin n) : 𝓵 (k + 1) (List.ofFn f) =
    strandBasis R q n (f 0) ⊗ₜ[R] 𝓵 k (List.ofFn (Fin.tail f)) := by
  rw [List.ofFn_succ]; rfl

/-- **The coaction on words** in copies of the strand. -/
theorem letterVec_coaction : ∀ (k : ℕ) (f : Fin k → Fin n),
    (copies (strand R q n) k).coaction.ρ (𝓵 k (List.ofFn f)) =
      ∑ g : Fin k → Fin n, 𝓵 k (List.ofFn g) ⊗ₜ[R] (List.ofFn fun i => slx R q n (g i) (f i)).prod
  | 0, f => by
    rw [Finset.univ_unique, Finset.sum_singleton]
    rfl
  | k + 1, f => by
    rw [letterVec_succ]
    refine (congrArg (fun z => TensorProduct.map .id (LinearMap.mul' R (OqSL R q n))
      (TensorProduct.tensorTensorTensorComm R _ _ _ _ z)) (congrArg₂ (· ⊗ₜ[R] ·) (strandρ_basis R q n (f 0))
        (letterVec_coaction k (Fin.tail f)))).trans ?_
    refine (mul_sum_sum_comm R _ _ _ _).trans (Finset.sum_comm.trans (.trans ?_ ((Fintype.sum_prod_type _).symm.trans
      ((Fin.consEquiv fun _ : Fin (k + 1) => Fin n).sum_comp _))))
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun g _ => ?_
    rw [letterVec_succ, List.ofFn_succ, List.prod_cons]
    rfl

/-- **The volume form is a map of comodules.** -/
theorem volume_covariant : (𝟙_ (SLCat R q n)).coaction.ρ ∘ₗ Comod.volume (strandBasis R q n) q =
    TensorProduct.map (Comod.volume (Y := strand R q n) (strandBasis R q n) q) .id ∘ₗ
      (copies (strand R q n) n).coaction.ρ := by
  refine Comod.letterVec_ext (strand R q n) (strandBasis R q n) n fun l hl => ?_
  obtain ⟨v, rfl⟩ : ∃ v : Fin n → Fin n, l = List.ofFn v :=
    ⟨fun a => l.get (a.cast hl.symm), (List.ofFn_congr hl.symm _).symm ▸ (List.ofFn_get l).symm⟩
  have hw : ∀ g : Fin n → Fin n, Comod.volume (Y := strand R q n) (strandBasis R q n) q (𝓵 n (List.ofFn g)) =
      quantumForm (fun _ _ => q) (List.ofFn g) := fun g => Comod.ofWords_letterVec _ _ _ _ _ List.length_ofFn
  refine (congrArg (𝟙_ (SLCat R q n)).coaction.ρ (hw v)).trans ?_
  refine .trans ?_ (congrArg (TensorProduct.map _ .id) (letterVec_coaction q n v)).symm
  simp only [map_sum, TensorProduct.map_tmul, hw, LinearMap.id_apply]
  calc quantumForm (fun _ _ => q) (List.ofFn v) ⊗ₜ[R] (1 : OqSL R q n)
      = (1 : R) ⊗ₜ[R] (quantumForm (fun _ _ => q) (List.ofFn v) • (1 : OqSL R q n)) := by
        rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]
    _ = _ := by
        rw [← sum_quantumForm_col (isFRT_slx (R := R) (q := q) (n := n)) det_slx v, TensorProduct.tmul_sum]
        refine Finset.sum_congr rfl fun w _ => ?_
        rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_eq_mul, _root_.mul_one]

section Powers

variable {q r} (hr : (r : R) ^ n * q = 1)

/-- The crossing of the strand is the quantum crossing on the letters. -/
theorem strand_letters : letI := slBraided q r hr
    Comod.QuantumLetters (strand R q n) (strandBasis R q n) q r := strand_crossing q r hr

variable (hq : IsUnit (1 + (q : R) ^ 2))

/-- **The exterior powers of the strand**, for every degree `j`. -/
noncomputable def strandExterior (j : ℕ) : letI := slBraided q r hr
    ExteriorPower (-(r * (q⁻¹ : Rˣ)) : R) (strand R q n) j :=
  letI := slBraided q r hr
  Comod.exteriorPower (strand_letters hr) hq j

/-- The `j`-th exterior power of the strand is free of rank `k` choose `j`. -/
theorem strandExterior_basis (j : ℕ) :
    letI := slBraided q r hr
    Nonempty (Basis (Letters n j) R (strandExterior hr hq j).obj.carrier) ∧
      Fintype.card (Letters n j) = n.choose j :=
  letI := slBraided q r hr
  Comod.wedge_basis (strand_letters hr) hq j

include hq in
/-- **Trivial determinant**: the top exterior power of the strand of `O_q(SL_k)` is the unit object, and the next one is
zero. -/
theorem strand_hasTrivialDet :
    letI := slBraided q r hr
    HasTrivialDet (-(r * (q⁻¹ : Rˣ)) : R) (strand R q n) n :=
  letI := slBraided q r hr
  Comod.hasTrivialDet (strand_letters hr) hq (volume_covariant q)

end Powers

/-! ### The two bracketings -/

section Bracketing

variable (R)

/-- A word of length `m + 1` in the two bracketings of the copies of the strand. -/
noncomputable def rebracketLin (m : ℕ) : (pow (strand R q n) m).carrier ≃ₗ[R] (copies (strand R q n) (m + 1)).carrier :=
  LinearEquiv.ofLinearMap ((words R q n m).constr R fun f => 𝓵 (m + 1) (List.ofFn f))
    (Comod.ofWords (strand R q n) (strandBasis R q n) (m + 1) fun l =>
      if h : l.length = m + 1 then words R q n m fun a => l.get (a.cast h.symm) else 0)
    (Comod.letterVec_ext _ (strandBasis R q n) _ fun l hl => by
      rw [LinearMap.comp_apply, Comod.ofWords_letterVec _ _ _ _ _ hl, dite_eq_left_of_eq_true (eq_true hl), Basis.constr_basis]
      exact congrArg (𝓵 (m + 1)) ((List.ofFn_congr hl.symm _).symm ▸ (List.ofFn_get l)))
    ((words R q n m).ext fun f => by
      rw [LinearMap.comp_apply, Basis.constr_basis, Comod.ofWords_letterVec _ _ _ _ _ List.length_ofFn,
        dite_eq_left_of_eq_true (eq_true List.length_ofFn)]
      exact congrArg (words R q n m) (funext fun a => (List.get_ofFn f _).trans (congrArg f (Fin.ext rfl))))

/-- **The two bracketings** of `m + 1` copies of the strand are isomorphic, word by word. -/
noncomputable def rebracket (m : ℕ) : pow (strand R q n) m ≅ copies (strand R q n) (m + 1) :=
  Comod.isoMk (rebracketLin R q m) ((Comod.covariant_iff _).2 ((words R q n m).ext fun f => by
    have h : ∀ g, rebracketLin R q m (words R q n m g) = 𝓵 (m + 1) (List.ofFn g) := fun g => Basis.constr_basis _ _ _ _
    refine (congrArg (copies (strand R q n) (m + 1)).coaction.ρ (h f)).trans ((letterVec_coaction q (m + 1) f).trans ?_)
    refine .trans ?_ (congrArg (TensorProduct.map (rebracketLin R q m).toLinearMap .id) (words_coaction R q n m f)).symm
    simp only [map_sum, TensorProduct.map_tmul, LinearEquiv.coe_coe, h, LinearMap.id_apply]))

variable {R}

/-- **The volume form of the strand is the quotient map onto the top exterior power**, up to the bracketing. -/
theorem strandForm_eq (i : ℕ) (r : Rˣ) (hr : (r : R) ^ (i + 2) * q = 1) (hq : IsUnit (1 + (q : R) ^ 2)) :
    letI := slBraided q r hr
    ∃ e : (strandExterior hr hq (i + 2)).obj ≅ 𝟙_ (SLCat R q (i + 2)),
      (strandForm q i).topProj = (rebracket R q (i + 1)).hom ≫ (strandExterior hr hq (i + 2)).π ≫ e.hom := by
  let := slBraided q r hr
  refine ⟨Comod.topIso (strand_letters hr) hq (volume_covariant q), ?_⟩
  refine .trans ?_ (congrArg ((rebracket R q (i + 1)).hom ≫ ·)
    (Comod.proj_topIso (strand_letters hr) hq (volume_covariant q)).symm)
  refine Comod.Hom.ext ((words R q (i + 2) (i + 1)).ext fun f => (formP_words R q i f).trans ?_)
  refine .trans ?_ (congrArg (Comod.volume (Y := strand R q (i + 2)) (strandBasis R q (i + 2)) q)
    (Basis.constr_basis (words R q (i + 2) (i + 1)) R _ f)).symm
  exact (Comod.ofWords_letterVec _ _ _ _ _ List.length_ofFn).symm

end Bracketing

end QOU.AlgebraicSubstrate.OqMat
