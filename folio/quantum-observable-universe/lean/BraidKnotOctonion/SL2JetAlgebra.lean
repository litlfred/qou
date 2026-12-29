import BraidKnotOctonion.SL2TangentForms
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic

/-!
# The jet algebra of `SL₂`

`A = O R` is the coordinate algebra of `SL₂` over a commutative ring `R`, and `T(A)` its tangent algebra.

* `formBasis`: the forms `w 0`, `w 1`, `w 2`, the entries of `g⁻¹ dg`, are a basis of the Kähler differentials, dual to the
  left-invariant derivations.
* `comul_om`, `counit_om`, `antipode_om`: the Hopf structure on these forms.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.TangentDerivations TangentAlgebra

variable {R : Type*} [CommRing R]

local notation "T" => TangentAlgebra R (O R)

/-! ### The Kähler differentials -/

theorem adjoin_x : Algebra.adjoin R (Set.range (x (R := R))) = ⊤ := by
  have h : (Algebra.adjoin R (Set.range (MvPolynomial.X (R := R) (σ := Fin 4)))).map (Ideal.Quotient.mkₐ R (Ideal.span {rel R})) =
      Algebra.adjoin R (Set.range (x (R := R))) := by
    rw [AlgHom.map_adjoin, ← Set.range_comp]; rfl
  rw [← h, MvPolynomial.adjoin_range_X, Algebra.map_top, AlgHom.range_eq_top]
  exact Ideal.Quotient.mk_surjective

/-- Derivations into a module agree when they agree on the generators. -/
theorem derivation_ext {M : Type*} [AddCommGroup M] [Module R M] [Module (O R) M] [IsScalarTower R (O R) M]
    {E F : Derivation R (O R) M} (h : ∀ i, E (x i) = F (x i)) : E = F :=
  Derivation.ext_of_adjoin_eq_top _ adjoin_x (by rintro _ ⟨i, rfl⟩; exact h i)

/-- The entries of `g⁻¹ dg`, as Kähler differentials. -/
noncomputable def w : Fin 3 → Ω[O R⁄R] :=
  let d := KaehlerDifferential.D R (O R)
  ![(x 3 : O R) • d (x 0) - (x 1 : O R) • d (x 2), (x 3 : O R) • d (x 1) - (x 1 : O R) • d (x 3),
    (x 0 : O R) • d (x 2) - (x 2 : O R) • d (x 0)]

instance tower : IsScalarTower R (O R) (Fin 3 → O R) := Pi.isScalarTower

/-- The three derivations `L (e i)`, as a derivation into `A³`. -/
noncomputable def dAll : Derivation R (O R) (Fin 3 → O R) :=
  Derivation.mk' (LinearMap.pi fun i => (L (e i)).toLinearMap) fun a b => by
    ext i; simp

theorem dAll_apply (a : O R) (i : Fin 3) : dAll a i = L (e i) a := rfl

/-- The coordinates of a form. -/
noncomputable def coordForm : Ω[O R⁄R] →ₗ[O R] (Fin 3 → O R) := dAll.liftKaehlerDifferential

theorem coordForm_D (a : O R) : coordForm (KaehlerDifferential.D R (O R) a) = dAll a :=
  Derivation.liftKaehlerDifferential_comp_D _ a

theorem coordForm_w (i : Fin 3) : coordForm (w i : Ω[O R⁄R]) = Pi.single i 1 := by
  have h := det (R := R)
  fin_cases i <;> ext j <;> fin_cases j <;>
    simp only [w, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub, map_smul, coordForm_D, Pi.sub_apply,
      Pi.smul_apply, dAll_apply, L_x, act, e, smul_eq_mul] <;>
    simp <;> first | linear_combination h | ring

