import HeckeTemperleyLieb.SeifertDeterminant

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Squier 1984: the Burau representation is unitary

Let `φ` be a ring homomorphism `R → R` and `J` an operator on the functions of `0, …, m − 1`. The form of `J` is
`sq φ J x y = ∑ φ(xᵢ) (J y)ᵢ`, in matrices `x* J y` with `*` the transpose after `φ`. Let `ρ` be the reduced Burau representation on `m + 1`
strands at `t = s²`, in the symmetric normalisation of `HeckeTemperleyLieb.SeifertDeterminant` (`redBurau`), with `φ(s) = s⁻¹`, and let `A` be
the tridiagonal operator with `s + s⁻¹` on the diagonal and `s`, `s⁻¹` beside it (`triA`):

* the form of `A` is Hermitian (`triA_star`), and `ρ(b)` preserves it for every braid `b` (`squier`), over every commutative ring;
* over `ℤ[s, s⁻¹]` the determinant of `A` is not zero (`squier_laurent`).

The theorem as printed is over `ℤ[t, t⁻¹]`: for the usual reduced Burau representation `β` (`burauT`), with the row
`(t, 1 + t, 1)` for a generator, there is a nonsingular `J₀` with `β(b)* J₀ β(b) = J₀` (`squier_1984`). Here `J₀* = t⁻¹ J₀`.

Both follow from one computation for an endomorphism `1 − c (l ⊗ eᵢ)`, with `l` the row `i` of the form (`sq_reflection`).

Cited result: squier-burau-unitary-1984
-/

namespace QOU.LinkCarrier

variable {R : Type*} [CommRing R] (φ : R →+* R) {m : ℕ}

/-- The form of an operator: linear in the second argument, and `φ`-linear in the first. -/
def sq (J : Op R (Fin m)) (x y : Sp R (Fin m)) : R := ∑ i, φ (x i) * J y i

variable (J : Op R (Fin m))

theorem sq_sub_left (x x' y : Sp R (Fin m)) : sq φ J (x - x') y = sq φ J x y - sq φ J x' y := by simp [sq, sub_mul, Finset.sum_sub_distrib]

theorem sq_sub_right (x y y' : Sp R (Fin m)) : sq φ J x (y - y') = sq φ J x y - sq φ J x y' := by simp [sq, mul_sub, Finset.sum_sub_distrib]

theorem sq_smul_left (c : R) (x y : Sp R (Fin m)) : sq φ J (c • x) y = φ c * sq φ J x y := by simp [sq, Finset.mul_sum, mul_assoc]

theorem sq_smul_right (c : R) (x y : Sp R (Fin m)) : sq φ J x (c • y) = c * sq φ J x y := by simp [sq, Finset.mul_sum, mul_left_comm]

theorem sq_single_left (i : Fin m) (y : Sp R (Fin m)) : sq φ J (Sp.single i) y = J y i := by simp [sq, Sp.single_apply, apply_ite φ]

/-- **An endomorphism `1 − c (l ⊗ eᵢ)` preserves the form of `J`**, if `l` is the row `i` of `J`, the column `i` is `d` times `l` after `φ`, and
`φ(c) + c d = φ(c) c J_{ii}`. -/
theorem sq_reflection (i : Fin m) (l : Sp R (Fin m) →ₗ[R] R) (c d : R) (hl : ∀ y, J y i = l y) (hc : ∀ x, sq φ J x (Sp.single i) = d * φ (l x))
    (h : φ c + c * d = φ c * c * l (Sp.single i)) (x y : Sp R (Fin m)) :
    sq φ J ((1 - c • l.smulRight (Sp.single i) : Op R (Fin m)) x) ((1 - c • l.smulRight (Sp.single i) : Op R (Fin m)) y) = sq φ J x y := by
  have e : ∀ x, (1 - c • l.smulRight (Sp.single i) : Op R (Fin m)) x = x - (c * l x) • Sp.single i := fun x => by simp [smul_smul]
  rw [e, e, sq_sub_left, sq_sub_right, sq_sub_right, sq_smul_left, sq_smul_left, sq_smul_right, sq_smul_right, sq_single_left, sq_single_left,
    hc, hl, hl, map_mul]
  linear_combination -(φ (l x) * l y) * h

