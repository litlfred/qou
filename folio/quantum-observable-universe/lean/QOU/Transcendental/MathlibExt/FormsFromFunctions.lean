import QOU.Transcendental.MathlibExt.FormsFromFunctions.ContDiffOnOfApply

/-!
# Smooth forms on the cone of Hermitian squares from equivariant functions on the group of units

Let `A` be a real Banach algebra of finite dimension with a continuous involution.  A form `η` on the
cone of the elements `g g*` gives the functions `g ↦ (g* η)(1)(v)` on the units of `A`, one for each
tuple `v` of self-adjoint elements.  Under right translation by unitary elements `k` these functions
transform by the action of `k` on `v`.  Conversely each family of smooth functions `u(g)(v)` that is
alternating in `v` and transforms in this way comes from exactly one smooth form.

* `HermitianSquares.exists_contDiffOn_squares`: smooth functions on the units that are invariant under
  right translation by unitary elements are smooth functions of `g g*`.
* `HermitianSquares.contDiffOn_of_apply`: a family of alternating maps is smooth if its values are.
* `HermitianSquares.eq_of_translate_eq`: the functions determine the form.
* `HermitianSquares.exists_translate_eq`: the smooth form of a family of functions.

Archimedean step: T3 `HermitianSquares.exists_translate_eq`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms ManifoldForms
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [CompleteSpace A]

variable [FiniteDimensional ℝ A]

/-- **The smooth form of an equivariant family of smooth functions** on the group of units. -/
theorem exists_translate_eq {u : Aˣ → Herm A [⋀^Fin n]→ₗ[ℝ] F}
    (hu : ∀ v, ContDiffOn ℝ ∞ (Function.extend Units.val (fun g => u g v) 0) {x : A | IsUnit x})
    (hinv : ∀ g k : Aˣ, (k : A) * star (k : A) = 1 → ∀ v,
      u (g * k) v = u g fun j => sandwich (k : A) (star (k : A)) (v j)) :
    ∃ φ : smoothForms F (cone A) n, ∀ (g : Aˣ) v, translate φ.1 v (g : A) = u g v := by
  let c (f : Herm A [⋀^Fin n]→ₗ[ℝ] F) : Herm A [⋀^Fin n]→L[ℝ] F :=
    { f with cont := SmoothVectors.continuous_multilinear f.toMultilinearMap }
  let C : A → Herm A [⋀^Fin n]→L[ℝ] F := Function.extend Units.val (fun g => c (u g)) 0
  have hC (g : Aˣ) : C g = c (u g) := Units.val_injective.extend_apply _ _ g
  have hCs : ContDiffOn ℝ ∞ C {x : A | IsUnit x} := contDiffOn_of_apply fun v =>
    (hu v).congr fun x ⟨g, hg⟩ => by
      rw [← hg, hC, Units.val_injective.extend_apply]
      rfl
  have hi : ContDiffOn ℝ ∞ (Ring.inverse : A → A) {x : A | IsUnit x} := fun x ⟨g, hg⟩ => by
    rw [← hg]
    exact (contDiffAt_ringInverse ℝ g).contDiffWithinAt
  let Ψ (x : A) : Herm A [⋀^Fin n]→L[ℝ] F :=
    (C x).compContinuousLinearMap (sandwich (Ring.inverse x) (star (Ring.inverse x)))
  have hΨ : ContDiffOn ℝ ∞ Ψ {x : A | IsUnit x} := contDiffOn_compContinuousLinearMap hCs
    (contDiffOn_sandwich hi ((starL' ℝ : A ≃L[ℝ] A).contDiff.comp_contDiffOn hi))
  have hΨg (g : Aˣ) (v : Fin n → Herm A) :
      Ψ g v = u g fun j => sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (v j) := by
    change C g (fun j => sandwich (Ring.inverse (g : A)) (star (Ring.inverse (g : A))) (v j)) = _
    rw [hC, Ring.inverse_unit]
    rfl
  obtain ⟨φ, hφ, hφ'⟩ := exists_contDiffOn_squares hΨ fun g k hk => by
    refine ContinuousAlternatingMap.ext fun v => ?_
    rw [← Units.val_mul, hΨg, hΨg, hinv g k hk]
    refine congrArg (u g) (funext fun j => ?_)
    have h := sandwich_inv_sandwich k⁻¹ (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (v j))
    rw [inv_inv] at h
    rwa [mul_inv_rev, Units.val_mul, sandwich_mul]
  refine ⟨ofFun φ hφ, fun g v => ?_⟩
  rw [translate, ofFun_apply hφ (sandwich_mem_squares g one_mem_squares), hφ', hΨg]
  exact congrArg (u g) (funext fun j => sandwich_inv_sandwich g (v j))

end MathlibExt.HermitianSquares
