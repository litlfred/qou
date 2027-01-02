import MathlibExt.TwistedGroupAlgebra.CayleyDicksonCochain
import Mathlib.Algebra.Module.Prod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Cayley–Dickson process, and its cochain form

For a ring `A`, not assumed associative or commutative, over `R`, an additive map `σ` and `α : R`,
the Cayley–Dickson algebra is `A ⊕ vA` with
`(a + vb)(c + vd) = (ac + α d σ(b)) + v(σ(a) d + cb)`.

* `CayleyDickson.isInvolution_conj`, `CayleyDickson.trace_conj`, `CayleyDickson.mul_conj` : a strong
  involution `σ` extends to the strong involution `a + vb ↦ σ(a) - vb`;
* `twistedDoubleEquiv` : for `A = R_F[G]` and `σ(x) = s(x) x` the Cayley–Dickson algebra is
  `R_F̄[G × ℤ/2]`, where `F̄` is the doubled cochain (Proposition 4.1 of Albuquerque and Majid).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 4
(arXiv:math/9802116).
-/

set_option autoImplicit false

open UnitCochain TwistedGroupAlgebra

/-- The Cayley–Dickson algebra `A ⊕ vA` of `(A, σ, α)`. -/
def CayleyDickson {A R : Type*} [NonUnitalNonAssocRing A] (_σ : A →+ A) (_α : R) := A × A

namespace CayleyDickson

variable {A R : Type*} [CommRing R]

section Ring
variable [NonUnitalNonAssocRing A] [Module R A] {σ : A →+ A} {α : R}

instance : AddCommGroup (CayleyDickson σ α) := inferInstanceAs (AddCommGroup (A × A))
instance : Module R (CayleyDickson σ α) := inferInstanceAs (Module R (A × A))

/-- The product `(a + vb)(c + vd) = (ac + α d σ(b)) + v(σ(a) d + cb)`. -/
instance : Mul (CayleyDickson σ α) :=
  ⟨fun p q => (p.1 * q.1 + α • (q.2 * σ p.2), σ p.1 * q.2 + q.1 * p.2)⟩

theorem mul_def (p q : CayleyDickson σ α) :
    p * q = (p.1 * q.1 + α • (q.2 * σ p.2), σ p.1 * q.2 + q.1 * p.2) := rfl

omit [CommRing R] [Module R A] in
@[ext] theorem ext {p q : CayleyDickson σ α} (h1 : p.1 = q.1) (h2 : p.2 = q.2) : p = q :=
  Prod.ext h1 h2

omit [CommRing R] [Module R A] in
@[simp] theorem add_fst (p q : CayleyDickson σ α) : (p + q).1 = p.1 + q.1 := rfl
omit [CommRing R] [Module R A] in
@[simp] theorem add_snd (p q : CayleyDickson σ α) : (p + q).2 = p.2 + q.2 := rfl
omit [CommRing R] [Module R A] in
@[simp] theorem zero_fst : (0 : CayleyDickson σ α).1 = 0 := rfl
omit [CommRing R] [Module R A] in
@[simp] theorem zero_snd : (0 : CayleyDickson σ α).2 = 0 := rfl
@[simp] theorem mul_fst (p q : CayleyDickson σ α) :
    (p * q).1 = p.1 * q.1 + α • (q.2 * σ p.2) := rfl
@[simp] theorem mul_snd (p q : CayleyDickson σ α) : (p * q).2 = σ p.1 * q.2 + q.1 * p.2 := rfl

instance : NonUnitalNonAssocRing (CayleyDickson σ α) :=
  { (inferInstance : AddCommGroup (CayleyDickson σ α)),
    (inferInstance : Mul (CayleyDickson σ α)) with
    left_distrib := fun p q r => by
      ext
      · simp only [mul_fst, add_fst, add_snd, mul_add, add_mul, smul_add]; abel
      · simp only [mul_snd, add_fst, add_snd, mul_add, add_mul]; abel
    right_distrib := fun p q r => by
      ext
      · simp only [mul_fst, add_fst, add_snd, map_add, mul_add, add_mul, smul_add]; abel
      · simp only [mul_snd, add_fst, add_snd, map_add, mul_add, add_mul]; abel
    zero_mul := fun p => by ext <;> simp
    mul_zero := fun p => by ext <;> simp }

/-- The conjugation `a + vb ↦ σ(a) - vb`. -/
def conj (σ : A →+ A) (α : R) : CayleyDickson σ α →+ CayleyDickson σ α where
  toFun p := (σ p.1, -p.2)
  map_zero' := by ext <;> simp
  map_add' p q := by ext <;> simp [add_comm]

