import CompactQuantumMetrics.OqSLCrossingForm
import MathlibExt.KoszulPair.LoopValue
import MathlibExt.KoszulPair.StrandAntisymmetry
import MathlibExt.DualQuasiBialgebra.DualComodule
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import Mathlib.RingTheory.HopfAlgebra.Convolution

/-!
# The crossing of the quantum `SU(k)` strand

`q` and `r` are units of a commutative ring with `r ^ k * q = 1`, for example `q = (t ^ k)⁻¹` and `r = t`. The crossing
form of `O_q(SL_k)` makes its comodules a braided category. On the letters of the strand the crossing is the crossing
of `KoszulPair` (`strand_crossing`), so the theorems on that crossing hold for the strand:

* `strand_chirality` (W3): for `k ≥ 2` and `q² ≠ 1`, carrying one strand once around another is not the identity.
* `strand_hiddenFree_iff` (N1): for `k ≥ 2` and `q² - 1` no zero divisor, there is no hidden symmetry exactly if
  `q + q³ + ⋯ + q^(2k-1)` is no zero divisor.
* `strandForm_crossing` (W2, the clause on crossings): a crossing of neighbours multiplies the volume form by
  `-(r q⁻¹)`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra MathlibExt MathlibExt.CriticalPoint Module

namespace DualQuasiBialgebra.Comod

universe u w
variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H]

/-- The tensor product of comodules is additive in the maps. -/
instance : MonoidalPreadditive (Comod (ofBialgebra R H)) where
  whiskerLeft_zero := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.tmul_zero _ _)
  zero_whiskerRight := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.zero_tmul _ _)
  whiskerLeft_add _ _ := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.tmul_add _ _ _)
  add_whiskerRight _ _ := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.add_tmul _ _ _)

/-- The tensor product of comodules is linear in the maps. -/
instance : MonoidalLinear R (Comod (ofBialgebra R H)) where
  whiskerLeft_smul _ _ _ _ _ := Hom.ext (TensorProduct.ext' fun _ _ => TensorProduct.tmul_smul _ _ _)
  smul_whiskerRight _ _ _ _ _ := Hom.ext (TensorProduct.ext' fun _ _ => (TensorProduct.smul_tmul' _ _ _).symm)

end DualQuasiBialgebra.Comod

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.KoszulPair MathlibExt.RegularRank

universe u
variable {R : Type u} [CommRing R] {n : ℕ} (q r : Rˣ) (hr : (r : R) ^ n * q = 1)

/-- A left and a right inverse of an array over a ring agree. -/
theorem array_inv_unique {ι B : Type*} [Fintype ι] [DecidableEq ι] [Ring B] {X P Q : ι → ι → B}
    (h1 : ∀ i j, ∑ k, P i k * X k j = if i = j then 1 else 0) (h2 : ∀ i j, ∑ k, X i k * Q k j = if i = j then 1 else 0)
    (i j : ι) : P i j = Q i j := by
  calc P i j = ∑ k, P i k * ∑ m, X k m * Q m j := by simp [h2]
    _ = ∑ m, (∑ k, P i k * X k m) * Q m j := by
      simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]; exact Finset.sum_comm
    _ = Q i j := by simp [h1]

