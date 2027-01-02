import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.GradedAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.Lift

/-!
# A grading of a commutative algebra extends to its differential forms

Let `R` be a commutative ring and `A` a commutative `R`-algebra, graded by a commutative monoid `Γ`. The algebra of differential forms is
the exterior algebra `Λ` over `A` of the module of Kähler differentials.

* `exists_unique_grading`: there is exactly one grading of the algebra `Λ` by `Γ` in which `a` and `da` have the degree of `a`, for
  every homogeneous `a ∈ A`. Each `k`-forms module is a graded submodule.

*Proof.* A grading of an algebra `S` is the same as a ring map `ρ : S → S[Γ]` that sends an element `x` of degree `m` to `x T^m`
(`coact`). The map `a ↦ ∑ d(a_m) T^m` is a derivation of `A` with values in `Λ[Γ]`, where `a` acts as multiplication by
`∑ a_m T^m`. So it factors through the Kähler differentials. The coefficients of its values are one-forms, so they anticommute and the
values have square `0`. The universal property of the exterior algebra gives a ring map `Φ : Λ → Λ[Γ]`. The elements `x` with `Φ x = x T^m`
are the forms of degree `m`. That they decompose `Λ` is an identity between ring maps, and it holds on `a` and `da`. Two gradings give two
such maps `Φ`, and they agree on `a` and `da`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.GradedDifferentialForms

open DirectSum AddMonoidAlgebra

/-- Coefficient access `y m := y.coeff m`. Mathlib made `AddMonoidAlgebra` a structure and dropped
this coercion; restoring it locally keeps the statements below in their original form. -/
noncomputable instance instCoeFunCoeff (S Γ : Type*) [Semiring S] : CoeFun (AddMonoidAlgebra S Γ) (fun _ => Γ → S) :=
  ⟨fun y => ⇑y.coeff⟩

section Coact

variable {R S Γ : Type*} [CommRing R] [Ring S] [Algebra R S] [DecidableEq Γ] [AddCommMonoid Γ]
  (𝒢 : Γ → Submodule R S) [GradedAlgebra 𝒢]

/-- The ring map `x ↦ ∑ x_m T^m` of a graded algebra. -/
noncomputable def coact : S →+* AddMonoidAlgebra S Γ :=
  (DirectSum.toSemiring (fun i => (AddMonoidAlgebra.singleAddHom i).comp (𝒢 i).subtype.toAddMonoidHom) rfl fun a b => by
    exact (AddMonoidAlgebra.single_mul_single ..).symm).comp (decomposeRingEquiv 𝒢).toRingHom

theorem coact_of_mem {x : S} {m : Γ} (h : x ∈ 𝒢 m) : coact 𝒢 x = single m x := by
  have e : decomposeRingEquiv 𝒢 x = of (fun i => 𝒢 i) m ⟨x, h⟩ := decompose_of_mem 𝒢 h
  rw [coact, RingHom.comp_apply]
  refine (congrArg _ e).trans ?_
  exact toSemiring_of ..

theorem coact_apply (x : S) (m : Γ) : coact 𝒢 x m = decompose 𝒢 x m := by
  induction x using DirectSum.Decomposition.inductionOn 𝒢 with
  | zero => simp
  | @homogeneous i x =>
    rw [coact_of_mem 𝒢 x.2, decompose_coe, coeff_single_apply]
    split_ifs with h
    · subst h; rw [of_eq_same]
    · rw [of_eq_of_ne _ _ _ (Ne.symm h)]; rfl
  | add x y hx hy => rw [map_add, decompose_add, DirectSum.add_apply, Submodule.coe_add, ← hx, ← hy]; rfl

theorem mem_iff (x : S) (m : Γ) : x ∈ 𝒢 m ↔ coact 𝒢 x = single m x := by
  refine ⟨coact_of_mem 𝒢, fun h => ?_⟩
  have := coact_apply 𝒢 x m
  rw [h, coeff_single_apply, if_pos rfl] at this
  rw [this]; exact Submodule.coe_mem _

end Coact

/-! ### A grading from a coaction -/

section Coaction

variable {R S Γ : Type*} [CommRing R] [Ring S] [Algebra R S] [AddCommMonoid Γ]

/-- `∑ x_m T^m ↦ ∑ x_m`. -/
noncomputable def aug : AddMonoidAlgebra S Γ →+* S := liftNCRingHom (RingHom.id _) (1 : Multiplicative Γ →* _) fun _ _ => by simp

theorem aug_single (m : Γ) (x : S) : aug (single m x : AddMonoidAlgebra S Γ) = x := (liftNC_single ..).trans (by simp)

