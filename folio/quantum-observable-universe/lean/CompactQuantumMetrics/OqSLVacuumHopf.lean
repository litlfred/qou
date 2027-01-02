import CompactQuantumMetrics.OqMatLeibniz
import CompactQuantumMetrics.OqSL
import MathlibExt.QuadraticDescent

-- Lean v4.35 port: unfold at default transparency, as `CompactQuantumMetrics.OqSL` does.
set_option backward.isDefEq.respectTransparency false

/-!
# `O_q(SL_n)` over the vacuum ring

`K → A` is a quadratic extension with a unit `q` of `A`, an involution `bar` with `bar q = q⁻¹` and fixed ring `K`, and
`q - q⁻¹` a unit. In the standard example `K` is the vacuum ring, with an element `δ`, and `A = K[x]/(x² - δ x + 1)` is the
aether ring.

* `flip`: the involution of `O_q(SL_n)` that is `bar` on the scalars and sends `x_ij` to `x_{i' j'}`, where `i'` is the
  letter `i` counted from the other end. The FRT relations and the quantum determinant are stable under it.
* `vacuumDatum`, `VacuumSL`: it commutes with the coproduct, the counit and the antipode. So its fixed elements are a
  Hopf algebra over `K`, for every `n`.
* `vacuumEquiv`: **adding `q` to this Hopf algebra gives `O_q(SL_n)` over `A`.**
The strand itself, its volume form and its crossing are in `CompactQuantumMetrics.OqSLVacuumStrand`.
The case `n = 2` is the strand `V` and the case `n = 3` the strand `W`.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqMat

open QExterior MathlibExt.QuadraticDescent

/-! ### The determinant with the rows in another order -/

section Det

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {B : Type*} [Ring B] [Algebra R B]

/-- The Leibniz formula with the rows in the order `r`. -/
theorem det_rows {y : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y) {r : Fin n → Fin n}
    (hr : Function.Injective r) : ∑ σ : Equiv.Perm (Fin n),
      (-(q : R)) ^ inversions σ • (List.ofFn fun i => y (r i) (σ i)).prod =
        (-(q : R)) ^ inversions r • minor q y Finset.univ Finset.univ := by
  have top : ∀ f : Fin n → Fin n, Function.Injective f → Finset.univ.image f = Finset.univ := fun f hf =>
    Finset.image_univ_of_surjective (Finite.surjective_of_injective hf)
  have h1 : coact hy (List.ofFn fun i => gen R (-(q : R)) (r i)).prod =
      (List.ofFn fun i => coactArray q y (r i)).prod := by
    rw [map_list_prod, List.map_ofFn]
    congr 2
    funext i
    exact lift_gen _ (isQExterior_coactArray hy) (r i)
  rw [prod_gen, ite_eq_left hr, top r hr, map_smul, coact_basis, prod_coactArray] at h1
  have h2 := congrFun (coeff_unique (q := q)
    (c := fun J => (-(q : R)) ^ inversions r • minor q y Finset.univ J)
    (d := fun J => ∑ f : Fin n → Fin n, if Finset.univ.image f = J then
      (if Function.Injective f then (-(q : R)) ^ inversions f • (List.ofFn fun i => y (r i) (f i)).prod
        else 0) else 0) (by
      simp only [← TensorProduct.smul_tmul', ← Finset.smul_sum]
      rw [h1]
      simp only [TensorProduct.sum_tmul, TensorProduct.ite_tmul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun f _ => ?_
      rw [Finset.sum_ite_eq Finset.univ, ite_eq_left (Finset.mem_univ _), prod_gen]
      split_ifs
      · rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul']
      · rw [TensorProduct.tmul_zero])) Finset.univ
  refine Eq.trans ?_ h2.symm
  refine Finset.sum_of_injOn (fun σ => ⇑σ) (fun a _ b _ h => DFunLike.coe_injective h)
    (fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)) ?_ ?_
  · intro f _ hf
    split_ifs with h1 h2
    · exact absurd ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1 h2),
        Finset.mem_coe.2 (Finset.mem_univ _), rfl⟩ hf
    · rfl
    · rfl
  · intro σ _
    rw [ite_eq_left (Finset.image_univ_equiv σ), ite_eq_left σ.injective]

