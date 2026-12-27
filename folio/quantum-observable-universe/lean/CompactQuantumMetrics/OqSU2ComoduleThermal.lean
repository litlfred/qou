import CompactQuantumMetrics.OqSU2ComoduleHaar
import QOU.Core.ThermalReflectionPositivity

/-!
# Reflection positivity of the Frobenius form of a comodule algebra of `O_q(SU(2))`

Let `A` be a haploid comodule `∗`-algebra of `O_q(SU(2))` with an invariant form `λ`, `λ(1) = 1`, and a
flow that the star inverts. `reflectionPositive_iff_state`: `λ` is reflection positive on the circle of
the flow if and only if `A` has a normalised functional that is nonnegative on squares. The step from
that functional to `λ` is positivity of the Haar state (`OqSU2ComoduleHaar`).
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.ComoduleHaar

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.Core.ThermalReflectionPositivity

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q : Kˣ}
  {A : Type*} [Ring A] [Algebra K A] {G : Type*} [CommGroup G]

/-- **The Frobenius form of a haploid comodule `∗`-algebra is reflection positive if and only if the
algebra has a state.** -/
theorem reflectionPositive_iff_state (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
    (M : ComoduleAlgebra q A) (s : M.Star) (hM : M.Haploid) {l : A →ₗ[K] K}
    (hl : M.InvariantForm l) (h1 : l 1 = 1) (Φ : ReflectedFlow G A)
    (hs : ∀ a, Φ.refl a = s.star a) {Half : List (G × A) → Prop} (u : G)
    (hu : ∀ a, Half [(u, a)]) :
    Φ.ReflectionPositive l.toAddMonoidHom Half ↔
      ∃ ω : A →ₗ[K] K, ω 1 = 1 ∧ ∀ a, 0 ≤ ω (s.star a * a) := by
  rw [Φ.reflectionPositive_iff l.toAddMonoidHom u hu, ← M.form_nonneg_iff hq s hM hl h1]
  simp only [hs, LinearMap.toAddMonoidHom_coe]

end QOU.AlgebraicSubstrate.OqSU2.ComoduleHaar