/-- `x T^m ↦ x T^m T^m`. -/
noncomputable def dia : AddMonoidAlgebra S Γ →+* AddMonoidAlgebra (AddMonoidAlgebra S Γ) Γ :=
  liftNCRingHom (singleZeroRingHom.comp singleZeroRingHom)
    { toFun := fun m => single m.toAdd (single m.toAdd 1)
      map_one' := rfl
      map_mul' := fun m n => by
        refine Eq.trans ?_ (single_mul_single ..).symm
        rw [show (single m.toAdd (1 : S) : AddMonoidAlgebra S Γ) * single n.toAdd 1 = _ from single_mul_single .., one_mul]; rfl }
    fun b m => by
      refine (single_mul_single ..).trans (Eq.trans ?_ (single_mul_single ..).symm)
      rw [add_comm]; congr 1
      exact (single_mul_single ..).trans (Eq.trans (by rw [add_comm, one_mul, mul_one]) (single_mul_single ..).symm)

theorem dia_single (m : Γ) (b : S) : dia (single m b : AddMonoidAlgebra S Γ) = single m (single m b) := by
  refine (liftNC_single ..).trans ((single_mul_single ..).trans ?_)
  rw [zero_add]; congr 1
  exact (single_mul_single ..).trans (by rw [zero_add, mul_one]; rfl)

theorem dia_apply (y : AddMonoidAlgebra S Γ) (m : Γ) :
    (dia y : AddMonoidAlgebra (AddMonoidAlgebra S Γ) Γ) m = single m (y m) := by
  induction y using AddMonoidAlgebra.induction_linear with
  | zero => rw [map_zero]; exact (single_zero m).symm
  | add y z hy hz =>
    rw [map_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hy, hz, AddMonoidAlgebra.coeff_add, Finsupp.add_apply]
    exact (single_add ..).symm
  | single n b =>
    rw [dia_single n b]
    by_cases h : m = n
    · subst h
      simp
    · simp [AddMonoidAlgebra.coeff_single_apply, Ne.symm h]

variable (Φ : S →+* AddMonoidAlgebra S Γ)

/-- `Φ` fixes the scalars, `∑ x_m = x`, and the coefficient `x_m` has degree `m`. -/
structure IsCoaction (R : Type*) [CommRing R] [Algebra R S] : Prop where
  scalar (r : R) : Φ (algebraMap R S r) = single 0 (algebraMap R S r)
  counit (x : S) : aug (Φ x) = x
  coassoc (x : S) : mapRingHom Γ Φ (Φ x) = dia (Φ x)

variable {Φ}

/-- The elements of degree `m`. -/
noncomputable def IsCoaction.deg (h : IsCoaction Φ R) (m : Γ) : Submodule R S where
  carrier := {x | Φ x = single m x}
  add_mem' {x y} hx hy := by
    change Φ _ = _
    rw [map_add, show Φ x = _ from hx, show Φ y = _ from hy]; exact (single_add ..).symm
  zero_mem' := by change Φ _ = _; rw [map_zero]; exact (single_zero _).symm
  smul_mem' r x hx := by
    change Φ _ = _
    rw [Algebra.smul_def, map_mul, show Φ x = _ from hx, h.scalar]
    exact (single_mul_single ..).trans (by rw [zero_add])

theorem IsCoaction.mem_deg (h : IsCoaction Φ R) {m : Γ} {x : S} : x ∈ h.deg m ↔ Φ x = single m x := Iff.rfl

instance (h : IsCoaction Φ R) : SetLike.GradedMonoid h.deg where
  one_mem := by rw [h.mem_deg, map_one]; rfl
  mul_mem {m n x y} hx hy := by
    rw [h.mem_deg] at *
    rw [map_mul, hx, hy]; exact single_mul_single ..

theorem IsCoaction.coef_mem (h : IsCoaction Φ R) (x : S) (m : Γ) : Φ x m ∈ h.deg m := by
  have h := congrArg (fun z : AddMonoidAlgebra (AddMonoidAlgebra S Γ) Γ => z m) (h.coassoc x)
  rw [dia_apply, coeff_mapRingHom] at h
  exact h

variable [DecidableEq Γ]

theorem IsCoaction.apply_coe (h : IsCoaction Φ R) (y : ⨁ m, h.deg m) (m : Γ) : Φ (DirectSum.coeAddMonoidHom h.deg y) m = y m := by
  induction y using DirectSum.induction_on with
  | zero => rw [map_zero, map_zero]; rfl
  | add y z hy hz => rw [map_add, map_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hy, hz, DirectSum.add_apply, Submodule.coe_add]
  | of n y =>
    rw [coeAddMonoidHom_of, h.mem_deg.1 y.2, coeff_single_apply]
    split_ifs with h
    · subst h; rw [of_eq_same]
    · rw [of_eq_of_ne _ _ _ (Ne.symm h)]; rfl

