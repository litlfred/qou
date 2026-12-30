import Mathlib.Tactic.NoncommRing
import MathlibExt.GradedDifferentialForms
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold

/-!
# The algebraic de Rham complex of a commutative algebra

`A` is a commutative algebra over a commutative ring `R`, and `Λ` is the exterior algebra over `A` of the Kähler differentials.

* `exists_unique_exterior_derivative`: there is exactly one `R`-linear map `d : Λ → Λ` with `d(a) = da`, `d(da) = 0` and
  `d(x y) = dx · y + (-1)^k x · dy` for `x` of degree `k`. It has `d ∘ d = 0` and it raises the degree by one.

*Proof.* Let `σ` be the automorphism `(-1)^k` of `Λ`. The pairs `(x, x')` with `(x, x')(y, y') = (x y, σ(x) y' + x' y)` form a ring `E`,
and `x ↦ (x, dx)` has to be a ring map `Λ → E`. The elements `(a, da)` are central in `E`, because one-forms anticommute, so `E` is an
algebra over `A`. The map `a ↦ (da, 0)` is a derivation of `A` with values in `E`. It factors through the Kähler differentials. Its values
are pairs `(w, v)` of a one-form and an element that commutes with the one-forms, so they have square `0`. The universal property of the
exterior algebra gives the ring map. The rest holds on `a` and `da` and is stable under products. ∎
-/

set_option autoImplicit false

namespace MathlibExt.AlgebraicDeRham

open GradedDifferentialForms ExteriorAlgebra

open scoped KaehlerDifferential

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

variable (R A) in
/-- The automorphism `(-1)^k` in degree `k`. -/
noncomputable def sg : Forms R A →ₐ[A] Forms R A := ExteriorAlgebra.map (-LinearMap.id)

theorem sg_ι (w : Ω[A⁄R]) : sg R A (ι A w) = -ι A w := by
  rw [sg, map_apply_ι]; simp

theorem sg_alg (a : A) : sg R A (algebraMap A _ a) = algebraMap A _ a := AlgHom.commutes _ a

/-- One-forms commute with the forms up to the sign. -/
theorem ι_comm (w : Ω[A⁄R]) (x : Forms R A) : ι A w * x = sg R A x * ι A w := by
  induction x using ExteriorAlgebra.induction with
  | algebraMap a => rw [sg_alg]; exact (Algebra.commutes a _).symm
  | ι v => rw [sg_ι, neg_mul]; exact eq_neg_of_add_eq_zero_left (ι_add_mul_swap w v)
  | mul x y hx hy => rw [← mul_assoc, hx, mul_assoc, hy, map_mul, mul_assoc]
  | add x y hx hy => rw [mul_add, hx, hy, map_add, add_mul]

/-- `Λ`, on which `Λ` acts on the left through `σ`. -/
def Tws (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] : Type _ := Forms R A

noncomputable instance : AddCommGroup (Tws R A) := inferInstanceAs (AddCommGroup (Forms R A))

noncomputable instance : Module (Forms R A) (Tws R A) := Module.compHom (Forms R A) (sg R A).toRingHom

noncomputable instance : Module (Forms R A)ᵐᵒᵖ (Tws R A) := inferInstanceAs (Module (Forms R A)ᵐᵒᵖ (Forms R A))

instance : SMulCommClass (Forms R A) (Forms R A)ᵐᵒᵖ (Tws R A) :=
  ⟨fun x y z => (mul_assoc (sg R A x) (show Forms R A from z) y.unop).symm⟩

/-- The ring of the pairs. -/
def E (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] : Type _ := TrivSqZeroExt (Forms R A) (Tws R A)

noncomputable instance : Ring (E R A) := inferInstanceAs (Ring (TrivSqZeroExt (Forms R A) (Tws R A)))

/-- The pair `(x, y)`. -/
def pr (x y : Forms R A) : E R A := (x, y)

theorem exists_pr (y : E R A) : ∃ a b : Forms R A, y = pr a b := ⟨y.1, y.2, rfl⟩

theorem pr_mul (x x' y y' : Forms R A) : pr x x' * pr y y' = pr (x * y) (sg R A x * y' + x' * y) := rfl

theorem pr_add (x x' y y' : Forms R A) : pr x x' + pr y y' = pr (x + y) (x' + y') := rfl

theorem pr_zero : pr (0 : Forms R A) 0 = 0 := rfl

