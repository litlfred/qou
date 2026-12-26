/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.LiftingDescent.UqSl2Bialgebra

/-!
# The invariant bilinear forms on the plane of `U_q(sl₂)`

Over a commutative ring `R` and for any scalar `c` in `EF − FE = c (K − K⁻¹)`, the algebra acts on `V = R u ⊕ R v` by
`K u = q u`, `K v = q⁻¹ v`, `F u = v`, `F v = 0`, `E u = 0`, `E v = c (q − q⁻¹) u`. A bilinear form on `V` is
invariant if `β(x · w) = ε(x) β(w)` for every `x` and every `w ∈ V ⊗ V`, where `x` acts through the coproduct.

* `invariant_iff`: `β` is invariant iff `β(v, v) = 0`, `β(v, u) = −q⁻¹ β(u, v)` and `(q² − 1) β(u, u) = 0`.
* `invariant_iff_smul_eps`: every invariant form is a multiple of `ε(u, v) = 1`, `ε(v, u) = −q⁻¹` iff `q² − 1` is not
  a zero divisor.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.UqSl2

open TensorProduct

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-- A subalgebra that contains the generators is everything. -/
theorem eq_top_of_mem {S : Subalgebra R (Uq q c)} (hE : E q c ∈ S) (hF : F q c ∈ S) (hK : K q c ∈ S)
    (hKi : Kinv q c ∈ S) (z : Uq q c) : z ∈ S := by
  let φ : Uq q c →ₐ[R] S := lift q c ⟨_, hE⟩ ⟨_, hF⟩ ⟨_, hK⟩ ⟨_, hKi⟩ (Subtype.ext (K_Kinv q c))
    (Subtype.ext (Kinv_K q c)) (Subtype.ext (K_E q c)) (Subtype.ext (K_F q c)) (Subtype.ext (E_F q c))
  have h : S.val.comp φ = AlgHom.id R _ := hom_ext q c
    (by change (φ (E q c)).1 = _; rw [lift_E]; rfl) (by change (φ (F q c)).1 = _; rw [lift_F]; rfl)
    (by change (φ (K q c)).1 = _; rw [lift_K]; rfl) (by change (φ (Kinv q c)).1 = _; rw [lift_Kinv]; rfl)
  have h2 : (φ z : Uq q c) = z := AlgHom.congr_fun h z
  exact h2 ▸ (φ z).2

/-- `q` and `q⁻¹` in `R`. -/
abbrev qi : R := ((q⁻¹ : Rˣ) : R)

/-- The operators of `E`, `F` and of the two scalings on `R u ⊕ R v`. -/
def opE : Module.End R (R × R) := (c * ((q : R) - qi q)) • (LinearMap.inl R R R ∘ₗ LinearMap.snd R R R)
def opF : Module.End R (R × R) := LinearMap.inr R R R ∘ₗ LinearMap.fst R R R
def opK (s : Rˣ) : Module.End R (R × R) := LinearMap.prodMap ((s : R) • LinearMap.id) (((s⁻¹ : Rˣ) : R) • LinearMap.id)

theorem opE_apply (x : R × R) : opE q c x = (c * ((q : R) - qi q) * x.2, 0) := by simp [opE]
theorem opF_apply (x : R × R) : opF x = (0, x.1) := by simp [opF]
theorem opK_apply (s : Rˣ) (x : R × R) : opK s x = ((s : R) * x.1, ((s⁻¹ : Rˣ) : R) * x.2) := by simp [opK]

