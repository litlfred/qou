import MathlibExt.RigidDual.Frobenius

/-!
# Self-duality of an algebra with a Frobenius form

Content block `thm:aether-self-duality`. `A` is an algebra over a commutative ring `R`, finite and projective
as a module, and `Omega R A` is its dual with the actions `(x f y)(b) = f (y b x)`.
-/

set_option autoImplicit false

open MulOpposite MathlibExt.RigidDual

namespace QOU.QuantumObservableUniverses

/-- **Self-duality of the algebraic layer.** For a Frobenius form `lam` on `A`:

1. `a ↦ lam (a · -)` is an isomorphism `φ` onto the dual, and one of bimodules when `lam` is symmetric;
2. there is exactly one automorphism `ν` with `lam (a b) = lam (b (ν a))`, and `ψ a = lam (- · a)` is an
   isomorphism onto the dual with `ψ (x a (ν y)) = x (ψ a) y`;
3. the Frobenius forms on `A` are the `lam (u · -)` for the units `u`, each for one `u`;
4. if `lam` is symmetric, `lam (u · -)` is symmetric exactly for central `u`;
5. `A` and its dual are isomorphic as bimodules exactly when `A` has a symmetric Frobenius form. -/
theorem aether_self_duality {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Module.Finite R A]
    [Module.Projective R A] {lam : A →ₗ[R] R} (h : IsFrobenius lam) :
    (∃ φ : A ≃ₗ[R] Omega R A, (∀ a b, φ a b = lam (a * b)) ∧
      ((∀ a b, lam (a * b) = lam (b * a)) → ∀ x a y : A, φ (x * a * y) = x • op y • φ a)) ∧
    (∃! ν : A ≃ₐ[R] A, ∀ a b, lam (a * b) = lam (b * ν a)) ∧
    (∀ ν : A ≃ₐ[R] A, (∀ a b, lam (a * b) = lam (b * ν a)) →
      ∃ ψ : A ≃ₗ[R] Omega R A, (∀ a b, ψ a b = lam (b * a)) ∧ ∀ x a y : A, ψ (x * a * ν y) = x • op y • ψ a) ∧
    (∀ lam' : A →ₗ[R] R, IsFrobenius lam' ↔ ∃! u : Aˣ, ∀ b, lam' b = lam (u * b)) ∧
    ((∀ a b, lam (a * b) = lam (b * a)) → ∀ u : A,
      (∀ a b, lam (u * (a * b)) = lam (u * (b * a))) ↔ u ∈ Set.center A) ∧
    ((∃ e : A ≃ₗ[R] Omega R A, ∀ x a y : A, e (x * a * y) = x • op y • e a) ↔
      ∃ lam' : A →ₗ[R] R, IsFrobenius lam' ∧ ∀ a b, lam' (a * b) = lam' (b * a)) := by
  refine ⟨?_, h.existsUnique_nakayama, fun _ => h.exists_twisted_iso, h.iff_unit, h.symm_iff_central,
    exists_bimodule_iso_iff⟩
  let φ : A ≃ₗ[R] Omega R A := LinearEquiv.ofBijective
    { toFun := fun a => (show Omega R A from lam ∘ₗ LinearMap.mulLeft R a)
      map_add' := fun a a' => Omega.ext fun b => (congrArg lam (add_mul a a' b)).trans (map_add lam _ _)
      map_smul' := fun r a => Omega.ext fun b => (congrArg lam (smul_mul_assoc r a b)).trans (map_smul lam _ _) } h
  refine ⟨φ, fun _ _ => rfl, fun hs x a y => Omega.ext fun b => ?_⟩
  change lam (x * a * y * b) = lam (a * (y * (b * x)))
  rw [mul_assoc, mul_assoc, hs]
  simp only [mul_assoc]

end QOU.QuantumObservableUniverses