/-- A form which the generators preserve is preserved by every braid. -/
theorem preserves_of_gen (ρ : Braid m →* (Op R (Fin m))ˣ)
    (h : ∀ i x y, sq φ J ((ρ (σ i) : Op R (Fin m)) x) ((ρ (σ i) : Op R (Fin m)) y) = sq φ J x y) (b : Braid m) :
    ∀ x y, sq φ J ((ρ b : Op R (Fin m)) x) ((ρ b : Op R (Fin m)) y) = sq φ J x y := by
  induction b using braid_induction with
  | hσ i => exact h i
  | h1 => intro x y; rw [_root_.map_one]; rfl
  | hmul a b ha hb => intro x y; rw [_root_.map_mul, Units.val_mul, Module.End.mul_apply, Module.End.mul_apply, ha, hb]
  | hinv a ha =>
    intro x y
    have h1 : (ρ a : Op R (Fin m)) * (ρ a⁻¹ : Op R (Fin m)) = 1 := by
      rw [← Units.val_mul, ← _root_.map_mul, mul_inv_cancel, _root_.map_one, Units.val_one]
    rw [← ha, ← Module.End.mul_apply, ← Module.End.mul_apply, h1]; rfl

/-! ## The symmetric normalisation -/

variable {s : Rˣ} (hφ : φ (s : R) = ↑s⁻¹)

include hφ in
theorem map_inv_unit : φ (↑s⁻¹ : R) = s := by
  have h1 : φ (s : R) * φ (↑s⁻¹ : R) = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  rw [hφ] at h1
  linear_combination (s : R) * h1 - φ (↑s⁻¹ : R) * Units.mul_inv s

include hφ in
theorem triCoeff_map (i j : Fin m) : φ (triCoeff s i j) = triCoeff s j i := by
  simp only [triCoeff, map_add, apply_ite φ, hφ, map_inv_unit φ hφ, map_zero]
  exact add_comm _ _

