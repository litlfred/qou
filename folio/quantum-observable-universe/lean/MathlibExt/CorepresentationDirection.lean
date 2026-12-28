import Mathlib.RingTheory.HopfAlgebra.Basic

/-!
# The direction of a corepresentation

`R` is a commutative ring, `A` a bialgebra over `R` and `E` any `R`-algebra, for example `End V`.
A corepresentation is `u ∈ E ⊗ A` with `(1 ⊗ Δ) u = u₁₂ u₁₃` and `(1 ⊗ ε) u = 1`. It is the frame
coaction of `V` written without a basis: `E` acts on its first leg from the left and on its second
leg from the right. For a Hopf algebra it is invertible (`IsCorep.unit`).

For `t ∈ E` its *direction* is `n(t) = u⁻¹ (t ⊗ 1) u`.

* `tmul_mul_eq`: `t` on the first leg equals `n(t)` on the second leg.
* `direction` is an algebra map, so `n(t)` satisfies every polynomial equation of `t`.
* `direction_counit`: at the counit the direction is `t`.
* `direction_comul`: a translation of the second leg conjugates `n(t)` by `u`.
* `direction_coinvariant`: if `π : A → H` is an algebra map (in use a quotient bialgebra) and `t`
  commutes with the image of `u` in `E ⊗ H`, then `n(t)` is coinvariant under `H` on the first leg. So `n(t)` has its entries in
  the functions on the quotient by `H`, for a torus the quantum sphere.
* `leftStep_eq`, `rightStep_eq`: a character `χ` acts through the first leg as left multiplication
  by `K = (1 ⊗ χ) u`, through the second as right multiplication by `K`.
* `steps_cancel_iff`: a step on the first leg undoes a step on the second only if the two are
  inverse and `K` commutes with `u`. So the two gradings of `A` are independent as soon as `K` does
  not commute with `u`.
* `relative`: for two particles with one factor of `A` each, `r = u₁₂⁻¹ u₁₃`. It carries the first
  direction to the second (`direction_relative`) and does not change under a common step of the
  first legs (`relative_leftStep`).
-/

set_option autoImplicit false

open TensorProduct Algebra.TensorProduct

namespace MathlibExt.Corep

variable {R E A H : Type*} [CommRing R] [Ring E] [Algebra R E]

section Bialgebra

variable [Ring A] [Bialgebra R A] [Ring H] [Algebra R H]