theorem D_eq (a : O R) : KaehlerDifferential.D R (O R) a = ∑ i, L (e i) a • w i := by
  let F : (Fin 3 → O R) →ₗ[O R] Ω[O R⁄R] := Fintype.linearCombination (O R) w
  have h : KaehlerDifferential.D R (O R) = F.compDer dAll := derivation_ext fun i => by
    have h := det (R := R)
    have k : (x 3 : O R) • KaehlerDifferential.D R (O R) (x 0) + (x 0 : O R) • KaehlerDifferential.D R (O R) (x 3) -
        ((x 2 : O R) • KaehlerDifferential.D R (O R) (x 1) + (x 1 : O R) • KaehlerDifferential.D R (O R) (x 2)) = 0 := by
      have := congrArg (KaehlerDifferential.D R (O R)) h
      rw [map_sub, Derivation.leibniz, Derivation.leibniz, Derivation.map_one_eq_zero] at this
      rw [← this]; abel
    change _ = ∑ j, (dAll (R := R) (x i) j : O R) • w (R := R) j
    simp only [Fin.sum_univ_three, dAll_apply, L_x]
    have h1 : ∀ m : Ω[O R⁄R], m = (x 0 * x 3 - x 1 * x 2 : O R) • m := fun m => by rw [h]; exact (one_smul (O R) m).symm
    fin_cases i <;> simp [act, e, w]
    · conv_lhs => rw [h1 (KaehlerDifferential.D R (O R) (x 0))]
      module
    · refine (h1 _).trans ?_
      have h2 := congrArg (fun m => (x 1 : O R) • m) k
      simp only [smul_zero] at h2
      rw [← sub_eq_zero, ← h2]; module
    · conv_lhs => rw [h1 (KaehlerDifferential.D R (O R) (x 2))]
      module
    · refine (h1 _).trans ?_
      have h2 := congrArg (fun m => (x 3 : O R) • m) k
      simp only [smul_zero] at h2
      rw [← sub_eq_zero, ← h2]; module
  exact DFunLike.congr_fun h a

/-- **The basis of left-invariant forms.** -/
noncomputable def formBasis : Module.Basis (Fin 3) (O R) (Ω[O R⁄R]) :=
  Module.Basis.ofEquivFun (LinearEquiv.ofLinear coordForm (Fintype.linearCombination (O R) w)
    (by
      refine LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_
      simp [Fintype.linearCombination_apply_single, coordForm_w])
    (by
      refine Derivation.liftKaehlerDifferential_unique _ _ (Derivation.ext fun a => ?_)
      change Fintype.linearCombination (O R) w (coordForm (KaehlerDifferential.D R (O R) a)) = KaehlerDifferential.D R (O R) a
      rw [coordForm_D, D_eq]; rfl))

theorem formBasis_apply (i : Fin 3) : formBasis i = (w i : Ω[O R⁄R]) := by
  rw [formBasis, Module.Basis.coe_ofEquivFun]
  change Fintype.linearCombination (O R) w (Pi.single i 1) = _
  rw [Fintype.linearCombination_apply_single, one_smul]

/-- The form `w i` is `om i` in degree one of `T(A)`. -/
theorem ι_w (i : Fin 3) : SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (w i) = om i := by
  have h : ∀ (a b : O R), SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (a • KaehlerDifferential.D R (O R) b) = incl R a * diff R b :=
    fun a b => by
      rw [map_smul]; exact Algebra.smul_def (A := SymmetricAlgebra (O R) (Ω[O R⁄R])) a _
  fin_cases i <;> simp only [w, om, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub, h] <;> rfl

/-! ### The Hopf structure -/

/-- `p v p⁻¹`, with polynomial entries, for an array `p` of determinant one. -/
def AdC {C : Type*} [CommRing C] (p : Fin 4 → C) (v : Fin 3 → C) : Fin 3 → C :=
  ![(p 0 * p 3 + p 1 * p 2) * v 0 - p 0 * p 2 * v 1 + p 1 * p 3 * v 2,
    -(2 * p 0 * p 1) * v 0 + p 0 ^ 2 * v 1 - p 1 ^ 2 * v 2,
    2 * p 2 * p 3 * v 0 - p 2 ^ 2 * v 1 + p 3 ^ 2 * v 2]

/-- The inverse of an array of determinant one. -/
def invC {C : Type*} [CommRing C] (p : Fin 4 → C) : Fin 4 → C := ![p 3, -p 1, -p 2, p 0]

/-- The product of two arrays. -/
def mulC {C : Type*} [CommRing C] (p q : Fin 4 → C) : Fin 4 → C :=
  ![p 0 * q 0 + p 1 * q 2, p 0 * q 1 + p 1 * q 3, p 2 * q 0 + p 3 * q 2, p 2 * q 1 + p 3 * q 3]

/-- The first factor of `T(B) ⊗ T(B)`. -/
noncomputable def lf {B : Type*} [CommRing B] [Algebra R B] : B →ₐ[R] B ⊗[R] B := Algebra.TensorProduct.includeLeft

/-- The second factor of `T(B) ⊗ T(B)`. -/
noncomputable def rf {B : Type*} [CommRing B] [Algebra R B] : B →ₐ[R] B ⊗[R] B := Algebra.TensorProduct.includeRight

