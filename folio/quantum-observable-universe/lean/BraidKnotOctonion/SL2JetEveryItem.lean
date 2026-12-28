import BraidKnotOctonion.SL2JetAlgebra
import BraidKnotOctonion.SL2TangentDescent
import MathlibExt.HopfIntegralAntipode
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.Algebra.Rat
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# The jet algebra of `SL₂`: every item

`A = O R` over a commutative ring `R`; over `ℂ` this is the coordinate algebra of `SU(2)`.

* `jet_every_item`: the forms `w` are a basis of the Kähler differentials, dual to the left-invariant derivations and
  invariant; `T(A) = A[om 0, om 1, om 2]`; the jets `A × Ω` are the polynomials of degree at most one; the Hopf structure on
  the forms and on points; the forms are not primitive; there is no nonzero integral over a `ℚ`-algebra.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.TangentDerivations TangentAlgebra

variable {R : Type*} [CommRing R]

local notation "T" => TangentAlgebra R (O R)

/-! ### Jets -/

/-- The inclusion of the jets `A × Ω` in `T(A)`. -/
noncomputable def jet : (O R × Ω[O R⁄R]) →ₗ[O R] TangentAlgebra R (O R) :=
  LinearMap.coprod (Algebra.linearMap (O R) _) (SymmetricAlgebra.ι (O R) _)

theorem polyEquiv_incl (a : O R) : polyEquiv (incl R a) = MvPolynomial.C a := toPoly_incl a

theorem polyEquiv_om (i : Fin 3) : polyEquiv (om i : T) = MvPolynomial.X i := toPoly_om i

theorem polyEquiv_jet (p : O R × Ω[O R⁄R]) : polyEquiv (jet p) =
    MvPolynomial.C p.1 + ∑ i, MvPolynomial.C (formBasis.repr p.2 i) * MvPolynomial.X i := by
  have h : SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) p.2 = ∑ i, incl R (formBasis.repr p.2 i) * om i := by
    conv_lhs => rw [← formBasis.sum_repr p.2]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, formBasis_apply, ι_w]
    exact Algebra.smul_def (A := SymmetricAlgebra (O R) (Ω[O R⁄R])) (formBasis.repr p.2 i) (om i)
  have h0 : (jet p : T) = incl R p.1 + ∑ i, incl R (formBasis.repr p.2 i) * om i := by rw [← h]; rfl
  rw [h0, map_add, map_sum, polyEquiv_incl]
  exact congrArg _ (Finset.sum_congr rfl fun i _ => by rw [map_mul, polyEquiv_incl, polyEquiv_om])

theorem jet_injective : Function.Injective (jet (R := R)) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro p hp
  have h := (polyEquiv_jet p).symm.trans (by rw [hp, map_zero])
  have h0 := congrArg (MvPolynomial.coeff 0) h
  have h1 := fun j => congrArg (MvPolynomial.coeff (Finsupp.single j 1)) h
  refine Prod.ext (by
    simpa [MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_zero_X] using h0) (formBasis.ext_elem fun j => ?_)
  have := h1 j
  simpa [MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_X', Finsupp.single_left_inj, MvPolynomial.coeff_C,
    Finset.sum_ite_eq, eq_comm] using this

