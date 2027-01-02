import CompactQuantumMetrics.OqSLStrand
import CompactQuantumMetrics.OqSLVacuumHopf

-- Lean v4.35 port: unfold at default transparency, as `CompactQuantumMetrics.OqSL` does.
set_option backward.isDefEq.respectTransparency false

/-!
# The strand of `O_q(SL_n)` over the vacuum ring

`K → A` is a quadratic extension with a unit `q` of `A` and an involution `bar`, as in `MathlibExt.QuadraticDescent`; `q - q⁻¹`
is a unit. `VacuumSL D n` is the Hopf algebra over `K` that gives `O_q(SL_n)` when `q` is added.

* `strandFix`, `strandFix_isBaseChange`: the vectors `v` of `A^n` with `v_{i'} = bar v_i` are a `K`-module, and adding `q` to it
  gives the strand `A^n`. Here `i'` is the letter `i` counted from the other end.
* `exists_strand_coaction`: it is a comodule of `VacuumSL D n`.
* `strandTwo`, `strandThree`: for `n = 2` it is `A`, and for `n = 3` it is `A × K`.
* `volume_bar`, `volume_mem`: `(1 - q⁻¹)^N` times the volume form takes values in `K` on it, `N = n(n-1)/2`, and the factor is
  a unit (`isUnit_one_sub`).
* `hookOp_bar`, `hookOp_mem`: the crossing plus `q` maps two strands over `K` to two strands over `K`.
* `crossOp_bar`: the involution takes the crossing to the crossing plus `q - q⁻¹`, which is its inverse (`crossOp_inverse`).
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.QuadraticDescent MathlibExt.RegularRank

universe u v

variable {K : Type v} {A : Type u} [CommRing K] [CommRing A] [Algebra K A] (D : Quad K A) {n : ℕ}

/-! ### The strand -/

/-- The involution of the strand: `bar` on the entries and the letters counted from the other end. -/
def strandBar (n : ℕ) : (Fin n → A) →+ (Fin n → A) :=
  AddMonoidHom.mk' (fun v i => D.bar (v (Fin.rev i))) fun v w => funext fun i => map_add D.bar _ _

@[simp] theorem strandBar_apply (v : Fin n → A) (i : Fin n) : strandBar D n v i = D.bar (v (Fin.rev i)) := rfl

theorem strandBar_smul (a : A) (v : Fin n → A) : strandBar D n (a • v) = D.bar a • strandBar D n v :=
  funext fun _ => map_mul D.bar _ _

theorem strandBar_strandBar (v : Fin n → A) : strandBar D n (strandBar D n v) = v :=
  funext fun i => by rw [strandBar_apply, strandBar_apply, Fin.rev_rev, D.bar_bar]

/-- **The strand over the vacuum ring**: the vectors with `v_{i'} = bar v_i`. -/
def strandFix (n : ℕ) : Submodule K (Fin n → A) := fixed D (strandBar D n) (strandBar_smul D)

/-- The fixed vectors are those with `v_{i'} = bar v_i`. -/
theorem mem_strandFix {v : Fin n → A} : v ∈ strandFix D n ↔ ∀ i, D.bar (v (Fin.rev i)) = v i := funext_iff

/-- **Adding `q` to it gives the strand.** -/
theorem strandFix_isBaseChange (n : ℕ) : IsBaseChange A (strandFix D n).subtype :=
  isBaseChange_fixed (D := D) (strandBar_smul D) (strandBar_strandBar D)

theorem strandBar_basis (j : Fin n) :
    strandBar D n (Pi.basisFun A (Fin n) j) = Pi.basisFun A (Fin n) (Fin.rev j) := funext fun i => by
  rw [strandBar_apply, Pi.basisFun_apply, Pi.basisFun_apply, Pi.single_apply, Pi.single_apply]
  simp only [Fin.rev_eq_iff]
  split_ifs <;> simp