/-- **The antipode reverses the coproduct**: on generators both sides are inverse to the coproduct of the array. -/
theorem comul_antipode_of_array {H : Type*} [Ring H] [HopfAlgebra R H] (x : Fin n → Fin n → H)
    (hc : ∀ i j, Coalgebra.comul (R := R) (x i j) = ∑ m, x i m ⊗ₜ[R] x m j)
    (he : ∀ i j, Coalgebra.counit (R := R) (x i j) = if i = j then 1 else 0)
    (hs : Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x p.1 p.2) = ⊤) (a : H) : Coalgebra.comul (R := R) (HopfAlgebra.antipode R a) =
    TensorProduct.comm R _ _ (TensorProduct.map (HopfAlgebra.antipode R) (HopfAlgebra.antipode R)
      (Coalgebra.comul (R := R) a)) := by
  have hS : ∀ i j : Fin n, ∑ m, HopfAlgebra.antipode R (x i m) * x m j = if i = j then 1 else 0 :=
    fun i j => by rw [sum_antipode_left (hc i j), he]; split_ifs <;> simp
  have hS' : ∀ i j : Fin n, ∑ m, x i m * HopfAlgebra.antipode R (x m j) = if i = j then 1 else 0 :=
    fun i j => by rw [sum_antipode_right (hc i j), he]; split_ifs <;> simp
  have ha : a ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => x p.1 p.2) :=
    hs ▸ Algebra.mem_top
  induction ha using Algebra.adjoin_induction with
  | mem a ha =>
    obtain ⟨⟨i, j⟩, rfl⟩ := ha
    have h1 : ∀ i j, ∑ k, Coalgebra.comul (R := R) (HopfAlgebra.antipode R (x i k)) * Coalgebra.comul (R := R) (x k j) =
        if i = j then 1 else 0 := fun i j => by
      simp only [← Bialgebra.comul_mul]
      rw [← map_sum, hS]
      split_ifs <;> simp
    have h2 : ∀ i j, ∑ k, Coalgebra.comul (R := R) (x i k) *
        ∑ m, HopfAlgebra.antipode R (x m j) ⊗ₜ[R] HopfAlgebra.antipode R (x k m) = if i = j then 1 else 0 := fun i j => by
      simp only [hc, Finset.sum_mul_sum, Algebra.TensorProduct.tmul_mul_tmul]
      calc ∑ k, ∑ a, ∑ b, (x i a * HopfAlgebra.antipode R (x b j)) ⊗ₜ[R] (x a k * HopfAlgebra.antipode R (x k b))
          = ∑ a, ∑ b, (x i a * HopfAlgebra.antipode R (x b j)) ⊗ₜ[R]
              ∑ k, x a k * HopfAlgebra.antipode R (x k b) := by
            simp only [TensorProduct.tmul_sum]
            rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun a _ => Finset.sum_comm
        _ = (∑ a, x i a * HopfAlgebra.antipode R (x a j)) ⊗ₜ[R] 1 := by
            rw [TensorProduct.sum_tmul]; simp [hS', TensorProduct.tmul_ite]
        _ = _ := by rw [hS']; split_ifs <;> simp [Algebra.TensorProduct.one_def]
    have h := array_inv_unique h1 h2 i j
    refine h.trans ?_
    rw [hc]
    simp only [map_sum]; rfl
  | algebraMap t => simp [Algebra.algebraMap_eq_smul_one, Algebra.TensorProduct.one_def, HopfAlgebra.antipode_one]
  | add a b _ _ h h' => simp only [map_add, h, h']
  | mul a b _ _ h h' =>
    rw [HopfAlgebra.antipode_mul_antidistrib, Bialgebra.comul_mul, h, h', Bialgebra.comul_mul]
    generalize Coalgebra.comul (R := R) a = s
    generalize Coalgebra.comul (R := R) b = t
    induction s with
    | add s s' h h' => simp only [add_mul, mul_add, map_add, h, h']
    | tmul x₁ x₂ =>
      induction t with
      | add t t' h h' => simp only [mul_add, add_mul, map_add, h, h']
      | tmul y₁ y₂ =>
        simp only [TensorProduct.map_tmul, TensorProduct.comm_tmul, Algebra.TensorProduct.tmul_mul_tmul,
          HopfAlgebra.antipode_mul_antidistrib]

/-- The braided category of comodules. -/
@[reducible] noncomputable def slBraided : BraidedCategory (SLCat R q n) := Comod.braided (slQuasitriangular q r hr)

/-- **The crossing of the strand with itself**, on letters. -/
theorem strand_crossing (i j : Fin n) :
    letI := slBraided q r hr
    (Noether.fibreCrossing (Comod.forget (ofBialgebra R (OqSL R q n))) (strand R q n)).hom
      (letters q n i ⊗ₜ letters q n j) =
      ∑ a, ∑ b, (crossing q r i j a b : R) • (letters q n a ⊗ₜ[R] letters q n b) := by
  have h : TensorProduct.comm R _ _ (TensorProduct.rid R _ (TensorProduct.map .id (crossForm q r hr).lin
      (TensorProduct.tensorTensorTensorComm R _ _ _ _ (strandρ R q n (Pi.basisFun R (Fin n) i) ⊗ₜ[R]
        strandρ R q n (Pi.basisFun R (Fin n) j))))) = ∑ b, ∑ a, (crossing q r i j a b : R) •
          (Pi.basisFun R (Fin n) a ⊗ₜ[R] Pi.basisFun R (Fin n) b) := by
    rw [strandρ_basis, strandρ_basis]
    simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun a _ => ?_
    simp only [TensorProduct.tensorTensorTensorComm_tmul, TensorProduct.map_tmul, LinearMap.id_apply,
      TensorProduct.rid_tmul, map_smul, TensorProduct.comm_tmul, Convolution.lin_apply, crossForm_slx]
  exact h.trans Finset.sum_comm

/-- **Chirality (W3)**: for `k ≥ 2` letters and `q² ≠ 1`, carrying a strand once around another is not the identity. -/
theorem strand_chirality (hn : 2 ≤ n) (hq : (q : R) ^ 2 ≠ 1) :
    letI := slBraided q r hr
    (β_ (strand R q n) (strand R q n)).hom ≫ (β_ (strand R q n) (strand R q n)).hom ≠ 𝟙 _ := by
  let := slBraided q r hr
  intro h
  refine Noether.chirality_of_crossing (Comod.forget (ofBialgebra R (OqSL R q n))) (letters q n) hn hq
    (strand_crossing q r hr) ?_
  rw [h, CategoryTheory.Functor.map_id]

theorem isAntipode_sl : DualComodule.IsAntipode R (HopfAlgebra.antipode R (A := OqSL R q n)) where
  comul_S := comul_antipode_of_array _ sl_comul_x sl_counit_x (adjoin_slx R q n)
  counit_S := HopfAlgebra.counit_antipode
  left := HopfAlgebra.mul_antipode_rTensor_comul_apply
  right := HopfAlgebra.mul_antipode_lTensor_comul_apply

/-- The dual of the strand. -/
noncomputable def strandDual (n : ℕ) : SLCat R q n :=
  Comod.dual (isAntipode_sl q) (strand R q n) (Pi.basisFun R (Fin n)) (Pi.basisFun R (Fin n)).coord
    (Pi.basisFun R (Fin n)).sum_repr

/-- The strand and its dual, paired on both sides with the help of the crossing. -/
@[reducible] noncomputable def strandPairing : ExactPairing (strandDual q n) (strand R q n) :=
  letI := slBraided q r hr
  letI : ExactPairing (strand R q n) (strandDual q n) := Comod.exactPairing (isAntipode_sl q) (strand R q n)
    (Pi.basisFun R (Fin n)) (Pi.basisFun R (Fin n)).coord (Pi.basisFun R (Fin n)).sum_repr
  BraidedCategory.exactPairing_swap (strand R q n) (strandDual q n)

include r hr in
/-- **No hidden symmetry (N1)** for the strand of `k ≥ 2` letters, if `q² - 1` is no zero divisor: it holds exactly if
`q + q³ + ⋯ + q^(2k-1)` is no zero divisor. -/
theorem strand_hiddenFree_iff [Nontrivial R] (hn : 2 ≤ n) (hq : ∀ c : R, ((q : R) ^ 2 - 1) * c = 0 → c = 0) :
    Noether.HiddenFree (strand R q n) ↔
      ∀ c : R, c * ∑ j ∈ Finset.range n, (q : R) ^ (2 * j + 1) = 0 → c = 0 :=
  letI := slBraided q r hr
  Noether.hiddenFree_iff_of_crossing (Comod.forget (ofBialgebra R (OqSL R q n))) (letters q n) hn hq
    (strand_crossing q r hr) (strandPairing q r hr)

theorem wordVec_letters (n : ℕ) : ∀ (m : ℕ) (f : Fin (m + 1) → Fin n),
    Noether.wordVec (Comod.forget (ofBialgebra R (OqSL R q n))) (letters q n) m (List.ofFn f).reverse = words R q n m f
  | 0, f => (words_zero R q n f).symm
  | m + 1, f => by
    have h : (List.ofFn f).reverse = f (Fin.last _) :: (List.ofFn (Fin.init f)).reverse := by
      rw [List.ofFn_succ', List.concat_eq_append, List.reverse_append]; rfl
    rw [h]
    refine Eq.trans ?_ (words_succ R q n m f).symm
    exact congrArg (· ⊗ₜ[R] Pi.basisFun R (Fin n) (f (Fin.last _))) (wordVec_letters n m (Fin.init f))

/-- **The crossing on the volume form (W2)**: every crossing of neighbours multiplies the volume form of the strand by
`-(r q⁻¹)`. -/
theorem strandForm_crossing (i : ℕ) (q r : Rˣ) (hr : (r : R) ^ (i + 2) * q = 1) :
    letI := slBraided q r hr
    ∀ g ∈ crossings (strand R q (i + 2)) (i + 1),
      g ≫ (strandForm q i).topProj = (-(r * (q⁻¹ : Rˣ)) : R) • (strandForm q i).topProj := by
  let := slBraided q r hr
  refine Noether.crossing_topProj (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) (letters q (i + 2))
    (strand_crossing q r hr) (strandForm q i) (1 : R) fun l hl => ?_
  obtain ⟨f, hf⟩ : ∃ f : Fin (i + 2) → Fin (i + 2), l.reverse = List.ofFn f :=
    have h : i + 2 = l.reverse.length := by rw [List.length_reverse]; exact hl.symm
    ⟨fun a => l.reverse.get (a.cast h), (List.ofFn_congr h.symm _).symm ▸ (List.ofFn_get _).symm⟩
  have hl' : l = (List.ofFn f).reverse := by rw [← hf, List.reverse_reverse]
  rw [hf, hl']
  refine (congrArg (formP R q i).lin (wordVec_letters q (i + 2) (i + 1) f)).trans ((formP_words R q i f).trans ?_)
  exact (_root_.mul_one _).symm

end QOU.AlgebraicSubstrate.OqMat