/-- A word and its mirror image have together one inversion for each pair of places. -/
theorem inversions_rev {f : Fin n → Fin n} (hf : Function.Injective f) :
    inversions (fun i => Fin.rev (f i)) + inversions f = inversions (Fin.rev : Fin n → Fin n) := by
  have h0 : inversions (Fin.rev : Fin n → Fin n) =
      (Finset.univ.filter fun x : Fin n × Fin n => x.1 < x.2).card := by
    rw [inversions]; congr 1; ext x; simp [Fin.rev_lt_rev]
  rw [h0, inversions, inversions, ← Finset.card_union_of_disjoint]
  · congr 1
    ext ⟨a, b⟩
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, Fin.rev_lt_rev]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro h
      rcases lt_trichotomy (f a) (f b) with h1 | h1 | h1
      · exact Or.inl ⟨h, h1⟩
      · exact absurd (hf h1) h.ne
      · exact Or.inr ⟨h, h1⟩
  · refine Finset.disjoint_left.2 fun x h1 h2 => ?_
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.rev_lt_rev] at h1 h2
    exact lt_asymm h1.2 h2.2

end Det

variable {K A : Type*} [CommRing K] [CommRing A] [Algebra K A] (D : Quad K A) {n : ℕ}

/-! ### The algebra with the scalars twisted by the involution -/

/-- The ring `B` with `a` acting by `bar a`. -/
def Tw (_ : Quad K A) (B : Type*) : Type _ := B

section Tw

variable {B : Type*} [Ring B] [Algebra A B]

instance : Ring (Tw D B) := inferInstanceAs (Ring B)

/-- The identity map from `B` to the twisted ring. -/
def toTw (B : Type*) [Ring B] : B ≃+* Tw D B := RingEquiv.refl B

instance : Algebra A (Tw D B) :=
  ((toTw D B).toRingHom.comp ((algebraMap A B).comp D.bar)).toAlgebra' fun a b =>
    Algebra.commutes (D.bar a) ((toTw D B).symm b)

theorem smul_toTw (a : A) (b : B) : a • toTw D B b = toTw D B (D.bar a • b) := by
  rw [Algebra.smul_def, Algebra.smul_def, map_mul]; rfl

/-- The FRT relations are stable under the involution. -/
theorem isFRT_rev {y : Fin n → Fin n → B} (hy : IsFRT (R := A) (q := D.q) y) :
    IsFRT (R := A) (q := D.q) fun i j => toTw D B (y (Fin.rev i) (Fin.rev j)) where
  row {i j l} h := by
    rw [← map_mul, ← map_mul, smul_toTw, hy.row (Fin.rev_lt_rev.mpr h), smul_smul, D.bar_q, Units.inv_mul, one_smul]
  col {i k j} h := by
    rw [← map_mul, ← map_mul, smul_toTw, hy.col (Fin.rev_lt_rev.mpr h), smul_smul, D.bar_q, Units.inv_mul, one_smul]
  anti {i k j l} h1 h2 := by
    rw [← map_mul, ← map_mul, hy.anti (Fin.rev_lt_rev.mpr h1) (Fin.rev_lt_rev.mpr h2)]
  diag {i k j l} h1 h2 := by
    rw [← map_mul, ← map_mul, ← map_mul, smul_toTw, ← map_add]
    congr 1
    rw [hy.diag (Fin.rev_lt_rev.mpr h1) (Fin.rev_lt_rev.mpr h2), map_sub, D.bar_q, D.bar_qi,
      hy.anti (Fin.rev_lt_rev.mpr h1) (Fin.rev_lt_rev.mpr h2), add_assoc, ← add_smul, sub_add_sub_cancel, sub_self,
      zero_smul, add_zero]