omit [CommRing R] [Module R A] in
@[simp] theorem conj_fst (p : CayleyDickson σ α) : (conj σ α p).1 = σ p.1 := rfl
omit [CommRing R] [Module R A] in
@[simp] theorem conj_snd (p : CayleyDickson σ α) : (conj σ α p).2 = -p.2 := rfl

/-- An `R`-linear involution extends to an involution of the Cayley–Dickson algebra. -/
theorem isInvolution_conj (h : IsInvolution σ) (hl : ∀ (r : R) a, σ (r • a) = r • σ a) :
    IsInvolution (conj σ α) where
  invol p := by ext <;> simp [h.invol]
  anti p q := by
    ext
    · simp only [conj_fst, conj_snd, mul_fst, map_add, h.anti, hl, h.invol, map_neg, neg_mul_neg]
    · simp only [conj_fst, conj_snd, mul_snd, h.invol, mul_neg, neg_add_rev]

end Ring

section Unital
variable [NonAssocRing A] [Module R A] {σ : A →+ A} {α : R}

instance : One (CayleyDickson σ α) := ⟨((1 : A), (0 : A))⟩

omit [CommRing R] [Module R A] in
@[simp] theorem one_fst : (1 : CayleyDickson σ α).1 = 1 := rfl
omit [CommRing R] [Module R A] in
@[simp] theorem one_snd : (1 : CayleyDickson σ α).2 = 0 := rfl

theorem one_mul' (h : σ 1 = 1) (p : CayleyDickson σ α) : 1 * p = p := by ext <;> simp [h]

theorem mul_one' (p : CayleyDickson σ α) : p * 1 = p := by ext <;> simp

variable (σ α) in
/-- The element `v`. -/
def v : CayleyDickson σ α := ((0 : A), (1 : A))

/-- The element `v` has square `α`. -/
theorem v_mul_v (h : σ 1 = 1) : v σ α * v σ α = α • (1 : CayleyDickson σ α) := by
  ext
  · change (0 : A) * 0 + α • ((1 : A) * σ 1) = α • 1
    rw [h]; simp
  · change σ (0 : A) * 1 + 0 * 1 = α • (0 : A)
    simp

/-- `p + p̄` is a multiple of `1`. -/
theorem trace_conj (h : ∀ a, ∃ r : R, a + σ a = r • 1) (p : CayleyDickson σ α) :
    ∃ r : R, p + conj σ α p = r • (1 : CayleyDickson σ α) := by
  obtain ⟨r, hr⟩ := h p.1
  refine ⟨r, ?_⟩
  ext
  · exact hr
  · change p.2 + -p.2 = r • (0 : A)
    simp

/-- `p p̄` is a multiple of `1`: if `a σ(a) = r` and `b σ(b) = t`, it is `r - α t`. -/
theorem mul_conj (h : ∀ a, ∃ r : R, a * σ a = r • 1) (p : CayleyDickson σ α) :
    ∃ r : R, p * conj σ α p = r • (1 : CayleyDickson σ α) := by
  obtain ⟨r, hr⟩ := h p.1
  obtain ⟨t, ht⟩ := h p.2
  refine ⟨r - α * t, ?_⟩
  ext
  · change p.1 * σ p.1 + α • (-p.2 * σ p.2) = (r - α * t) • (1 : A)
    rw [hr, neg_mul, ht, smul_neg, smul_smul, sub_smul, sub_eq_add_neg]
  · change σ p.1 * -p.2 + σ p.1 * p.2 = (r - α * t) • (0 : A)
    simp

end Unital

end CayleyDickson

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R] [CommMonoid G]
variable (F : UnitCochain G R) (s : G → Rˣ) (hs : s 1 = 1) (α : Rˣ)