theorem lf_mul_rf {B : Type*} [CommRing B] [Algebra R B] (a b : B) : lf (R := R) a * rf b = a ⊗ₜ[R] b := by simp [lf, rf]

section Two

variable {B : Type*} [CommRing B] [HopfAlgebra R B]

theorem incl₂_two (a b c d : B) : incl₂ R B (a ⊗ₜ[R] b + c ⊗ₜ[R] d) =
    lf (incl R a) * rf (incl R b) + lf (incl R c) * rf (incl R d) := by
  rw [map_add, lf_mul_rf, lf_mul_rf]; rfl

theorem diff₂_two (a b c d : B) : diff₂ R B (a ⊗ₜ[R] b + c ⊗ₜ[R] d) =
    lf (diff R a) * rf (incl R b) + lf (diff R c) * rf (incl R d) +
      (lf (incl R a) * rf (diff R b) + lf (incl R c) * rf (diff R d)) := by
  have g1 : ∀ a b : B, diff₂ R B (a ⊗ₜ[R] b) = lf (diff R a) * rf (incl R b) + lf (incl R a) * rf (diff R b) :=
    fun a b => by rw [lf_mul_rf, lf_mul_rf]; rfl
  rw [map_add, g1, g1]; abel

end Two

theorem comul_y (i : Fin 4) : comul (R := R) (y i : T) = mulC (fun j => lf (y j)) (fun j => rf (y j)) i := by
  rw [y, comul_incl, comul_x]
  fin_cases i
  · exact incl₂_two (x 0) (x 0) (x 1) (x 2)
  · exact incl₂_two (x 0) (x 1) (x 1) (x 3)
  · exact incl₂_two (x 2) (x 0) (x 3) (x 2)
  · exact incl₂_two (x 2) (x 1) (x 3) (x 3)

theorem comul_dx (i : Fin 4) : comul (R := R) (dx i : T) =
    mulC (fun j => lf (dx j)) (fun j => rf (y j)) i + mulC (fun j => lf (y j)) (fun j => rf (dx j)) i := by
  rw [dx, comul_diff, comul_x]
  fin_cases i
  · exact diff₂_two (x 0) (x 0) (x 1) (x 2)
  · exact diff₂_two (x 0) (x 1) (x 1) (x 3)
  · exact diff₂_two (x 2) (x 0) (x 3) (x 2)
  · exact diff₂_two (x 2) (x 1) (x 3) (x 3)

/-- The entries of `g⁻¹ dg` from the arrays `g = p` and `dg = q`. -/
def mc {C : Type*} [CommRing C] (p q : Fin 4 → C) : Fin 3 → C :=
  ![p 3 * q 0 - p 1 * q 2, p 3 * q 1 - p 1 * q 3, p 0 * q 2 - p 2 * q 0]

/-- `(ab)⁻¹ d(ab) = b⁻¹ (a⁻¹ da) b + b⁻¹ db`. -/
theorem mc_mul {C : Type*} [CommRing C] (a b : Fin 4 → C) (u v : Fin 3 → C) (hl : a 0 * a 3 - a 1 * a 2 = 1)
    (hr : b 0 * b 3 - b 1 * b 2 = 1) (i : Fin 3) :
    mc (mulC a b) (fun j => mulC (act a u) b j + mulC a (act b v) j) i = AdC (invC b) u i + v i := by
  fin_cases i <;> simp only [mc, mulC, act, AdC, invC, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val]
  · linear_combination ((b 3 * b 0 + b 1 * b 2) * u 0 + b 3 * b 2 * u 1 - b 1 * b 0 * u 2 +
      (b 0 * b 3 - b 1 * b 2) * v 0) * hl + v 0 * hr
  · linear_combination (2 * b 3 * b 1 * u 0 + b 3 ^ 2 * u 1 - b 1 ^ 2 * u 2 + (b 0 * b 3 - b 1 * b 2) * v 1) * hl + v 1 * hr
  · linear_combination (-(2 * b 2 * b 0) * u 0 - b 2 ^ 2 * u 1 + b 0 ^ 2 * u 2 + (b 0 * b 3 - b 1 * b 2) * v 2) * hl + v 2 * hr

theorem mc_map {B C : Type*} [CommRing B] [CommRing C] [Algebra R B] [Algebra R C] (f : B →ₐ[R] C) (p q : Fin 4 → B) (i : Fin 3) :
    f (mc p q i) = mc (fun j => f (p j)) (fun j => f (q j)) i := by
  fin_cases i <;> simp [mc]

