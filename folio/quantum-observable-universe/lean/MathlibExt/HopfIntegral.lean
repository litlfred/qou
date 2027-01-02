import MathlibExt.DualQuasiBialgebra.ComoduleAlgebra
import MathlibExt.HopfAntipodeAntimul
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.FreeModule.Basic

/-!
# Integrals on Hopf algebras and complete reducibility

A normalised integral on a bialgebra `H` is a linear functional `h` with `h(1) = 1`,
`a₁ h(a₂) = h(a) 1` and `h(a₁) a₂ = h(a) 1`.

The base ring is any commutative ring.

* `IsIntegral.unique`: there is at most one.
* `IsIntegral.prod`: the integral of a tensor product is the product of the integrals.
* `isIntegral_monoidAlgebra`: on a group algebra it is the coefficient of the identity.
* `exchange`: `a₁ h(a₂ S(c)) = h(a S(c₁)) c₂`.

For a Hopf algebra that is free as a module and has a normalised integral (over a field it is always
free):

* `stable_iff`: the submodules stable under all functionals are the subcomodules.
* `exists_stable_isCompl`: a stable submodule that has a complement has a stable complement.
* `exists_iSupIndep_simple`: a comodule that is semisimple over the base ring, which over a field is every
  comodule, is an internal direct sum of simple comodules. The dimension is arbitrary, and only
  invariance on one side is used.
* `eq_zero_of_mul_right`, `eq_zero_of_mul_left`: if the antipode is bijective, the pairing
  `(a, b) ↦ h(a b)` has no radical.

The argument is the one of Maschke's theorem: a linear projection is averaged with the integral.
-/

set_option autoImplicit false

open TensorProduct Coalgebra HopfAlgebra
open DualQuasiBialgebra (Coaction Functional)

universe v

namespace MathlibExt.HopfIntegral

section Integral

variable {R H H' : Type*} [CommRing R] [Ring H] [Ring H']

/-- A normalised integral: `h 1 = 1`, `a₁ h(a₂) = h(a) 1` and `h(a₁) a₂ = h(a) 1`. -/
structure IsIntegral [Bialgebra R H] (h : H →ₗ[R] R) : Prop where
  one : h 1 = 1
  left : ∀ a, TensorProduct.rid R H (h.lTensor H (comul a)) = h a • 1
  right : ∀ a, TensorProduct.lid R H (h.rTensor H (comul a)) = h a • 1

section Bialg