/-- The quantum determinant is stable under the involution. -/
theorem minor_rev {y : Fin n → Fin n → B} (hy : IsFRT (R := A) (q := D.q) y)
    (hd : minor D.q y Finset.univ Finset.univ = 1) :
    minor D.q (fun i j => toTw D B (y (Fin.rev i) (Fin.rev j))) Finset.univ Finset.univ = 1 := by
  rw [det_eq_sum_perm]
  have hu : IsUnit ((-(D.q : A)) ^ inversions (Fin.rev : Fin n → Fin n)) := (D.q.isUnit.neg).pow _
  have h1 := det_rows hy (r := (Fin.rev : Fin n → Fin n)) Fin.rev_injective
  rw [hd] at h1
  have h2 : ∀ σ : Equiv.Perm (Fin n), (-(D.q : A)) ^ inversions (Fin.rev : Fin n → Fin n) •
      (D.bar ((-(D.q : A)) ^ inversions σ) • (List.ofFn fun i => y (Fin.rev i) (Fin.rev (σ i))).prod) =
      (-(D.q : A)) ^ inversions (σ.trans Fin.revPerm) •
        (List.ofFn fun i => y (Fin.rev i) ((σ.trans Fin.revPerm) i)).prod := fun σ => by
    have h3 : inversions (σ.trans Fin.revPerm) + inversions σ = inversions (Fin.rev : Fin n → Fin n) :=
      inversions_rev σ.injective
    have h4 : (-(D.q : A)) * -((D.q⁻¹ : Aˣ) : A) = 1 := by rw [neg_mul_neg, Units.mul_inv]
    rw [smul_smul, ← h3, pow_add, map_pow, map_neg, D.bar_q, mul_assoc, ← mul_pow, h4, one_pow, mul_one]
    rfl
  have h5 : (-(D.q : A)) ^ inversions (Fin.rev : Fin n → Fin n) • (∑ σ : Equiv.Perm (Fin n),
      D.bar ((-(D.q : A)) ^ inversions σ) • (List.ofFn fun i => y (Fin.rev i) (Fin.rev (σ i))).prod) =
      (-(D.q : A)) ^ inversions (Fin.rev : Fin n → Fin n) • (1 : B) := by
    rw [Finset.smul_sum, ← h1]
    refine Eq.trans (Finset.sum_congr rfl fun σ _ => h2 σ) ?_
    exact Equiv.sum_comp (Equiv.mulLeft (Fin.revPerm : Equiv.Perm (Fin n)))
      fun σ : Equiv.Perm (Fin n) => (-(D.q : A)) ^ inversions σ • (List.ofFn fun i => y (Fin.rev i) (σ i)).prod
  have h6 := hu.smul_left_cancel.mp h5
  refine Eq.trans (Finset.sum_congr rfl fun σ _ => ?_) ((map_sum (toTw D B) _ _).symm.trans
    ((congrArg _ h6).trans (map_one _)))
  rw [← smul_toTw, map_list_prod, List.map_ofFn]; rfl

end Tw

/-! ### The involution -/

/-- The involution as an algebra map to the twisted algebra. -/
noncomputable def flipHom (n : ℕ) : OqSL A D.q n →ₐ[A] Tw D (OqSL A D.q n) :=
  slLift (lift _ (isFRT_rev D isFRT_slx)) (by
    refine (minor_map (lift _ (isFRT_rev D isFRT_slx)) (x A D.q n) _ _).trans ?_
    simp only [lift_x]
    exact minor_rev D isFRT_slx det_slx)

/-- **The involution of `O_q(SL_n)`**: `bar` on the scalars and `x_ij ↦ x_{i' j'}`. -/
noncomputable def flip (n : ℕ) : OqSL A D.q n →+* OqSL A D.q n :=
  (toTw D (OqSL A D.q n)).symm.toRingHom.comp (flipHom D n).toRingHom

@[simp] theorem flip_slx (i j : Fin n) : flip D n (slx A D.q n i j) = slx A D.q n (Fin.rev i) (Fin.rev j) :=
  congrArg (toTw D (OqSL A D.q n)).symm ((slLift_toSL _ _ _).trans (lift_x _ _ i j))

/-- The involution is `bar` on scalars. -/
theorem flip_smul (a : A) (b : OqSL A D.q n) : flip D n (a • b) = D.bar a • flip D n b :=
  congrArg (toTw D (OqSL A D.q n)).symm ((map_smul (flipHom D n) a b).trans (smul_toTw (B := OqSL A D.q n) D a (flip D n b)))