theorem dF_add (a b : A) : dF R (a + b) = dF R a + dF R b := map_add (dHom R A) a b

/-- `a ↦ (a, da)`. -/
noncomputable def thE : A →+* E R A where
  toFun a := pr (algebraMap A _ a) (dF R a)
  map_one' := by rw [map_one, dF, Derivation.map_one_eq_zero, map_zero]; rfl
  map_zero' := by rw [map_zero, dF, map_zero, map_zero, pr_zero]
  map_add' a b := by rw [pr_add, map_add, dF_add]
  map_mul' a b := by rw [pr_mul, map_mul, dF_mul, sg_alg, ← Algebra.commutes b (dF R a)]

theorem thE_comm (a : A) (y : E R A) : thE a * y = y * thE a := by
  obtain ⟨y, y', rfl⟩ := exists_pr y
  change pr _ _ * pr y y' = pr y y' * pr _ _
  rw [pr_mul, pr_mul, sg_alg, ← Algebra.commutes a y, dF, ι_comm, ← Algebra.commutes a y', add_comm]

noncomputable instance : Algebra A (E R A) := thE.toAlgebra' thE_comm

noncomputable instance : Algebra R (E R A) :=
  ((thE (R := R) (A := A)).comp (algebraMap R A)).toAlgebra' fun r => thE_comm (algebraMap R A r)

instance : IsScalarTower R A (E R A) := IsScalarTower.of_algebraMap_eq fun _ => rfl

theorem smul_pr (a : A) (y y' : Forms R A) :
    a • pr y y' = pr (algebraMap A _ a * y) (algebraMap A _ a * y' + dF R a * y) := by
  refine (Algebra.smul_def a (pr y y')).trans ((pr_mul _ _ _ _).trans ?_)
  rw [sg_alg]

theorem dF_algebraMap (r : R) : dF R (algebraMap R A r) = 0 := by rw [dF, Derivation.map_algebraMap, map_zero]

/-- The derivation `a ↦ (da, 0)`. -/
noncomputable def delta : Derivation R A (E R A) :=
  have hm : ∀ a b : A, pr (dF R (a * b)) 0 = a • pr (dF R b) 0 + b • pr (dF R a) 0 := fun a b => by
    rw [smul_pr, smul_pr, pr_add, dF_mul, mul_zero, mul_zero, zero_add, zero_add, dF, dF, ι_add_mul_swap]
  Derivation.mk'
    { toFun := fun a => pr (dF R a) 0
      map_add' := fun a b => by rw [dF_add, pr_add, add_zero]
      map_smul' := fun r a => by
        rw [Algebra.smul_def, hm, dF_algebraMap, pr_zero, smul_zero, add_zero, RingHom.id_apply, algebraMap_smul] }
    hm

/-- The pairs of a one-form and an element that commutes with the one-forms. -/
def Good (y : E R A) : Prop := (∃ w, y.1 = ι A w) ∧ ∀ u, (show Forms R A from y.2) * ι A u = ι A u * (show Forms R A from y.2)

theorem Good.add {y z : E R A} (hy : Good y) (hz : Good z) : Good (y + z) := by
  obtain ⟨⟨w, hw⟩, h1⟩ := hy
  obtain ⟨⟨v, hv⟩, h2⟩ := hz
  refine ⟨⟨w + v, ?_⟩, fun u => ?_⟩
  · rw [map_add, ← hw, ← hv]; rfl
  · exact (add_mul (show Forms R A from y.2) z.2 _).trans ((congrArg₂ (· + ·) (h1 u) (h2 u)).trans (mul_add _ _ _).symm)

theorem ι_ι_comm (v w u : Ω[A⁄R]) : ι A v * ι A w * ι A u = ι A u * (ι A v * ι A w) := by
  rw [ι_comm u, map_mul, sg_ι, sg_ι, neg_mul_neg]

theorem Good.smul (a : A) {y : E R A} (hy : Good y) : Good (a • y) := by
  obtain ⟨y, y', rfl⟩ := exists_pr y
  obtain ⟨⟨w, hw⟩, h⟩ := hy
  change y = ι A w at hw
  change ∀ u, y' * ι A u = ι A u * y' at h
  subst hw
  rw [smul_pr]
  refine ⟨⟨a • w, ?_⟩, fun u => ?_⟩
  · rw [map_smul, Algebra.smul_def]; rfl
  · change (algebraMap A _ a * y' + dF R a * ι A w) * ι A u = ι A u * (algebraMap A _ a * y' + dF R a * ι A w)
    rw [add_mul, mul_add, dF, ι_ι_comm, mul_assoc, h, ← mul_assoc, ← mul_assoc (ι A u) (algebraMap A (Forms R A) a),
      ← Algebra.commutes a (ι A u)]

/-- The map of the Kähler differentials. -/
noncomputable def linE : Ω[A⁄R] →ₗ[A] E R A := (delta (R := R) (A := A)).liftKaehlerDifferential

theorem linE_D (a : A) : linE (KaehlerDifferential.D R A a) = pr (dF R a) 0 := Derivation.liftKaehlerDifferential_comp_D _ a

theorem linE_good (w : Ω[A⁄R]) : Good (linE w) := by
  have hw : w ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
    rw [KaehlerDifferential.span_range_derivation]; trivial
  induction hw using Submodule.span_induction with
  | mem w h => obtain ⟨a, rfl⟩ := h; rw [linE_D]; exact ⟨⟨_, rfl⟩, fun u => (zero_mul _).trans (mul_zero _).symm⟩
  | zero => rw [map_zero]; exact ⟨⟨0, (map_zero _).symm⟩, fun u => (zero_mul _).trans (mul_zero _).symm⟩
  | add v w _ _ hv hw => rw [map_add]; exact hv.add hw
  | smul a w _ hw => rw [map_smul]; exact hw.smul a

theorem linE_sq (w : Ω[A⁄R]) : linE w * linE w = 0 := by
  obtain ⟨⟨v, hv⟩, h⟩ := linE_good w
  generalize linE w = y at *
  obtain ⟨y, y', rfl⟩ := exists_pr y
  change y = ι A v at hv
  change ∀ u, y' * ι A u = ι A u * y' at h
  subst hv
  refine (pr_mul _ _ _ _).trans ?_
  rw [ι_sq_zero, sg_ι, h, neg_mul, neg_add_cancel, pr_zero]

/-- The ring map `x ↦ (x, dx)`. -/
noncomputable def psi : Forms R A →ₐ[A] E R A := lift A ⟨linE, linE_sq⟩

theorem psi_alg (a : A) : psi (algebraMap A (Forms R A) a) = pr (algebraMap A _ a) (dF R a) := AlgHom.commutes _ a

theorem psi_d (a : A) : psi (dF R a) = pr (dF R a) 0 := (lift_ι_apply ..).trans (linE_D a)

theorem psi_fst (x : Forms R A) : (psi x).1 = x := by
  let F : E R A →+* Forms R A := (TrivSqZeroExt.fstHom ℤ (Forms R A) (Tws R A)).toRingHom
  exact RingHom.congr_fun (forms_ext (f := F.comp (psi (R := R) (A := A) : Forms R A →+* E R A)) (g := RingHom.id _)
    (fun a => congrArg F (psi_alg a)) fun a => congrArg F (psi_d a)) x

/-- `dx`. -/
noncomputable def dd (x : Forms R A) : Forms R A := (psi x).2

theorem psi_eq (x : Forms R A) : psi x = pr x (dd x) := Prod.ext (psi_fst x) rfl

theorem dd_mul (x y : Forms R A) : dd (x * y) = dd x * y + sg R A x * dd y := by
  have h : psi (x * y) = psi x * psi y := map_mul _ x y
  rw [psi_eq, psi_eq x, psi_eq y, pr_mul] at h
  exact (congrArg Prod.snd h).trans (add_comm _ _)

theorem dd_add (x y : Forms R A) : dd (x + y) = dd x + dd y := congrArg Prod.snd (map_add psi x y)

theorem dd_alg (a : A) : dd (algebraMap A (Forms R A) a) = dF R a := congrArg Prod.snd (psi_alg a)

theorem dd_d (a : A) : dd (dF R a) = 0 := congrArg Prod.snd (psi_d a)

theorem dd_zero : dd (0 : Forms R A) = 0 := by have := dd_alg (R := R) (0 : A); rwa [map_zero, dF, map_zero, map_zero] at this

theorem dd_neg (x : Forms R A) : dd (-x) = -dd x := by
  rw [eq_neg_iff_add_eq_zero, ← dd_add, neg_add_cancel, dd_zero]

/-- One-forms are sums of `a db`. -/
theorem ι_induction {P : Forms R A → Prop} (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y))
    (h : ∀ a b : A, P (algebraMap A _ a * dF R b)) (w : Ω[A⁄R]) : P (ι A w) := by
  have hw : w ∈ Submodule.span A (Set.range (KaehlerDifferential.D R A)) := by
    rw [KaehlerDifferential.span_range_derivation]; trivial
  have key : ∀ a : A, P (ι A (a • w)) := by
    induction hw using Submodule.span_induction with
    | mem w hw => obtain ⟨b, rfl⟩ := hw; intro a; rw [map_smul, Algebra.smul_def]; exact h a b
    | zero => intro a; rw [smul_zero, map_zero]; exact h0
    | add v w _ _ hv hw => intro a; rw [smul_add, map_add]; exact ha _ _ (hv a) (hw a)
    | smul b w _ hw => intro a; rw [smul_smul]; exact hw _
  simpa using key 1

theorem sg_dF (a : A) : sg R A (dF R a) = -dF R a := sg_ι _

theorem dd_adb (a b : A) : dd (algebraMap A (Forms R A) a * dF R b) = dF R a * dF R b := by
  rw [dd_mul, dd_alg, dd_d, mul_zero, add_zero]

/-- `dσ = -σd` and `d² = 0`. -/
theorem dd_sg_dd (x : Forms R A) : dd (sg R A x) = -sg R A (dd x) ∧ dd (dd x) = 0 := by
  induction x using ExteriorAlgebra.induction with
  | algebraMap a => rw [sg_alg, dd_alg, sg_dF, neg_neg, dd_d]; exact ⟨rfl, rfl⟩
  | ι w =>
    refine ι_induction (P := fun x => dd (sg R A x) = -sg R A (dd x) ∧ dd (dd x) = 0) ?_ ?_ (fun a b => ?_) w
    · beta_reduce; rw [map_zero, dd_zero, map_zero, neg_zero, dd_zero]; exact ⟨rfl, rfl⟩
    · rintro x y ⟨h1, h2⟩ ⟨h3, h4⟩
      rw [map_add, dd_add, dd_add, h1, h3, map_add, dd_add, h2, h4, add_zero, neg_add]; exact ⟨rfl, rfl⟩
    · beta_reduce
      rw [dd_adb, map_mul, sg_alg, sg_dF, mul_neg, dd_neg, dd_adb, map_mul, sg_dF, sg_dF, neg_mul_neg, dd_mul, dd_d, dd_d, zero_mul,
        mul_zero, add_zero]
      exact ⟨rfl, rfl⟩
  | mul x y hx hy =>
    constructor
    · rw [map_mul, dd_mul, hx.1, hy.1, dd_mul, map_add, map_mul, map_mul]; noncomm_ring
    · rw [dd_mul, dd_add, dd_mul, dd_mul, hx.2, hy.2, hx.1]; noncomm_ring
  | add x y hx hy => rw [map_add, dd_add, dd_add, hx.1, hy.1, map_add, dd_add, hx.2, hy.2, add_zero, neg_add]; exact ⟨rfl, rfl⟩

/-- Every form is a sum of products of one-forms. -/
theorem left_induction {P : Forms R A → Prop} (h0 : ∀ a, P (algebraMap A _ a)) (ha : ∀ x y, P x → P y → P (x + y))
    (hm : ∀ w x, P x → P (ι A w * x)) (x : Forms R A) : P x :=
  CliffordAlgebra.left_induction (P := P) 0 h0 ha (fun x w h => hm w x h) x

theorem sg_pow {k : ℕ} {x : Forms R A} (hx : x ∈ ⋀[A]^k (Ω[A⁄R])) : sg R A x = (-1) ^ k * x := by
  induction hx using Submodule.pow_induction_on_left' with
  | algebraMap a => rw [sg_alg, pow_zero, one_mul]
  | add x y i _ _ hx hy => rw [map_add, hx, hy, mul_add]
  | mem_mul m hm i x _ h =>
    obtain ⟨w, rfl⟩ := hm
    rw [map_mul, sg_ι, h, pow_succ', neg_mul, neg_mul, one_mul, neg_mul, ← mul_assoc, ← mul_assoc]
    rcases neg_one_pow_eq_or (Forms R A) i with e | e <;> rw [e] <;> simp

theorem dd_pow {k : ℕ} {x : Forms R A} (hx : x ∈ ⋀[A]^k (Ω[A⁄R])) : dd x ∈ ⋀[A]^(k + 1) (Ω[A⁄R]) := by
  have h1 : ∀ w, ι A w ∈ LinearMap.range (ι A (M := Ω[A⁄R])) := fun w => ⟨w, rfl⟩
  induction hx using Submodule.pow_induction_on_left' with
  | algebraMap a => rw [dd_alg]; exact (pow_one (LinearMap.range (ι A (M := Ω[A⁄R])))).ge (h1 _)
  | add x y i _ _ hx hy => rw [dd_add]; exact add_mem hx hy
  | mem_mul m hm i x hx h =>
    obtain ⟨w, rfl⟩ := hm
    rw [dd_mul, sg_ι, neg_mul]
    refine add_mem ?_ (neg_mem ?_)
    · refine ι_induction (P := fun z => dd z * x ∈ ⋀[A]^(i.succ + 1) (Ω[A⁄R])) ?_ ?_ (fun a b => ?_) w
      · beta_reduce; rw [dd_zero, zero_mul]; exact zero_mem _
      · intro y z hy hz; beta_reduce; rw [dd_add, add_mul]; exact add_mem hy hz
      · beta_reduce; rw [dd_adb, mul_assoc]
        exact (pow_succ' (LinearMap.range (ι A (M := Ω[A⁄R]))) (i + 1)).ge (Submodule.mul_mem_mul (h1 _)
          ((pow_succ' (LinearMap.range (ι A (M := Ω[A⁄R]))) i).ge (Submodule.mul_mem_mul (h1 _) hx)))
    · exact (pow_succ' (LinearMap.range (ι A (M := Ω[A⁄R]))) (i + 1)).ge (Submodule.mul_mem_mul (h1 _) h)

/-- **The exterior derivative exists and is unique, for every commutative algebra over a commutative ring.** -/
theorem exists_unique_exterior_derivative (R A : Type*) [CommRing R] [CommRing A] [Algebra R A] :
    ∃ d : Forms R A →ₗ[R] Forms R A,
      (∀ a : A, d (algebraMap A _ a) = dF R a) ∧ (∀ a : A, d (dF R a) = 0) ∧
      (∀ (k : ℕ), ∀ x ∈ ⋀[A]^k (Ω[A⁄R]), ∀ y, d (x * y) = d x * y + (-1) ^ k * (x * d y)) ∧
      (∀ x, d (d x) = 0) ∧ (∀ (k : ℕ), ∀ x ∈ ⋀[A]^k (Ω[A⁄R]), d x ∈ ⋀[A]^(k + 1) (Ω[A⁄R])) ∧
      ∀ d' : Forms R A →+ Forms R A, (∀ a : A, d' (algebraMap A _ a) = dF R a) → (∀ a : A, d' (dF R a) = 0) →
        (∀ (a : A) x, d' (algebraMap A _ a * x) = dF R a * x + algebraMap A _ a * d' x) →
        (∀ (a : A) x, d' (dF R a * x) = -(dF R a * d' x)) → ∀ x, d' x = d x := by
  refine ⟨{ toFun := dd, map_add' := dd_add, map_smul' := fun r x => ?_ }, dd_alg, dd_d, fun k x hx y => ?_, fun x => (dd_sg_dd x).2,
    fun k x hx => dd_pow hx, fun d h1 h2 h3 h4 x => ?_⟩
  · rw [Algebra.smul_def, IsScalarTower.algebraMap_apply R A, dd_mul, dd_alg, dF_algebraMap, zero_mul, zero_add, sg_alg,
      ← IsScalarTower.algebraMap_apply R A, ← Algebra.smul_def]; rfl
  · change dd _ = dd x * y + _ * (_ * dd y)
    rw [dd_mul, sg_pow hx, mul_assoc]
  · change d x = dd x
    induction x using left_induction with
    | h0 a => rw [h1, dd_alg]
    | ha x y hx hy => rw [map_add, hx, hy, dd_add]
    | hm w x hx =>
      refine ι_induction (P := fun z => d (z * x) = dd (z * x)) (by beta_reduce; rw [zero_mul, map_zero, dd_zero]) (fun y z hy hz => ?_)
        (fun a b => ?_) w
      · beta_reduce; rw [add_mul, map_add, hy, hz, dd_add]
      · beta_reduce; rw [mul_assoc, h3, h4, dd_mul, dd_mul, dd_alg, dd_d, zero_mul, zero_add, sg_alg, sg_dF, hx, neg_mul]

end MathlibExt.AlgebraicDeRham