/-- The two halves of an element of `R_F̄[G × ℤ/2]`. -/
noncomputable def toCayleyDickson : TwistedGroupAlgebra (F.double s hs α) →+
    CayleyDickson (diag F fun x => (s x : R)) (α : R) :=
  Finsupp.liftAddHom (α := G × C2) (M := R)
    (N := CayleyDickson (diag F fun x => (s x : R)) (α : R)) fun z =>
    { toFun := fun r => if z.2 = 1 then (of F z.1 r, 0) else (0, of F z.1 r)
      map_zero' := by split_ifs <;> ext <;> simp
      map_add' := fun r t => by split_ifs <;> ext <;> simp [of_add] }

@[simp] theorem toCayleyDickson_one (x : G) (r : R) :
    toCayleyDickson F s hs α (of _ (x, 1) r) = (of F x r, 0) := by
  refine (Finsupp.liftAddHom_apply_single _ _ _).trans ?_
  change (if (1 : C2) = 1 then ((of F x r, 0) : _ × _) else (0, of F x r)) = _
  exact if_pos rfl

@[simp] theorem toCayleyDickson_nu (x : G) (r : R) :
    toCayleyDickson F s hs α (of _ (x, nu) r) = (0, of F x r) := by
  refine (Finsupp.liftAddHom_apply_single _ _ _).trans ?_
  change (if nu = 1 then ((of F x r, 0) : _ × _) else (0, of F x r)) = _
  exact if_neg nu_ne_one

/-- The inclusion of one half into `R_F̄[G × ℤ/2]`. -/
noncomputable def half (i : C2) : TwistedGroupAlgebra F →+ TwistedGroupAlgebra (F.double s hs α) :=
  Finsupp.liftAddHom (α := G) (M := R) (N := TwistedGroupAlgebra (F.double s hs α)) fun x =>
    { toFun := fun r => of _ (x, i) r
      map_zero' := of_zero _
      map_add' := of_add _ }

@[simp] theorem half_of (i : C2) (x : G) (r : R) :
    half F s hs α i (of F x r) = of _ (x, i) r := Finsupp.liftAddHom_apply_single _ _ _

/-- **Albuquerque–Majid, Proposition 4.1.** The twisted group algebra of the doubled cochain `F̄` on
`G × ℤ/2` is the Cayley–Dickson algebra of `R_F[G]` with respect to `σ(x) = s(x) x` and `α`. The
statement needs only `s(1) = 1`, not that `σ` is an involution.

Cited result: arxiv-math-9802116v1#proposition:4.1 -/
noncomputable def twistedDoubleEquiv : TwistedGroupAlgebra (F.double s hs α) ≃+*
    CayleyDickson (diag F fun x => (s x : R)) (α : R) where
  toFun := toCayleyDickson F s hs α
  invFun p := half F s hs α 1 p.1 + half F s hs α nu p.2
  left_inv a := by
    induction a using induction_linear with
    | zero => simp
    | add a b ha hb =>
      beta_reduce at ha hb ⊢
      rw [map_add, CayleyDickson.add_fst, CayleyDickson.add_snd, map_add, map_add,
        add_add_add_comm, ha, hb]
    | of z r =>
      obtain ⟨x, i⟩ := z
      rcases C2.cases i with rfl | rfl
      · rw [toCayleyDickson_one]; simp
      · rw [toCayleyDickson_nu]; simp
  right_inv p := by
    have a1 : ∀ a, toCayleyDickson F s hs α (half F s hs α 1 a) = (a, 0) := by
      intro a
      induction a using induction_linear with
      | zero => simp; rfl
      | add a b ha hb => rw [map_add, map_add, ha, hb]; ext <;> simp
      | of x r => rw [half_of, toCayleyDickson_one]
    have a2 : ∀ a, toCayleyDickson F s hs α (half F s hs α nu a) = (0, a) := by
      intro a
      induction a using induction_linear with
      | zero => simp; rfl
      | add a b ha hb => rw [map_add, map_add, ha, hb]; ext <;> simp
      | of x r => rw [half_of, toCayleyDickson_nu]
    rw [map_add, a1, a2]
    ext <;> simp
  map_add' := map_add _
  map_mul' a b := by
    have a1 : ∀ x y : G, (x, (1 : C2)) * (y, 1) = (x * y, 1) := fun _ _ => rfl
    have a2 : ∀ x y : G, (x, nu) * (y, 1) = (x * y, nu) := fun _ _ => rfl
    have a3 : ∀ x y : G, (x, (1 : C2)) * (y, nu) = (x * y, nu) := fun _ _ => rfl
    have a4 : ∀ x y : G, (x, nu) * (y, nu) = (x * y, 1) := fun _ _ => Prod.ext rfl nu_mul_nu
    change toCayleyDickson F s hs α _ = toCayleyDickson F s hs α _ * toCayleyDickson F s hs α _
    induction a using induction_linear with
    | zero => simp
    | add a c ha hc => rw [add_mul, map_add, map_add, ha, hc, add_mul]
    | of z r =>
    induction b using induction_linear with
    | zero => simp
    | add a c ha hc => rw [mul_add, map_add, map_add, ha, hc, mul_add]
    | of w t =>
      obtain ⟨x, i⟩ := z
      obtain ⟨y, j⟩ := w
      rcases C2.cases i with rfl | rfl <;> rcases C2.cases j with rfl | rfl
      · rw [of_mul_of, a1, toCayleyDickson_one, toCayleyDickson_one, toCayleyDickson_one]
        ext1 <;> simp
      · rw [of_mul_of, a3, toCayleyDickson_nu, toCayleyDickson_one, toCayleyDickson_nu]
        ext1
        · simp
        · simp only [CayleyDickson.mul_snd, diag_of, of_mul_of, zero_mul, add_zero, double_one_nu]
          congr 1; push_cast; ring
      · rw [of_mul_of, a2, toCayleyDickson_nu, toCayleyDickson_nu, toCayleyDickson_one]
        ext1
        · simp
        · simp only [CayleyDickson.mul_snd, map_zero, of_mul_of, zero_mul, zero_add, double_nu_one,
            mul_comm y x]
          congr 1; ring
      · rw [of_mul_of, a4, toCayleyDickson_one, toCayleyDickson_nu, toCayleyDickson_nu]
        ext1
        · simp only [CayleyDickson.mul_fst, diag_of, of_mul_of, zero_mul, zero_add, double_nu_nu,
            mul_comm y x, smul_of]
          congr 1; push_cast; ring
        · simp

/-- Under `twistedDoubleEquiv` the diagonal map of the doubled sign is the Cayley–Dickson
conjugation. -/
theorem twistedDoubleEquiv_diag (a : TwistedGroupAlgebra (F.double s hs α)) :
    twistedDoubleEquiv F s hs α (diag _ (fun z => (doubleSign s z : R)) a) =
      CayleyDickson.conj _ _ (twistedDoubleEquiv F s hs α a) := by
  change toCayleyDickson F s hs α _ = CayleyDickson.conj _ _ (toCayleyDickson F s hs α a)
  induction a using induction_linear with
  | zero => simp
  | add a c ha hc => rw [map_add, map_add, ha, hc, map_add, map_add]
  | of z r =>
    obtain ⟨x, i⟩ := z
    rcases C2.cases i with rfl | rfl
    · rw [diag_of, toCayleyDickson_one, toCayleyDickson_one, doubleSign_one]
      ext1 <;> simp
    · rw [diag_of, toCayleyDickson_nu, toCayleyDickson_nu, doubleSign_nu]
      ext1 <;> simp [of_neg]

/-- The isomorphism is `R`-linear. -/
theorem twistedDoubleEquiv_smul (r : R) (a : TwistedGroupAlgebra (F.double s hs α)) :
    twistedDoubleEquiv F s hs α (r • a) = r • twistedDoubleEquiv F s hs α a := by
  change toCayleyDickson F s hs α _ = r • toCayleyDickson F s hs α a
  induction a using induction_linear with
  | zero => simp
  | add a c ha hc => rw [smul_add, map_add, map_add, ha, hc, smul_add]
  | of z t =>
    obtain ⟨x, i⟩ := z
    rcases C2.cases i with rfl | rfl
    · rw [smul_of, toCayleyDickson_one, toCayleyDickson_one, ← smul_of]
      exact Prod.ext rfl (smul_zero r).symm
    · rw [smul_of, toCayleyDickson_nu, toCayleyDickson_nu, ← smul_of]
      exact Prod.ext (smul_zero r).symm rfl

/-- **Albuquerque–Majid, Corollary 4.6.** Let `σ(x) = s(x) x` be an involution of `R_F[G]`. The
Cayley–Dickson algebra `R_F̄[G × ℤ/2]` is associative if and only if `R_F[G]` is associative and
commutative.

Cited result: arxiv-math-9802116v1#corollary:4.6 -/
theorem double_assoc_iff (h : IsInvolution (diag F fun x => (s x : R))) :
    (∀ a b c : TwistedGroupAlgebra (F.double s hs α), a * b * c = a * (b * c)) ↔
      (∀ a b c : TwistedGroupAlgebra F, a * b * c = a * (b * c)) ∧
        ∀ a b : TwistedGroupAlgebra F, a * b = b * a := by
  obtain ⟨h1, h2⟩ := (isInvolution_diag_iff _).1 h
  rw [assoc_iff, assoc_iff, comm_iff]
  refine F.assoc_double_eq_one_iff s hs α (fun x => Units.ext (by simpa using h1 x)) fun x y => ?_
  rw [braid, div_eq_div_iff_mul_eq_mul, Units.ext_iff]
  simp only [Units.val_mul]
  rw [mul_comm, h2]

end TwistedGroupAlgebra
