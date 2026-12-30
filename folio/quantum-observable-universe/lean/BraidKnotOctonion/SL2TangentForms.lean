import BraidKnotOctonion.SL2CoordinateDerivations

/-!
# The left-invariant forms on the tangent algebra of `SL₂`

`T(A)` is the tangent algebra of `A = O R`. The entries `om 0`, `om 1`, `om 2` of `g⁻¹ dg` are elements of degree one of
`T(A)`: `g⁻¹ dg` is the trace-zero array with rows `(om 0, om 1)`, `(om 2, −om 0)`.

* `diff_x`: `dg = g · (g⁻¹ dg)`.
* `Dv X Y`: the derivation of `T(A)` attached to a pair of trace-zero arrays, and `Dv_om`:
  `Dv X Y (om i) = Y i − [X, om] i`.
* `exists_eq_Dv`: the left-invariant derivations of `T(A)` are the `Dv X Y`.
* `polyEquiv`: `T(A)` is the polynomial algebra over `A` in `om 0`, `om 1`, `om 2`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.TangentDerivations TangentAlgebra

variable {R : Type*} [CommRing R]

local notation "A" => O R
local notation "T" => TangentAlgebra R (O R)

/-- The generators of `A`, in `T(A)`. -/
noncomputable def y (i : Fin 4) : TangentAlgebra R (O R) := incl R (x i)

/-- Their differentials. -/
noncomputable def dx (i : Fin 4) : TangentAlgebra R (O R) := diff R (x i)

theorem det_y : (y 0 : T) * y 3 - y 1 * y 2 = 1 := by
  simp only [y, ← map_mul, ← map_sub, det, map_one]

theorem det_dx : (dx 0 : T) * y 3 + y 0 * dx 3 - (dx 1 * y 2 + y 1 * dx 2) = 0 := by
  have h := congrArg (diff R) (det (R := R))
  have h1 : diff R (1 : O R) = 0 := by simp [diff]
  rw [h1, map_sub, diff_mul, diff_mul] at h
  simp only [y, dx]; linear_combination h

/-- **The entries of `g⁻¹ dg`.** -/
noncomputable def om : Fin 3 → TangentAlgebra R (O R) :=
  ![y 3 * dx 0 - y 1 * dx 2, y 3 * dx 1 - y 1 * dx 3, y 0 * dx 2 - y 2 * dx 0]

/-- `dg = g · (g⁻¹ dg)`. -/
theorem diff_x (i : Fin 4) : (dx i : T) = act y om i := by
  have h := det_y (R := R)
  have k := det_dx (R := R)
  fin_cases i <;> simp only [act, om, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val]
  · linear_combination -dx 0 * h
  · linear_combination -dx 1 * h + y 1 * k
  · linear_combination -dx 2 * h
  · linear_combination -dx 3 * h + y 3 * k

/-- **The derivation of `T(A)` attached to a pair of trace-zero arrays.** -/
noncomputable def Dv (X Y : Fin 3 → R) : Derivation R (TangentAlgebra R (O R)) (TangentAlgebra R (O R)) := D (L X) (L Y)

theorem Dv_y (X Y : Fin 3 → R) (i : Fin 4) : Dv X Y (y i) = act y (fun j => algebraMap R T (X j)) i := by
  rw [y, Dv, D_incl, L_x]
  have e : ∀ r : R, incl R (algebraMap R (O R) r) = algebraMap R T r := (incl R).commutes
  fin_cases i <;> simp [act, e, y]

theorem Dv_dx (X Y : Fin 3 → R) (i : Fin 4) : Dv X Y (dx i) =
    act dx (fun j => algebraMap R T (X j)) i + act y (fun j => algebraMap R T (Y j)) i := by
  rw [dx, Dv, D_diff, L_x, L_x]
  have e : ∀ r : R, incl R (algebraMap R (O R) r) = algebraMap R T r := (incl R).commutes
  have k : ∀ (r : R) (a : O R), diff R (a * algebraMap R (O R) r) = diff R a * algebraMap R T r := fun r a => by
    rw [mul_comm, ← Algebra.smul_def, map_smul, Algebra.smul_def, mul_comm]
  fin_cases i <;> simp [act, e, y, k, dx]

