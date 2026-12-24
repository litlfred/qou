import QOU.BraidsAndKnots.HAdicDrinfeld.StrandReverse
import QOU.BraidsAndKnots.HAdicDrinfeld.FormComparison
import BraidKnotOctonion.BMWVectorKernel

/-!
# The split form of `so(N)` and `sp(N)` in Jimbo's coordinates

Bean `qou-kzjb`. Let `d_i = ±1` be weights on `Fin N` with `d_i d_{i'} = s`, `i' = N − 1 − i`. The form
`B(e_a, e_{a'}) = d_a` on `k^N` is symmetric for `s = 1` and alternating for `s = −1`, and its cup and
cap are the invariant tensor `cupT d` and the invariant form `capT d` of the `R`-matrix file at
`q = 1` (`weightDual`). `flipEnd_capCup` says that `cupT d ∘ capT d` commutes with the flip.

Base ring (§7c): an arbitrary commutative ring `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension
open scoped TensorProduct

universe u

variable {k : Type u} [CommRing k] {N : ℕ} {d : Fin N → kˣ} {s : k}

/-- The form `x ⊗ y ↦ capT d (x ⊗ y)`. -/
noncomputable def weightForm (d : Fin N → kˣ) : LinearMap.BilinForm k (Fin N → k) :=
  TensorProduct.curry (capT d)

lemma lift_weightForm : TensorProduct.lift (weightForm d) = capT d :=
  TensorProduct.ext' fun _ _ => rfl

lemma weightForm_e (a b : Fin N) :
    weightForm d (Pi.basisFun k _ a) (Pi.basisFun k _ b) =
      if b = a.rev then (((d a)⁻¹ : kˣ) : k) else 0 := capT_apply d a b

/-- The two dual families of the form. -/
theorem weightDual (hs : s * s = 1) (h1 : ∀ i, (d i : k) * d i = 1)
    (h2 : ∀ i, (d i : k) * d i.rev = s) :
    FormDual (weightForm d) s (fun i : Fin N => (d i : k) • Pi.basisFun k (Fin N) i.rev)
      (fun i => Pi.basisFun k (Fin N) i) where
  sq := hs
  symm x y := by
    have hinv (i) : (((d i)⁻¹ : kˣ) : k) = d i := Units.inv_eq_of_mul_eq_one_right (h1 i)
    have key : weightForm d = s • (weightForm d).flip := by
      refine (Pi.basisFun k (Fin N)).ext fun a => (Pi.basisFun k (Fin N)).ext fun b => ?_
      change _ = s • weightForm d (Pi.basisFun k _ b) (Pi.basisFun k _ a)
      rw [weightForm_e, weightForm_e]
      by_cases h : b = a.rev
      · subst h
        rw [if_pos rfl, if_pos (Fin.rev_rev a).symm, hinv, hinv, smul_eq_mul, ← h2 a, mul_assoc, h1,
          mul_one]
      · rw [if_neg h, if_neg (fun h' => h (by rw [h', Fin.rev_rev])), smul_zero]
    exact LinearMap.congr_fun (LinearMap.congr_fun key x) y
  dual x := by
    have key : (∑ i, (weightForm d (Pi.basisFun k _ i)).smulRight
        ((d i : k) • Pi.basisFun k (Fin N) i.rev)) = LinearMap.id := by
      refine (Pi.basisFun k (Fin N)).ext fun b => ?_
      rw [LinearMap.sum_apply, Finset.sum_eq_single b.rev]
      · rw [LinearMap.smulRight_apply, weightForm_e, if_pos (Fin.rev_rev b).symm, smul_smul,
          Units.inv_mul, one_smul, Fin.rev_rev, LinearMap.id_apply]
      · intro i _ hi
        rw [LinearMap.smulRight_apply, weightForm_e, if_neg (fun h => hi (by rw [h, Fin.rev_rev])),
          zero_smul]
      · exact fun h => absurd (Finset.mem_univ _) h
    have := LinearMap.congr_fun key x
    rwa [LinearMap.sum_apply] at this

lemma cupVector_weight :
    cupVector (k := k) (fun i : Fin N => (d i : k) • Pi.basisFun k (Fin N) i.rev)
      (fun i => Pi.basisFun k (Fin N) i) = cupT d :=
  Finset.sum_congr rfl fun _ _ => (TensorProduct.smul_tmul' _ _ _).symm

lemma weight_loop (h2 : ∀ i, (d i : k) * d i.rev = s) (h1 : ∀ i, (d i : k) * d i = 1) :
    ∑ i : Fin N, weightForm d ((d i : k) • Pi.basisFun k (Fin N) i.rev) (Pi.basisFun k (Fin N) i) =
      s * N := by
  have (i : Fin N) : weightForm d ((d i : k) • Pi.basisFun k (Fin N) i.rev)
      (Pi.basisFun k (Fin N) i) = s := by
    rw [map_smul, LinearMap.smul_apply, weightForm_e, if_pos (Fin.rev_rev i).symm,
      Units.inv_eq_of_mul_eq_one_right (h1 _), smul_eq_mul, h2]
  rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, mul_comm]

end QOU.BraidsAndKnots.HAdicDrinfeld