/-- The coaction commutes with the involutions. -/
theorem strandρ_bar (v : Fin n → A) :
    twMap D (strandBar D n) (strandBar_smul D) (flip D n).toAddMonoidHom (flip_smul D) (strandρ A D.q n v) =
      strandρ A D.q n (strandBar D n v) := by
  have hb : v = ∑ j, v j • Pi.basisFun A (Fin n) j := ((Pi.basisFun A (Fin n)).sum_repr v).symm
  rw [hb]
  simp only [map_sum, map_smul, twMap_smul, strandBar_smul, strandBar_basis, strandρ_basis, twMap_tmul]
  refine Finset.sum_congr rfl fun j _ => congrArg _ ?_
  rw [← Equiv.sum_comp Fin.revPerm]
  exact Finset.sum_congr rfl fun i _ => by
    rw [Fin.revPerm_apply, Fin.rev_rev]
    exact congrArg _ ((flip_slx D _ _).trans (by rw [Fin.rev_rev]))

/-- **The strand over the vacuum ring is a comodule** of the Hopf algebra over the vacuum ring. -/
theorem exists_strand_coaction (n : ℕ) :
    ∃ ψ : strandFix D n →ₗ[K] strandFix D n ⊗[K] VacuumSL D n,
      (∀ p, tens (A := A) (strandFix D n).subtype (vacuumDatum D n).incl (ψ p) = strandρ A D.q n p) ∧
      (∀ p, TensorProduct.assoc K _ _ _ (ψ.rTensor _ (ψ p)) =
        (Coalgebra.comul (R := K) (A := VacuumSL D n)).lTensor _ (ψ p)) ∧
      ∀ p, TensorProduct.rid K _ ((Coalgebra.counit (R := K) (A := VacuumSL D n)).lTensor _ (ψ p)) = p :=
  (vacuumDatum D n).exists_coaction (strandFix_isBaseChange D n) (strandBar_smul D) (fun p => p.2) (strandρ A D.q n)
    (strandρ_bar D) (strand A D.q n).coaction.coassoc (strand A D.q n).coaction.rid_counit

/-- For two letters the strand over the vacuum ring is `A` itself, with the coordinates `x` and `bar x`. -/
def strandTwo : strandFix D 2 ≃ₗ[K] A where
  toFun v := v.1 0
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun a := ⟨![a, D.bar a], (mem_strandFix D).mpr fun i => by
    fin_cases i
    · exact D.bar_bar a
    · rfl⟩
  left_inv v := Subtype.ext (funext fun i => by
    have h := (mem_strandFix D).mp v.2 1
    fin_cases i
    · rfl
    · exact h)
  right_inv _ := rfl

/-- The vector `(x, k, bar x)`. -/
def threeVec (p : A × K) : strandFix D 3 :=
  ⟨![p.1, algebraMap K A p.2, D.bar p.1], (mem_strandFix D).mpr fun i => by
    fin_cases i
    · exact D.bar_bar p.1
    · exact D.bar_algebraMap p.2
    · rfl⟩

/-- **For three letters it is `A × K`**: one pair `x`, `bar x` and one letter that the involution fixes. -/
noncomputable def strandThree : (A × K) ≃ₗ[K] strandFix D 3 :=
  LinearEquiv.ofBijective
    { toFun := threeVec D
      map_add' := fun p p' => Subtype.ext (funext fun i => by
        fin_cases i
        · rfl
        · exact map_add (algebraMap K A) p.2 p'.2
        · exact map_add D.bar p.1 p'.1)
      map_smul' := fun k p => Subtype.ext (funext fun i => by
        fin_cases i
        · rfl
        · exact (map_mul (algebraMap K A) k p.2).trans (Algebra.smul_def k _).symm
        · change D.bar (k • p.1) = k • D.bar p.1
          rw [Algebra.smul_def, map_mul, D.bar_algebraMap, Algebra.smul_def]) }
    ⟨fun p p' h => by
      have h0 := congrFun (congrArg Subtype.val h) 0
      have h1 := congrFun (congrArg Subtype.val h) 1
      exact Prod.ext h0 (D.injective h1), fun v => by
      have hv := (mem_strandFix D).mp v.2
      obtain ⟨k, hk⟩ := D.exists_of_bar (v.1 1) (hv 1)
      refine ⟨(v.1 0, k), Subtype.ext (funext fun i => ?_)⟩
      fin_cases i
      · rfl
      · exact hk
      · exact hv 2⟩