/-- **The grading of a coaction.** -/
noncomputable instance IsCoaction.graded (h : IsCoaction Φ R) : GradedAlgebra h.deg where
  decompose' x := DirectSum.mk (fun m => h.deg m) (Φ x).coeff.support fun m => ⟨Φ x m, h.coef_mem x m⟩
  left_inv x := by
    have e : Φ (DirectSum.coeAddMonoidHom h.deg
        (DirectSum.mk (fun m => h.deg m) (Φ x).coeff.support fun m => ⟨Φ x m, h.coef_mem x m⟩)) = Φ x := by
      ext m
      rw [h.apply_coe]
      by_cases k : m ∈ (Φ x).coeff.support
      · rw [DirectSum.mk_apply_of_mem k]
      · rw [DirectSum.mk_apply_of_notMem k]; exact (Finsupp.notMem_support_iff.1 k).symm
    exact (h.counit _).symm.trans ((congrArg aug e).trans (h.counit x))
  right_inv y := by
    ext m
    by_cases k : m ∈ (Φ (DirectSum.coeAddMonoidHom h.deg y)).coeff.support
    · rw [DirectSum.mk_apply_of_mem k]; exact h.apply_coe y m
    · rw [DirectSum.mk_apply_of_notMem k, ← h.apply_coe y m]; exact (Finsupp.notMem_support_iff.1 k).symm

theorem IsCoaction.coact_eq (h : IsCoaction Φ R) : coact h.deg = Φ := by
  ext x m
  rw [coact_apply]
  have := h.apply_coe (decompose h.deg x) m
  rwa [show DirectSum.coeAddMonoidHom h.deg (decompose h.deg x) = x from (decompose h.deg).symm_apply_apply x, eq_comm] at this

/-- The two conditions on `Φ` hold for `x` when `x` is homogeneous. -/
theorem homogeneous_counit {x : S} {m : Γ} (h : Φ x = single m x) :
    aug (Φ x) = x ∧ mapRingHom Γ Φ (Φ x) = dia (Φ x) := by
  refine ⟨by rw [h, aug_single], ?_⟩
  rw [h, dia_single]
  refine AddMonoidAlgebra.ext (Finsupp.ext fun k => ?_)
  rw [coeff_mapRingHom, coeff_single_apply, coeff_single_apply]
  split_ifs
  · exact h
  · exact map_zero _

/-- The ring map that multiplies the part of degree `m` by `χ(m)`. -/
noncomputable def twist (𝒢 : Γ → Submodule R S) [GradedAlgebra 𝒢] (χ : Multiplicative Γ →* R) : S →+* S :=
  (liftNCRingHom (RingHom.id S) ((algebraMap R S).toMonoidHom.comp χ) fun x m => (Algebra.commutes (χ m) x).symm).comp (coact 𝒢)

theorem twist_of_mem (𝒢 : Γ → Submodule R S) [GradedAlgebra 𝒢] (χ : Multiplicative Γ →* R) {x : S} {m : Γ} (h : x ∈ 𝒢 m) :
    twist 𝒢 χ x = χ (Multiplicative.ofAdd m) • x := by
  rw [twist, RingHom.comp_apply, coact_of_mem 𝒢 h, Algebra.smul_def, Algebra.commutes]
  exact liftNC_single ..

end Coaction

section Forms

open scoped KaehlerDifferential

variable {R A Γ : Type*} [CommRing R] [CommRing A] [Algebra R A] [DecidableEq Γ] [AddCommMonoid Γ] (𝒜 : Γ → Submodule R A)
  [GradedAlgebra 𝒜]

variable (R A) in
/-- The differential forms. -/
abbrev Forms := ExteriorAlgebra A (Ω[A⁄R])

variable (R) in
/-- `da`, as a form. -/
noncomputable def dF (a : A) : Forms R A := ExteriorAlgebra.ι A (KaehlerDifferential.D R A a)

theorem dF_mul (a b : A) : dF R (a * b) = algebraMap A (Forms R A) a * dF R b + algebraMap A (Forms R A) b * dF R a := by
  rw [dF, Derivation.leibniz, map_add, map_smul, map_smul, Algebra.smul_def, Algebra.smul_def]; rfl

/-- `a ↦ ∑ a_m T^m`, with values in `Λ[Γ]`. -/
noncomputable def rho : A →+* AddMonoidAlgebra (Forms R A) Γ := (mapRingHom Γ (algebraMap A (Forms R A))).comp (coact 𝒜)