/-- The plane. -/
def plane : Uq q c →ₐ[R] Module.End R (R × R) :=
  lift q c (opE q c) opF (opK q) (opK q⁻¹)
    (LinearMap.ext fun x => by simp [opK_apply, ← mul_assoc])
    (LinearMap.ext fun x => by simp [opK_apply, ← mul_assoc])
    (LinearMap.ext fun x => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, opK_apply, opE_apply, Prod.smul_mk, smul_eq_mul, mul_zero,
        Prod.mk.injEq, and_true, q2, pow_two, Units.val_mul]
      linear_combination -(c * ((q : R) - qi q) * q * x.2) * q.mul_inv)
    (LinearMap.ext fun x => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, opK_apply, opF_apply, Prod.smul_mk, smul_eq_mul, mul_zero,
        Prod.mk.injEq, true_and, q2i, pow_two, mul_inv, Units.val_mul]
      linear_combination -(qi q * x.1) * q.mul_inv)
    (LinearMap.ext fun x => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.sub_apply, opK_apply,
        opF_apply, opE_apply, Prod.smul_mk, smul_eq_mul, inv_inv, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.mk.injEq]
      constructor <;> ring)

/-- The action on `V ⊗ V` through the coproduct. -/
def planeTwo : Uq q c →ₐ[R] Module.End R ((R × R) ⊗[R] (R × R)) :=
  (Module.endTensorEndAlgHom (R := R) (S := R) (A := R) (M := R × R) (N := R × R)).comp
    ((Algebra.TensorProduct.map (plane q c) (plane q c)).comp (comul q c))

/-- Invariance of a bilinear form. -/
def Invariant (β : (R × R) ⊗[R] (R × R) →ₗ[R] R) : Prop :=
  ∀ (x : Uq q c) (w : (R × R) ⊗[R] (R × R)), β (planeTwo q c x w) = counit q c x * β w

variable {q c}

/-- Invariance is tested on the four generators. -/
theorem invariant_of_gen {β : (R × R) ⊗[R] (R × R) →ₗ[R] R}
    (h : ∀ x ∈ ({E q c, F q c, K q c, Kinv q c} : Set (Uq q c)), ∀ w, β (planeTwo q c x w) = counit q c x * β w) :
    Invariant q c β := by
  let S : Subalgebra R (Uq q c) :=
    { carrier := {x | ∀ w, β (planeTwo q c x w) = counit q c x * β w}
      mul_mem' := fun {x y} hx hy w => by
        rw [map_mul, Module.End.mul_apply, hx, hy, map_mul, mul_assoc]
      add_mem' := fun {x y} hx hy w => by
        rw [map_add, LinearMap.add_apply, map_add, hx, hy, map_add, add_mul]
      algebraMap_mem' := fun r w => by
        rw [AlgHom.commutes, AlgHom.commutes, Module.algebraMap_end_apply, map_smul]; rfl }
  exact fun x => eq_top_of_mem q c (S := S) (h _ (by simp)) (h _ (by simp)) (h _ (by simp)) (h _ (by simp)) x