/-- `1 ⊗ f` as an algebra map. -/
noncomputable abbrev onRight {B B' : Type*} [Ring B] [Algebra R B] [Ring B'] [Algebra R B']
    (f : B →ₐ[R] B') : E ⊗[R] B →ₐ[R] E ⊗[R] B' := Algebra.TensorProduct.map (.id R E) f

/-- Legs 1 and 2. -/
noncomputable abbrev i₁₂ (B B' : Type*) [Ring B] [Algebra R B] [Ring B'] [Algebra R B'] :
    E ⊗[R] B →ₐ[R] E ⊗[R] (B ⊗[R] B') := onRight includeLeft

/-- Legs 1 and 3. -/
noncomputable abbrev i₁₃ (B B' : Type*) [Ring B] [Algebra R B] [Ring B'] [Algebra R B'] :
    E ⊗[R] B' →ₐ[R] E ⊗[R] (B ⊗[R] B') := onRight includeRight

/-- A corepresentation of `A` in the algebra `E`. -/
structure IsCorep (u : E ⊗[R] A) : Prop where
  comul : onRight (Bialgebra.comulAlgHom R A) u = i₁₂ A A u * i₁₃ A A u
  counit : onRight (Bialgebra.counitAlgHom R A) u = 1

/-- The direction of `t`. -/
noncomputable def direction (u : (E ⊗[R] A)ˣ) : E →ₐ[R] E ⊗[R] A where
  toFun t := (↑u⁻¹ : E ⊗[R] A) * (t ⊗ₜ[R] (1 : A)) * (u : E ⊗[R] A)
  map_one' := by rw [← one_def, mul_one, Units.inv_mul]
  map_mul' s t := by
    rw [show (s * t) ⊗ₜ[R] (1 : A) = (s ⊗ₜ 1) * (t ⊗ₜ 1) by simp]
    simp only [mul_assoc, Units.mul_inv_cancel_left]
  map_zero' := by simp
  map_add' s t := by simp [add_tmul, mul_add, add_mul]
  commutes' r := by
    rw [← algebraMap_apply, ← Algebra.commutes, mul_assoc, Units.inv_mul, mul_one]

theorem direction_apply (u : (E ⊗[R] A)ˣ) (t : E) : direction u t =
    (↑u⁻¹ : E ⊗[R] A) * (t ⊗ₜ[R] (1 : A)) * (u : E ⊗[R] A) := rfl

/-- **`t` on the first leg is `n(t)` on the second leg.** -/
theorem tmul_mul_eq (u : (E ⊗[R] A)ˣ) (t : E) :
    (t ⊗ₜ[R] (1 : A)) * (u : E ⊗[R] A) = u * direction u t := by
  rw [direction_apply, ← mul_assoc, ← mul_assoc, Units.mul_inv, one_mul]

/-- A ring map that sends `u` to `g w` and `t ⊗ 1` to `s` sends `n(t)` to `w⁻¹ (g⁻¹ s g) w`. -/
theorem map_direction {B : Type*} [Ring B] [Algebra R B] (f : E ⊗[R] A →ₐ[R] B) (u : (E ⊗[R] A)ˣ)
    (g w : Bˣ) (h : f u = g * w) (t : E) :
    f (direction u t) = ↑w⁻¹ * (↑g⁻¹ * f (t ⊗ₜ 1) * g) * w := by
  have h1 : Units.map (f : E ⊗[R] A →* B) u = g * w := Units.ext h
  have h2 : f (↑u⁻¹ : E ⊗[R] A) = ↑w⁻¹ * ↑g⁻¹ := by
    have := congrArg (fun z : Bˣ => (↑z⁻¹ : B)) h1
    simpa using this
  rw [direction_apply, map_mul, map_mul, h, h2]
  simp only [mul_assoc]

variable {u : (E ⊗[R] A)ˣ}

/-- At the counit the direction of `t` is `t`. -/
theorem direction_counit (hu : IsCorep (u : E ⊗[R] A)) (t : E) :
    onRight (Bialgebra.counitAlgHom R A) (direction u t) = t ⊗ₜ 1 := by
  rw [map_direction _ u 1 1 (by simpa using hu.counit)]
  simp

/-- **Translating the second leg turns the direction**: `(1 ⊗ Δ) n(t) = u₁₃⁻¹ n(t)₁₂ u₁₃`. -/
theorem direction_comul (hu : IsCorep (u : E ⊗[R] A)) (t : E) :
    onRight (Bialgebra.comulAlgHom R A) (direction u t) =
      i₁₃ A A (↑u⁻¹ : E ⊗[R] A) * i₁₂ A A (direction u t) * i₁₃ A A (u : E ⊗[R] A) := by
  rw [map_direction _ u (Units.map (i₁₂ (R := R) (E := E) A A : _ →* _) u)
    (Units.map (i₁₃ (R := R) (E := E) A A : _ →* _) u) (by simpa using hu.comul),
    direction_apply u t]
  simp [one_def, mul_assoc]

/-- `a ↦ π(a₁) ⊗ a₂`: the coaction of `H` on the first leg of `A`, when `π` is a bialgebra map. The
statements below need only that `π` is an algebra map. -/
noncomputable def leftCoact (π : A →ₐ[R] H) : A →ₐ[R] H ⊗[R] A :=
  (Algebra.TensorProduct.map π (.id R A)).comp (Bialgebra.comulAlgHom R A)

/-- `(1 ⊗ λ) u = π(u)₁₂ u₁₃`. -/
theorem leftCoact_corep (hu : IsCorep (u : E ⊗[R] A)) (π : A →ₐ[R] H) :
    onRight (leftCoact π) (u : E ⊗[R] A) =
      i₁₂ H A (onRight π (u : E ⊗[R] A)) * i₁₃ H A (u : E ⊗[R] A) := by
  let G : E ⊗[R] (A ⊗[R] A) →ₐ[R] E ⊗[R] (H ⊗[R] A) :=
    onRight (Algebra.TensorProduct.map π (.id R A))
  have h0 : onRight (E := E) (leftCoact π) = G.comp (onRight (Bialgebra.comulAlgHom R A)) := by
    ext <;> simp [G, leftCoact]
  have h1 : G.comp (i₁₂ A A) = (i₁₂ H A).comp (onRight π) := by
    ext <;> simp [G]
  have h2 : G.comp (i₁₃ A A) = i₁₃ H A := by
    ext <;> simp [G, one_def]
  rw [h0, AlgHom.comp_apply, hu.comul, map_mul, ← AlgHom.comp_apply, h1, ← AlgHom.comp_apply, h2,
    AlgHom.comp_apply]

/-- **The direction lives on the quotient.** If `t` commutes with the image of `u` over `H`, its
direction does not change under `H` on the first leg. -/
theorem direction_coinvariant (hu : IsCorep (u : E ⊗[R] A)) (π : A →ₐ[R] H) (t : E)
    (ht : Commute (t ⊗ₜ[R] (1 : H)) (onRight π (u : E ⊗[R] A))) :
    onRight (leftCoact π) (direction u t) = i₁₃ H A (direction u t) := by
  let g : (E ⊗[R] H)ˣ := Units.map (onRight (R := R) (E := E) π : _ →* _) u
  let g' : (E ⊗[R] (H ⊗[R] A))ˣ := Units.map (i₁₂ (R := R) (E := E) H A : _ →* _) g
  let w : (E ⊗[R] (H ⊗[R] A))ˣ := Units.map (i₁₃ (R := R) (E := E) H A : _ →* _) u
  have hc : Commute (t ⊗ₜ[R] (1 : H ⊗[R] A)) (g' : E ⊗[R] (H ⊗[R] A)) := by
    have := ht.map (i₁₂ (R := R) (E := E) H A)
    simpa [g', g, one_def] using this
  rw [map_direction _ u g' w (leftCoact_corep hu π)]
  have h1 : onRight (leftCoact π) (t ⊗ₜ[R] (1 : A)) = t ⊗ₜ[R] (1 : H ⊗[R] A) := by simp
  rw [h1, mul_assoc (↑g'⁻¹ : E ⊗[R] (H ⊗[R] A)), hc.eq, Units.inv_mul_cancel_left, direction_apply,
    map_mul, map_mul]
  simp [w, one_def, mul_assoc]

/-! ## Steps by a character on either leg -/

/-- `(1 ⊗ χ) u`, an element of `E`. -/
noncomputable def charge (χ : A →ₐ[R] R) (u : E ⊗[R] A) : E :=
  Algebra.TensorProduct.rid R R E (onRight χ u)

/-- `a ↦ χ(a₁) a₂`. -/
noncomputable def leftStep (χ : A →ₐ[R] R) : A →ₐ[R] A :=
  (Algebra.TensorProduct.lid R A : R ⊗[R] A →ₐ[R] A).comp
    ((Algebra.TensorProduct.map χ (.id R A)).comp (Bialgebra.comulAlgHom R A))

/-- `a ↦ a₁ χ(a₂)`. -/
noncomputable def rightStep (χ : A →ₐ[R] R) : A →ₐ[R] A :=
  (Algebra.TensorProduct.rid R R A : A ⊗[R] R →ₐ[R] A).comp
    ((Algebra.TensorProduct.map (.id R A) χ).comp (Bialgebra.comulAlgHom R A))

theorem leftStep_eq {u : E ⊗[R] A} (hu : IsCorep u) (χ : A →ₐ[R] R) :
    onRight (leftStep χ) u = (charge χ u ⊗ₜ 1) * u := by
  let G : E ⊗[R] (A ⊗[R] A) →ₐ[R] E ⊗[R] A :=
    onRight ((Algebra.TensorProduct.lid R A : R ⊗[R] A →ₐ[R] A).comp
      (Algebra.TensorProduct.map χ (.id R A)))
  have h0 : onRight (E := E) (leftStep χ) = G.comp (onRight (Bialgebra.comulAlgHom R A)) := by
    ext <;> simp [G, leftStep]
  have h1 : G.comp (i₁₂ A A) = (includeLeft : E →ₐ[R] E ⊗[R] A).comp
      ((Algebra.TensorProduct.rid R R E : E ⊗[R] R →ₐ[R] E).comp (onRight χ)) := by
    ext a <;> simp [G]
  have h2 : G.comp (i₁₃ A A) = .id R _ := by ext <;> simp [G]
  rw [h0, AlgHom.comp_apply, hu.comul, map_mul, ← AlgHom.comp_apply, h1, ← AlgHom.comp_apply, h2]
  rfl

theorem rightStep_eq {u : E ⊗[R] A} (hu : IsCorep u) (χ : A →ₐ[R] R) :
    onRight (rightStep χ) u = u * (charge χ u ⊗ₜ 1) := by
  let G : E ⊗[R] (A ⊗[R] A) →ₐ[R] E ⊗[R] A :=
    onRight ((Algebra.TensorProduct.rid R R A : A ⊗[R] R →ₐ[R] A).comp
      (Algebra.TensorProduct.map (.id R A) χ))
  have h0 : onRight (E := E) (rightStep χ) = G.comp (onRight (Bialgebra.comulAlgHom R A)) := by
    ext <;> simp [G, rightStep]
  have h1 : G.comp (i₁₂ A A) = .id R _ := by ext <;> simp [G]
  have h2 : G.comp (i₁₃ A A) = (includeLeft : E →ₐ[R] E ⊗[R] A).comp
      ((Algebra.TensorProduct.rid R R E : E ⊗[R] R →ₐ[R] E).comp (onRight χ)) := by
    ext a <;> simp [G]
  rw [h0, AlgHom.comp_apply, hu.comul, map_mul, ← AlgHom.comp_apply, h1, ← AlgHom.comp_apply, h2]
  rfl

/-- The value of `(a ⊗ 1) u (b ⊗ 1)` at the counit. -/
theorem counit_tmul_mul (hu : IsCorep (u : E ⊗[R] A)) (a b : E) :
    onRight (Bialgebra.counitAlgHom R A) ((a ⊗ₜ 1) * (u : E ⊗[R] A) * (b ⊗ₜ 1)) =
      (a * b) ⊗ₜ 1 := by
  rw [map_mul, map_mul, hu.counit]
  simp

/-- **The two gradings are independent.** A step by `χ` on the first leg followed by a step by `φ`
on the second fixes `u` only if the charges are inverse and commute with `u`. -/
theorem steps_cancel_iff (hu : IsCorep (u : E ⊗[R] A)) (χ φ : A →ₐ[R] R) :
    onRight (leftStep χ) (onRight (rightStep φ) (u : E ⊗[R] A)) = u ↔
      (charge χ (u : E ⊗[R] A) * charge φ (u : E ⊗[R] A) = 1 ∧
        charge φ (u : E ⊗[R] A) * charge χ (u : E ⊗[R] A) = 1 ∧
        Commute (charge χ (u : E ⊗[R] A) ⊗ₜ[R] (1 : A)) (u : E ⊗[R] A)) := by
  set a := charge χ (u : E ⊗[R] A)
  set b := charge φ (u : E ⊗[R] A)
  have h : onRight (leftStep χ) (onRight (rightStep φ) (u : E ⊗[R] A)) =
      (a ⊗ₜ 1) * (u : E ⊗[R] A) * (b ⊗ₜ 1) := by
    rw [rightStep_eq hu, map_mul, leftStep_eq hu]
    simp [a, b]
  rw [h]
  constructor
  · intro e
    have e1 : a * b = 1 := by
      have := congrArg (onRight (Bialgebra.counitAlgHom R A)) e
      rw [counit_tmul_mul hu, hu.counit] at this
      simpa using congrArg (Algebra.TensorProduct.rid R R E) this
    obtain ⟨c, hc⟩ : IsUnit a := (u.isUnit.map (onRight (R := R) (E := E) χ)).map
      (Algebra.TensorProduct.rid R R E)
    have e2 : b * a = 1 := by
      have : b = ↑c⁻¹ := by rw [← one_mul b, ← c.inv_mul, mul_assoc, hc, e1, mul_one]
      rw [this, ← hc, Units.inv_mul]
    refine ⟨e1, e2, ?_⟩
    have := congrArg (· * (a ⊗ₜ[R] (1 : A))) e
    simpa [mul_assoc, e2, ← one_def] using this
  · rintro ⟨e1, -, e3⟩
    rw [e3.eq, mul_assoc]
    simp [e1, ← one_def]

/-! ## Two particles, one factor of `A` each -/

/-- The frame of the second particle seen from the first, `r = u₁₂⁻¹ u₁₃`. -/
noncomputable def relative (u : (E ⊗[R] A)ˣ) : (E ⊗[R] (A ⊗[R] A))ˣ :=
  (Units.map (i₁₂ (R := R) (E := E) A A : _ →* _) u)⁻¹ *
    Units.map (i₁₃ (R := R) (E := E) A A : _ →* _) u

/-- **The two directions differ by the relative frame**: `n₂(t) = r⁻¹ n₁(t) r`. -/
theorem direction_relative (u : (E ⊗[R] A)ˣ) (t : E) :
    i₁₃ A A (direction u t) = (↑(relative u)⁻¹ : E ⊗[R] (A ⊗[R] A)) *
      i₁₂ A A (direction u t) * (relative u : E ⊗[R] (A ⊗[R] A)) := by
  have h1 : i₁₂ A A (u : E ⊗[R] A) * i₁₂ A A (↑u⁻¹ : E ⊗[R] A) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have h2 : ∀ z : E ⊗[R] (A ⊗[R] A),
      i₁₂ A A (u : E ⊗[R] A) * (i₁₂ A A (↑u⁻¹ : E ⊗[R] A) * z) = z := fun z => by
    rw [← mul_assoc, h1, one_mul]
  simp only [direction_apply, relative, map_mul, mul_inv_rev, inv_inv, Units.val_mul,
    Units.coe_map, Units.coe_map_inv, MonoidHom.coe_coe, mul_assoc, h2]
  simp

/-- **The relative frame is unchanged by a common step on both first legs.** -/
theorem relative_leftStep (hu : IsCorep (u : E ⊗[R] A)) (χ : A →ₐ[R] R) :
    onRight (Algebra.TensorProduct.map (leftStep χ) (leftStep χ))
      (relative u : E ⊗[R] (A ⊗[R] A)) = relative u := by
  let G : E ⊗[R] (A ⊗[R] A) →ₐ[R] E ⊗[R] (A ⊗[R] A) :=
    onRight (Algebra.TensorProduct.map (leftStep χ) (leftStep χ))
  have h1 : G.comp (i₁₂ A A) = (i₁₂ A A).comp (onRight (leftStep χ)) := by ext <;> simp [G]
  have h2 : G.comp (i₁₃ A A) = (i₁₃ A A).comp (onRight (leftStep χ)) := by ext <;> simp [G]
  let κ : E ⊗[R] A →ₐ[R] E ⊗[R] (A ⊗[R] A) := (includeLeft : E →ₐ[R] E ⊗[R] (A ⊗[R] A)).comp
    ((Algebra.TensorProduct.rid R R E : E ⊗[R] R →ₐ[R] E).comp (onRight χ))
  let k : (E ⊗[R] (A ⊗[R] A))ˣ := Units.map (κ : E ⊗[R] A →* E ⊗[R] (A ⊗[R] A)) u
  have e1 : Units.map (G : E ⊗[R] (A ⊗[R] A) →* E ⊗[R] (A ⊗[R] A))
      (Units.map (i₁₂ (R := R) (E := E) A A : _ →* _) u) =
      k * Units.map (i₁₂ (R := R) (E := E) A A : _ →* _) u := by
    ext
    have := AlgHom.congr_fun h1 (u : E ⊗[R] A)
    simp only [AlgHom.comp_apply] at this
    simp only [Units.coe_map, MonoidHom.coe_coe, Units.val_mul]
    rw [this, leftStep_eq hu, map_mul]
    simp [k, κ, charge, one_def]
  have e2 : Units.map (G : E ⊗[R] (A ⊗[R] A) →* E ⊗[R] (A ⊗[R] A))
      (Units.map (i₁₃ (R := R) (E := E) A A : _ →* _) u) =
      k * Units.map (i₁₃ (R := R) (E := E) A A : _ →* _) u := by
    ext
    have := AlgHom.congr_fun h2 (u : E ⊗[R] A)
    simp only [AlgHom.comp_apply] at this
    simp only [Units.coe_map, MonoidHom.coe_coe, Units.val_mul]
    rw [this, leftStep_eq hu, map_mul]
    simp [k, κ, charge, one_def]
  have e3 : Units.map (G : E ⊗[R] (A ⊗[R] A) →* E ⊗[R] (A ⊗[R] A)) (relative u) = relative u := by
    rw [relative, map_mul, map_inv, e1, e2, mul_inv_rev, mul_assoc, inv_mul_cancel_left]
  exact congrArg Units.val e3

end Bialgebra

section Hopf

variable [Ring A] [HopfAlgebra R A]

/-- `(1 ⊗ S) u · u = 1`. -/
theorem IsCorep.antipode_mul {u : E ⊗[R] A} (hu : IsCorep u) :
    (HopfAlgebra.antipode R (A := A)).lTensor E u * u = 1 := by
  let G : E ⊗[R] (A ⊗[R] A) →ₗ[R] E ⊗[R] A :=
    (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R (A := A)).rTensor A).lTensor E
  have h1 : ∀ x y : E ⊗[R] A, G (i₁₂ A A x * i₁₃ A A y) =
      (HopfAlgebra.antipode R (A := A)).lTensor E x * y := by
    intro x y
    induction x with
    | zero => simp
    | add x x' hx hx' => simp only [map_add, add_mul, hx, hx']
    | tmul e a =>
      induction y with
      | zero => simp
      | add y y' hy hy' => simp only [map_add, mul_add, hy, hy']
      | tmul e' a' => simp [G]
  have h2 : G ∘ₗ (onRight (E := E) (Bialgebra.comulAlgHom R A)).toLinearMap =
      (onRight (E := E) ((Algebra.ofId R A).comp (Bialgebra.counitAlgHom R A))).toLinearMap := by
    refine TensorProduct.ext' fun e a => ?_
    have := HopfAlgebra.mul_antipode_rTensor_comul_apply (R := R) a
    simp only [G, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      Algebra.TensorProduct.map_tmul, LinearMap.lTensor_tmul,
      Bialgebra.comulAlgHom_apply, this]
    rfl
  have h3 := LinearMap.congr_fun h2 u
  rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply, hu.comul, h1, AlgHom.toLinearMap_apply] at h3
  rw [h3]
  have h4 : onRight (E := E) ((Algebra.ofId R A).comp (Bialgebra.counitAlgHom R A)) =
      (onRight (Algebra.ofId R A)).comp (onRight (Bialgebra.counitAlgHom R A)) := by
    ext <;> simp [Algebra.ofId_apply, Algebra.algebraMap_eq_smul_one]
  rw [h4, AlgHom.comp_apply, hu.counit, map_one]

/-- `u · (1 ⊗ S) u = 1`. -/
theorem IsCorep.mul_antipode {u : E ⊗[R] A} (hu : IsCorep u) :
    u * (HopfAlgebra.antipode R (A := A)).lTensor E u = 1 := by
  let G : E ⊗[R] (A ⊗[R] A) →ₗ[R] E ⊗[R] A :=
    (LinearMap.mul' R A ∘ₗ (HopfAlgebra.antipode R (A := A)).lTensor A).lTensor E
  have h1 : ∀ x y : E ⊗[R] A, G (i₁₂ A A x * i₁₃ A A y) =
      x * (HopfAlgebra.antipode R (A := A)).lTensor E y := by
    intro x y
    induction x with
    | zero => simp
    | add x x' hx hx' => simp only [map_add, add_mul, hx, hx']
    | tmul e a =>
      induction y with
      | zero => simp
      | add y y' hy hy' => simp only [map_add, mul_add, hy, hy']
      | tmul e' a' => simp [G]
  have h2 : G ∘ₗ (onRight (E := E) (Bialgebra.comulAlgHom R A)).toLinearMap =
      (onRight (E := E) ((Algebra.ofId R A).comp (Bialgebra.counitAlgHom R A))).toLinearMap := by
    refine TensorProduct.ext' fun e a => ?_
    have := HopfAlgebra.mul_antipode_lTensor_comul_apply (R := R) a
    simp only [G, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      Algebra.TensorProduct.map_tmul, LinearMap.lTensor_tmul,
      Bialgebra.comulAlgHom_apply, this]
    rfl
  have h3 := LinearMap.congr_fun h2 u
  rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply, hu.comul, h1, AlgHom.toLinearMap_apply] at h3
  rw [h3]
  have h4 : onRight (E := E) ((Algebra.ofId R A).comp (Bialgebra.counitAlgHom R A)) =
      (onRight (Algebra.ofId R A)).comp (onRight (Bialgebra.counitAlgHom R A)) := by
    ext <;> simp [Algebra.ofId_apply, Algebra.algebraMap_eq_smul_one]
  rw [h4, AlgHom.comp_apply, hu.counit, map_one]

/-- **A corepresentation of a Hopf algebra is invertible.** -/
noncomputable def IsCorep.unit {u : E ⊗[R] A} (hu : IsCorep u) : (E ⊗[R] A)ˣ :=
  ⟨u, (HopfAlgebra.antipode R (A := A)).lTensor E u, hu.mul_antipode, hu.antipode_mul⟩

end Hopf

end MathlibExt.Corep