include hφ in
/-- The form of `A` is Hermitian. -/
theorem triA_star (x y : Sp R (Fin m)) (hφ2 : ∀ a, φ (φ a) = a) : φ (sq φ (triA s m) x y) = sq φ (triA s m) y x := by
  simp only [sq, triA_apply, triFun_apply, map_sum, map_mul, hφ2, triCoeff_map φ hφ, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

include hφ in
/-- **Squier's theorem**: the reduced Burau operators preserve the form of `A`, over every commutative ring. -/
theorem squier (b : Braid m) (x y : Sp R (Fin m)) :
    sq φ (triA s m) ((redBurau s m b : Op R (Fin m)) x) ((redBurau s m b : Op R (Fin m)) y) = sq φ (triA s m) x y := by
  refine preserves_of_gen φ _ (redBurau s m) (fun i => ?_) b x y
  rw [redBurau_σ]
  refine sq_reflection φ _ i (triFun s i) ↑s⁻¹ 1 (fun y => rfl) (fun x => ?_) ?_
  · simp only [sq, triA_apply, triFun_single]
    simp only [triFun_apply, map_sum, map_mul, triCoeff_map φ hφ, one_mul]
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
  · rw [triFun_single, triCoeff_self, map_inv_unit φ hφ]
    linear_combination -((s : R) + ↑s⁻¹) * Units.mul_inv s

open LaurentPolynomial in
/-- **Squier 1984 over `ℤ[s, s⁻¹]`**, with `s ↦ s⁻¹` as the involution: a Hermitian form with determinant not zero, which every reduced
Burau operator preserves. -/
theorem squier_laurent (m : ℕ) : ∃ J : Op ℤ[T;T⁻¹] (Fin m), J.det ≠ 0
    ∧ (∀ x y, (invert (R := ℤ)).toRingEquiv.toRingHom (sq (invert (R := ℤ)).toRingEquiv.toRingHom J x y) = sq (invert (R := ℤ)).toRingEquiv.toRingHom J y x)
    ∧ ∀ (b : Braid m) (x y : Sp ℤ[T;T⁻¹] (Fin m)), sq (invert (R := ℤ)).toRingEquiv.toRingHom J ((redBurau sqrtT m b : Op ℤ[T;T⁻¹] (Fin m)) x)
        ((redBurau sqrtT m b : Op ℤ[T;T⁻¹] (Fin m)) y) = sq (invert (R := ℤ)).toRingEquiv.toRingHom J x y := by
  have h : (invert (R := ℤ)).toRingEquiv.toRingHom (sqrtT : ℤ[T;T⁻¹]) = ↑sqrtT⁻¹ := invert_T 1
  exact ⟨triA sqrtT m, det_triA_ne_zero m, fun x y => triA_star _ h x y (involutive_invert (R := ℤ)), squier _ h⟩

/-! ## Over `ℤ[t, t⁻¹]` -/

/-- The coefficients of the tridiagonal operator with rows `(t, 1 + t, 1)`. -/
def kCoeff (t : R) (i j : Fin m) : R := (if (i : ℕ) = j ∨ (i : ℕ) = j + 1 then t else 0) + if (j : ℕ) = i ∨ (j : ℕ) = i + 1 then 1 else 0

/-- The row `i` as a functional. -/
def kFun (t : R) (i : Fin m) : Sp R (Fin m) →ₗ[R] R where
  toFun f := ∑ j, kCoeff t i j * f j
  map_add' f g := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by simp [Finset.mul_sum, mul_left_comm]

theorem kFun_apply (t : R) (i : Fin m) (f : Sp R (Fin m)) : kFun t i f = ∑ j, kCoeff t i j * f j := rfl

theorem kFun_single (t : R) (i j : Fin m) : kFun t i (Sp.single j) = kCoeff t i j := by simp [kFun_apply, Sp.single_apply]

theorem kCoeff_self (t : R) (i : Fin m) : kCoeff t i i = 1 + t := by simp [kCoeff, add_comm]

/-- The tridiagonal operator with rows `(t, 1 + t, 1)`. -/
def triK (t : R) (m : ℕ) : Op R (Fin m) := arrayMap (kCoeff t)

/-- The rank-one part of a generator. -/
def rankT (t : R) (i : Fin m) : Op R (Fin m) := (kFun t i).smulRight (Sp.single i)

theorem rankT_mul (t : R) (i j : Fin m) : rankT t i * rankT t j = kCoeff t i j • (kFun t j).smulRight (Sp.single i) := by
  rw [rankT, rankT, smulRight_mul, kFun_single]

theorem rankT_sq (t : R) (i : Fin m) : rankT t i * rankT t i = (1 + t) • rankT t i := by rw [rankT_mul, kCoeff_self]; rfl

variable (t : Rˣ)

/-- The usual reduced Burau operator of a generator. -/
def genT (i : Fin m) : (Op R (Fin m))ˣ where
  val := 1 - rankT (t : R) i
  inv := 1 - (↑t⁻¹ : R) • rankT (t : R) i
  val_inv := by
    have h : (1 - rankT (t : R) i) * (1 - (↑t⁻¹ : R) • rankT (t : R) i) = 1 + (↑t⁻¹ * (1 + (t : R)) - ↑t⁻¹ - 1) • rankT (t : R) i := by
      rw [mul_sub, mul_one, sub_mul, one_mul, mul_smul_comm, rankT_sq]; module
    rw [h, show (↑t⁻¹ * (1 + (t : R)) - ↑t⁻¹ - 1 : R) = 0 by linear_combination Units.inv_mul t, zero_smul, add_zero]
  inv_val := by
    have h : (1 - (↑t⁻¹ : R) • rankT (t : R) i) * (1 - rankT (t : R) i) = 1 + (↑t⁻¹ * (1 + (t : R)) - ↑t⁻¹ - 1) • rankT (t : R) i := by
      rw [mul_sub, mul_one, sub_mul, one_mul, smul_mul_assoc, rankT_sq]; module
    rw [h, show (↑t⁻¹ * (1 + (t : R)) - ↑t⁻¹ - 1 : R) = 0 by linear_combination Units.inv_mul t, zero_smul, add_zero]

/-- The usual reduced Burau representation on `m + 1` strands, over any commutative ring and at any unit `t`. -/
def burauT (m : ℕ) : Braid m →* (Op R (Fin m))ˣ :=
  lift (genT t)
    (fun i j h => by
      have e1 : rankT (t : R) i * rankT (t : R) j * rankT (t : R) i = (t : R) • rankT (t : R) i := by
        rw [rankT_mul, smul_mul_assoc, rankT, smulRight_mul, kFun_single, smul_smul, kCoeff, kCoeff, if_neg (by omega),
          if_pos (by omega), if_pos (by omega), if_neg (by omega), zero_add, add_zero, one_mul]
      have e2 : rankT (t : R) j * rankT (t : R) i * rankT (t : R) j = (t : R) • rankT (t : R) j := by
        rw [rankT_mul, smul_mul_assoc, rankT, smulRight_mul, kFun_single, smul_smul, kCoeff, kCoeff, if_pos (by omega),
          if_neg (by omega), if_neg (by omega), if_pos (by omega), zero_add, add_zero, mul_one]
      have s1 := rankT_sq (t : R) i
      have s2 := rankT_sq (t : R) j
      ext1
      simp only [Units.val_mul, genT]
      set P := rankT (t : R) i
      set Q := rankT (t : R) j
      have key : ∀ P Q : Op R (Fin m), (1 - P) * (1 - Q) * (1 - P) = 1 - P - P - Q + P * Q + Q * P + P * P - P * Q * P := fun P Q => by
        noncomm_ring
      rw [key, key, e1, e2, s1, s2]
      module)
    (fun i j h => by
      have e1 : rankT (t : R) i * rankT (t : R) j = 0 := by
        rw [rankT_mul, kCoeff, if_neg (by omega), if_neg (by omega), add_zero, zero_smul]
      have e2 : rankT (t : R) j * rankT (t : R) i = 0 := by
        rw [rankT_mul, kCoeff, if_neg (by omega), if_neg (by omega), add_zero, zero_smul]
      ext1
      simp only [Units.val_mul, genT]
      rw [sub_mul, mul_sub, mul_sub, sub_mul, mul_sub, mul_sub, e1, e2]
      simp only [one_mul, mul_one]
      abel)

variable {t} (hψ : φ (t : R) = ↑t⁻¹)

include hψ in
theorem kCoeff_map (i j : Fin m) : (t : R) * φ (kCoeff (t : R) i j) = kCoeff (t : R) j i := by
  simp only [kCoeff, map_add, apply_ite φ, hψ, map_zero, map_one, mul_add, mul_ite, mul_zero, mul_one, Units.mul_inv]
  exact add_comm _ _

include hψ in
theorem squier_t (b : Braid m) (x y : Sp R (Fin m)) :
    sq φ (triK (t : R) m) ((burauT t m b : Op R (Fin m)) x) ((burauT t m b : Op R (Fin m)) y) = sq φ (triK (t : R) m) x y := by
  refine preserves_of_gen φ _ (burauT t m) (fun i => ?_) b x y
  have e0 : (burauT t m (σ i) : Op R (Fin m)) = 1 - (1 : R) • rankT (t : R) i := by rw [burauT, lift_σ, one_smul]; rfl
  rw [e0]
  refine sq_reflection φ _ i (kFun (t : R) i) 1 (t : R) (fun y => rfl) (fun x => ?_) ?_
  · have h1 : ∀ j, triK (t : R) m (Sp.single i) j = kCoeff (t : R) j i := fun j => ent_arrayMap _ j i
    simp only [sq, h1, kFun_apply, map_sum, map_mul, Finset.mul_sum, ← kCoeff_map φ hψ i]
    exact Finset.sum_congr rfl fun _ _ => by ring
  · rw [kFun_single, kCoeff_self, map_one]; ring

open LaurentPolynomial in
/-- **Squier 1984, as printed**: there is a nonsingular `J₀` over `ℤ[t, t⁻¹]` with `β(b)* J₀ β(b) = J₀` for every braid `b`, with `β`
the reduced Burau representation and `*` the transpose with `t ↦ t⁻¹`. The equation is stated for the values `x* J₀ y` at all `x`, `y`. -/
theorem squier_1984 (m : ℕ) : ∃ J : Op ℤ[T;T⁻¹] (Fin m), J.det ≠ 0
    ∧ ∀ (b : Braid m) (x y : Sp ℤ[T;T⁻¹] (Fin m)), sq (invert (R := ℤ)).toRingEquiv.toRingHom J ((burauT unitT m b : Op ℤ[T;T⁻¹] (Fin m)) x)
        ((burauT unitT m b : Op ℤ[T;T⁻¹] (Fin m)) y) = sq (invert (R := ℤ)).toRingEquiv.toRingHom J x y := by
  refine ⟨triK (unitT : ℤ[T;T⁻¹]) m, fun h => ?_, squier_t _ (invert_T 1)⟩
  have h1 : Polynomial.toLaurent (R := ℤ) (triK (Polynomial.X : Polynomial ℤ) m).det = (triK (unitT : ℤ[T;T⁻¹]) m).det :=
    Op.map_det _ fun i j => by
      rw [triK, triK, ent_arrayMap, ent_arrayMap]
      simp only [kCoeff, map_add, apply_ite (Polynomial.toLaurent (R := ℤ)), map_one, map_zero, Polynomial.toLaurent_X]
      rfl
  have h2 : (triK (Polynomial.X : Polynomial ℤ) m).det = 0 := Polynomial.toLaurent_injective (by rw [map_zero, h1, h])
  have h3 : Polynomial.evalRingHom (0 : ℤ) (triK (Polynomial.X : Polynomial ℤ) m).det = (triK (0 : ℤ) m).det := Op.map_det _ fun i j => by
    rw [triK, triK, ent_arrayMap, ent_arrayMap]
    simp only [kCoeff, map_add, apply_ite (Polynomial.evalRingHom (0 : ℤ)), map_one, map_zero, Polynomial.coe_evalRingHom, Polynomial.eval_X]
  rw [h2, map_zero, Op.det_upper _ fun i j hij => by
    have : (j : ℕ) < i := hij
    rw [triK, ent_arrayMap, kCoeff, if_neg (show ¬((j : ℕ) = i ∨ (j : ℕ) = i + 1) by omega)]; simp] at h3
  simp [triK, ent_arrayMap, kCoeff] at h3

end QOU.LinkCarrier
