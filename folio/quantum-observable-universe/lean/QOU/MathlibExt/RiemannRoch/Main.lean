import QOU.MathlibExt.RiemannRoch.Abstract
import Mathlib.NumberTheory.FunctionField

/-!
# The Riemann–Roch theorem for a function field in one variable

Let `F` be a finite separable extension of `k(x)` in which `k` is algebraically closed. With
genus `g = dim H¹(0)` there is a canonical divisor `W` with `deg W = 2g - 2`, `l(W) = g`, and
`l(D) - l(W - D) = deg D + 1 - g` for every divisor `D`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The first chart has a place. -/
theorem nonempty_place₁ : Nonempty (HeightOneSpectrum (chart₁ k F)) := by
  have hnf : ¬IsField (chart₁ k F) := FunctionField.ringOfIntegers.not_isField k F
  obtain ⟨M, hM⟩ := Ideal.exists_maximal (chart₁ k F)
  exact ⟨⟨M, hM.isPrime, Ring.ne_bot_of_isMaximal_of_not_isField hM hnf⟩⟩

/-- The genus `g = dim H¹(0)`. -/
noncomputable def genus : ℕ :=
  Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F)))

/-- **The Riemann–Roch theorem.** -/
theorem riemannRoch (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    ∃ W : Divisor (chart₁ k F) (chart₂ k F),
      (∀ D : Divisor (chart₁ k F) (chart₂ k F),
        (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
          deg k D + 1 - genus k F) ∧
      deg k W = 2 * genus k F - 2 ∧ Module.finrank k (L k F W) = genus k F := by
  obtain ⟨P⟩ := nonempty_place₁ k F
  have hχ := riemann k F
  rw [finrank_L_zero k F hk] at hχ
  obtain ⟨W, h1, h2, h3⟩ := riemannRoch_of _ hχ (L_zero_eq k F hk) P
  refine ⟨W, fun D => ?_, ?_, ?_⟩
  · rw [h1 D, genus]; push_cast; ring
  · rw [h2, genus]; push_cast; ring
  · rw [genus]; push_cast at h3; omega

end RiemannRoch
