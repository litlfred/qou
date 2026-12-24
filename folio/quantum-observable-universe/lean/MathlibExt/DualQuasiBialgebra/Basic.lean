import MathlibExt.DualQuasiBialgebra.Coinner

/-!
# Dual quasi-bialgebras and their twists

A dual quasi-bialgebra over a commutative ring `R` is a coalgebra `H` with a product and a unit that
are coalgebra maps, where the product is associative up to conjugation by an invertible 3-cocycle
`φ : H ⊗ H ⊗ H → R`. An invertible functional `F : H ⊗ H → R` with `F(a, 1) = F(1, a) = ε(a)`
twists `H` to a dual quasi-bialgebra `H_F` with the same coalgebra (`DualQuasiBialgebra.twist`).

The statement about the product is that its two bracketings, as coalgebra maps `H ⊗ H ⊗ H → H`,
differ by the coinner automorphism of `φ`. So the axioms for `H_F` are identities in the group of
invertible functionals on `H ⊗ H ⊗ H` and `H ⊗ H ⊗ H ⊗ H`.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2, equations
(1), (2) and (8) (arXiv:math/9802116). The twist is due to Drinfeld.
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit coassoc_apply rTensor_counit_comul lTensor_counit_comul)

namespace DualQuasiBialgebra

section Maps

variable {R C D E K C' D' : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup E] [Module R E] [Coalgebra R E]
  [AddCommGroup K] [Module R K] [Coalgebra R K]
  [AddCommGroup C'] [Module R C'] [Coalgebra R C'] [AddCommGroup D'] [Module R D'] [Coalgebra R D']

/-- The tensor product of two coalgebra maps. -/
noncomputable abbrev tmap (f : C →ₗc[R] C') (g : D →ₗc[R] D') : C ⊗[R] D →ₗc[R] C' ⊗[R] D' :=
  Coalgebra.TensorProduct.map f g

/-- The associator `a ⊗ (b ⊗ c) ↦ (a ⊗ b) ⊗ c`, as a coalgebra map. -/
noncomputable def assocInv (R C D E : Type*) [CommRing R] [AddCommGroup C] [Module R C]
    [Coalgebra R C] [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup E] [Module R E]
    [Coalgebra R E] : C ⊗[R] (D ⊗[R] E) →ₗc[R] (C ⊗[R] D) ⊗[R] E :=
  ((Coalgebra.TensorProduct.assoc R R C D E).symm : C ⊗[R] (D ⊗[R] E) →ₗc[R] (C ⊗[R] D) ⊗[R] E)

@[simp] theorem assocInv_tmul (c : C) (d : D) (e : E) :
    assocInv R C D E (c ⊗ₜ (d ⊗ₜ e)) = (c ⊗ₜ d) ⊗ₜ e := rfl