variable [Bialgebra R H] [Bialgebra R H']

/-- **Uniqueness.** Two normalised functionals, one invariant on each side, are equal. -/
theorem eq_of_invariant {h h' : H →ₗ[R] R} (h1 : h 1 = 1) (h1' : h' 1 = 1)
    (hl : ∀ a, TensorProduct.rid R H (h.lTensor H (comul a)) = h a • 1)
    (hr : ∀ a, TensorProduct.lid R H (h'.rTensor H (comul a)) = h' a • 1) : h = h' := by
  ext a
  have key : ∀ t : H ⊗[R] H, h' (TensorProduct.rid R H (h.lTensor H t)) =
      h (TensorProduct.lid R H (h'.rTensor H t)) := fun t => by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [mul_comm]
  have := key (comul a)
  rw [hl, hr, map_smul, map_smul, h1, h1', smul_eq_mul, smul_eq_mul, mul_one, mul_one] at this
  exact this

theorem IsIntegral.unique {h h' : H →ₗ[R] R} (hh : IsIntegral h) (hh' : IsIntegral h') : h = h' :=
  eq_of_invariant hh.one hh'.one hh.left hh'.right

/-- The product functional `a ⊗ b ↦ h(a) h'(b)`. -/
noncomputable def prod (h : H →ₗ[R] R) (h' : H' →ₗ[R] R) : H ⊗[R] H' →ₗ[R] R :=
  TensorProduct.lid R R ∘ₗ TensorProduct.map h h'

@[simp] theorem prod_tmul (h : H →ₗ[R] R) (h' : H' →ₗ[R] R) (a : H) (b : H') :
    prod h h' (a ⊗ₜ b) = h a * h' b := rfl

/-- **The integral of a tensor product is the product of the integrals.** -/
theorem IsIntegral.prod {h : H →ₗ[R] R} {h' : H' →ₗ[R] R} (hh : IsIntegral h) (hh' : IsIntegral h') :
    IsIntegral (prod h h') where
  one := by rw [Algebra.TensorProduct.one_def, prod_tmul, hh.one, hh'.one, mul_one]
  left t := by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, add_smul]
    | tmul a b =>
      have key : ∀ (s : H ⊗[R] H) (t : H' ⊗[R] H'),
          TensorProduct.rid R _ ((HopfIntegral.prod h h').lTensor _ (TensorProduct.tensorTensorTensorComm R H H H' H' (s ⊗ₜ t))) =
            TensorProduct.rid R H (h.lTensor H s) ⊗ₜ[R] TensorProduct.rid R H' (h'.lTensor H' t) := fun s t => by
        induction s with
        | add a b ha hb => simp only [map_add, add_tmul, ha, hb]
        | tmul a b =>
          induction t with
          | add a b ha hb => simp only [map_add, tmul_add, ha, hb]
          | tmul c d => simp [smul_smul, smul_tmul', mul_comm]
      rw [TensorProduct.comul_tmul]
      refine (key _ _).trans ?_
      rw [hh.left, hh'.left, smul_tmul_smul, prod_tmul, Algebra.TensorProduct.one_def]
  right t := by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, add_smul]
    | tmul a b =>
      have key : ∀ (s : H ⊗[R] H) (t : H' ⊗[R] H'),
          TensorProduct.lid R _ ((HopfIntegral.prod h h').rTensor _ (TensorProduct.tensorTensorTensorComm R H H H' H' (s ⊗ₜ t))) =
            TensorProduct.lid R H (h.rTensor H s) ⊗ₜ[R] TensorProduct.lid R H' (h'.rTensor H' t) := fun s t => by
        induction s with
        | add a b ha hb => simp only [map_add, add_tmul, ha, hb]
        | tmul a b =>
          induction t with
          | add a b ha hb => simp only [map_add, tmul_add, ha, hb]
          | tmul c d => simp [smul_smul, smul_tmul', mul_comm]
      rw [TensorProduct.comul_tmul]
      refine (key _ _).trans ?_
      rw [hh.right, hh'.right, smul_tmul_smul, prod_tmul, Algebra.TensorProduct.one_def]

end Bialg

/-- **The integral of a group algebra** is the coefficient of the identity. -/
theorem isIntegral_monoidAlgebra (G : Type*) [Group G] : IsIntegral (R := R) (H := MonoidAlgebra R G)
    (Finsupp.lapply 1 ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap) := by
  set h : MonoidAlgebra R G →ₗ[R] R := Finsupp.lapply 1 ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap with hh
  have h0 : ∀ (g : G) (r : R), h (MonoidAlgebra.single g r) • MonoidAlgebra.single g (1 : R) =
      h (MonoidAlgebra.single g r) • 1 := fun g r => by
    rcases eq_or_ne g 1 with rfl | hg
    · rfl
    · have h1 : h (MonoidAlgebra.single g r) = 0 := Finsupp.single_eq_of_ne hg.symm
      rw [h1, zero_smul, zero_smul]
  have h2 : ∀ (g : G) (r : R), comul (R := R) (MonoidAlgebra.single g r) =
      MonoidAlgebra.single g r ⊗ₜ[R] MonoidAlgebra.single g (1 : R) := fun g r => by
    rw [MonoidAlgebra.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul]
    have h3 : MonoidAlgebra.single g r = r • MonoidAlgebra.single g (1 : R) := by simp
    rw [h3, smul_tmul, ← h3]
    simp
  have h3 : ∀ (g : G) (r : R), MonoidAlgebra.single g r = r • MonoidAlgebra.single g (1 : R) := by simp
  refine ⟨Finsupp.single_eq_same, fun a => ?_, fun a => ?_⟩
  · induction a using MonoidAlgebra.induction_linear with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb, add_smul]
    | single g r =>
      rw [h2, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, ← h0, h3 g r, map_smul, smul_smul, smul_eq_mul,
        mul_comm]
  · induction a using MonoidAlgebra.induction_linear with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb, add_smul]
    | single g r => rw [h2, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, h0]

end Integral

/-! ### Identities of an invariant functional -/

section Hopf

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H]

/-- Coassociativity, for maps given on pure tensors. -/
theorem coassoc_apply' {M : Type*} [AddCommGroup M] [Module R M] (T : H →ₗ[R] H →ₗ[R] H →ₗ[R] M)
    (F G : H ⊗[R] H →ₗ[R] M) (hF : ∀ x z, F (x ⊗ₜ z) = lift (T.compr₂ (LinearMap.applyₗ z)) (comul x))
    (hG : ∀ x z, G (x ⊗ₜ z) = lift (T x) (comul z)) (b : H) : F (comul b) = G (comul b) := by
  have h1 : F = lift (lift T) ∘ₗ comul.rTensor H := by
    refine TensorProduct.ext' fun x z => ?_
    rw [hF, LinearMap.comp_apply, LinearMap.rTensor_tmul, lift.tmul]
    generalize (comul (R := R) x) = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, LinearMap.add_apply]
    | tmul a b => rfl
  have h2 : G = (lift (lift T) ∘ₗ (TensorProduct.assoc R H H H).symm.toLinearMap) ∘ₗ comul.lTensor H := by
    refine TensorProduct.ext' fun x z => ?_
    rw [hG, LinearMap.comp_apply, LinearMap.lTensor_tmul]
    generalize (comul (R := R) z) = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, tmul_add]
    | tmul a b => rfl
  rw [h1, h2, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, ← coassoc_apply]
  simp

theorem lift_counit_left {M : Type*} [AddCommGroup M] [Module R M] (f : H →ₗ[R] M) (b : H) :
    lift ((counit (R := R)).smulRight f) (comul b) = f b := by
  have h : lift ((counit (R := R)).smulRight f) = f ∘ₗ (TensorProduct.lid R H).toLinearMap ∘ₗ counit.rTensor H :=
    TensorProduct.ext' fun (x : H) (z : H) => by simp
  rw [h]; simp

theorem lift_counit_right {M : Type*} [AddCommGroup M] [Module R M] (f : H →ₗ[R] M) (b : H) :
    lift ((LinearMap.lsmul R M).flip.comp f |>.compl₂ (counit (R := R))) (comul b) = f b := by
  have h : lift ((LinearMap.lsmul R M).flip.comp f |>.compl₂ (counit (R := R))) =
      f ∘ₗ (TensorProduct.rid R H).toLinearMap ∘ₗ counit.lTensor H :=
    TensorProduct.ext' fun (x : H) (z : H) => by simp
  rw [h]; simp

/-- The map `a ⊗ b ↦ a b₁ ⊗ b₂` is onto: a bilinear map that vanishes on its range is zero. -/
theorem eq_zero_of_galois {M : Type*} [AddCommGroup M] [Module R M] (B : H →ₗ[R] H →ₗ[R] M)
    (hB : ∀ c b, lift (B ∘ₗ LinearMap.mulLeft R c) (comul b) = 0) (a c : H) : B a c = 0 := by
  let T : H →ₗ[R] H →ₗ[R] H →ₗ[R] M := LinearMap.mk₂ R (fun y p => B (a * antipode R y * p))
    (fun _ _ _ => by simp [mul_add, add_mul]) (fun _ _ _ => by simp) (fun _ _ _ => by simp [mul_add])
    (fun _ _ _ => by simp)
  rw [← lift_counit_left (B a) c]
  refine (coassoc_apply' T _ 0 (fun x z => ?_) (fun x z => ?_) c).trans rfl
  · have h : lift (T.compr₂ (LinearMap.applyₗ z)) = B.flip z ∘ₗ LinearMap.mulLeft R a ∘ₗ LinearMap.mul' R H ∘ₗ
        (antipode R).rTensor H := TensorProduct.ext' fun x y => by simp [T, mul_assoc]
    rw [h]
    simp [mul_antipode_rTensor_comul_apply, Algebra.algebraMap_eq_smul_one]
  · exact (hB (a * antipode R x) z).symm

variable {h : H →ₗ[R] R}

variable (h) in
/-- The functional `a ↦ h(a S(c))`, linear in `c`. -/
noncomputable def pairS : H →ₗ[R] H →ₗ[R] R := ((LinearMap.mul R H).compr₂ h).flip ∘ₗ antipode R

@[simp] theorem pairS_apply (c a : H) : pairS h c a = h (a * antipode R c) := rfl

theorem mul_invariant (hl : ∀ a, TensorProduct.rid R H (h.lTensor H (comul a)) = h a • 1) (c b : H) :
    lift (LinearMap.mk₂ R (fun x z => TensorProduct.rid R H ((pairS h z).lTensor H (comul (c * x))))
      (fun _ _ _ => by simp [mul_add]) (fun _ _ _ => by simp)
      (fun _ _ _ => by simp [LinearMap.lTensor_add]) (fun _ _ _ => by simp [LinearMap.lTensor_smul])) (comul b) =
        h c • b := by
  have key : ∀ t : H ⊗[R] H, lift (LinearMap.mk₂ R (fun x z => TensorProduct.rid R H ((pairS h z).lTensor H (t * comul x)))
      (fun _ _ _ => by simp [mul_add]) (fun _ _ _ => by simp)
      (fun _ _ _ => by simp [LinearMap.lTensor_add]) (fun _ _ _ => by simp [LinearMap.lTensor_smul])) (comul b) =
        TensorProduct.rid R H (h.lTensor H t) * b := fun t => by
    induction t with
    | add s t hs ht =>
      rw [map_add, map_add, add_mul, ← hs, ← ht, ← LinearMap.add_apply]
      congr 1
      exact TensorProduct.ext' fun x z => by simp [add_mul]
    | tmul p r =>
      let T : H →ₗ[R] H →ₗ[R] H →ₗ[R] H := LinearMap.mk₂ R
        (fun x y => ((pairS h).flip (r * y)).smulRight (p * x))
        (fun _ _ _ => by ext; simp [mul_add]) (fun _ _ _ => by ext; simp only [LinearMap.smulRight_apply, LinearMap.smul_apply, mul_smul_comm]; exact smul_comm _ _ _)
        (fun _ _ _ => by ext; simp only [pairS, LinearMap.smulRight_apply, LinearMap.flip_apply, LinearMap.comp_apply, LinearMap.compr₂_apply, LinearMap.mul_apply', mul_add, map_add, add_smul, LinearMap.add_apply]) (fun _ _ _ => by ext; simp [mul_smul])
      refine (coassoc_apply' T _ (lift ((LinearMap.lsmul R H).flip.comp (h r • LinearMap.mulLeft R p) |>.compl₂
        (counit (R := R)))) (fun x z => ?_) (fun x z => ?_) b).trans ?_
      · rw [lift.tmul, LinearMap.mk₂_apply]
        generalize (comul (R := R) x) = s
        induction s with
        | add a b ha hb => simp only [map_add, mul_add, ha, hb]
        | tmul x y => simp [T]
      · have h1 : lift (T x) = (h ∘ₗ LinearMap.mulLeft R r ∘ₗ LinearMap.mul' R H ∘ₗ
          (antipode R).lTensor H).smulRight (p * x) := TensorProduct.ext' fun y z => by simp [T, mul_assoc]
        rw [h1]
        simp [mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one, mul_smul, smul_comm (h r)]
      · rw [lift_counit_right]; simp
  have := key (comul c)
  rw [hl, smul_mul_assoc, one_mul] at this
  rw [← this]
  congr 1
  exact TensorProduct.ext' fun x z => by simp

/-- **The exchange rule** `a₁ h(a₂ S(c)) = h(a S(c₁)) c₂`. -/
theorem exchange (hl : ∀ a, TensorProduct.rid R H (h.lTensor H (comul a)) = h a • 1) (a c : H) :
    TensorProduct.rid R H ((pairS h c).lTensor H (comul a)) =
      TensorProduct.lid R H (((pairS h).flip a).rTensor H (comul c)) := by
  let B1 : H →ₗ[R] H →ₗ[R] H := LinearMap.mk₂ R (fun a c => TensorProduct.rid R H ((pairS h c).lTensor H (comul a)))
      (fun _ _ _ => by simp) (fun _ _ _ => by simp)
      (fun _ _ _ => by simp [LinearMap.lTensor_add]) (fun _ _ _ => by simp [LinearMap.lTensor_smul])
  let B2 : H →ₗ[R] H →ₗ[R] H := LinearMap.mk₂ R (fun a c => TensorProduct.lid R H (((pairS h).flip a).rTensor H (comul c)))
      (fun _ _ _ => by simp [LinearMap.rTensor_add]) (fun _ _ _ => by simp [LinearMap.rTensor_smul])
      (fun _ _ _ => by simp) (fun _ _ _ => by simp)
  suffices (B1 - B2) a c = 0 from sub_eq_zero.1 this
  refine eq_zero_of_galois _ (fun c b => ?_) a c
  have h0 : lift ((B1 - B2) ∘ₗ LinearMap.mulLeft R c) = lift (B1 ∘ₗ LinearMap.mulLeft R c) -
      lift (B2 ∘ₗ LinearMap.mulLeft R c) := TensorProduct.ext' fun _ _ => by simp
  rw [h0, LinearMap.sub_apply, sub_eq_zero]
  refine (mul_invariant hl c b).trans ?_
  let T : H →ₗ[R] H →ₗ[R] H →ₗ[R] H := LinearMap.mk₂ R
    (fun x p => (h (c * x * antipode R p)) • LinearMap.id)
    (fun _ _ _ => by simp [mul_add, add_mul, add_smul]) (fun _ _ _ => by simp [mul_smul])
    (fun _ _ _ => by simp [mul_add, add_smul]) (fun _ _ _ => by simp [mul_smul])
  refine Eq.trans ?_ (coassoc_apply' T (lift ((counit (R := R)).smulRight (h c • LinearMap.id))) _
    (fun x z => ?_) (fun x z => ?_) b)
  · rw [lift_counit_left]; rfl
  · have h1 : lift (T.compr₂ (LinearMap.applyₗ z)) = (h ∘ₗ LinearMap.mulLeft R c ∘ₗ LinearMap.mul' R H ∘ₗ
          (antipode R).lTensor H).smulRight z := TensorProduct.ext' fun y z => by simp [T, mul_assoc]
    rw [h1]
    simp [mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one, mul_smul]
  · change TensorProduct.lid R H _ = _
    generalize (comul (R := R) z) = s
    induction s with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x y => simp [T]

/-- **The exchange rule** `S(a₁) h(a₂ b) = h(a b₂) b₁`. -/
theorem antipode_exchange (hl : ∀ a, TensorProduct.rid R H (h.lTensor H (comul a)) = h a • 1) (a b : H) :
    TensorProduct.lid R H (TensorProduct.comm R H R ((TensorProduct.map (antipode R) (h ∘ₗ LinearMap.mulRight R b)) (comul a))) =
      TensorProduct.rid R H ((h ∘ₗ LinearMap.mulLeft R a).lTensor H (comul b)) := by
  have key : ∀ s : H ⊗[R] H, lift (LinearMap.mk₂ R (fun x z => antipode R x * TensorProduct.rid R H (h.lTensor H (comul z * s)))
      (fun _ _ _ => by simp [add_mul]) (fun _ _ _ => by simp) (fun _ _ _ => by simp [mul_add, add_mul])
      (fun _ _ _ => by simp)) (comul a) = TensorProduct.rid R H ((h ∘ₗ LinearMap.mulLeft R a).lTensor H s) := fun s => by
    induction s with
    | add s t hs ht =>
      rw [map_add, map_add, ← hs, ← ht, ← LinearMap.add_apply]
      congr 1
      exact TensorProduct.ext' fun x z => by simp [mul_add]
    | tmul p r =>
      let T : H →ₗ[R] H →ₗ[R] H →ₗ[R] H := LinearMap.mk₂ R
        (fun x y => (h ∘ₗ LinearMap.mulRight R r).smulRight (antipode R x * y * p))
        (fun _ _ _ => by ext; simp [add_mul]) (fun _ _ _ => by ext; simp; exact smul_comm _ _ _)
        (fun _ _ _ => by ext; simp [add_mul, mul_add]) (fun _ _ _ => by ext; simp; exact smul_comm _ _ _)
      refine (coassoc_apply' T (lift ((counit (R := R)).smulRight ((h ∘ₗ LinearMap.mulRight R r).smulRight p))) _
        (fun x z => ?_) (fun x z => ?_) a).symm.trans ?_
      · have h1 : lift (T.compr₂ (LinearMap.applyₗ z)) = h (z * r) • (LinearMap.mulRight R p ∘ₗ LinearMap.mul' R H ∘ₗ
          (antipode R).rTensor H) := TensorProduct.ext' fun y z => by simp [T]
        rw [h1]
        simp [mul_antipode_rTensor_comul_apply, Algebra.algebraMap_eq_smul_one]
        exact smul_comm _ _ _
      · rw [lift.tmul, LinearMap.mk₂_apply]
        generalize (comul (R := R) z) = s
        induction s with
        | add a b ha hb => simp only [map_add, mul_add, add_mul, ha, hb]
        | tmul x y => simp [T, mul_assoc]
      · rw [lift_counit_left]; simp
  rw [← key (comul b)]
  generalize (comul (R := R) a) = t
  induction t with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x z => simp [← Bialgebra.comul_mul, hl]

/-- **The exchange rule** `h(b₁ a) b₂ = h(b a₁) S(a₂)`. -/
theorem antipode_exchange' (hr : ∀ a, TensorProduct.lid R H (h.rTensor H (comul a)) = h a • 1) (a b : H) :
    TensorProduct.lid R H (TensorProduct.map (h ∘ₗ LinearMap.mulLeft R b) (antipode R) (comul a)) =
      TensorProduct.lid R H ((h ∘ₗ LinearMap.mulRight R a).rTensor H (comul b)) := by
  have key : ∀ s : H ⊗[R] H, lift (LinearMap.mk₂ R (fun x z => TensorProduct.lid R H (h.rTensor H (s * comul x)) * antipode R z)
      (fun _ _ _ => by simp [add_mul, mul_add]) (fun _ _ _ => by simp) (fun _ _ _ => by simp [mul_add])
      (fun _ _ _ => by simp)) (comul a) = TensorProduct.lid R H ((h ∘ₗ LinearMap.mulRight R a).rTensor H s) := fun s => by
    induction s with
    | add s t hs ht =>
      rw [map_add, map_add, ← hs, ← ht, ← LinearMap.add_apply]
      congr 1
      exact TensorProduct.ext' fun x z => by simp [add_mul]
    | tmul p r =>
      let T : H →ₗ[R] H →ₗ[R] H →ₗ[R] H := LinearMap.mk₂ R
        (fun x y => h (p * x) • (LinearMap.mulLeft R r ∘ₗ LinearMap.mulLeft R y ∘ₗ antipode R))
        (fun _ _ _ => by ext; simp [mul_add, add_smul]) (fun _ _ _ => by ext; simp [mul_smul])
        (fun _ _ _ => by ext; simp [add_mul, mul_add]) (fun _ _ _ => by ext; simp; exact smul_comm _ _ _)
      refine (coassoc_apply' T _ (lift ((LinearMap.lsmul R H).flip.comp ((h ∘ₗ LinearMap.mulLeft R p).smulRight r) |>.compl₂
        (counit (R := R)))) (fun x z => ?_) (fun x z => ?_) a).trans ?_
      · rw [lift.tmul, LinearMap.mk₂_apply]
        generalize (comul (R := R) x) = s
        induction s with
        | add a b ha hb => simp only [map_add, mul_add, add_mul, ha, hb]
        | tmul x y => simp [T, mul_assoc]
      · have h1 : lift (T x) = h (p * x) • (LinearMap.mulLeft R r ∘ₗ LinearMap.mul' R H ∘ₗ
          (antipode R).lTensor H) := TensorProduct.ext' fun y z => by simp [T]
        rw [h1]
        simp [mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one]
      · rw [lift_counit_right]; simp
  rw [← key (comul b)]
  generalize (comul (R := R) a) = t
  induction t with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x z => simp [← Bialgebra.comul_mul, hr]

end Hopf

/-! ### Complete reducibility -/

section Comodule

variable {R H V : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] [AddCommGroup V] [Module R V]
  {h : H →ₗ[R] R}

/-- A submodule that every functional on the coalgebra maps into itself. -/
def Stable {C : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C] (A : Coaction R C V) (W : Submodule R V) : Prop :=
  ∀ u : Functional R C, ∀ w ∈ W, A.act u w ∈ W

/-- Coassociativity of a coaction, for maps given on pure tensors. -/
theorem coassoc_ρ {C : Type*} [AddCommGroup C] [Module R C] [Coalgebra R C] (A : Coaction R C V)
    {M : Type*} [AddCommGroup M] [Module R M] (T : V →ₗ[R] C →ₗ[R] C →ₗ[R] M)
    (F G : V ⊗[R] C →ₗ[R] M) (hF : ∀ x z, F (x ⊗ₜ z) = lift (T.compr₂ (LinearMap.applyₗ z)) (A.ρ x))
    (hG : ∀ x z, G (x ⊗ₜ z) = lift (T x) (comul z)) (v : V) : F (A.ρ v) = G (A.ρ v) := by
  have h1 : F = lift (lift T) ∘ₗ TensorProduct.map A.ρ LinearMap.id := by
    refine TensorProduct.ext' fun x z => ?_
    rw [hF, LinearMap.comp_apply, TensorProduct.map_tmul, lift.tmul]
    generalize A.ρ x = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, LinearMap.add_apply]
    | tmul a b => rfl
  have h2 : G = (lift (lift T) ∘ₗ (TensorProduct.assoc R V C C).symm.toLinearMap) ∘ₗ
      TensorProduct.map LinearMap.id comul := by
    refine TensorProduct.ext' fun x z => ?_
    rw [hG, LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.id_apply]
    generalize (comul (R := R) z) = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, tmul_add]
    | tmul a b => rfl
  rw [h1, h2, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, ← A.coassoc]
  simp

/-- The action of functionals, linear in both arguments. -/
noncomputable def actₗ (A : Coaction R H V) : (H →ₗ[R] R) →ₗ[R] V →ₗ[R] V :=
  LinearMap.mk₂ R (fun u v => TensorProduct.rid R V (u.lTensor V (A.ρ v)))
    (fun _ _ _ => by simp [LinearMap.lTensor_add]) (fun _ _ _ => by simp [LinearMap.lTensor_smul])
    (fun _ _ _ => by simp) (fun _ _ _ => by simp)

theorem actₗ_apply (A : Coaction R H V) (u : H →ₗ[R] R) (v : V) :
    actₗ A u v = A.act (Convolution.of u) v := rfl

variable (h) in
/-- The average of a linear map: `v ↦ P(v₀)₀ h(P(v₀)₁ S(v₁))`. -/
noncomputable def average (A : Coaction R H V) (P : V →ₗ[R] V) : V →ₗ[R] V :=
  lift (((actₗ A).flip ∘ₗ P).compl₂ (pairS h)) ∘ₗ A.ρ

theorem average_mem {A : Coaction R H V} {W : Submodule R V} (hW : Stable A W) {P : V →ₗ[R] V}
    (hP : ∀ v, P v ∈ W) (v : V) : average h A P v ∈ W := by
  rw [average, LinearMap.comp_apply]
  generalize A.ρ v = t
  induction t with
  | add a b ha hb => rw [map_add]; exact add_mem ha hb
  | tmul x c => exact hW _ _ (hP x)

/-- The average commutes with every functional. -/
theorem act_average (hl : ∀ a, TensorProduct.rid R H (h.lTensor H (comul a)) = h a • 1)
    (A : Coaction R H V) (P : V →ₗ[R] V) (u : Functional R H) (v : V) :
    A.act u (average h A P v) = average h A P (A.act u v) := by
  let L := lift (((actₗ A).flip ∘ₗ P).compl₂ (pairS h))
  let T : V →ₗ[R] H →ₗ[R] H →ₗ[R] V := LinearMap.mk₂ R
    (fun x c => u.lin.smulRight (actₗ A (pairS h c) (P x)))
    (fun _ _ _ => by ext; simp) (fun _ _ _ => by ext; simp; exact smul_comm _ _ _)
    (fun _ _ _ => by ext; simp) (fun _ _ _ => by ext; simp; exact smul_comm _ _ _)
  have h1 := coassoc_ρ A T ((average h A P) ∘ₗ (TensorProduct.rid R V).toLinearMap ∘ₗ u.lin.lTensor V)
    (A.act u ∘ₗ L) (fun x z => ?_) (fun x z => ?_) v
  · exact h1.symm
  · simp only [LinearMap.comp_apply, LinearMap.lTensor_tmul, LinearEquiv.coe_coe, TensorProduct.rid_tmul, map_smul, average]
    generalize A.ρ x = t
    induction t with
    | add a b ha hb => simp only [map_add, smul_add, ha, hb]
    | tmul x c => simp [T]
  · have h2 : A.act u (L (x ⊗ₜ z)) = A.act (u * Convolution.of (pairS h z)) (P x) := (A.act_mul _ _ _).symm
    rw [LinearMap.comp_apply, h2]
    have h3 : (u * Convolution.of (pairS h z) : Functional R H) =
        Convolution.of (lift (LinearMap.mk₂ R (fun c d => u d • pairS h c) (fun _ _ _ => by simp)
          (fun _ _ _ => by simp; exact smul_comm _ _ _) (fun _ _ _ => by simp [add_smul]) (fun _ _ _ => by simp [mul_smul])) (comul z)) := by
      ext a
      rw [DualQuasiBialgebra.mul_eq_actR]
      refine (congrArg u (exchange hl a z)).trans ?_
      generalize (comul (R := R) z) = t
      induction t with
      | add a b ha hb => simp only [map_add, ha, hb, Convolution.of_apply, LinearMap.add_apply]
      | tmul c d => simp; exact mul_comm _ _
    rw [h3, ← actₗ_apply]
    generalize (comul (R := R) z) = t
    induction t with
    | add a b ha hb => simp only [map_add, LinearMap.add_apply, ha, hb]
    | tmul c d => simp [T]

/-- On an element of a stable submodule on which `P` is the identity, so is the average. -/
theorem average_eq (h1 : h 1 = 1) (A : Coaction R H V) {P : V →ₗ[R] V} {v : V}
    (hv : P.rTensor H (A.ρ v) = A.ρ v) :
    average h A P v = v := by
  have h2 : average h A P v = average h A LinearMap.id v := by
    rw [average, average, LinearMap.comp_apply, LinearMap.comp_apply]
    conv_rhs => rw [← hv]
    generalize A.ρ v = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x c => simp
  let T : V →ₗ[R] H →ₗ[R] H →ₗ[R] V := LinearMap.mk₂ R
    (fun x c => ((pairS h).flip c).smulRight x)
    (fun _ _ _ => by ext; simp) (fun _ _ _ => by ext; simp; exact smul_comm _ _ _)
    (fun _ _ _ => by ext; simp [add_smul]) (fun _ _ _ => by ext; simp [mul_smul])
  have h3 := coassoc_ρ A T (lift (((actₗ A).flip ∘ₗ LinearMap.id).compl₂ (pairS h)))
    ((TensorProduct.rid R V).toLinearMap ∘ₗ counit.lTensor V) (fun x z => ?_) (fun x z => ?_) v
  · rw [h2]
    exact h3.trans (A.rid_counit v)
  · change actₗ A (pairS h z) x = _
    change TensorProduct.rid R V ((pairS h z).lTensor V (A.ρ x)) = _
    generalize A.ρ x = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x c => simp [T]
  · have h4 : lift (T x) = (h ∘ₗ LinearMap.mul' R H ∘ₗ (antipode R).lTensor H).smulRight x :=
      TensorProduct.ext' fun y z => by simp [T]
    rw [h4]
    simp [mul_antipode_lTensor_comul_apply, Algebra.algebraMap_eq_smul_one, h1]

end Comodule

section Free

variable {K H : Type*} {V : Type v} [CommRing K] [Ring H] [HopfAlgebra K H] [AddCommGroup V] [Module K V]
  {h : H →ₗ[K] K}

/-- An element of `M ⊗ H` is the sum over a basis of `H` of its coordinates. -/
theorem exists_eq_sum_right {κ M : Type*} [AddCommGroup M] [Module K M] (b : Module.Basis κ K H) (t : M ⊗[K] H) :
    ∃ s : Finset κ, t = ∑ i ∈ s, TensorProduct.rid K M ((b.coord i).lTensor M t) ⊗ₜ b i := by
  obtain ⟨c, hc⟩ := TensorProduct.eq_repr_basis_right b t
  have h1 : ∀ i, TensorProduct.rid K M ((b.coord i).lTensor M t) = c i := fun i => by
    rw [← hc, Finsupp.sum, map_sum, map_sum, Finset.sum_eq_single i (fun j _ hj => ?_) (fun hi => ?_)]
    · simp
    · simp [Finsupp.single_eq_of_ne hj.symm]
    · simp [Finsupp.notMem_support_iff.1 hi]
  exact ⟨c.support, by simp only [h1]; exact hc.symm⟩

/-- The same for `H ⊗ M`. -/
theorem exists_eq_sum_left {κ M : Type*} [AddCommGroup M] [Module K M] (b : Module.Basis κ K H) (t : H ⊗[K] M) :
    ∃ s : Finset κ, t = ∑ i ∈ s, b i ⊗ₜ TensorProduct.lid K M ((b.coord i).rTensor M t) := by
  obtain ⟨s, hs⟩ := exists_eq_sum_right b (TensorProduct.comm K H M t)
  refine ⟨s, (TensorProduct.comm K H M).injective ?_⟩
  have h1 : ∀ i, TensorProduct.rid K M ((b.coord i).lTensor M (TensorProduct.comm K H M t)) =
      TensorProduct.lid K M ((b.coord i).rTensor M t) := fun i => by
    generalize t = t'
    induction t' with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x y => simp
  simp only [h1] at hs
  rw [map_sum]
  simpa using hs

/-- Stable submodules are the subcomodules: the coaction maps `W` into `W ⊗ H`. -/
theorem stable_iff [hfree : Module.Free K H] {A : Coaction K H V} {W : Submodule K V} :
    Stable A W ↔ ∀ w ∈ W, A.ρ w ∈ LinearMap.range (W.subtype.rTensor H) := by
  constructor
  · intro hW w hw
    obtain ⟨s, hs⟩ := exists_eq_sum_right (Module.Free.chooseBasis K H) (A.ρ w)
    rw [hs]
    exact sum_mem fun i _ => ⟨(⟨_, hW (Convolution.of ((Module.Free.chooseBasis K H).coord i)) w hw⟩ : W) ⊗ₜ _, rfl⟩
  · intro hW u w hw
    obtain ⟨t, ht⟩ := hW w hw
    rw [Coaction.act_apply, ← ht]
    clear ht
    induction t with
    | add a b ha hb => simp only [map_add]; exact add_mem ha hb
    | tmul x c => simpa using W.smul_mem (u c) x.2

/-- A linear map that is the identity on a stable submodule `W` is the identity on the coaction of
every element of `W`. -/
theorem map_ρ_eq [hfree : Module.Free K H] {A : Coaction K H V} {W : Submodule K V} (hW : Stable A W) {P : V →ₗ[K] V}
    (hP : ∀ w ∈ W, P w = w) {w : V} (hw : w ∈ W) : P.rTensor H (A.ρ w) = A.ρ w := by
  obtain ⟨t, ht⟩ := stable_iff.1 hW w hw
  rw [← ht]
  clear ht
  induction t with
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x c => simp [hP x.1 x.2]

/-- **Complete reducibility.** With a normalised invariant functional, a stable submodule of a comodule
has a stable complement if it has a complement. -/
theorem exists_stable_isCompl [hfree : Module.Free K H] (h1 : h 1 = 1)
    (hl : ∀ a, TensorProduct.rid K H (h.lTensor H (comul a)) = h a • 1)
    (A : Coaction K H V) {W : Submodule K V} (hW : Stable A W) (hc : ∃ W₀, IsCompl W W₀) :
    ∃ W', Stable A W' ∧ IsCompl W W' := by
  obtain ⟨W₀, hc⟩ := hc
  let f := W.projectionOnto W₀ hc
  let P : V →ₗ[K] V := W.subtype ∘ₗ f
  have hP : ∀ w ∈ W, P w = w := fun w hw => congrArg Subtype.val (Submodule.projectionOnto_apply_left hc ⟨w, hw⟩)
  have hm : ∀ v, average h A P v ∈ W := average_mem hW fun v => (f v).2
  refine ⟨LinearMap.ker (average h A P), fun u w hw => ?_, ?_⟩
  · rw [LinearMap.mem_ker, ← act_average hl, LinearMap.mem_ker.1 hw, map_zero]
  · have h2 := LinearMap.isCompl_of_proj (p := W) (f := (average h A P).codRestrict W hm) fun w =>
      Subtype.ext (average_eq h1 A (map_ρ_eq hW hP w.2))
    rwa [LinearMap.ker_codRestrict] at h2

/-- A comodule as a module over the algebra of functionals. -/
def Rational (_ : Coaction K H V) : Type _ := V

variable (A : Coaction K H V)

instance : AddCommGroup (Rational A) := inferInstanceAs (AddCommGroup V)
noncomputable instance : Module K (Rational A) := inferInstanceAs (Module K V)

noncomputable instance : Module (Functional K H) (Rational A) where
  smul u v := A.act u v
  one_smul := A.act_one
  mul_smul := A.act_mul
  smul_zero u := (A.act u).map_zero
  smul_add u := (A.act u).map_add
  add_smul u w v := LinearMap.congr_fun ((actₗ A).map_add u.lin w.lin) v
  zero_smul v := LinearMap.congr_fun (actₗ A).map_zero v

theorem smul_def (u : Functional K H) (v : Rational A) : u • v = (A.act u v : V) := rfl

instance : IsScalarTower K (Functional K H) (Rational A) where
  smul_assoc r u v := LinearMap.congr_fun ((actₗ A).map_smul r u.lin) v

/-- A comodule that is semisimple over the base ring is semisimple over the algebra of functionals. -/
theorem isSemisimpleModule [hfree : Module.Free K H] [IsSemisimpleModule K V] (h1 : h 1 = 1)
    (hl : ∀ a, TensorProduct.rid K H (h.lTensor H (comul a)) = h a • 1) :
    IsSemisimpleModule (Functional K H) (Rational A) := by
  refine (isSemisimpleModule_iff _ _).2 ⟨fun W => ?_⟩
  obtain ⟨W', hW', hc⟩ := exists_stable_isCompl h1 hl A (W := W.restrictScalars K) (fun u w hw => W.smul_mem u hw)
    (exists_isCompl _)
  refine ⟨{ W' with smul_mem' := hW' }, ?_, ?_⟩
  · refine Submodule.disjoint_def.2 fun x hx hx' => ?_
    exact Submodule.disjoint_def.1 hc.disjoint x hx hx'
  · refine Submodule.codisjoint_iff_exists_add_eq.2 fun z => ?_
    exact Submodule.codisjoint_iff_exists_add_eq.1 hc.codisjoint z

/-- A simple stable submodule. -/
structure IsSimpleStable {C : Type*} [AddCommGroup C] [Module K C] [Coalgebra K C] (A : Coaction K C V) (W : Submodule K V) : Prop where
  stable : Stable A W
  ne_bot : W ≠ ⊥
  eq_bot_or_eq : ∀ W' ≤ W, Stable A W' → W' = ⊥ ∨ W' = W

/-- **Every comodule that is semisimple over the base ring is an internal direct sum of simple
comodules.** Over a field that is every comodule. -/
theorem exists_iSupIndep_simple [hfree : Module.Free K H] [IsSemisimpleModule K V] (h1 : h 1 = 1)
    (hl : ∀ a, TensorProduct.rid K H (h.lTensor H (comul a)) = h a • 1) :
    ∃ (ι : Type v) (W : ι → Submodule K V), (∀ i, IsSimpleStable A (W i)) ∧ iSupIndep W ∧ ⨆ i, W i = ⊤ := by
  have := isSemisimpleModule A h1 hl
  obtain ⟨s, hs, hs', hsi⟩ := IsSemisimpleModule.exists_sSupIndep_sSup_simples_eq_top (Functional K H) (Rational A)
  let φ := Submodule.restrictScalarsLatticeHom K (Functional K H) (Rational A)
  let F : s → Submodule K (Rational A) := fun W => φ W.1
  have hF : iSupIndep F ∧ iSup F = ⊤ := by
    refine ⟨fun W => ?_, ?_⟩
    · have h3 := congrArg φ (disjoint_iff.1 ((sSupIndep_iff _).1 hs W))
      rw [map_inf, map_bot] at h3
      simp only [map_iSup] at h3
      exact disjoint_iff.2 h3
    · have h2 := congrArg φ hs'
      rw [sSup_eq_iSup', map_iSup, map_top] at h2
      exact h2
  refine ⟨s, F, fun W => ⟨fun u w hw => W.1.smul_mem u hw, ?_, ?_⟩, ?_⟩
  · intro h0
    exact (isSimpleModule_iff_isAtom.1 (hsi W.1 W.2)).1 (SetLike.ext fun x => SetLike.ext_iff.1 h0 x)
  · intro W' hW' hst
    let W'' : Submodule (Functional K H) (Rational A) := { W' with smul_mem' := hst }
    have h2 : W'' ≤ W.1 := hW'
    rcases (isSimpleModule_iff_isAtom.1 (hsi W.1 W.2)).le_iff.1 h2 with h3 | h3
    · exact Or.inl (SetLike.ext fun x => SetLike.ext_iff.1 h3 x)
    · exact Or.inr (SetLike.ext fun x => SetLike.ext_iff.1 h3 x)
  · exact hF

end Free

/-! ### Bijective antipodes -/

section Antipode

variable {R H H' : Type*} [CommRing R] [Ring H] [HopfAlgebra R H] [Ring H'] [HopfAlgebra R H']

theorem bijective_antipode_tensor (h : Function.Bijective (antipode R : H →ₗ[R] H))
    (h' : Function.Bijective (antipode R : H' →ₗ[R] H')) :
    Function.Bijective (antipode R : H ⊗[R] H' →ₗ[R] H ⊗[R] H') := by
  have h1 : (antipode R : H ⊗[R] H' →ₗ[R] H ⊗[R] H') =
      (TensorProduct.congr (LinearEquiv.ofBijective _ h) (LinearEquiv.ofBijective _ h')).toLinearMap :=
    TensorProduct.ext' fun _ _ => rfl
  rw [h1]; exact LinearEquiv.bijective _

theorem bijective_antipode_monoidAlgebra (G : Type*) [Group G] :
    Function.Bijective (antipode R : MonoidAlgebra R G →ₗ[R] MonoidAlgebra R G) := by
  refine Function.Involutive.bijective fun a => ?_
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | single g r => simp

/-- A linear map with a spanning set of eigenvectors for unit eigenvalues is bijective. -/
theorem bijective_of_span_eigenvectors {M : Type*} [AddCommGroup M] [Module R M] (T : M →ₗ[R] M) {S : Set M}
    (hS : Submodule.span R S = ⊤) (hT : ∀ x ∈ S, ∃ r : Rˣ, T x = (r : R) • x) : Function.Bijective T := by
  have key : ∀ s ⊆ S, (Submodule.span R s).map T = Submodule.span R s := fun s hs => by
    refine le_antisymm ?_ ?_
    · rw [Submodule.map_span_le]
      intro x hx
      obtain ⟨r, hr⟩ := hT x (hs hx)
      rw [hr]; exact Submodule.smul_mem _ _ (Submodule.subset_span hx)
    · rw [Submodule.span_le]
      intro x hx
      obtain ⟨r, hr⟩ := hT x (hs hx)
      refine ⟨((r⁻¹ : Rˣ) : R) • x, Submodule.smul_mem _ _ (Submodule.subset_span hx), ?_⟩
      rw [map_smul, hr, smul_smul, r.inv_mul, one_smul]
  refine ⟨(injective_iff_map_eq_zero T).2 fun a ha => ?_, ?_⟩
  · obtain ⟨s, hs, has⟩ := Submodule.mem_span_finite_of_mem_span (hS ▸ Submodule.mem_top : a ∈ Submodule.span R S)
    let P := Submodule.span R (s : Set M)
    have hm : ∀ x ∈ P, T x ∈ P := fun x hx => (key s hs).le ⟨x, hx, rfl⟩
    have : Module.Finite R P := Module.Finite.span_of_finite R s.finite_toSet
    have h1 : Function.Surjective (T.restrict hm) := fun y => by
      obtain ⟨x, hx, hxy⟩ := (key s hs).ge y.2
      exact ⟨⟨x, hx⟩, Subtype.ext hxy⟩
    have h2 := OrzechProperty.injective_of_surjective_endomorphism _ h1
    exact congrArg Subtype.val (@h2 ⟨a, has⟩ 0 (Subtype.ext (by simpa using ha)))
  · rw [← LinearMap.range_eq_top, ← Submodule.map_top, ← hS]
    exact key S le_rfl

end Antipode

/-! ### The pairing has no radical -/

section Radical

variable {K H : Type*} [CommRing K] [Ring H] [HopfAlgebra K H] {h : H →ₗ[K] K}

/-- **No radical on the left.** If `h(a b) = 0` for all `b`, then `a = 0`. -/
theorem eq_zero_of_mul_right [hfree : Module.Free K H] (hh : IsIntegral h) (hS : Function.Bijective (antipode K : H →ₗ[K] H)) {a : H}
    (ha : ∀ b, h (a * b) = 0) : a = 0 := by
  let e := LinearEquiv.ofBijective (antipode K : H →ₗ[K] H) hS
  have he : ∀ x, antipode K (e.symm x) = x := e.apply_symm_apply
  let b := Module.Free.chooseBasis K H
  -- the second legs of `Δ a` are again in the radical
  have h1 : ∀ a, (∀ c, h (a * c) = 0) → ∀ i c,
      h (TensorProduct.lid K H ((b.coord i).rTensor H (comul (R := K) a)) * c) = 0 := fun a ha i c => by
    have h2 := antipode_exchange hh.left a c
    have h3 : h ∘ₗ LinearMap.mulLeft K a = 0 := LinearMap.ext ha
    rw [h3, LinearMap.lTensor_zero, LinearMap.zero_apply, map_zero] at h2
    have h4 := congrArg (fun z => b.coord i (e.symm z)) h2
    simp only [map_zero] at h4
    rw [← h4]
    generalize (comul (R := K) a) = t
    induction t with
    | add a b ha hb => simp only [map_add, add_mul, ha, hb]
    | tmul x y =>
      have h5 : e.symm (antipode K x) = x := e.symm_apply_apply x
      simp [h5, mul_comm]
  have h6 : ∀ a, (∀ c, h (a * c) = 0) → counit (R := K) a = 0 := fun a ha => by
    have h7 : LinearMap.mul' K H (TensorProduct.comm K H H ((e.symm : H →ₗ[K] H).rTensor H (comul a))) =
        counit (R := K) a • 1 := by
      apply hS.1
      rw [map_smul, antipode_one, ← Algebra.algebraMap_eq_smul_one, ← mul_antipode_lTensor_comul_apply]
      generalize (comul (R := K) a) = t
      induction t with
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul x y => simp [HopfAntipodeAntimul.antipode_mul, he]
    have h8 := congrArg h h7
    obtain ⟨s, hs⟩ := exists_eq_sum_left b (comul (R := K) a)
    rw [hs, map_smul, hh.one, smul_eq_mul, mul_one, map_sum, map_sum, map_sum, map_sum] at h8
    rw [← h8]
    exact Finset.sum_eq_zero fun i _ => h1 a ha i _
  have h9 : a = TensorProduct.rid K H (counit.lTensor H (comul (R := K) a)) := by simp
  obtain ⟨s, hs⟩ := exists_eq_sum_left b (comul (R := K) a)
  rw [h9, hs, map_sum, map_sum]
  exact Finset.sum_eq_zero fun i _ => by
    rw [LinearMap.lTensor_tmul, TensorProduct.rid_tmul, h6 _ (h1 a ha i), zero_smul]

/-- **No radical on the right.** If `h(b a) = 0` for all `b`, then `a = 0`. -/
theorem eq_zero_of_mul_left [hfree : Module.Free K H] (hh : IsIntegral h) (hS : Function.Bijective (antipode K : H →ₗ[K] H)) {a : H}
    (ha : ∀ b, h (b * a) = 0) : a = 0 := by
  let e := LinearEquiv.ofBijective (antipode K : H →ₗ[K] H) hS
  have he : ∀ x, antipode K (e.symm x) = x := e.apply_symm_apply
  let b := Module.Free.chooseBasis K H
  have h1 : ∀ a, (∀ c, h (c * a) = 0) → ∀ i c,
      h (c * TensorProduct.rid K H ((b.coord i).lTensor H (comul (R := K) a))) = 0 := fun a ha i c => by
    have h2 := antipode_exchange' hh.right a c
    have h3 : h ∘ₗ LinearMap.mulRight K a = 0 := LinearMap.ext ha
    rw [h3, LinearMap.rTensor_zero, LinearMap.zero_apply, map_zero] at h2
    have h4 := congrArg (fun z => b.coord i (e.symm z)) h2
    simp only [map_zero] at h4
    rw [← h4]
    generalize (comul (R := K) a) = t
    induction t with
    | add a b ha hb => simp only [map_add, mul_add, ha, hb]
    | tmul x y =>
      have h5 : e.symm (antipode K y) = y := e.symm_apply_apply y
      simp [h5, mul_comm]
  have h6 : ∀ a, (∀ c, h (c * a) = 0) → counit (R := K) a = 0 := fun a ha => by
    have h7 : LinearMap.mul' K H (TensorProduct.comm K H H ((e.symm : H →ₗ[K] H).lTensor H (comul a))) =
        counit (R := K) a • 1 := by
      apply hS.1
      rw [map_smul, antipode_one, ← Algebra.algebraMap_eq_smul_one, ← mul_antipode_rTensor_comul_apply]
      generalize (comul (R := K) a) = t
      induction t with
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul x y => simp [HopfAntipodeAntimul.antipode_mul, he]
    have h8 := congrArg h h7
    obtain ⟨s, hs⟩ := exists_eq_sum_right b (comul (R := K) a)
    rw [hs, map_smul, hh.one, smul_eq_mul, mul_one, map_sum, map_sum, map_sum, map_sum] at h8
    rw [← h8]
    exact Finset.sum_eq_zero fun i _ => h1 a ha i _
  have h9 : a = TensorProduct.lid K H (counit.rTensor H (comul (R := K) a)) := by simp
  obtain ⟨s, hs⟩ := exists_eq_sum_right b (comul (R := K) a)
  rw [h9, hs, map_sum, map_sum]
  exact Finset.sum_eq_zero fun i _ => by
    rw [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, h6 _ (h1 a ha i), zero_smul]

end Radical

/-! ### Two Hopf algebras and a group of charges -/

section Product

variable {K H H' : Type*} {V : Type v} [CommRing K] [Ring H] [HopfAlgebra K H] [Ring H'] [HopfAlgebra K H'] [AddCommGroup V] [Module K V]

/-- The product `(H ⊗ H') ⊗ K[G]` has one integral, and its pairing has no radical. -/
theorem existsUnique_isIntegral_product [hfree : Module.Free K H] [hfree' : Module.Free K H'] {h : H →ₗ[K] K} {h' : H' →ₗ[K] K} (hh : IsIntegral h) (hh' : IsIntegral h')
    (hS : Function.Bijective (antipode K : H →ₗ[K] H)) (hS' : Function.Bijective (antipode K : H' →ₗ[K] H'))
    (G : Type*) [Group G] : ∃! φ : (H ⊗[K] H') ⊗[K] MonoidAlgebra K G →ₗ[K] K, IsIntegral φ ∧
      ∀ a, ((∀ b, φ (a * b) = 0) ∨ ∀ b, φ (b * a) = 0) → a = 0 := by
  have h1 := (hh.prod hh').prod (isIntegral_monoidAlgebra (R := K) G)
  have h2 := bijective_antipode_tensor (bijective_antipode_tensor hS hS') (bijective_antipode_monoidAlgebra (R := K) G)
  exact ⟨_, ⟨h1, fun a ha => ha.elim (eq_zero_of_mul_right h1 h2) (eq_zero_of_mul_left h1 h2)⟩,
    fun _ hχ => hχ.1.unique h1⟩

/-- Every comodule of `(H ⊗ H') ⊗ K[G]` that is semisimple over the base ring is an internal direct sum
of simple comodules. -/
theorem exists_iSupIndep_simple_product [hfree : Module.Free K H] [hfree' : Module.Free K H'] [IsSemisimpleModule K V]
    {h : H →ₗ[K] K} {h' : H' →ₗ[K] K} (hh : IsIntegral h) (hh' : IsIntegral h')
    (G : Type*) [Group G] (A : Coaction K ((H ⊗[K] H') ⊗[K] MonoidAlgebra K G) V) :
    ∃ (ι : Type v) (W : ι → Submodule K V), (∀ i, IsSimpleStable A (W i)) ∧ iSupIndep W ∧ ⨆ i, W i = ⊤ := by
  have h1 := (hh.prod hh').prod (isIntegral_monoidAlgebra (R := K) G)
  exact exists_iSupIndep_simple A h1.one h1.left

end Product

end MathlibExt.HopfIntegral
