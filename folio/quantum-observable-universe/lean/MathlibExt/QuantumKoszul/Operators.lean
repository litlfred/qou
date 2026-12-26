import MathlibExt.QuantumKoszul.ExtGroups
import Mathlib.CategoryTheory.Abelian.Projective.Dimension

/-!
# The Koszul complex of three commuting-up-to-`q` operators

The complex of `MathlibExt.QuantumKoszul.Complex` with a module `V` over a ring `E` in place of `E`, and with
`E`-linear operators `B, C, D` of `V` in place of the right multiplications by `b, c, a`:

`B C = C B`, `B D = q D B`, `C D = q D C`.

* `projectiveDimension_lt_four`: if `V` is projective, `B, C, D - l` is a regular sequence of operators, and `M` is the
  quotient of `V` by `B V + C V + (D - l) V`, then `M` has projective dimension at most `3`.
-/

set_option autoImplicit false

open CategoryTheory

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u

variable {R E V : Type*} [CommRing R] [Ring E] [Algebra R E] [AddCommGroup V] [Module E V] [Module R V]
  [IsScalarTower R E V]

/-- `D - r`. -/
def shiftOp (D : V →ₗ[E] V) (r : R) : V →ₗ[E] V := D - r • LinearMap.id

theorem shiftOp_apply (D : V →ₗ[E] V) (r : R) (v : V) : shiftOp D r v = D v - r • v := rfl

/-- Three operators that commute up to `q`, regular in the order `B, C, D - l`. -/
structure OpRegular (q : Rˣ) (l : R) (B C D : V →ₗ[E] V) : Prop where
  bc : ∀ v, B (C v) = C (B v)
  bd : ∀ v, B (D v) = (q : R) • D (B v)
  cd : ∀ v, C (D v) = (q : R) • D (C v)
  reg₁ : ∀ v, B v = 0 → v = 0
  reg₂ : ∀ v w, C v = B w → ∃ z, v = B z
  reg₃ : ∀ v w z, shiftOp D l v = B w + C z → ∃ w' z', v = B w' + C z'

section Maps

variable (q : Rˣ) (l : R) (B C D : V →ₗ[E] V)

/-- `(x, y, z) ↦ B x + C y + (D - l) z`. -/
def o₁ : (V × V × V) →ₗ[E] V := B.coprod (C.coprod (shiftOp D l))

/-- `(x, y, z) ↦ ((D - q l) y - C x, B x + (D - q l) z, - q (B y + C z))`. -/
def o₂ : (V × V × V) →ₗ[E] (V × V × V) where
  toFun v := (shiftOp D (q * l) v.2.1 - C v.1, B v.1 + shiftOp D (q * l) v.2.2, -((q : R) • (B v.2.1 + C v.2.2)))
  map_add' v w := by
    simp only [Prod.fst_add, Prod.snd_add, map_add, smul_add, Prod.mk_add_mk, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩ <;> abel
  map_smul' e v := by
    simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, Prod.smul_mk, smul_sub, smul_add, smul_neg,
      smul_comm e (q : R)]

/-- `w ↦ ((D - q² l) w, q C w, - q B w)`. -/
def o₃ : V →ₗ[E] (V × V × V) where
  toFun w := (shiftOp D (q * (q * l)) w, (q : R) • C w, -((q : R) • B w))
  map_add' v w := by
    simp only [map_add, smul_add, Prod.mk_add_mk, Prod.mk.injEq, true_and]; abel
  map_smul' e v := by
    simp only [map_smul, RingHom.id_apply, Prod.smul_mk, smul_neg, smul_comm e (q : R)]

theorem o₁_apply (v : V × V × V) : o₁ l B C D v = B v.1 + (C v.2.1 + shiftOp D l v.2.2) := rfl

end Maps

variable {q : Rˣ} {l : R} {B C D : V →ₗ[E] V}

/-- `B (D - q r) = q (D - r) B`. -/
theorem shiftOp_comm (h : ∀ v, B (D v) = (q : R) • D (B v)) (r : R) (v : V) :
    B (shiftOp D (q * r) v) = (q : R) • shiftOp D r (B v) := by
  rw [shiftOp_apply, shiftOp_apply, map_sub, h, LinearMap.map_smul_of_tower, smul_sub, smul_smul]

theorem unit_smul_eq_zero' {q : Rˣ} {x : V} (h : (q : R) • x = 0) : x = 0 := by
  rw [← one_smul R x, ← Units.inv_mul q, mul_smul, h, smul_zero]