theorem flip_algebraMap (a : A) : flip D n (algebraMap A _ a) = algebraMap A _ (D.bar a) := by
  rw [Algebra.algebraMap_eq_smul_one, flip_smul, map_one, Algebra.algebraMap_eq_smul_one]

/-- Induction over `O_q(SL_n)`. -/
theorem sl_induction {R : Type*} [CommRing R] {q : Rˣ} {P : OqSL R q n → Prop} (hx : ∀ i j, P (slx R q n i j))
    (hr : ∀ r, P (algebraMap R _ r)) (ha : ∀ a b, P a → P b → P (a + b)) (hm : ∀ a b, P a → P b → P (a * b))
    (b : OqSL R q n) : P b := by
  have hb : b ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => slx R q n p.1 p.2) := by
    rw [adjoin_slx]; exact Algebra.mem_top
  induction hb using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨p, rfl⟩ := hy; exact hx p.1 p.2
  | algebraMap r => exact hr r
  | add a b _ _ h1 h2 => exact ha a b h1 h2
  | mul a b _ _ h1 h2 => exact hm a b h1 h2

/-- The involution has order two. -/
theorem flip_flip (b : OqSL A D.q n) : flip D n (flip D n b) = b := by
  induction b using sl_induction with
  | hx i j => rw [flip_slx, flip_slx, Fin.rev_rev, Fin.rev_rev]
  | hr r => rw [flip_algebraMap, flip_algebraMap, D.bar_bar]
  | ha a b h1 h2 => rw [map_add, map_add, h1, h2]
  | hm a b h1 h2 => rw [map_mul, map_mul, h1, h2]

/-- The involution commutes with the coproduct. -/
theorem flip_comul (b : OqSL A D.q n) : tw D (flip D n) (flip_smul D) (Coalgebra.comul (R := A) b) =
    Coalgebra.comul (R := A) (flip D n b) := by
  induction b using sl_induction with
  | hx i j =>
    rw [flip_slx, sl_comul_x, sl_comul_x, map_sum, ← Equiv.sum_comp Fin.revPerm]
    exact Finset.sum_congr rfl fun k _ => by
      rw [tw_tmul, flip_slx, flip_slx, Fin.revPerm_apply, Fin.rev_rev]
  | hr r =>
    rw [flip_algebraMap, Bialgebra.comul_algebraMap, Bialgebra.comul_algebraMap, Algebra.algebraMap_eq_smul_one,
      tw_smul, Algebra.TensorProduct.one_def, tw_tmul, map_one, Algebra.algebraMap_eq_smul_one,
      Algebra.TensorProduct.one_def]
  | ha a b h1 h2 => simp only [map_add, h1, h2]
  | hm a b h1 h2 => rw [Bialgebra.comul_mul, tw_mul, h1, h2, map_mul, Bialgebra.comul_mul]

/-- The involution commutes with the counit. -/
theorem flip_counit (b : OqSL A D.q n) : D.bar (Coalgebra.counit (R := A) b) =
    Coalgebra.counit (R := A) (flip D n b) := by
  induction b using sl_induction with
  | hx i j =>
    rw [flip_slx, sl_counit_x, sl_counit_x]
    simp only [Fin.rev_inj]
    split_ifs <;> simp
  | hr r => rw [flip_algebraMap, Bialgebra.counit_algebraMap, Bialgebra.counit_algebraMap]
  | ha a b h1 h2 => simp only [map_add, h1, h2]
  | hm a b h1 h2 => rw [Bialgebra.counit_mul, map_mul, h1, h2, map_mul, Bialgebra.counit_mul]

theorem antipode_mul' {R : Type*} [CommRing R] {q : Rˣ} (a b : OqSL R q n) : HopfAlgebra.antipode R (a * b) =
    HopfAlgebra.antipode R b * HopfAlgebra.antipode R a :=
  congrArg MulOpposite.unop (map_mul (slAntipode R q n) a b)

theorem antipode_algebraMap' {R : Type*} [CommRing R] {q : Rˣ} (r : R) :
    HopfAlgebra.antipode R (algebraMap R (OqSL R q n) r) = algebraMap R _ r :=
  congrArg MulOpposite.unop ((slAntipode R q n).commutes r)