theorem rho_of_mem {a : A} {m : Γ} (h : a ∈ 𝒜 m) : rho 𝒜 a = single m (algebraMap A (Forms R A) a) := by
  rw [rho, RingHom.comp_apply, coact_of_mem 𝒜 h]
  ext k
  rw [coeff_mapRingHom, coeff_single_apply, coeff_single_apply]
  split_ifs <;> simp

theorem rho_comm (a : A) (y : AddMonoidAlgebra (Forms R A) Γ) : rho 𝒜 a * y = y * rho 𝒜 a := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | homogeneous a =>
    rw [rho_of_mem 𝒜 a.2]
    induction y using AddMonoidAlgebra.induction_linear with
    | zero => simp
    | add y z hy hz => rw [mul_add, add_mul, hy, hz]
    | single k b => exact (single_mul_single ..).trans (by rw [Algebra.commutes, add_comm]; exact (single_mul_single ..).symm)
  | add a b ha hb => rw [map_add, add_mul, mul_add, ha, hb]

/-- `Λ[Γ]`, on which `a ∈ A` acts as `∑ a_m T^m`. -/
def Tw (_ : Γ → Submodule R A) : Type _ := AddMonoidAlgebra (Forms R A) Γ

noncomputable instance : Ring (Tw 𝒜) := inferInstanceAs (Ring (AddMonoidAlgebra (Forms R A) Γ))

noncomputable instance : Algebra A (Tw 𝒜) := (rho 𝒜).toAlgebra' (rho_comm 𝒜)

noncomputable instance : Algebra R (Tw 𝒜) :=
  ((rho 𝒜).comp (algebraMap R A)).toAlgebra' fun r => rho_comm 𝒜 (algebraMap R A r)

instance : IsScalarTower R A (Tw 𝒜) := IsScalarTower.of_algebraMap_eq fun _ => rfl

theorem smul_tw (a : A) (y : AddMonoidAlgebra (Forms R A) Γ) :
    (a • (show Tw 𝒜 from y)) = (rho 𝒜 a * y : AddMonoidAlgebra (Forms R A) Γ) :=
  rfl

variable (R A) in
/-- `a ↦ da`. -/
noncomputable def dHom : A →+ Forms R A where
  toFun := dF R
  map_zero' := by simp [dF]
  map_add' a b := by simp [dF]