theorem mem_range_jet (z : T) : z ∈ LinearMap.range (jet (R := R)) ↔ (polyEquiv z).totalDegree ≤ 1 := by
  constructor
  · rintro ⟨p, rfl⟩
    rw [polyEquiv_jet]
    refine (MvPolynomial.totalDegree_add _ _).trans (max_le (by simp) (MvPolynomial.totalDegree_finsetSum_le fun i _ => ?_))
    refine (MvPolynomial.totalDegree_mul _ _).trans ?_
    rw [MvPolynomial.totalDegree_C, zero_add]
    exact (MvPolynomial.totalDegree_monomial_le _ _).trans (by simp)
  · intro h
    let p := polyEquiv z
    let c : Fin 3 → O R := fun i => MvPolynomial.coeff (Finsupp.single i 1) p
    refine ⟨(MvPolynomial.coeff 0 p, ∑ i, c i • formBasis i), polyEquiv.injective ?_⟩
    rw [polyEquiv_jet]
    have hc : ∀ i, formBasis.repr (∑ i, c i • formBasis i) i = c i := fun i => by simp [Finsupp.single_apply]
    simp only [hc]
    ext m
    simp only [MvPolynomial.coeff_add, MvPolynomial.coeff_C, MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_X']
    by_cases h0 : m = 0
    · subst h0; simp [p]
    · by_cases h1 : ∃ j, m = Finsupp.single j 1
      · obtain ⟨j, rfl⟩ := h1
        have : ∀ i, (Finsupp.single i 1 = (Finsupp.single j 1 : Fin 3 →₀ ℕ)) ↔ i = j := fun i =>
          Finsupp.single_left_inj one_ne_zero
        simp [this, c, p, Ne.symm h0]
      · have h2 : MvPolynomial.coeff m p = 0 := by
          refine MvPolynomial.coeff_eq_zero_of_totalDegree_lt (lt_of_le_of_lt h ?_)
          by_contra h3
          have h4 : ∑ i, m i ≤ 1 := by
            have : ∑ i ∈ m.support, m i = ∑ i, m i := Finset.sum_subset (Finset.subset_univ _) fun i _ hi => by simpa using hi
            omega
          rw [Fin.sum_univ_three] at h4
          have key : m = 0 ∨ m = Finsupp.single 0 1 ∨ m = Finsupp.single 1 1 ∨ m = Finsupp.single 2 1 := by
            rcases (show (m 0 = 0 ∧ m 1 = 0 ∧ m 2 = 0) ∨ (m 0 = 1 ∧ m 1 = 0 ∧ m 2 = 0) ∨ (m 0 = 0 ∧ m 1 = 1 ∧ m 2 = 0) ∨
              (m 0 = 0 ∧ m 1 = 0 ∧ m 2 = 1) by omega) with ⟨a, b, d⟩ | ⟨a, b, d⟩ | ⟨a, b, d⟩ | ⟨a, b, d⟩
            · left; ext i; fin_cases i <;> simp [a, b, d]
            · right; left; ext i; fin_cases i <;> simp [a, b, d]
            · right; right; left; ext i; fin_cases i <;> simp [a, b, d]
            · right; right; right; ext i; fin_cases i <;> simp [a, b, d]
          rcases key with k | k | k | k
          exacts [h0 k, h1 ⟨0, k⟩, h1 ⟨1, k⟩, h1 ⟨2, k⟩]
        rw [h2, if_neg (Ne.symm h0), zero_add]
        exact Finset.sum_eq_zero fun i _ => by rw [if_neg fun e => h1 ⟨i, e.symm⟩, mul_zero]

/-! ### Points -/

/-- Algebra maps out of `T(A)` are determined by the generators and the forms. -/
theorem T_ext {C : Type*} [CommRing C] [Algebra R C] {F G : TangentAlgebra R (O R) →ₐ[R] C} (h0 : ∀ i, F (y i) = G (y i))
    (h1 : ∀ i, F (om i) = G (om i)) : F = G := by
  have h2 : F.comp (incl R) = G.comp (incl R) := SL2Coordinate.hom_ext h0
  refine TangentAlgebra.hom_ext (fun a => DFunLike.congr_fun h2 a) fun a => ?_
  rw [diff_eq, map_sum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_mul, map_mul, h1]
  exact congrArg (· * _) (DFunLike.congr_fun h2 _)

/-- The entries of `g`. -/
def arr (g : SL2 R) : Fin 4 → R := ![g.a, g.b, g.c, g.d]

/-- Evaluation at `g`. -/
noncomputable def ev (g : SL2 R) : O R →ₐ[R] R := lift (arr g) (by simpa [arr] using g.det)

/-- **The point `(g, X)` of the tangent group.** -/
noncomputable def pt (g : SL2 R) (X : Fin 3 → R) : TangentAlgebra R (O R) →ₐ[R] R :=
  TangentAlgebra.lift (ev g) (along (ev g) X) (along_mul _ _)

theorem pt_y (g : SL2 R) (X : Fin 3 → R) (i : Fin 4) : pt g X (y i) = arr g i := by simp [pt, y, ev]

theorem pt_dx (g : SL2 R) (X : Fin 3 → R) (i : Fin 4) : pt g X (dx i) = act (arr g) X i := by
  have h : (fun i => ev g (x i)) = arr g := funext fun i => by simp [ev]
  simp [pt, dx, h]

theorem pt_om (g : SL2 R) (X : Fin 3 → R) (i : Fin 3) : pt g X (om i) = X i := by
  have h := g.det
  refine (mc_map (pt g X) y dx i).trans ?_
  simp only [pt_y, pt_dx]
  fin_cases i <;> simp only [mc, act, arr, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val]
  · linear_combination X 0 * h
  · linear_combination X 1 * h
  · linear_combination X 2 * h

theorem AdC_map {B C : Type*} [CommRing B] [CommRing C] [Algebra R B] [Algebra R C] (f : B →ₐ[R] C) (p : Fin 4 → B)
    (v : Fin 3 → B) (i : Fin 3) : f (AdC p v i) = AdC (fun j => f (p j)) (fun j => f (v j)) i := by
  fin_cases i <;> simp [AdC, map_ofNat]

/-- The product of two points: `F ⊗ G` after the comultiplication. -/
noncomputable def conv (F G : TangentAlgebra R (O R) →ₐ[R] R) : TangentAlgebra R (O R) →ₐ[R] R :=
  (Algebra.TensorProduct.lift F G fun _ _ => .all _ _).comp (Bialgebra.comulAlgHom R T)

theorem lift_lf (F G : TangentAlgebra R (O R) →ₐ[R] R) (z : T) : Algebra.TensorProduct.lift F G (fun _ _ => .all _ _) (lf z) = F z := by
  simp [lf]

theorem lift_rf (F G : TangentAlgebra R (O R) →ₐ[R] R) (z : T) : Algebra.TensorProduct.lift F G (fun _ _ => .all _ _) (rf z) = G z := by
  simp [rf]

theorem lift_adj (g h : SL2 R) (X Y : Fin 3 → R) (i : Fin 3) :
    Algebra.TensorProduct.lift (pt g X) (pt h Y) (fun _ _ => .all _ _) (AdC (invC fun j => rf (y j)) (fun j => lf (om j)) i) =
      Ad h⁻¹ X i := by
  have e : (fun j => Algebra.TensorProduct.lift (pt g X) (pt h Y) (fun _ _ => .all _ _) (invC (fun j => rf (y j)) j)) = arr h⁻¹ :=
    funext fun j => by fin_cases j <;> simp [invC, lift_rf, pt_y, arr]
  rw [AdC_map, e]
  simp only [lift_lf, pt_om]
  rfl

/-- **The group law** `(g, X)(h, Y) = (g h, Ad(h⁻¹) X + Y)`. -/
theorem conv_pt (g h : SL2 R) (X Y : Fin 3 → R) : conv (pt g X) (pt h Y) = pt (g * h) (Ad h⁻¹ X + Y) := T_ext (fun i => by
    change Algebra.TensorProduct.lift (pt g X) (pt h Y) (fun _ _ => .all _ _) (comul (R := R) (y i)) = _
    rw [comul_y, pt_y]
    fin_cases i <;> simp only [mulC, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_add, map_mul, lift_lf, lift_rf,
      pt_y] <;> simp [arr])
  fun i => by
    change Algebra.TensorProduct.lift (pt g X) (pt h Y) (fun _ _ => .all _ _) (comul (R := R) (om i)) = _
    rw [comul_om, map_add, lift_adj, lift_rf, pt_om, pt_om]; rfl

theorem counit_eq_pt : Bialgebra.counitAlgHom R T = pt 1 0 := T_ext (fun i => by
    change counit (R := R) (y i : T) = _
    rw [pt_y, y, counit_incl, counit_x]; fin_cases i <;> simp [arr])
  fun i => by rw [pt_om]; exact counit_om i

theorem antipode_pt (g : SL2 R) (X : Fin 3 → R) (z : T) : pt g X (HopfAlgebra.antipode R z) = pt g⁻¹ (-Ad g X) z := by
  refine DFunLike.congr_fun (T_ext (F := (pt g X).comp (antipodeT R (O R))) (G := pt g⁻¹ (-Ad g X)) (fun i => ?_) fun i => ?_) z
  · change pt g X (HopfAlgebra.antipode R (y i)) = _
    have hx : ∀ j, HopfAlgebra.antipode R (x j : O R) = ![x 3, -x 1, -x 2, x 0] j := fun j =>
      lift_x _ (by simp only [Matrix.cons_val]; linear_combination det (R := R)) j
    have hz : ∀ j, pt g X (incl R (x j)) = arr g j := pt_y g X
    rw [pt_y, y, antipode_incl, hx]
    fin_cases i <;> simp [hz, arr]
  · change pt g X (HopfAlgebra.antipode R (om i)) = _
    rw [antipode_om, map_neg, AdC_map, pt_om]
    simp only [pt_y, pt_om]; rfl

/-- **The forms are not primitive.** -/
theorem om_not_primitive [Nontrivial R] (i : Fin 3) : comul (R := R) (om i : T) ≠ om i ⊗ₜ 1 + 1 ⊗ₜ om i := by
  intro h
  have key : ∀ (k : SL2 R) (X : Fin 3 → R), Ad k⁻¹ X i = X i := fun k X => by
    have h1 := congrArg (Algebra.TensorProduct.lift (pt 1 X) (pt k 0) fun _ _ => .all _ _) h
    rw [comul_om, map_add, map_add, lift_adj, lift_rf] at h1
    simpa [pt_om] using h1
  fin_cases i
  · have := key ⟨1, 0, 1, 1, by simp⟩ ![0, 1, 0]
    simp [Ad] at this
  · have := key ⟨1, 1, 0, 1, by simp⟩ ![0, 0, 1]
    simp [Ad] at this
  · have := key ⟨1, 0, 1, 1, by simp⟩ ![0, 1, 0]
    simp [Ad] at this

/-! ### No integral in characteristic zero -/

theorem Dv_poly (z : T) : polyEquiv (Dv 0 (e 0) z) = MvPolynomial.pderiv (0 : Fin 3) (polyEquiv z) := by
  obtain ⟨p, rfl⟩ := polyEquiv.symm.surjective z
  rw [AlgEquiv.apply_symm_apply]
  have hC : ∀ a : O R, polyEquiv.symm (MvPolynomial.C a) = incl R a := fun a => by rw [← polyEquiv_incl, AlgEquiv.symm_apply_apply]
  have hX : ∀ i, polyEquiv.symm (MvPolynomial.X i) = (om i : T) := fun i => by rw [← polyEquiv_om, AlgEquiv.symm_apply_apply]
  have hD : ∀ a : O R, Dv 0 (e 0) (incl R a) = 0 := fun a => by
    have h0 : L (0 : Fin 3 → R) a = 0 := by simpa using DFunLike.congr_fun (L_add_smul (-1 : R) 0 0) a
    rw [Dv, D_incl, h0, map_zero]
  induction p using MvPolynomial.induction_on with
  | C a => rw [hC, hD, map_zero, MvPolynomial.pderiv_C]
  | add p q hp hq => rw [map_add, map_add, map_add, hp, hq, map_add]
  | mul_X p i hp =>
    rw [map_mul, Derivation.leibniz, Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul, hp,
      AlgEquiv.apply_symm_apply, hX, polyEquiv_om, Dv_om, MvPolynomial.pderiv_X, smul_eq_mul, smul_eq_mul]
    congr 2
    fin_cases i <;> simp [br, e]

theorem Dv_surjective [Algebra ℚ R] : Function.Surjective (Dv (0 : Fin 3 → R) (e 0)) := fun z => by
  suffices h : ∃ p, MvPolynomial.pderiv (0 : Fin 3) p = polyEquiv z by
    obtain ⟨p, hp⟩ := h
    refine ⟨polyEquiv.symm p, polyEquiv.injective ?_⟩
    rw [Dv_poly, AlgEquiv.apply_symm_apply, hp]
  generalize polyEquiv z = q
  induction q using MvPolynomial.induction_on' with
  | monomial s a =>
    refine ⟨MvPolynomial.monomial (s + Finsupp.single 0 1) (a * algebraMap R _ (algebraMap ℚ R (1 / (s 0 + 1)))), ?_⟩
    rw [MvPolynomial.pderiv_monomial, add_tsub_cancel_right]
    congr 1
    have h1 : algebraMap ℚ R (1 / (s 0 + 1)) * ((s 0 : R) + 1) = 1 := by
      have : ((s 0 : R) + 1) = algebraMap ℚ R (s 0 + 1) := by simp
      rw [this, ← map_mul, one_div, inv_mul_cancel₀ (by positivity), map_one]
    have h2 := congrArg (algebraMap R (O R)) h1
    rw [map_mul, map_add, map_one, map_natCast] at h2
    simp only [Finsupp.add_apply, Finsupp.single_eq_same, Nat.cast_add, Nat.cast_one]
    rw [mul_assoc, h2, mul_one]
  | add p q hp hq =>
    obtain ⟨p', rfl⟩ := hp
    obtain ⟨q', rfl⟩ := hq
    exact ⟨p' + q', map_add _ _ _⟩

/-- A right integral vanishes on the image of a left-invariant derivation. -/
theorem integral_apply_eq_zero {H : Type*} [CommRing H] [Bialgebra R H] (E : Derivation R H H)
    (hE : LeftInvariant (R := R) E.toLinearMap) (I : H →ₗ[R] R)
    (hI : ∀ z : H, TensorProduct.lid R H (I.rTensor H (comul z)) = algebraMap R H (I z)) (u : H) : I (E u) = 0 := by
  let φ : H →ₗ[R] R := counit (R := R) ∘ₗ E.toLinearMap
  have k : ∀ w : H ⊗[R] H, I (TensorProduct.rid R H (φ.lTensor H w)) = φ (TensorProduct.lid R H (I.rTensor H w)) := fun w => by
    induction w with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [mul_comm]
  have h1 : φ (algebraMap R H (I u)) = 0 := by
    change counit (R := R) (E (algebraMap R H (I u))) = 0
    rw [Derivation.map_algebraMap, map_zero]
  exact (congrArg I (hE.eq u)).trans ((k _).trans (by rw [hI, h1]))

/-- **There is no nonzero integral over a `ℚ`-algebra**, on either side. -/
theorem right_integral_eq_zero [Algebra ℚ R] (I : TangentAlgebra R (O R) →ₗ[R] R)
    (hI : ∀ z : T, TensorProduct.lid R T (I.rTensor T (comul z)) = algebraMap R T (I z)) : I = 0 :=
  LinearMap.ext fun z => by
    obtain ⟨u, rfl⟩ := Dv_surjective z
    exact integral_apply_eq_zero _ (Dv_leftInvariant 0 (e 0)) I hI u

/-- If `I` is a left integral, then `I ∘ S` is a right integral. -/
theorem rightIntegral_comp_antipode {H : Type*} [CommRing H] [HopfAlgebra R H] (I : H →ₗ[R] R)
    (hI : ∀ z : H, TensorProduct.rid R H (I.lTensor H (comul z)) = algebraMap R H (I z)) (z : H) :
    TensorProduct.lid R H ((I ∘ₗ HopfAlgebra.antipode R).rTensor H (comul z)) =
      algebraMap R H ((I ∘ₗ HopfAlgebra.antipode R) z) := by
  have key : ∀ t : H ⊗[R] H, HopfAlgebra.antipode R
      (TensorProduct.lid R H ((I ∘ₗ HopfAlgebra.antipode R).rTensor H t)) =
      TensorProduct.rid R H (I.lTensor H (TensorProduct.map (HopfAlgebra.antipode R)
        (HopfAlgebra.antipode R) (TensorProduct.comm R H H t))) := fun t => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp
  have h := key (comul z)
  rw [← MathlibExt.HopfIntegralAntipode.comul_antipode, hI] at h
  rw [← MathlibExt.HopfIntegralAntipode.antipode_antipode (R := R) (TensorProduct.lid R H _), h]
  exact (MathlibExt.AffineGroupPoints.antipodeAlgHom (R := R) (H := H)).commutes _

theorem comp_antipode_eq_zero {H : Type*} [CommRing H] [HopfAlgebra R H] (I : H →ₗ[R] R)
    (h : I ∘ₗ HopfAlgebra.antipode R = 0) : I = 0 := LinearMap.ext fun z => by
  have h := LinearMap.congr_fun h (HopfAlgebra.antipode R z)
  rwa [LinearMap.comp_apply, MathlibExt.HopfIntegralAntipode.antipode_antipode] at h

theorem left_integral_eq_zero [Algebra ℚ R] (I : TangentAlgebra R (O R) →ₗ[R] R)
    (hI : ∀ z : T, TensorProduct.rid R T (I.lTensor T (comul z)) = algebraMap R T (I z)) : I = 0 :=
  comp_antipode_eq_zero I (right_integral_eq_zero _ (rightIntegral_comp_antipode I hI))

theorem map_lf {B B' : Type*} [CommRing B] [Algebra R B] [CommRing B'] [Algebra R B'] (f : B →ₐ[R] B') (b : B) :
    Algebra.TensorProduct.map f (AlgHom.id R B) (lf b) = f b ⊗ₜ[R] (1 : B) := by simp [lf]

theorem map_rf {B B' : Type*} [CommRing B] [Algebra R B] [CommRing B'] [Algebra R B'] (f : B →ₐ[R] B') (b : B) :
    Algebra.TensorProduct.map f (AlgHom.id R B) (rf b) = (1 : B') ⊗ₜ[R] b := by simp [rf]

theorem AdC_zero {B : Type*} [CommRing B] (p : Fin 4 → B) (i : Fin 3) : AdC p (fun _ => 0) i = 0 := by
  fin_cases i <;> simp [AdC]

/-- **The forms are left-invariant.** -/
theorem om_invariant (i : Fin 3) :
    Algebra.TensorProduct.map (retr R) (AlgHom.id R _) (comul (R := R) (om i : TangentAlgebra R (O R))) = 1 ⊗ₜ om i := by
  have h1 : ∀ j, Algebra.TensorProduct.map (retr R) (AlgHom.id R T) (lf (om j)) = 0 := fun j => by
    rw [map_lf, retr_om, zero_tmul]
  have h2 := AdC_map (Algebra.TensorProduct.map (retr R) (AlgHom.id R T)) (invC fun j => rf (y j)) (fun j => lf (om j)) i
  simp only [h1] at h2
  rw [comul_om, map_add, map_rf]
  exact (congrArg (· + _) (h2.trans (AdC_zero _ i))).trans (zero_add _)

/-- **The jets of `SL₂`, every item.** -/
theorem jet_every_item (R : Type*) [CommRing R] :
    -- the forms `g⁻¹ dg` are a basis of the Kähler differentials, dual to the left-invariant derivations
    ((∀ i, formBasis i = (w i : Ω[O R⁄R])) ∧
      (∀ i j, (L (e j)).liftKaehlerDifferential (w i : Ω[O R⁄R]) = if i = j then 1 else 0) ∧
      ∀ a : O R, KaehlerDifferential.D R (O R) a = ∑ i, L (e i) a • w i) ∧
    -- they are left-invariant: the coaction of `A` fixes them
    (∀ i, Algebra.TensorProduct.map (retr R) (AlgHom.id R _) (comul (R := R) (om i : TangentAlgebra R (O R))) = 1 ⊗ₜ om i) ∧
    -- `T(A) = A[om 0, om 1, om 2]`
    (∀ i, SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (w i) = om i) ∧
    (∀ a : O R, polyEquiv (incl R a) = MvPolynomial.C a) ∧
    (∀ i, polyEquiv (om i : TangentAlgebra R (O R)) = MvPolynomial.X i) ∧
    -- the split pair
    ((∀ a : O R, retr R (incl R a) = a) ∧ ∀ i, retr R (om i : TangentAlgebra R (O R)) = 0) ∧
    -- the jets are the part of degree at most one, free of rank four over `A`
    ((∀ p : O R × Ω[O R⁄R], (jet p : TangentAlgebra R (O R)) = incl R p.1 + SymmetricAlgebra.ι (O R) _ p.2) ∧
      Function.Injective (jet (R := R)) ∧
      (∀ z : TangentAlgebra R (O R), z ∈ LinearMap.range (jet (R := R)) ↔ (polyEquiv z).totalDegree ≤ 1) ∧
      Module.Free (O R) (O R × Ω[O R⁄R]) ∧ (Nontrivial R → Module.finrank (O R) (O R × Ω[O R⁄R]) = 4)) ∧
    -- the Hopf structure
    ((∀ a : O R, comul (R := R) (incl R a) = incl₂ R (O R) (comul a)) ∧
      (∀ i, comul (R := R) (om i : TangentAlgebra R (O R)) =
        AdC (invC fun j => 1 ⊗ₜ y j) (fun j => om j ⊗ₜ 1) i + 1 ⊗ₜ om i) ∧
      (∀ i, counit (R := R) (om i : TangentAlgebra R (O R)) = 0) ∧
      ∀ i, HopfAlgebra.antipode R (om i : TangentAlgebra R (O R)) = -AdC y om i) ∧
    -- on points: the group law, the unit and the inverse of the tangent group
    ((∀ F : TangentAlgebra R (O R) →ₐ[R] R, ∃! p : SL2 R × (Fin 3 → R), F = pt p.1 p.2) ∧
      (∀ (g : SL2 R) (X : Fin 3 → R), (∀ i, pt g X (y i) = ![g.a, g.b, g.c, g.d] i) ∧ ∀ i, pt g X (om i) = X i) ∧
      (∀ (g h : SL2 R) (X Y : Fin 3 → R), conv (pt g X) (pt h Y) = pt (g * h) (Ad h⁻¹ X + Y)) ∧
      Bialgebra.counitAlgHom R _ = pt (1 : SL2 R) 0 ∧
      ∀ (g : SL2 R) (X : Fin 3 → R) z, pt g X (HopfAlgebra.antipode R z) = pt g⁻¹ (-Ad g X) z) ∧
    -- the forms are not primitive
    (Nontrivial R → ∀ i, comul (R := R) (om i : TangentAlgebra R (O R)) ≠ om i ⊗ₜ 1 + 1 ⊗ₜ om i) ∧
    -- no nonzero integral in characteristic zero
    ((Algebra ℚ R) → ∀ I : TangentAlgebra R (O R) →ₗ[R] R,
      ((∀ z, TensorProduct.lid R _ (I.rTensor _ (comul z)) = algebraMap R _ (I z)) ∨
        ∀ z, TensorProduct.rid R _ (I.lTensor _ (comul z)) = algebraMap R _ (I z)) → I = 0) := by
  refine ⟨⟨formBasis_apply, fun i j => ?_, D_eq⟩, om_invariant, ι_w, polyEquiv_incl, polyEquiv_om, ⟨retr_incl R, retr_om⟩,
    ⟨fun p => rfl, jet_injective, mem_range_jet, ?_, fun _ => ?_⟩, ⟨comul_incl, comul_om, counit_om, antipode_om⟩,
    ⟨fun F => ?_, fun g X => ⟨pt_y g X, pt_om g X⟩, conv_pt, counit_eq_pt, antipode_pt⟩, fun _ => om_not_primitive,
    fun _ I h => h.elim (right_integral_eq_zero I) (left_integral_eq_zero I)⟩
  · have h : (L (e j)).liftKaehlerDifferential = (LinearMap.proj j : (Fin 3 → O R) →ₗ[O R] O R) ∘ₗ coordForm :=
      Derivation.liftKaehlerDifferential_unique _ _ (Derivation.ext fun a => by
        change (L (e j)).liftKaehlerDifferential (KaehlerDifferential.D R (O R) a) = coordForm (KaehlerDifferential.D R (O R) a) j
        rw [Derivation.liftKaehlerDifferential_comp_D, coordForm_D, dAll_apply])
    rw [h, LinearMap.comp_apply, coordForm_w, LinearMap.proj_apply, Pi.single_apply]
    simp only [eq_comm]
  · haveI := Module.Free.of_basis (formBasis (R := R)); infer_instance
  · haveI := Module.Free.of_basis (formBasis (R := R))
    haveI := Module.Finite.of_basis (formBasis (R := R))
    haveI : Nontrivial (O R) := (Bialgebra.counitAlgHom R (O R)).toRingHom.domain_nontrivial
    rw [Module.finrank_prod, Module.finrank_self, Module.finrank_eq_card_basis (formBasis (R := R)), Fintype.card_fin]
  · let g : SL2 R := ⟨F (y 0), F (y 1), F (y 2), F (y 3), by rw [← map_mul, ← map_mul, ← map_sub, det_y, map_one]⟩
    refine ⟨(g, fun i => F (om i)), T_ext (fun i => ?_) fun i => (pt_om g (fun i => F (om i)) i).symm, ?_⟩
    · rw [pt_y]; fin_cases i <;> rfl
    · rintro ⟨h, X⟩ rfl
      refine Prod.ext (SL2.ext ?_ ?_ ?_ ?_) (funext fun i => (pt_om h X i).symm)
      · exact (pt_y h X 0).symm
      · exact (pt_y h X 1).symm
      · exact (pt_y h X 2).symm
      · exact (pt_y h X 3).symm

end QOU.BraidKnot.SL2Coordinate