theorem o₂_o₃ (h : OpRegular q l B C D) (w : V) : o₂ q l B C D (o₃ q l B C D w) = 0 := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · change shiftOp D (q * l) ((q : R) • C w) - C (shiftOp D (q * (q * l)) w) = 0
    rw [shiftOp_comm h.cd, LinearMap.map_smul_of_tower, sub_self]
  · change B (shiftOp D (q * (q * l)) w) + shiftOp D (q * l) (-((q : R) • B w)) = 0
    rw [shiftOp_comm h.bd, map_neg, LinearMap.map_smul_of_tower, add_neg_cancel]
  · change -((q : R) • (B ((q : R) • C w) + C (-((q : R) • B w)))) = 0
    rw [map_neg, LinearMap.map_smul_of_tower, LinearMap.map_smul_of_tower, h.bc, add_neg_cancel, smul_zero, neg_zero]

theorem o₁_o₂ (h : OpRegular q l B C D) (v : V × V × V) : o₁ l B C D (o₂ q l B C D v) = 0 := by
  change B (shiftOp D (q * l) v.2.1 - C v.1) + (C (B v.1 + shiftOp D (q * l) v.2.2) +
    shiftOp D l (-((q : R) • (B v.2.1 + C v.2.2)))) = 0
  rw [map_sub, map_add, shiftOp_comm h.bd, shiftOp_comm h.cd, map_neg, LinearMap.map_smul_of_tower, map_add, smul_add,
    h.bc]
  abel

theorem o₃_injective (h : OpRegular q l B C D) : Function.Injective (o₃ q l B C D) :=
  (injective_iff_map_eq_zero _).2 fun w hw => h.reg₁ w (unit_smul_eq_zero' (q := q)
    (neg_eq_zero.1 (congrArg (fun v => v.2.2) hw)))

theorem op_exact₂ (h : OpRegular q l B C D) (v : V × V × V) (hv : o₂ q l B C D v = 0) :
    ∃ w, o₃ q l B C D w = v := by
  have h3 : B v.2.1 + C v.2.2 = 0 := unit_smul_eq_zero' (q := q) (neg_eq_zero.1 (congrArg (fun v => v.2.2) hv))
  obtain ⟨w, hw⟩ := h.reg₂ v.2.2 (-v.2.1) (by rw [map_neg]; exact eq_neg_of_add_eq_zero_right h3)
  have hy : v.2.1 = -(C w) := by
    refine eq_neg_of_add_eq_zero_left (h.reg₁ _ ?_)
    rw [map_add, h.bc, ← hw, h3]
  refine ⟨-(((q⁻¹ : Rˣ) : R) • w), ?_⟩
  have hq : ∀ x : V, (q : R) • ((q⁻¹ : Rˣ) : R) • x = x := fun x => by rw [smul_smul, Units.mul_inv, one_smul]
  set u := o₃ q l B C D (-(((q⁻¹ : Rˣ) : R) • w)) with hu
  have hu1 : u.2.1 = v.2.1 := by
    change (q : R) • C (-(((q⁻¹ : Rˣ) : R) • w)) = _
    rw [map_neg, LinearMap.map_smul_of_tower, smul_neg, hq, hy]
  have hu2 : u.2.2 = v.2.2 := by
    change -((q : R) • B (-(((q⁻¹ : Rˣ) : R) • w))) = _
    rw [map_neg, LinearMap.map_smul_of_tower, smul_neg, hq, neg_neg, hw]
  have h0 : o₂ q l B C D (u - v) = 0 := by rw [map_sub, hv, hu, o₂_o₃ h, sub_zero]
  have h1 : B (u - v).1 + shiftOp D (q * l) (u - v).2.2 = 0 := congrArg (fun v => v.2.1) h0
  rw [Prod.snd_sub, Prod.snd_sub, hu2, sub_self, map_zero, add_zero] at h1
  exact Prod.ext (sub_eq_zero.1 (h.reg₁ _ h1)) (Prod.ext hu1 hu2)