/-- **The derivations on the forms**: `Dv X Y (om i) = Y i − [X, om] i`. -/
theorem Dv_om (X Y : Fin 3 → R) (i : Fin 3) :
    Dv X Y (om i) = algebraMap R T (Y i) - br (fun j => algebraMap R T (X j)) om i := by
  have h := det_y (R := R)
  have k := det_dx (R := R)
  fin_cases i <;>
    simp only [om, br, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub, Derivation.leibniz, smul_eq_mul, Dv_y,
      Dv_dx, act]
  · linear_combination algebraMap R T (Y 0) * h
  · linear_combination algebraMap R T (Y 1) * h - algebraMap R T (X 1) * k
  · linear_combination algebraMap R T (Y 2) * h + algebraMap R T (X 2) * k

theorem Dv_bracket (X Y X' Y' : Fin 3 → R) : ⁅Dv X Y, Dv X' Y'⁆ = Dv (br X X') (br X Y' - br X' Y) := by
  have e : L (br X Y' - br X' Y) = L (br X Y') - L (br X' Y) := der_ext fun i => by
    rw [Derivation.sub_apply, L_x, L_x, L_x]
    fin_cases i <;> simp [act, br] <;> ring
  rw [Dv, Dv, D_bracket, L_bracket, L_bracket, L_bracket, Dv, e]

theorem Dv_injective {X Y X' Y' : Fin 3 → R} (h : Dv X Y = Dv X' Y') : X = X' ∧ Y = Y' :=
  ⟨L_injective (D_injective h).1, L_injective (D_injective h).2⟩

theorem Dv_add_smul (c : R) (X Y X' Y' : Fin 3 → R) : Dv (c • X + X') (c • Y + Y') = c • Dv X Y + Dv X' Y' := by
  rw [Dv, L_add_smul, L_add_smul, D_add_smul]; rfl

theorem Dv_leftInvariant (X Y : Fin 3 → R) : LeftInvariant (R := R) (Dv X Y).toLinearMap :=
  (leftInvariant_iff _ _).2 ⟨L_leftInvariant X, L_leftInvariant Y⟩

/-- **The left-invariant derivations of `T(A)`.** -/
theorem exists_eq_Dv (E : Derivation R T T) (h : LeftInvariant (R := R) E.toLinearMap) : ∃ X Y, E = Dv X Y := by
  obtain ⟨P, Q, rfl⟩ := exists_eq_D E h
  obtain ⟨hP, hQ⟩ := (leftInvariant_iff P Q).1 h
  obtain ⟨X, rfl⟩ := exists_eq_L P hP
  obtain ⟨Y, rfl⟩ := exists_eq_L Q hQ
  exact ⟨X, Y, rfl⟩

/-! ### `T(A)` is a polynomial algebra -/

/-- The unit directions. -/
def e (i : Fin 3) : Fin 3 → R := Pi.single i 1

/-- `T(A) → A[X₀, X₁, X₂]`, with `da ↦ ∑ (L_{eᵢ} a) Xᵢ`. -/
noncomputable def toPoly : TangentAlgebra R (O R) →ₐ[R] MvPolynomial (Fin 3) (O R) :=
  TangentAlgebra.lift (C := MvPolynomial (Fin 3) (O R)) (IsScalarTower.toAlgHom R (O R) (MvPolynomial (Fin 3) (O R)))
    (∑ i, (LinearMap.mulRight R (MvPolynomial.X i : MvPolynomial (Fin 3) (O R))) ∘ₗ
      (IsScalarTower.toAlgHom R (O R) (MvPolynomial (Fin 3) (O R))).toLinearMap ∘ₗ (L (e i)).toLinearMap)
    fun a b => by
      simp only [LinearMap.sum_apply, LinearMap.comp_apply, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      simp; ring

/-- `A[X₀, X₁, X₂] → T(A)`, `Xᵢ ↦ om i`. -/
noncomputable def ofPoly : MvPolynomial (Fin 3) (O R) →ₐ[O R] TangentAlgebra R (O R) := MvPolynomial.aeval om

theorem toPoly_incl (a : O R) : toPoly (incl R a) = MvPolynomial.C a := by simp [toPoly]

theorem toPoly_diff (a : O R) : toPoly (diff R a) = ∑ i, MvPolynomial.C (L (e i) a) * MvPolynomial.X i := by
  simp [toPoly]

theorem toPoly_om (i : Fin 3) : toPoly (om i : T) = MvPolynomial.X i := by
  have h : (MvPolynomial.C (x 0) : MvPolynomial (Fin 3) (O R)) * MvPolynomial.C (x 3) -
      MvPolynomial.C (x 1) * MvPolynomial.C (x 2) = 1 := by
    have h0 := congrArg (MvPolynomial.C : O R → MvPolynomial (Fin 3) (O R)) (det (R := R))
    rw [map_one] at h0
    rw [← map_mul, ← map_mul]
    exact (map_sub _ _ _).symm.trans h0
  fin_cases i <;>
    simp only [om, y, dx, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub, map_mul, toPoly_incl, toPoly_diff,
      Fin.sum_univ_three, L_x, act, e] <;>
    simp
  · linear_combination MvPolynomial.X 0 * h
  · linear_combination MvPolynomial.X 1 * h
  · linear_combination MvPolynomial.X 2 * h

/-- `da = ∑ (L_{eᵢ} a) om i`: the form is determined by the three derivations. -/
theorem diff_eq (a : O R) : diff R a = ∑ i, incl R (L (e i) a) * om i := by
  refine LinearMap.congr_fun (SL2Coordinate.along_ext (C := T) (incl R) (diff R)
    (∑ i, (LinearMap.mulRight R (om i)) ∘ₗ (incl R).toLinearMap ∘ₗ (L (e i)).toLinearMap) (fun a b => diff_mul (R := R) a b) (fun a b => ?_)
    (fun i => ?_)) a |>.trans (by simp)
  · simp only [LinearMap.sum_apply, LinearMap.comp_apply, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp; ring
  · refine (diff_x i).trans ?_
    simp only [LinearMap.sum_apply, LinearMap.comp_apply, Fin.sum_univ_three]
    fin_cases i <;> simp [act, e, L_x, y] <;> ring

/-- **`T(A) = A[om 0, om 1, om 2]`**, as algebras over `A`. -/
noncomputable def polyEquiv : TangentAlgebra R (O R) ≃ₐ[R] MvPolynomial (Fin 3) (O R) :=
  AlgEquiv.ofAlgHom toPoly (ofPoly.restrictScalars R)
    (AlgHom.ext fun p => by
      change toPoly (ofPoly p) = p
      induction p using MvPolynomial.induction_on with
      | C a => rw [ofPoly, MvPolynomial.aeval_C]; exact toPoly_incl a
      | add p q hp hq => rw [map_add, map_add, hp, hq]
      | mul_X p i hp => rw [map_mul, map_mul, hp, ofPoly, MvPolynomial.aeval_X, toPoly_om])
    (TangentAlgebra.hom_ext (fun a => by
        change ofPoly (toPoly (incl R a)) = incl R a
        rw [toPoly_incl, ofPoly, MvPolynomial.aeval_C]; rfl)
      (fun a => by
        change ofPoly (toPoly (diff R a)) = diff R a
        rw [toPoly_diff, map_sum, diff_eq]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [map_mul, ofPoly, MvPolynomial.aeval_C, MvPolynomial.aeval_X]; rfl))

end QOU.BraidKnot.SL2Coordinate