/-- `∑ d(a_m) T^m`. -/
noncomputable def dTw : A →+ Tw 𝒜 :=
  ({ toFun := AddMonoidAlgebra.map (dHom R A), map_zero' := AddMonoidAlgebra.map_zero _,
      map_add' := AddMonoidAlgebra.map_add _ } : AddMonoidAlgebra A Γ →+ AddMonoidAlgebra (Forms R A) Γ).comp
    (coact 𝒜).toAddMonoidHom

theorem dTw_of_mem {a : A} {m : Γ} (h : a ∈ 𝒜 m) : dTw 𝒜 a = (single m (dF R a) : AddMonoidAlgebra (Forms R A) Γ) := by
  change AddMonoidAlgebra.map (dHom R A) (coact 𝒜 a) = _
  rw [coact_of_mem 𝒜 h]
  exact AddMonoidAlgebra.map_single ..

theorem dTw_mul (a b : A) : dTw 𝒜 (a * b) = a • dTw 𝒜 b + b • dTw 𝒜 a := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | add a c ha hc => rw [add_mul, map_add, map_add, ha, hc, add_smul, smul_add]; abel
  | @homogeneous m a =>
    induction b using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => simp
    | add b c hb hc => rw [mul_add, map_add, map_add, hb, hc, add_smul, smul_add]; abel
    | @homogeneous n b =>
      rw [dTw_of_mem 𝒜 (SetLike.mul_mem_graded a.2 b.2), dTw_of_mem 𝒜 a.2, dTw_of_mem 𝒜 b.2, dF_mul]
      refine Eq.trans ?_ (congrArg₂ (· + ·) (smul_tw 𝒜 _ _) (smul_tw 𝒜 _ _)).symm
      rw [rho_of_mem 𝒜 a.2, rho_of_mem 𝒜 b.2]
      refine Eq.trans ?_ (congrArg₂ (· + ·) (single_mul_single ..).symm (single_mul_single ..).symm)
      rw [add_comm n m]
      exact single_add ..

/-- The derivation `a ↦ ∑ d(a_m) T^m`. -/
noncomputable def der : Derivation R A (Tw 𝒜) :=
  Derivation.mk'
    { toFun := dTw 𝒜
      map_add' := map_add _
      map_smul' := fun r a => by
        have h : dTw 𝒜 (algebraMap R A r) = 0 := by
          rw [dTw_of_mem 𝒜 (SetLike.algebraMap_mem_graded 𝒜 r), dF, Derivation.map_algebraMap, map_zero]
          exact single_zero _
        rw [Algebra.smul_def, dTw_mul, h, smul_zero, add_zero, RingHom.id_apply, algebraMap_smul] }
    (dTw_mul 𝒜)

/-! ### The coaction on the forms -/

/-- The sums of one-forms times powers of `T`. -/
noncomputable def oneF : AddSubgroup (Tw 𝒜) :=
  AddSubgroup.closure (Set.range fun p : Γ × Ω[A⁄R] => (single p.1 (ExteriorAlgebra.ι A p.2) : AddMonoidAlgebra (Forms R A) Γ))

omit [DecidableEq Γ] [GradedAlgebra 𝒜] in
theorem single_mem (m : Γ) (w : Ω[A⁄R]) : (single m (ExteriorAlgebra.ι A w) : AddMonoidAlgebra (Forms R A) Γ) ∈ oneF 𝒜 :=
  AddSubgroup.subset_closure ⟨(m, w), rfl⟩

theorem smul_mem (a : A) {y : Tw 𝒜} (hy : y ∈ oneF 𝒜) : a • y ∈ oneF 𝒜 := by
  induction hy using AddSubgroup.closure_induction with
  | zero => rw [smul_zero]; exact zero_mem _
  | add y z _ _ hy hz => rw [smul_add]; exact add_mem hy hz
  | neg y _ hy => rw [smul_neg]; exact neg_mem hy
  | mem y hy =>
    obtain ⟨⟨m, w⟩, rfl⟩ := hy
    change a • (show Tw 𝒜 from single m (ExteriorAlgebra.ι A w)) ∈ oneF 𝒜
    induction a using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => rw [zero_smul]; exact zero_mem _
    | add a b ha hb => rw [add_smul]; exact add_mem ha hb
    | @homogeneous n a =>
      have : ((a : A) • (show Tw 𝒜 from single m (ExteriorAlgebra.ι A w))) =
          (single (n + m) (ExteriorAlgebra.ι A ((a : A) • w)) : AddMonoidAlgebra (Forms R A) Γ) := by
        rw [smul_tw, rho_of_mem 𝒜 a.2, map_smul, Algebra.smul_def]
        exact single_mul_single ..
      exact this ▸ single_mem 𝒜 _ _

theorem dTw_mem (a : A) : dTw 𝒜 a ∈ oneF 𝒜 := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => rw [map_zero]; exact zero_mem _
  | add a b ha hb => rw [map_add]; exact add_mem ha hb
  | homogeneous a => rw [dTw_of_mem 𝒜 a.2]; exact single_mem 𝒜 _ _

/-- The map of the Kähler differentials. -/
noncomputable def lin : Ω[A⁄R] →ₗ[A] Tw 𝒜 := (der 𝒜).liftKaehlerDifferential

theorem lin_D (a : A) : lin 𝒜 (KaehlerDifferential.D R A a) = dTw 𝒜 a := Derivation.liftKaehlerDifferential_comp_D _ a

theorem lin_mem (w : Ω[A⁄R]) : lin 𝒜 w ∈ oneF 𝒜 := by
  have hw : w ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
    rw [KaehlerDifferential.span_range_derivation]; trivial
  induction hw using Submodule.span_induction with
  | mem w h => obtain ⟨a, rfl⟩ := h; rw [lin_D]; exact dTw_mem 𝒜 a
  | zero => rw [map_zero]; exact zero_mem _
  | add v w _ _ hv hw => rw [map_add]; exact add_mem hv hw
  | smul a w _ hw => rw [map_smul]; exact smul_mem 𝒜 a hw

omit [DecidableEq Γ] [GradedAlgebra 𝒜] in
theorem anti {y z : Tw 𝒜} (hy : y ∈ oneF 𝒜) (hz : z ∈ oneF 𝒜) : y * z + z * y = 0 := by
  induction hy using AddSubgroup.closure_induction with
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul, mul_add, add_add_add_comm, hx, hy, add_zero]
  | neg y _ hy => rw [neg_mul, mul_neg, ← neg_add, hy, neg_zero]
  | mem y hy =>
    obtain ⟨⟨m, w⟩, rfl⟩ := hy
    change (show Tw 𝒜 from single m (ExteriorAlgebra.ι A w)) * z + z * (show Tw 𝒜 from single m (ExteriorAlgebra.ι A w)) = 0
    induction hz using AddSubgroup.closure_induction with
    | zero => rw [mul_zero, zero_mul, add_zero]
    | add x y _ _ hx hy => rw [add_mul, mul_add, add_add_add_comm, hx, hy, add_zero]
    | neg y _ hy => rw [neg_mul, mul_neg, ← neg_add, hy, neg_zero]
    | mem z hz =>
      obtain ⟨⟨n, v⟩, rfl⟩ := hz
      refine (congrArg₂ (· + ·) (single_mul_single ..) (single_mul_single ..)).trans ?_
      rw [add_comm n m]
      refine (single_add ..).symm.trans ?_
      rw [ExteriorAlgebra.ι_add_mul_swap]
      exact single_zero _

omit [DecidableEq Γ] [GradedAlgebra 𝒜] in
theorem sq_zero {y : Tw 𝒜} (hy : y ∈ oneF 𝒜) : y * y = 0 := by
  induction hy using AddSubgroup.closure_induction with
  | zero => simp
  | add x y hx hy h1 h2 =>
    have h := anti 𝒜 hx hy
    rw [add_mul, mul_add, mul_add, h1, h2, zero_add, add_zero, h]
  | neg y _ hy => rw [neg_mul_neg, hy]
  | mem y hy =>
    obtain ⟨⟨m, w⟩, rfl⟩ := hy
    refine (single_mul_single ..).trans ?_
    rw [ExteriorAlgebra.ι_sq_zero]
    exact single_zero _

/-- The map of algebras over `A`. -/
noncomputable def lam : Forms R A →ₐ[A] Tw 𝒜 := ExteriorAlgebra.lift A ⟨lin 𝒜, fun w => sq_zero 𝒜 (lin_mem 𝒜 w)⟩

theorem lam_alg (a : A) : lam 𝒜 (algebraMap A (Forms R A) a) = algebraMap A (Tw 𝒜) a := AlgHom.commutes _ a

theorem lam_d (a : A) : lam 𝒜 (dF R a) = dTw 𝒜 a := (ExteriorAlgebra.lift_ι_apply ..).trans (lin_D 𝒜 a)

/-- **The coaction on the forms.** -/
noncomputable def Phi : Forms R A →+* AddMonoidAlgebra (Forms R A) Γ := (lam 𝒜 : Forms R A →+* Tw 𝒜)

theorem Phi_alg {a : A} {m : Γ} (h : a ∈ 𝒜 m) : Phi 𝒜 (algebraMap A (Forms R A) a) = single m (algebraMap A (Forms R A) a) :=
  (lam_alg 𝒜 a).trans (rho_of_mem 𝒜 h)

theorem Phi_d {a : A} {m : Γ} (h : a ∈ 𝒜 m) : Phi 𝒜 (dF R a) = single m (dF R a) :=
  (lam_d 𝒜 a).trans (dTw_of_mem 𝒜 h)

/-- Ring maps of the forms agree when they agree on `a` and `da`. -/
theorem forms_ext {C : Type*} [Ring C] {f g : Forms R A →+* C} (h1 : ∀ a, f (algebraMap A _ a) = g (algebraMap A _ a))
    (h2 : ∀ a, f (dF R a) = g (dF R a)) : f = g := by
  refine RingHom.ext fun x => ?_
  induction x using ExteriorAlgebra.induction with
  | algebraMap a => exact h1 a
  | mul x y hx hy => rw [map_mul, map_mul, hx, hy]
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | ι w =>
    have hw : w ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
      rw [KaehlerDifferential.span_range_derivation]; trivial
    induction hw using Submodule.span_induction with
    | mem w h => obtain ⟨a, rfl⟩ := h; exact h2 a
    | zero => simp
    | add v w _ _ hv hw => simp only [map_add, hv, hw]
    | smul a w _ hw => rw [map_smul, Algebra.smul_def, map_mul, map_mul, h1, hw]

theorem ring_ext {C : Type*} [Ring C] {f g : Forms R A →+* C}
    (h : ∀ m, ∀ a ∈ 𝒜 m, f (algebraMap A _ a) = g (algebraMap A _ a) ∧ f (dF R a) = g (dF R a)) : f = g := by
  refine forms_ext (fun a => ?_) fun a => ?_
  · induction a using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => simp
    | homogeneous a => exact (h _ a a.2).1
    | add a b ha hb => simp only [map_add, ha, hb]
  · induction a using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => rw [show dF R (0 : A) = 0 from map_zero (dHom R A), map_zero, map_zero]
    | homogeneous a => exact (h _ a a.2).2
    | add a b ha hb => rw [show dF R (a + b) = dF R a + dF R b from map_add (dHom R A) a b, map_add, map_add, ha, hb]

/-! ### The grading -/

theorem isCoaction : IsCoaction (Phi 𝒜) R where
  scalar r := by rw [IsScalarTower.algebraMap_apply R A]; exact Phi_alg 𝒜 (SetLike.algebraMap_mem_graded 𝒜 r)
  counit x := RingHom.congr_fun (ring_ext 𝒜 (f := aug.comp (Phi 𝒜)) (g := RingHom.id _) fun _ _ h =>
    ⟨(homogeneous_counit (Phi_alg 𝒜 h)).1, (homogeneous_counit (Phi_d 𝒜 h)).1⟩) x
  coassoc x := RingHom.congr_fun (ring_ext 𝒜 (f := (mapRingHom Γ (Phi 𝒜)).comp (Phi 𝒜)) (g := dia.comp (Phi 𝒜)) fun _ _ h =>
    ⟨(homogeneous_counit (Phi_alg 𝒜 h)).2, (homogeneous_counit (Phi_d 𝒜 h)).2⟩) x

/-- **The grading of the forms.** -/
noncomputable def formDeg : Γ → Submodule R (Forms R A) := (isCoaction 𝒜).deg

noncomputable instance gradedForms : GradedAlgebra (formDeg 𝒜) := (isCoaction 𝒜).graded

theorem mem_formDeg {m : Γ} {x : Forms R A} : x ∈ formDeg 𝒜 m ↔ Phi 𝒜 x = single m x := Iff.rfl

theorem alg_mem {a : A} {m : Γ} (h : a ∈ 𝒜 m) : algebraMap A (Forms R A) a ∈ formDeg 𝒜 m := Phi_alg 𝒜 h

theorem d_mem {a : A} {m : Γ} (h : a ∈ 𝒜 m) : dF R a ∈ formDeg 𝒜 m := Phi_d 𝒜 h

theorem coact_eq (𝒢 : Γ → Submodule R (Forms R A)) [GradedAlgebra 𝒢]
    (h : ∀ m, ∀ a ∈ 𝒜 m, algebraMap A (Forms R A) a ∈ 𝒢 m ∧ dF R a ∈ 𝒢 m) : coact 𝒢 = Phi 𝒜 :=
  ring_ext 𝒜 fun m a ha =>
    ⟨(coact_of_mem 𝒢 (h m a ha).1).trans (Phi_alg 𝒜 ha).symm, (coact_of_mem 𝒢 (h m a ha).2).trans (Phi_d 𝒜 ha).symm⟩

/-- The coefficients of `Φ x` are `k`-forms when `x` is one. -/
theorem Phi_pow (k : ℕ) (x : Forms R A) (hx : x ∈ ⋀[A]^k (Ω[A⁄R])) (m : Γ) : Phi 𝒜 x m ∈ ⋀[A]^k (Ω[A⁄R]) := by
  have h1 : ∀ y ∈ oneF 𝒜, ∀ m, (show AddMonoidAlgebra (Forms R A) Γ from y) m ∈ LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R])) := by
    intro y hy
    induction hy using AddSubgroup.closure_induction with
    | zero => exact fun m => zero_mem _
    | add y z _ _ hy hz => exact fun m => add_mem (hy m) (hz m)
    | neg y _ hy => exact fun m => neg_mem (hy m)
    | mem y hy =>
      obtain ⟨⟨n, w⟩, rfl⟩ := hy
      intro m
      dsimp only
      rw [coeff_single_apply]
      split_ifs
      · exact ⟨w, rfl⟩
      · exact zero_mem _
  have hs : ∀ (P Q : Submodule A (Forms R A)) (y z : AddMonoidAlgebra (Forms R A) Γ), (∀ m, y m ∈ P) → (∀ m, z m ∈ Q) →
      ∀ m, (y * z) m ∈ P * Q := by
    intro P Q y z hy hz m
    rw [AddMonoidAlgebra.mul_apply]
    refine sum_mem fun a _ => sum_mem fun b _ => ?_
    dsimp only
    split_ifs
    · exact Submodule.mul_mem_mul (hy a) (hz b)
    · exact zero_mem _
  have h0 : ∀ a m, Phi 𝒜 (algebraMap A (Forms R A) a) m ∈ (1 : Submodule A (Forms R A)) := by
    intro a
    induction a using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => intro m; rw [map_zero, map_zero]; exact zero_mem _
    | add a b ha hb => intro m; rw [map_add, map_add]; exact add_mem (ha m) (hb m)
    | homogeneous a =>
      intro m
      rw [Phi_alg 𝒜 a.2, coeff_single_apply]
      split_ifs
      · exact Submodule.algebraMap_mem _
      · exact zero_mem _
  induction k generalizing x m with
  | zero =>
    obtain ⟨a, rfl⟩ := Submodule.mem_one.1 (show x ∈ (1 : Submodule A (Forms R A)) from
      pow_zero (LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R]))) ▸ hx)
    exact (pow_zero (LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R])))).ge (h0 a m)
  | succ k ih =>
    have hx' : x ∈ LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R])) ^ k *
        LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R])) := by
      rw [← pow_succ]; exact hx
    have goal' : Phi 𝒜 x m ∈ LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R])) ^ k *
        LinearMap.range (ExteriorAlgebra.ι A (M := Ω[A⁄R])) := by
      induction hx' using Submodule.mul_induction_on' with
      | mem_mul_mem y hy z hz =>
        obtain ⟨w, rfl⟩ := hz
        rw [map_mul]
        refine hs _ _ _ _ (fun m => ih y hy m) (h1 _ ?_) m
        exact (ExteriorAlgebra.lift_ι_apply _ (lin 𝒜) _ w : lam 𝒜 (ExteriorAlgebra.ι A w) = _) ▸ lin_mem 𝒜 w
      | add y _ z _ hy hz =>
        rw [map_add]
        exact add_mem (hy ‹_›) (hz ‹_›)
    rw [← pow_succ] at goal'
    exact goal'