theorem hom_ext₂ {f g : C ⊗[R] D →ₗc[R] K} (h : ∀ c d, f (c ⊗ₜ d) = g (c ⊗ₜ d)) : f = g :=
  CoalgHom.coe_linearMap_injective (TensorProduct.ext' h)

theorem hom_ext₃ {f g : C ⊗[R] (D ⊗[R] E) →ₗc[R] K}
    (h : ∀ c d e, f (c ⊗ₜ (d ⊗ₜ e)) = g (c ⊗ₜ (d ⊗ₜ e))) : f = g :=
  CoalgHom.coe_linearMap_injective (TensorProduct.ext_threefold' h)

/-- `a ⊗ b ↦ ε(a) b`. -/
noncomputable def dropL (R C D : Type*) [CommRing R] [AddCommGroup C] [Module R C]
    [Coalgebra R C] [AddCommGroup D] [Module R D] [Coalgebra R D] : C ⊗[R] D →ₗc[R] D :=
  (Coalgebra.TensorProduct.lid R D : R ⊗[R] D →ₗc[R] D).comp
    (tmap (Coalgebra.counitCoalgHom R C) (CoalgHom.id R D))

/-- `a ⊗ b ↦ ε(b) a`. -/
noncomputable def dropR (R C D : Type*) [CommRing R] [AddCommGroup C] [Module R C]
    [Coalgebra R C] [AddCommGroup D] [Module R D] [Coalgebra R D] : C ⊗[R] D →ₗc[R] C :=
  (Coalgebra.TensorProduct.rid R R C : C ⊗[R] R →ₗc[R] C).comp
    (tmap (CoalgHom.id R C) (Coalgebra.counitCoalgHom R D))

@[simp] theorem dropL_tmul (c : C) (d : D) : dropL R C D (c ⊗ₜ d) = counit (R := R) c • d := rfl
@[simp] theorem dropR_tmul (c : C) (d : D) : dropR R C D (c ⊗ₜ d) = counit (R := R) d • c := rfl

theorem dropL_tmap (f : C →ₗc[R] C') (g : D →ₗc[R] D') :
    (dropL R C' D').comp (tmap f g) = g.comp (dropL R C D) :=
  hom_ext₂ fun c d => by
    change counit (R := R) (f c) • g d = g (counit (R := R) c • d)
    rw [CoalgHomClass.counit_comp_apply, map_smul]

theorem dropR_tmap (f : C →ₗc[R] C') (g : D →ₗc[R] D') :
    (dropR R C' D').comp (tmap f g) = f.comp (dropR R C D) :=
  hom_ext₂ fun c d => by
    change counit (R := R) (g d) • f c = f (counit (R := R) d • c)
    rw [CoalgHomClass.counit_comp_apply, map_smul]

theorem actR_tmul (f : Functional R C) (g : Functional R D) (h : Functional R (C ⊗[R] D))
    (hh : ∀ c d, h (c ⊗ₜ d) = f c * g d) : actR h = TensorProduct.map (actR f) (actR g) := by
  refine TensorProduct.ext' fun c d => ?_
  rw [actR_apply, TensorProduct.comul_tmul, TensorProduct.map_tmul, actR_apply, actR_apply]
  generalize (comul (R := R) c) = s
  generalize (comul (R := R) d) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
  | tmul d₁ d₂ =>
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul c₁ c₂ =>
      change h (c₂ ⊗ₜ d₂) • (c₁ ⊗ₜ[R] d₁) = (f c₂ • c₁) ⊗ₜ[R] (g d₂ • d₁)
      rw [hh, TensorProduct.smul_tmul_smul]

theorem actL_tmul (f : Functional R C) (g : Functional R D) (h : Functional R (C ⊗[R] D))
    (hh : ∀ c d, h (c ⊗ₜ d) = f c * g d) : actL h = TensorProduct.map (actL f) (actL g) := by
  refine TensorProduct.ext' fun c d => ?_
  rw [actL_apply, TensorProduct.comul_tmul, TensorProduct.map_tmul, actL_apply, actL_apply]
  generalize (comul (R := R) c) = s
  generalize (comul (R := R) d) = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
  | tmul d₁ d₂ =>
    induction s with
    | zero => simp
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul c₁ c₂ =>
      change h (c₁ ⊗ₜ d₁) • (c₂ ⊗ₜ[R] d₂) = (f c₁ • c₂) ⊗ₜ[R] (g d₁ • d₂)
      rw [hh, TensorProduct.smul_tmul_smul]

theorem dropL_apply_tmul (w : Functional R D) (c : C) (d : D) :
    pull (dropL R C D) w (c ⊗ₜ d) = (1 : Functional R C) c * w d := by
  rw [pull_apply, dropL_tmul, map_smul]; rfl

theorem dropR_apply_tmul (w : Functional R C) (c : C) (d : D) :
    pull (dropR R C D) w (c ⊗ₜ d) = w c * (1 : Functional R D) d := by
  rw [pull_apply, dropR_tmul, map_smul, mul_comm]; rfl

theorem actR_dropL (w : Functional R D) :
    actR (pull (dropL R C D) w) = TensorProduct.map LinearMap.id (actR w) := by
  rw [actR_tmul _ _ _ (dropL_apply_tmul w), actR_one]

theorem actL_dropL (w : Functional R D) :
    actL (pull (dropL R C D) w) = TensorProduct.map LinearMap.id (actL w) := by
  rw [actL_tmul _ _ _ (dropL_apply_tmul w), actL_one]

theorem actR_dropR (w : Functional R C) :
    actR (pull (dropR R C D) w) = TensorProduct.map (actR w) LinearMap.id := by
  rw [actR_tmul _ _ _ (dropR_apply_tmul w), actR_one]

theorem actL_dropR (w : Functional R C) :
    actL (pull (dropR R C D) w) = TensorProduct.map (actL w) LinearMap.id := by
  rw [actL_tmul _ _ _ (dropR_apply_tmul w), actL_one]

theorem tmap_id_coinner (w : (Functional R D)ˣ) :
    tmap (CoalgHom.id R C) (coinner w) = coinner (pullUnits (dropL R C D) w) :=
  hom_ext₂ fun c d => by
    rw [coinner_apply]
    change c ⊗ₜ coinner w d = actL (pull (dropL R C D) _) (actR (pull (dropL R C D) _) _)
    rw [actR_dropL, actL_dropL]
    rfl

theorem tmap_coinner_id (w : (Functional R C)ˣ) :
    tmap (coinner w) (CoalgHom.id R D) = coinner (pullUnits (dropR R C D) w) :=
  hom_ext₂ fun c d => by
    rw [coinner_apply]
    change coinner w c ⊗ₜ d = actL (pull (dropR R C D) _) (actR (pull (dropR R C D) _) _)
    rw [actR_dropR, actL_dropR]
    rfl

/-- Functionals that depend on different tensor factors commute. -/
theorem pullUnits_drop_commute (u : (Functional R C)ˣ) (v : (Functional R D)ˣ) :
    pullUnits (dropR R C D) u * pullUnits (dropL R C D) v =
      pullUnits (dropL R C D) v * pullUnits (dropR R C D) u := by
  refine Units.ext (Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' fun c d => ?_)))
  change (pull (dropR R C D) u.1 * pull (dropL R C D) v.1) (c ⊗ₜ d) =
    (pull (dropL R C D) v.1 * pull (dropR R C D) u.1) (c ⊗ₜ d)
  have h : (1 : Functional R C) (actL u.1 c) = u.1 c := by rw [← mul_eq_actL, mul_one]
  have h' : (1 : Functional R D) (actL v.1 d) = v.1 d := by rw [← mul_eq_actL, mul_one]
  rw [mul_eq_actL, mul_eq_actL, actL_dropR, actL_dropL, TensorProduct.map_tmul,
    TensorProduct.map_tmul, LinearMap.id_apply, LinearMap.id_apply, dropL_apply_tmul,
    dropR_apply_tmul, h, h']

end Maps

/-! ### The structure -/

section Definition

variable {R H : Type*} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

/-- `a ⊗ b ⊗ c ↦ a ⊗ m(b ⊗ c)`. -/
noncomputable def right₃ (m : H ⊗[R] H →ₗc[R] H) : H ⊗[R] (H ⊗[R] H) →ₗc[R] H ⊗[R] H :=
  tmap (CoalgHom.id R H) m

/-- `a ⊗ b ⊗ c ↦ m(a ⊗ b) ⊗ c`, for a last factor `K`. -/
noncomputable def left₃ {K : Type*} [AddCommGroup K] [Module R K] [Coalgebra R K]
    (m : H ⊗[R] H →ₗc[R] H) : H ⊗[R] (H ⊗[R] K) →ₗc[R] H ⊗[R] K :=
  (tmap m (CoalgHom.id R K)).comp (assocInv R H H K)

/-- `a ⊗ b ⊗ c ↦ ε(c) a ⊗ b`, for a last factor `K`. -/
noncomputable def init₃ (R H K : Type*) [CommRing R] [AddCommGroup H] [Module R H]
    [Coalgebra R H] [AddCommGroup K] [Module R K] [Coalgebra R K] :
    H ⊗[R] (H ⊗[R] K) →ₗc[R] H ⊗[R] H :=
  tmap (CoalgHom.id R H) (dropR R H K)

/-- `b ⊗ c ⊗ d` of `a ⊗ b ⊗ c ⊗ d`. -/
noncomputable def face₀ (R H : Type*) [CommRing R] [AddCommGroup H] [Module R H]
    [Coalgebra R H] : H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  dropL R H (H ⊗[R] (H ⊗[R] H))

/-- `a b ⊗ c ⊗ d`. -/
noncomputable def face₁ (m : H ⊗[R] H →ₗc[R] H) :
    H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] H ⊗[R] (H ⊗[R] H) := left₃ m

/-- `a ⊗ b c ⊗ d`. -/
noncomputable def face₂ (m : H ⊗[R] H →ₗc[R] H) :
    H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] H ⊗[R] (H ⊗[R] H) := tmap (CoalgHom.id R H) (left₃ m)

/-- `a ⊗ b ⊗ c d`. -/
noncomputable def face₃ (m : H ⊗[R] H →ₗc[R] H) :
    H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] H ⊗[R] (H ⊗[R] H) := tmap (CoalgHom.id R H) (right₃ m)

/-- `a ⊗ b ⊗ c` of `a ⊗ b ⊗ c ⊗ d`. -/
noncomputable def face₄ (R H : Type*) [CommRing R] [AddCommGroup H] [Module R H]
    [Coalgebra R H] : H ⊗[R] (H ⊗[R] (H ⊗[R] H)) →ₗc[R] H ⊗[R] (H ⊗[R] H) :=
  tmap (CoalgHom.id R H) (init₃ R H H)

end Definition

end DualQuasiBialgebra

open DualQuasiBialgebra in
/-- A dual quasi-bialgebra: a coalgebra `H` with a product and a unit that are coalgebra maps, and an
invertible unital 3-cocycle `φ`, for which the product is quasi-associative. -/
structure DualQuasiBialgebra (R H : Type*) [CommRing R] [AddCommGroup H] [Module R H]
    [Coalgebra R H] where
  /-- The product, a map of coalgebras. -/
  mul : H ⊗[R] H →ₗc[R] H
  /-- The unit. -/
  one : H
  counit_one : counit (R := R) one = 1
  comul_one : comul (R := R) one = one ⊗ₜ one
  one_mul : ∀ a, mul (one ⊗ₜ a) = a
  mul_one : ∀ a, mul (a ⊗ₜ one) = a
  /-- The 3-cocycle, an invertible functional on `H ⊗ H ⊗ H`. -/
  φ : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ
  /-- Equation (1): `a₁ (b₁ c₁) φ(a₂, b₂, c₂) = φ(a₁, b₁, c₁) (a₂ b₂) c₂`. -/
  quasi_assoc : ∀ t, mul (right₃ mul (actR φ.1 t)) = mul (left₃ mul (actL φ.1 t))
  /-- Equation (2): `φ(b₁, c₁, d₁) φ(a₁, b₂ c₂, d₂) φ(a₂, b₃, c₃) =
  φ(a₁, b₁, c₁ d₁) φ(a₂ b₂, c₂, d₂)`. -/
  cocycle : pullUnits (face₀ R H) φ * pullUnits (face₂ mul) φ * pullUnits (face₄ R H) φ =
      pullUnits (face₃ mul) φ * pullUnits (face₁ mul) φ
  φ_one : ∀ a b, φ.1 (a ⊗ₜ (one ⊗ₜ b)) = counit (R := R) a * counit (R := R) b