theorem op_exact₁ (h : OpRegular q l B C D) (v : V × V × V) (hv : o₁ l B C D v = 0) :
    ∃ w, o₂ q l B C D w = v := by
  have hv' : B v.1 + (C v.2.1 + shiftOp D l v.2.2) = 0 := hv
  have hq : ∀ x : V, (q : R) • ((q⁻¹ : Rˣ) : R) • x = x := fun x => by rw [smul_smul, Units.mul_inv, one_smul]
  obtain ⟨y, z, hyz⟩ := h.reg₃ v.2.2 (-v.1) (-v.2.1) (by
    rw [map_neg, map_neg, ← neg_add]; exact eq_neg_of_add_eq_zero_right (by rw [add_assoc]; exact hv'))
  set p : V × V × V := (0, -(((q⁻¹ : Rˣ) : R) • y), -(((q⁻¹ : Rˣ) : R) • z)) with hp
  have hp3 : (o₂ q l B C D p).2.2 = v.2.2 := by
    change -((q : R) • (B (-(((q⁻¹ : Rˣ) : R) • y)) + C (-(((q⁻¹ : Rˣ) : R) • z)))) = _
    rw [map_neg, map_neg, LinearMap.map_smul_of_tower, LinearMap.map_smul_of_tower, ← neg_add, ← smul_add, smul_neg,
      neg_neg, hq, hyz]
  set r := v - o₂ q l B C D p with hrr
  have hr3 : r.2.2 = 0 := by rw [hrr, Prod.snd_sub, Prod.snd_sub, hp3, sub_self]
  have h0 : B r.1 + (C r.2.1 + shiftOp D l r.2.2) = 0 := by
    change o₁ l B C D r = 0
    rw [hrr, map_sub, hv, o₁_o₂ h, sub_zero]
  rw [hr3, map_zero, add_zero] at h0
  obtain ⟨u, hu⟩ := h.reg₂ r.2.1 (-r.1) (by rw [map_neg]; exact eq_neg_of_add_eq_zero_right h0)
  have hr1 : r.1 = -(C u) := by
    refine eq_neg_of_add_eq_zero_left (h.reg₁ _ ?_)
    rw [map_add, h.bc, ← hu, h0]
  refine ⟨(u, 0, 0) + p, ?_⟩
  rw [map_add, ← eq_sub_iff_add_eq, ← hrr]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · change shiftOp D (q * l) 0 - C u = _
    rw [map_zero, zero_sub, hr1]
  · change B u + shiftOp D (q * l) 0 = _
    rw [map_zero, add_zero, hu]
  · change -((q : R) • (B 0 + C 0)) = _
    rw [map_zero, map_zero, add_zero, smul_zero, neg_zero, hr3]

/-- **A module with a Koszul resolution by a projective module has projective dimension at most `3`.** -/
theorem projectiveDimension_lt_four {E V M : Type u} [Ring E] [Algebra R E] [AddCommGroup V] [Module E V] [Module R V]
    [IsScalarTower R E V] [Module.Projective E V] [AddCommGroup M] [Module E M] {q : Rˣ} {l : R} {B C D : V →ₗ[E] V}
    (h : OpRegular q l B C D) (aug : V →ₗ[E] M) (hs : Function.Surjective aug)
    (hk : ∀ v, aug v = 0 ↔ ∃ w, o₁ l B C D w = v) : HasProjectiveDimensionLT (ModuleCat.of E M) 4 := by
  let g₁ : (V × V × V) →ₗ[E] LinearMap.ker aug := (o₁ l B C D).codRestrict _ fun w => (hk _).2 ⟨w, rfl⟩
  let g₂ : (V × V × V) →ₗ[E] LinearMap.ker (o₁ l B C D) := (o₂ q l B C D).codRestrict _ (o₁_o₂ h)
  have s₁ : (seq (LinearMap.ker aug).subtype aug fun x => x.2).ShortExact :=
    seq_shortExact _ _ _ Subtype.val_injective hs fun y hy => ⟨⟨y, hy⟩, rfl⟩
  have s₂ : (seq (LinearMap.ker (o₁ l B C D)).subtype g₁ fun x => Subtype.ext x.2).ShortExact :=
    seq_shortExact _ _ _ Subtype.val_injective
      (fun y => by obtain ⟨v, hv⟩ := (hk y.1).1 y.2; exact ⟨v, Subtype.ext hv⟩)
      fun y hy => ⟨⟨y, congrArg Subtype.val hy⟩, rfl⟩
  have s₃ : (seq (o₃ q l B C D) g₂ fun x => Subtype.ext (o₂_o₃ h x)).ShortExact :=
    seq_shortExact _ _ _ (o₃_injective h)
      (fun y => by obtain ⟨v, hv⟩ := op_exact₁ h y.1 y.2; exact ⟨v, Subtype.ext hv⟩)
      fun y hy => op_exact₂ h y (congrArg Subtype.val hy)
  haveI : Projective (ModuleCat.of E V) := (IsProjective.iff_projective V).1 inferInstance
  haveI : Projective (ModuleCat.of E (V × V × V)) := (IsProjective.iff_projective (V × V × V)).1 inferInstance
  have p₁ : HasProjectiveDimensionLT (ModuleCat.of E V) 1 := inferInstance
  have p₃ : ∀ k, HasProjectiveDimensionLT (ModuleCat.of E (V × V × V)) (1 + k) := fun k => inferInstance
  have k₂ : HasProjectiveDimensionLT (ModuleCat.of E (LinearMap.ker (o₁ l B C D))) 2 :=
    s₃.hasProjectiveDimensionLT_X₃ 1 p₁ (p₃ 1)
  have k₁ : HasProjectiveDimensionLT (ModuleCat.of E (LinearMap.ker aug)) 3 :=
    s₂.hasProjectiveDimensionLT_X₃ 2 k₂ (p₃ 2)
  exact s₁.hasProjectiveDimensionLT_X₃ 3 k₁ (inferInstanceAs (HasProjectiveDimensionLT (ModuleCat.of E V) (1 + 3)))

end MathlibExt.QuantumKoszul