/-- **A grading of a commutative algebra extends in exactly one way to its algebra of differential forms, with `da` in the degree of `a`;
the modules of `k`-forms are graded.** -/
theorem exists_unique_grading :
    ∃ (𝒢 : Γ → Submodule R (Forms R A)) (_ : GradedAlgebra 𝒢),
      (∀ m, ∀ a ∈ 𝒜 m, algebraMap A (Forms R A) a ∈ 𝒢 m ∧ dF R a ∈ 𝒢 m) ∧
      (∀ (k : ℕ), ∀ x ∈ ⋀[A]^k (Ω[A⁄R]), ∀ m, (decompose 𝒢 x m : Forms R A) ∈ ⋀[A]^k (Ω[A⁄R])) ∧
      ∀ 𝒢' : Γ → Submodule R (Forms R A), Nonempty (GradedAlgebra 𝒢') →
        (∀ m, ∀ a ∈ 𝒜 m, algebraMap A (Forms R A) a ∈ 𝒢' m ∧ dF R a ∈ 𝒢' m) → 𝒢' = 𝒢 := by
  have h0 : ∀ m, ∀ a ∈ 𝒜 m, algebraMap A (Forms R A) a ∈ formDeg 𝒜 m ∧ dF R a ∈ formDeg 𝒜 m := fun m a h =>
    ⟨alg_mem 𝒜 h, d_mem 𝒜 h⟩
  refine ⟨formDeg 𝒜, gradedForms 𝒜, h0, fun k x hx m => ?_, fun 𝒢 ⟨i⟩ h => ?_⟩
  · rw [← coact_apply, coact_eq 𝒜 _ h0]; exact Phi_pow 𝒜 k x hx m
  · funext m; ext x
    rw [mem_iff, coact_eq 𝒜 𝒢 h, mem_formDeg]