theorem ext_plane {M : Type*} [AddCommMonoid M] [Module R M] {f g : (R × R) ⊗[R] (R × R) →ₗ[R] M}
    (h1 : f ((1, 0) ⊗ₜ (1, 0)) = g ((1, 0) ⊗ₜ (1, 0))) (h2 : f ((1, 0) ⊗ₜ (0, 1)) = g ((1, 0) ⊗ₜ (0, 1)))
    (h3 : f ((0, 1) ⊗ₜ (1, 0)) = g ((0, 1) ⊗ₜ (1, 0))) (h4 : f ((0, 1) ⊗ₜ (0, 1)) = g ((0, 1) ⊗ₜ (0, 1))) :
    f = g := by
  refine TensorProduct.ext' fun x y => ?_
  have hx : x = x.1 • (1, 0) + x.2 • ((0, 1) : R × R) := by ext <;> simp
  have hy : y = y.1 • (1, 0) + y.2 • ((0, 1) : R × R) := by ext <;> simp
  rw [hx, hy]
  simp only [add_tmul, tmul_add, ← smul_tmul', tmul_smul, map_add, map_smul, h1, h2, h3, h4]

theorem planeTwo_E (x y : R × R) :
    planeTwo q c (E q c) (x ⊗ₜ y) = opE q c x ⊗ₜ opK q y + x ⊗ₜ opE q c y := by
  simp [planeTwo, plane]; rfl
theorem planeTwo_F (x y : R × R) :
    planeTwo q c (F q c) (x ⊗ₜ y) = opF x ⊗ₜ y + opK q⁻¹ x ⊗ₜ opF y := by
  simp [planeTwo, plane]; rfl
theorem planeTwo_K (x y : R × R) : planeTwo q c (K q c) (x ⊗ₜ y) = opK q x ⊗ₜ opK q y := by
  simp [planeTwo, plane]; rfl
theorem planeTwo_Kinv (x y : R × R) : planeTwo q c (Kinv q c) (x ⊗ₜ y) = opK q⁻¹ x ⊗ₜ opK q⁻¹ y := by
  simp [planeTwo, plane]; rfl

/-- A bilinear form in coordinates. -/
theorem form_apply (β : (R × R) ⊗[R] (R × R) →ₗ[R] R) (x y : R × R) : β (x ⊗ₜ y) =
    x.1 * y.1 * β ((1, 0) ⊗ₜ (1, 0)) + x.1 * y.2 * β ((1, 0) ⊗ₜ (0, 1)) +
      x.2 * y.1 * β ((0, 1) ⊗ₜ (1, 0)) + x.2 * y.2 * β ((0, 1) ⊗ₜ (0, 1)) := by
  have hx : x = x.1 • (1, 0) + x.2 • ((0, 1) : R × R) := by ext <;> simp
  have hy : y = y.1 • (1, 0) + y.2 • ((0, 1) : R × R) := by ext <;> simp
  conv_lhs => rw [hx, hy]
  simp only [add_tmul, tmul_add, ← smul_tmul', tmul_smul, map_add, map_smul, smul_eq_mul]
  ring

/-- The invariant forms, exactly. -/
theorem invariant_iff (β : (R × R) ⊗[R] (R × R) →ₗ[R] R) :
    Invariant q c β ↔ β ((0, 1) ⊗ₜ (0, 1)) = 0 ∧ β ((0, 1) ⊗ₜ (1, 0)) = -(qi q) * β ((1, 0) ⊗ₜ (0, 1)) ∧
      ((q : R) ^ 2 - 1) * β ((1, 0) ⊗ₜ (1, 0)) = 0 := by
  have hq : (q : R) * qi q = 1 := q.mul_inv
  have hβ := form_apply β
  generalize β ((1, 0) ⊗ₜ (1, 0)) = a at *
  generalize β ((1, 0) ⊗ₜ (0, 1)) = b at *
  generalize β ((0, 1) ⊗ₜ (1, 0)) = e at *
  generalize β ((0, 1) ⊗ₜ (0, 1)) = d at *
  constructor
  · intro h
    have f1 := h (F q c) ((1, 0) ⊗ₜ (1, 0))
    have f2 := h (F q c) ((1, 0) ⊗ₜ (0, 1))
    have k1 := h (K q c) ((1, 0) ⊗ₜ (1, 0))
    rw [planeTwo_F, counit_F, zero_mul, map_add, hβ, hβ] at f1 f2
    rw [planeTwo_K, counit_K, hβ, hβ] at k1
    simp only [opF_apply, opK_apply, inv_inv, mul_one, mul_zero, one_mul, zero_mul, add_zero, zero_add] at f1 f2 k1
    exact ⟨f2, by linear_combination f1, by linear_combination k1⟩
  · rintro ⟨rfl, rfl, h3⟩
    refine invariant_of_gen fun x hx => ?_
    suffices h : β ∘ₗ planeTwo q c x = counit q c x • β from fun w => LinearMap.congr_fun h w
    refine TensorProduct.ext' fun v w => ?_
    rw [LinearMap.comp_apply, LinearMap.smul_apply, smul_eq_mul]
    have h4 : (qi q) ^ 2 * a = a := by linear_combination -(qi q) ^ 2 * h3 + a * ((q : R) * qi q + 1) * hq
    rcases hx with rfl | rfl | rfl | rfl
    · rw [planeTwo_E, counit_E, map_add, hβ, hβ, hβ]
      simp only [opE_apply, opK_apply]
      linear_combination c * ((q : R) * v.2 * w.1 + v.1 * w.2) * (qi q * h3 - (q : R) * a * hq)
    · rw [planeTwo_F, counit_F, map_add, hβ, hβ, hβ]
      simp only [opF_apply, opK_apply, inv_inv]
      ring
    · rw [planeTwo_K, counit_K, hβ, hβ]
      simp only [opK_apply]
      linear_combination (v.1 * w.1) * h3 + (v.1 * w.2 * b - qi q * v.2 * w.1 * b) * hq
    · rw [planeTwo_Kinv, counit_Kinv, hβ, hβ]
      simp only [opK_apply, inv_inv]
      linear_combination (v.1 * w.1) * h4 + (v.1 * w.2 * b - qi q * v.2 * w.1 * b) * hq

/-- The `q`-antisymmetric form `ε(u, v) = 1`, `ε(v, u) = −q⁻¹`, `ε(u, u) = ε(v, v) = 0`. -/
def eps (q : Rˣ) : (R × R) ⊗[R] (R × R) →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.fst R R R) (LinearMap.snd R R R) -
    qi q • (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.snd R R R) (LinearMap.fst R R R))

