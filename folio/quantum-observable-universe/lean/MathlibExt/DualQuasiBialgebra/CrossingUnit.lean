import MathlibExt.DualQuasiBialgebra.ProductAntipode

/-!
# A crossing does not see the unit

For the crossing form `r` of a bialgebra, `r(a, 1) = ε(a)` and `r(1, a) = ε(a)`. Each side is an invertible functional that
is equal to its own square.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra

universe u w

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H] (T : Quasitriangular (ofBialgebra R H))

/-- `r(a, 1) = ε(a)`. -/
theorem DualQuasiBialgebra.crossing_one_right (a : H) : T.r.1 (a ⊗ₜ[R] (1 : H)) = Coalgebra.counit (R := R) a := by
  have key : ∀ f : (Functional R H)ˣ, (∀ a : H, f.1 a = T.r.1 (a ⊗ₜ[R] (1 : H))) → f.1 a = Coalgebra.counit (R := R) a := by
    intro f hf
    have h : f.1 * f.1 = f.1 := Convolution.ext fun b => by
      have h1 := functional_mul_apply f.1 f.1 b
      have h2 := Quasitriangular.mul_right_apply T b (1 : H) (1 : H)
      rw [_root_.mul_one (1 : H)] at h2
      refine h1.trans (Eq.trans ?_ (h2.symm.trans (hf b).symm))
      exact congrArg (fun g : H →ₗ[R] R => TensorProduct.lid R R (TensorProduct.map g g (Coalgebra.comul b)))
        (LinearMap.ext hf)
    have h1 : f = 1 := mul_eq_left.1 (Units.ext h)
    exact congrArg (fun f : (Functional R H)ˣ => f.1 a) h1
  exact key (pullUnits (inclL R H H) T.r) fun _ => rfl

/-- `r(1, a) = ε(a)`. -/
theorem DualQuasiBialgebra.crossing_one_left (a : H) : T.r.1 ((1 : H) ⊗ₜ[R] a) = Coalgebra.counit (R := R) a := by
  have key : ∀ f : (Functional R H)ˣ, (∀ a : H, f.1 a = T.r.1 ((1 : H) ⊗ₜ[R] a)) → f.1 a = Coalgebra.counit (R := R) a := by
    intro f hf
    have h : f.1 * f.1 = f.1 := Convolution.ext fun b => by
      have h1 := functional_mul_apply f.1 f.1 b
      have h2 := Quasitriangular.mul_left_apply T (1 : H) (1 : H) b
      rw [_root_.mul_one (1 : H)] at h2
      refine h1.trans (Eq.trans ?_ (h2.symm.trans (hf b).symm))
      exact congrArg (fun g : H →ₗ[R] R => TensorProduct.lid R R (TensorProduct.map g g (Coalgebra.comul b)))
        (LinearMap.ext hf)
    have h1 : f = 1 := mul_eq_left.1 (Units.ext h)
    exact congrArg (fun f : (Functional R H)ˣ => f.1 a) h1
  exact key (pullUnits (inclR R H H) T.r) fun _ => rfl