/-- **The action on the forms.** A ring map of the forms that multiplies `a` and `da` by `χ(m)`, for `a` of degree `m`, multiplies every
form of degree `m` by `χ(m)`. There is exactly one. -/
theorem action (χ : Multiplicative Γ →* R) : ∃! Θ : Forms R A →+* Forms R A,
    (∀ m, ∀ a ∈ 𝒜 m, Θ (algebraMap A _ a) = χ (Multiplicative.ofAdd m) • algebraMap A (Forms R A) a ∧
      Θ (dF R a) = χ (Multiplicative.ofAdd m) • dF R a) ∧
    ∀ m, ∀ x ∈ formDeg 𝒜 m, Θ x = χ (Multiplicative.ofAdd m) • x :=
  ⟨twist (formDeg 𝒜) χ, ⟨fun _ _ h => ⟨twist_of_mem _ χ (alg_mem 𝒜 h), twist_of_mem _ χ (d_mem 𝒜 h)⟩, fun _ _ h => twist_of_mem _ χ h⟩,
    fun _ h => ring_ext 𝒜 fun m a ha => ⟨(h.1 m a ha).1.trans (twist_of_mem _ χ (alg_mem 𝒜 ha)).symm,
      (h.1 m a ha).2.trans (twist_of_mem _ χ (d_mem 𝒜 ha)).symm⟩⟩

end Forms



end MathlibExt.GradedDifferentialForms