/-! ### The volume form -/

/-- `1 - q⁻¹` is a unit. -/
theorem isUnit_one_sub : IsUnit (1 - ((D.q⁻¹ : Aˣ) : A)) :=
  IsUnit.of_mul_eq_one (D.w * ((D.q : A) + 1)) (by
    have h : (D.q : A) * ((D.q⁻¹ : Aˣ) : A) = 1 := D.q.mul_inv
    linear_combination D.w_mul - D.w * h)

/-- The volume form, with the factor `(1 - q⁻¹)^N`, `N = n(n-1)/2`, is stable under the involution. -/
theorem volume_bar (w : Fin n → Fin n) :
    D.bar ((1 - ((D.q⁻¹ : Aˣ) : A)) ^ inversions (Fin.rev : Fin n → Fin n) *
      quantumForm (fun _ _ => D.q) (List.ofFn fun i => Fin.rev (w i))) =
    (1 - ((D.q⁻¹ : Aˣ) : A)) ^ inversions (Fin.rev : Fin n → Fin n) * quantumForm (fun _ _ => D.q) (List.ofFn w) := by
  rw [quantumForm_ofFn, quantumForm_ofFn]
  by_cases hw : Function.Injective w
  · have hw' : Function.Injective fun i => Fin.rev (w i) := Fin.rev_injective.comp hw
    rw [ite_eq_left hw', ite_eq_left hw]
    change D.bar (_ * (-(D.q : A)) ^ inversions fun i => Fin.rev (w i)) = _ * (-(D.q : A)) ^ inversions w
    have h : (D.q : A) * ((D.q⁻¹ : Aˣ) : A) = 1 := D.q.mul_inv
    have h1 : 1 - (D.q : A) = -(D.q : A) * (1 - ((D.q⁻¹ : Aˣ) : A)) := by linear_combination -h
    have h2 : (-(D.q : A)) * -((D.q⁻¹ : Aˣ) : A) = 1 := by rw [neg_mul_neg, h]
    rw [map_mul, map_pow, map_pow, map_sub, map_one, map_neg, D.bar_q, D.bar_qi, h1, mul_pow,
      ← inversions_rev hw]
    generalize inversions (fun i => Fin.rev (w i)) = a
    generalize inversions w = b
    have h3 := congrArg (· ^ a) h2
    simp only [mul_pow, one_pow] at h3
    rw [pow_add (-(D.q : A))]
    linear_combination ((-(D.q : A)) ^ b * (1 - ((D.q⁻¹ : Aˣ) : A)) ^ (a + b)) * h3
  · have hw' : ¬Function.Injective fun i => Fin.rev (w i) := fun h => hw fun a b hab => h (congrArg Fin.rev hab)
    rw [ite_eq_right hw', ite_eq_right hw, mul_zero, map_zero]

/-- **The volume form is defined over the vacuum ring**: with the unit factor `(1 - q⁻¹)^N` its values on vectors of
`strandFix D n` lie in `K`. -/
theorem volume_mem (v : Fin n → strandFix D n) : ∃ k, algebraMap K A k =
    ∑ w : Fin n → Fin n, (1 - ((D.q⁻¹ : Aˣ) : A)) ^ inversions (Fin.rev : Fin n → Fin n) *
      quantumForm (fun _ _ => D.q) (List.ofFn w) * ∏ i, (v i).1 (w i) := by
  refine D.exists_of_bar _ ?_
  rw [map_sum, ← Equiv.sum_comp (Equiv.arrowCongr (Equiv.refl (Fin n)) Fin.revPerm)]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [map_mul, map_prod]
  refine congrArg₂ (· * ·) (volume_bar D w) (Finset.prod_congr rfl fun i _ => ?_)
  exact (mem_strandFix D).mp (v i).2 (w i)

/-! ### The crossing -/

/-- The crossing on the coordinates of two strands. -/
def crossOp (q : Aˣ) (t : Fin n → Fin n → A) (i k : Fin n) : A := braidDiag q i k * t i k + braidSwap A i k * t k i

/-- The crossing plus `q`. -/
def hookOp (q : Aˣ) (t : Fin n → Fin n → A) (i k : Fin n) : A := crossOp q t i k + q * t i k

/-- The involution on the coordinates of two strands. -/
def barOp (t : Fin n → Fin n → A) (i k : Fin n) : A := D.bar (t (Fin.rev i) (Fin.rev k))

theorem braidDiag_bar (i k : Fin n) :
    D.bar (braidDiag D.q (Fin.rev i) (Fin.rev k)) = braidDiag D.q i k + ((D.q : A) - ((D.q⁻¹ : Aˣ) : A)) := by
  simp only [braidDiag, Fin.rev_inj, Fin.rev_lt_rev]
  rcases lt_trichotomy i k with h | h | h
  · rw [ite_eq_right h.ne, ite_eq_left h, ite_eq_right h.ne, ite_eq_right h.not_gt, map_sub, D.bar_q, D.bar_qi, zero_add]
  · rw [ite_eq_left h, ite_eq_left h, D.bar_qi]; ring
  · rw [ite_eq_right h.ne', ite_eq_right h.not_gt, ite_eq_right h.ne', ite_eq_left h, map_zero]; ring

/-- **The mirror image of a crossing** is the crossing plus `q - q⁻¹`. -/
theorem crossOp_bar (t : Fin n → Fin n → A) (i k : Fin n) : barOp D (crossOp D.q t) i k =
    crossOp D.q (barOp D t) i k + ((D.q : A) - ((D.q⁻¹ : Aˣ) : A)) * barOp D t i k := by
  have h : D.bar (braidSwap A (Fin.rev i) (Fin.rev k)) = braidSwap A i k := by
    simp only [braidSwap, Fin.rev_inj]; split_ifs <;> simp
  simp only [barOp, crossOp, map_add, map_mul, braidDiag_bar, h]; ring

/-- The crossing plus `q - q⁻¹` is the inverse of the crossing. -/
theorem crossOp_inverse (q : Aˣ) (t : Fin n → Fin n → A) (i k : Fin n) :
    crossOp q (crossOp q t) i k + ((q : A) - ((q⁻¹ : Aˣ) : A)) * crossOp q t i k = t i k := by
  have h : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  rcases lt_trichotomy i k with hk | rfl | hk
  · simp only [crossOp, braidDiag, braidSwap, hk.ne, hk.ne', hk.not_gt, hk, ite_false, ite_true]; ring
  · simp only [crossOp, braidDiag, braidSwap, ite_true]; linear_combination (t i i) * h
  · simp only [crossOp, braidDiag, braidSwap, hk.ne, hk.ne', hk.not_gt, hk, ite_false, ite_true]; ring

/-- **The crossing plus `q` commutes with the involution.** -/
theorem hookOp_bar (t : Fin n → Fin n → A) (i k : Fin n) : barOp D (hookOp D.q t) i k = hookOp D.q (barOp D t) i k := by
  have h := crossOp_bar D t i k
  simp only [barOp] at h
  simp only [barOp, hookOp, map_add, map_mul, D.bar_q]
  linear_combination h

/-- So it maps two strands over the vacuum ring to two strands over the vacuum ring. -/
theorem hookOp_mem {t : Fin n → Fin n → A} (ht : barOp D t = t) : barOp D (hookOp D.q t) = hookOp D.q t :=
  funext fun i => funext fun k => by rw [hookOp_bar, ht]

end QOU.AlgebraicSubstrate.OqMat