theorem eps_apply (x y : R × R) : eps q (x ⊗ₜ y) = x.1 * y.2 - qi q * (x.2 * y.1) := by simp [eps]

/-- `ε` is invariant, over every commutative ring. -/
theorem eps_invariant : Invariant q c (eps q) := by
  refine (invariant_iff _).2 ⟨?_, ?_, ?_⟩ <;> simp only [eps_apply] <;> ring

/-- The invariant forms are the multiples of `ε` exactly when `q² − 1` is not a zero divisor. -/
theorem invariant_iff_smul_eps : (∀ β : (R × R) ⊗[R] (R × R) →ₗ[R] R, Invariant q c β ↔ ∃ r : R, β = r • eps q) ↔
    ∀ a : R, ((q : R) ^ 2 - 1) * a = 0 → a = 0 := by
  constructor
  · intro h a ha
    let β : (R × R) ⊗[R] (R × R) →ₗ[R] R :=
      a • (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.fst R R R) (LinearMap.fst R R R))
    have hβ : ∀ x y, β (x ⊗ₜ y) = a * (x.1 * y.1) := fun x y => by simp [β]
    obtain ⟨r, hr⟩ := (h β).1 ((invariant_iff β).2 ⟨by simp [hβ], by simp [hβ], by simpa [hβ] using ha⟩)
    have h1 := LinearMap.congr_fun hr ((1, 0) ⊗ₜ (1, 0))
    simpa [hβ, eps_apply] using h1
  · intro h β
    constructor
    · intro hβ
      obtain ⟨h1, h2, h3⟩ := (invariant_iff β).1 hβ
      refine ⟨β ((1, 0) ⊗ₜ (0, 1)), TensorProduct.ext' fun x y => ?_⟩
      rw [LinearMap.smul_apply, eps_apply, form_apply β, h1, h2, h _ h3, smul_eq_mul]
      ring
    · rintro ⟨r, rfl⟩ x w
      rw [LinearMap.smul_apply, LinearMap.smul_apply, eps_invariant x w, smul_eq_mul, smul_eq_mul]
      ring

/-- **The invariant forms on the plane.** -/
theorem plane_invariant_forms :
    (∀ β : (R × R) ⊗[R] (R × R) →ₗ[R] R, Invariant q c β ↔ β ((0, 1) ⊗ₜ (0, 1)) = 0 ∧
      β ((0, 1) ⊗ₜ (1, 0)) = -(qi q) * β ((1, 0) ⊗ₜ (0, 1)) ∧ ((q : R) ^ 2 - 1) * β ((1, 0) ⊗ₜ (1, 0)) = 0) ∧
    Invariant q c (eps q) ∧
    ((∀ β : (R × R) ⊗[R] (R × R) →ₗ[R] R, Invariant q c β ↔ ∃ r : R, β = r • eps q) ↔
      ∀ a : R, ((q : R) ^ 2 - 1) * a = 0 → a = 0) :=
  ⟨invariant_iff, eps_invariant, invariant_iff_smul_eps⟩

end QOU.UqSl2