/-- The image of the cofactors is again the inverse of the generating array. -/
theorem flip_cofactor (i k : Fin n) : flip D n (cofactor D.q (slx A D.q n) i k) =
    cofactor D.q (slx A D.q n) (Fin.rev i) (Fin.rev k) := by
  have h1 : ∀ j k, ∑ l, slx A D.q n (Fin.rev j) (Fin.rev l) * flip D n (cofactor D.q (slx A D.q n) l k) =
      if j = k then 1 else 0 := fun j k => by
    have h := congrArg (flip D n) (slx_mul_cofactor (R := A) (q := D.q) j k)
    simp only [map_sum, map_mul, flip_slx] at h
    rw [h]; split_ifs <;> simp
  have h2 : ∀ l, ∑ j, cofactor D.q (slx A D.q n) (Fin.rev i) (Fin.rev j) * slx A D.q n (Fin.rev j) (Fin.rev l) =
      if i = l then 1 else 0 := fun l => by
    have h := cofactor_mul_slx (R := A) (q := D.q) (Fin.rev i) (Fin.rev l)
    rw [← Equiv.sum_comp Fin.revPerm] at h
    simpa only [Fin.revPerm_apply, Fin.rev_inj] using h
  calc flip D n (cofactor D.q (slx A D.q n) i k)
      = ∑ l, (∑ j, cofactor D.q (slx A D.q n) (Fin.rev i) (Fin.rev j) * slx A D.q n (Fin.rev j) (Fin.rev l)) *
          flip D n (cofactor D.q (slx A D.q n) l k) := by simp only [h2, ite_mul, one_mul, zero_mul,
            Finset.sum_ite_eq, Finset.mem_univ, ite_true]
    _ = ∑ j, cofactor D.q (slx A D.q n) (Fin.rev i) (Fin.rev j) *
          ∑ l, slx A D.q n (Fin.rev j) (Fin.rev l) * flip D n (cofactor D.q (slx A D.q n) l k) := by
        simp only [Finset.sum_mul, Finset.mul_sum, mul_assoc]; exact Finset.sum_comm
    _ = _ := by simp only [h1, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

/-- The involution commutes with the antipode. -/
theorem flip_antipode (b : OqSL A D.q n) : flip D n (HopfAlgebra.antipode A b) =
    HopfAlgebra.antipode A (flip D n b) := by
  induction b using sl_induction with
  | hx i j => rw [flip_slx, antipode_slx, antipode_slx, flip_cofactor]
  | hr r => rw [antipode_algebraMap', flip_algebraMap, antipode_algebraMap']
  | ha a b h1 h2 => simp only [map_add, h1, h2]
  | hm a b h1 h2 => rw [antipode_mul', map_mul, h1, h2, map_mul, antipode_mul']

/-- The involution commutes with the whole Hopf structure. -/
noncomputable def vacuumDatum (n : ℕ) : HopfDatum D (OqSL A D.q n) where
  σ := flip D n
  map_smul := flip_smul D
  invol := flip_flip D
  comul := flip_comul D
  counit := flip_counit D
  antipode := flip_antipode D

/-- `O_q(SL_n)` as an algebra over the vacuum ring. -/
noncomputable instance (priority := 50) instAlgebraBase (q : Aˣ) : Algebra K (OqSL A q n) :=
  ((algebraMap A (OqSL A q n)).comp (algebraMap K A)).toAlgebra' fun k b => Algebra.commutes (algebraMap K A k) b

instance (q : Aˣ) : IsScalarTower K A (OqSL A q n) := IsScalarTower.of_algebraMap_eq fun _ => rfl

/-- **The quantum group `SL_n` over the vacuum ring `K`.** -/
abbrev VacuumSL (D : Quad K A) (n : ℕ) : Type _ := (vacuumDatum D n).form

/-- **Adding `q` to it gives `O_q(SL_n)`**, for every `n`. -/
noncomputable def vacuumEquiv (n : ℕ) : A ⊗[K] VacuumSL D n ≃ₐc[A] OqSL A D.q n := (vacuumDatum D n).baseChangeEquiv

end QOU.AlgebraicSubstrate.OqMat