theorem act_map {B C : Type*} [CommRing B] [CommRing C] [Algebra R B] [Algebra R C] (f : B →ₐ[R] C) (p : Fin 4 → B)
    (v : Fin 3 → B) (i : Fin 4) : f (act p v i) = act (fun j => f (p j)) (fun j => f (v j)) i := by
  fin_cases i <;> simp [act]

/-- **The comultiplication on the forms**: `Δ(om) = Ad(h⁻¹)(om ⊗ 1) + 1 ⊗ om`, with `h` the second factor. -/
theorem comul_om (i : Fin 3) : comul (R := R) (om i : T) =
    AdC (invC fun j => rf (y j)) (fun j => lf (om j)) i + rf (om i) := by
  have hl : lf (R := R) (y 0 : T) * lf (y 3) - lf (y 1) * lf (y 2) = 1 := by rw [← map_mul, ← map_mul, ← map_sub, det_y, map_one]
  have hr : rf (R := R) (y 0 : T) * rf (y 3) - rf (y 1) * rf (y 2) = 1 := by rw [← map_mul, ← map_mul, ← map_sub, det_y, map_one]
  have h := mc_mul (fun j => lf (R := R) (y j : T)) (fun j => rf (R := R) (y j : T)) (fun j => lf (om j)) (fun j => rf (om j)) hl hr i
  refine Eq.trans ?_ h
  have e1 : (fun j => comul (R := R) (y j : T)) = mulC (fun j => lf (y j)) (fun j => rf (y j)) := funext fun j => comul_y j
  have e2 : (fun j => comul (R := R) (dx j : T)) = fun j => mulC (act (fun j => lf (y j)) fun j => lf (om j)) (fun j => rf (y j)) j +
      mulC (fun j => lf (y j)) (act (fun j => rf (y j)) fun j => rf (om j)) j := funext fun j => by
    have a1 : act (fun j => lf (R := R) (y j : T)) (fun j => lf (om j)) = fun j => lf (dx j) := funext fun j => by rw [diff_x, act_map]
    have a2 : act (fun j => rf (R := R) (y j : T)) (fun j => rf (om j)) = fun j => rf (dx j) := funext fun j => by rw [diff_x, act_map]
    rw [a1, a2]; exact comul_dx j
  rw [← e1, ← e2]
  exact mc_map (Bialgebra.comulAlgHom R T) y dx i

theorem counit_om (i : Fin 3) : counit (R := R) (om i : T) = 0 := by
  have m : ∀ a b : T, counit (R := R) (a * b) = counit (R := R) a * counit (R := R) b := Bialgebra.counit_mul
  have h : ∀ j, counit (R := R) (dx j : T) = 0 := fun j => counit_diff _
  fin_cases i <;> simp only [om, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub, m, h, mul_zero, sub_zero]

/-- **The antipode on the forms**: `S(om) = −Ad(g)(om)`. -/
theorem antipode_om (i : Fin 3) : HopfAlgebra.antipode R (om i : T) = -AdC y om i := by
  have m : ∀ a b : T, HopfAlgebra.antipode R (a * b) = HopfAlgebra.antipode R a * HopfAlgebra.antipode R b :=
    fun a b => map_mul (antipodeT R (O R)) a b
  have hx : ∀ j, HopfAlgebra.antipode R (x j : O R) = ![x 3, -x 1, -x 2, x 0] j := fun j =>
    lift_x _ (by simp only [Matrix.cons_val]; linear_combination det (R := R)) j
  have hy : ∀ j, HopfAlgebra.antipode R (y j : T) = invC y j := fun j => by
    rw [y, antipode_incl, hx]; fin_cases j <;> simp [invC, y]
  have hd : ∀ j, HopfAlgebra.antipode R (dx j : T) = invC dx j := fun j => by
    rw [dx, antipode_diff, hx]; fin_cases j <;> simp [invC, dx]
  have c0 : HopfAlgebra.antipode R (om i : T) = ![invC y 3 * invC dx 0 - invC y 1 * invC dx 2,
      invC y 3 * invC dx 1 - invC y 1 * invC dx 3, invC y 0 * invC dx 2 - invC y 2 * invC dx 0] i := by
    rw [om]; fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub, m, hy, hd]
  rw [c0]
  fin_cases i <;> simp only [invC, diff_x, act, AdC, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;> ring

end QOU.BraidKnot.SL2Coordinate
